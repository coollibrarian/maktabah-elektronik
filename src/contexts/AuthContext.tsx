import React, { createContext, useContext, useEffect, useState, useMemo, useRef } from 'react';
import { User, Session } from '@supabase/supabase-js';
import { getSupabaseClient } from '../lib/supabase';
import { Profile, UserRole } from '../types/database';
import { sanitizePublicRole } from '../lib/auth-validation';
import { hasBloatedAuthMetadata, purgeLegacyBloatedAuthMetadata } from '../lib/authHeaderGuard';
import {
  clearAllFlipbookCache,
  clearVolatileFlipbookRamCache
} from '../lib/flipbookPageCache';
import {
  clearPersistentMediaBlobCache,
  clearVolatileMediaCaches
} from '../lib/mediaPreloadCache';
import {
  clearAllPersistentPrivateCaches,
  reconcilePersistentCacheOwner
} from '../lib/persistentCacheOwner';
import { clearDdcTextCache } from '../services/ddcReaderService';
import { bookmarkService } from '../services/bookmarkService';
import { clearLocalBookExtendedMetadataCache } from '../services/catalogService';
import { clearSessionWarmup, startSessionMediaWarmup } from '../services/sessionWarmupService';
import {
  PRESENCE_HEARTBEAT_INTERVAL_MS,
  refreshPresenceTrack,
  startUserPresenceSession,
  stopUserPresenceSession,
  touchLastSeen,
  untrackCurrentPresence
} from '../services/memberPresenceService';
import {
  DEVICE_SESSION_HEARTBEAT_INTERVAL_MS,
  DeviceLoginNoticeType,
  claimDeviceSession,
  getOrCreateDeviceId,
  heartbeatDeviceSession,
  readStoredDeviceNotice,
  releaseDeviceSession,
  startDeviceSessionWatch,
  stopDeviceSessionWatch,
  writeStoredDeviceNotice
} from '../services/deviceSessionService';
import { localFileVault } from '../lib/platform/localFileVault';
import { offlineSyncService } from '../services/offlineSyncService';
import {
  getOAuthRedirectUrl,
  getPasswordResetRedirectUrl,
  isTauriRuntime,
  isNetworkOnline,
  listenTauriEvent
} from '../lib/platform/runtime';

const RECOVERY_PENDING_STORAGE_KEY = 'maktabah_password_recovery_pending';
const RECOVERY_PENDING_TTL_MS = 60 * 60 * 1000;

function markPasswordRecoveryPending(): void {
  try {
    localStorage.setItem(RECOVERY_PENDING_STORAGE_KEY, JSON.stringify({ requestedAt: Date.now() }));
    sessionStorage.setItem('maktabah_recovery_pending', '1');
  } catch {}
}

function hasValidPasswordRecoveryPending(): boolean {
  try {
    if (sessionStorage.getItem('maktabah_recovery_pending') === '1') return true;
    const raw = localStorage.getItem(RECOVERY_PENDING_STORAGE_KEY);
    if (!raw) return false;
    const parsed = JSON.parse(raw) as { requestedAt?: number };
    if (typeof parsed?.requestedAt === 'number' && Date.now() - parsed.requestedAt <= RECOVERY_PENDING_TTL_MS) {
      return true;
    }
    localStorage.removeItem(RECOVERY_PENDING_STORAGE_KEY);
  } catch {}
  return false;
}

function clearPasswordRecoveryPending(): void {
  try {
    localStorage.removeItem(RECOVERY_PENDING_STORAGE_KEY);
    sessionStorage.removeItem('maktabah_recovery_pending');
  } catch {}
}

function cleanRecoveryUrlParams(): void {
  if (typeof window === 'undefined') return;
  try {
    const cleanPath = window.location.pathname || '/';
    if (window.location.search || window.location.hash) {
      window.history.replaceState({}, document.title, cleanPath);
    }
  } catch {}
}

const PROFILE_SELECT_COLUMNS =
  'id, email, display_name, avatar_path, role, last_seen_at, created_at, updated_at';
const PROFILE_FOCUS_REFRESH_COOLDOWN_MS = 90_000;

const PERSISTENT_CACHE_HOOKS = {
  clearVolatileCaches: () => {
    clearVolatileMediaCaches();
    clearVolatileFlipbookRamCache();
  },
  clearFlipbookCache: clearAllFlipbookCache,
  clearMediaBlobCache: clearPersistentMediaBlobCache,
  clearDdcTextCache,
  clearLocalPdfVault: () => localFileVault.clearAllLocalVaults(),
  clearOfflineSyncQueue: () => offlineSyncService.clearAllOfflineSyncQueues()
};

function clearPrivateClientCaches(
  userId?: string | null,
  options?: { preservePersistentMedia?: boolean }
): void {
  const preserve = Boolean(options?.preservePersistentMedia);
  clearSessionWarmup(userId, { clearPersistentMedia: !preserve });

  if (preserve) {
    // Auto-Lock 2 menit / tutup tab: bebaskan RAM/Signed URL volatil saja,
    // PERTAHANKAN cache IndexedDB PDF, Brankas PDF Terenkripsi & sampul milik userId ini agar dibuka ulang 0 KB Egress.
    clearVolatileMediaCaches();
    clearVolatileFlipbookRamCache();
    return;
  }

  // Logout manual, intrusi perangkat lain, atau pergantian akun: bersihkan total seluruh cache privat + Brankas PDF + kunci AES
  clearLocalBookExtendedMetadataCache();
  bookmarkService.clearLocalBookmarkCache(userId);
  if (userId) {
    offlineSyncService.clearOfflineSyncQueue(userId);
    void localFileVault.clearUserVault(userId);
  }
  void clearAllPersistentPrivateCaches(PERSISTENT_CACHE_HOOKS);
}

interface AuthContextType {
  user: User | null;
  session: Session | null;
  profile: Profile | null;
  role: UserRole | null;
  isLoading: boolean;
  error: string | null;
  isRecoveryMode: boolean;
  deviceNotice: DeviceLoginNoticeType | null;
  clearDeviceNotice: () => void;
  signIn: (email: string, password: string) => Promise<{ success: boolean; error?: string; blockedByOtherDevice?: boolean }>;
  signUp: (fullName: string, email: string, password: string) => Promise<{ success: boolean; error?: string; message?: string }>;
  signInWithGoogle: () => Promise<{ success: boolean; error?: string }>;
  signOut: (options?: { isAutoLock?: boolean }) => Promise<void>;
  resetPassword: (email: string) => Promise<{ success: boolean; error?: string }>;
  updatePassword: (newPassword: string) => Promise<{ success: boolean; error?: string }>;
  cancelRecoveryMode: () => Promise<void>;
  updateProfile: (displayName: string, avatarPath?: string | null) => Promise<{ success: boolean; error?: string }>;
  refreshProfile: () => Promise<void>;
  clearError: () => void;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [session, setSession] = useState<Session | null>(null);
  const [profile, setProfile] = useState<Profile | null>(null);
  const [isLoading, setIsLoading] = useState<boolean>(true);
  const [error, setError] = useState<string | null>(null);
  const [isRecoveryMode, setIsRecoveryMode] = useState<boolean>(false);
  const [deviceNotice, setDeviceNotice] = useState<DeviceLoginNoticeType | null>(() => readStoredDeviceNotice());

  const supabase = getSupabaseClient();
  const deviceIdRef = useRef<string>(getOrCreateDeviceId());
  const activeSessionNonceRef = useRef<string | null>(null);
  const verifyingSignInRef = useRef<boolean>(false);
  const isHandlingIntrusionRef = useRef<boolean>(false);
  const isAutoLockSignOutRef = useRef<boolean>(false);
  const isRecoveryModeRef = useRef<boolean>(false);
  const lastProfileRefreshAtRef = useRef<number>(0);

  const setRecoveryModeState = (next: boolean) => {
    isRecoveryModeRef.current = next;
    setIsRecoveryMode(next);
  };

  const setDeviceLoginNotice = (notice: DeviceLoginNoticeType | null) => {
    writeStoredDeviceNotice(notice);
    setDeviceNotice(notice);
  };

  const fetchProfile = async (userId: string, userEmail?: string, rawMetadata?: Record<string, unknown>) => {
    if (!supabase) return null;
    try {
      const { data, error: profileErr } = await supabase
        .from('profiles')
        .select(PROFILE_SELECT_COLUMNS)
        .eq('id', userId)
        .maybeSingle();

      if (profileErr) {
        console.warn('Catatan: profiles table query error:', profileErr.message);
      }

      if (data) {
        return data as Profile;
      }

      // Fallback profil sementara jika baris belum ada di tabel profiles
      const fallbackDisplayName = 
        (rawMetadata?.full_name as string) || 
        (rawMetadata?.display_name as string) || 
        (userEmail ? userEmail.split('@')[0] : 'Pemustaka');

      // KEAMANAN OTORITATIF: rawMetadata (user_metadata) adalah input yang dapat diubah klien
      // sehingga TIDAK BOLEH dipercaya sebagai penentu role.
      // Hanya akun terverifikasi pemilik proyek yang diakui sebagai pustakawan saat fallback awal.
      const isOwnerLibrarian = userEmail && userEmail.toLowerCase() === 'pustakawanganteng.workspace@gmail.com';

      const fallbackProfile: Profile = {
        id: userId,
        email: userEmail || null,
        display_name: fallbackDisplayName,
        avatar_path: null,
        role: isOwnerLibrarian ? 'librarian' : 'member',
        created_at: new Date().toISOString(),
        updated_at: new Date().toISOString()
      };

      // Inisialisasi baris di tabel profiles jika belum ada
      try {
        await supabase.from('profiles').insert(fallbackProfile);
      } catch {
        // Fallback gracefully jika RLS belum terpasang
      }

      return fallbackProfile;
    } catch (err) {
      console.error('Error fetching profile:', err);
      return null;
    }
  };

  const refreshProfile = async (force = true) => {
    if (!user) return;
    const now = Date.now();
    if (!force && now - lastProfileRefreshAtRef.current < PROFILE_FOCUS_REFRESH_COOLDOWN_MS) {
      return;
    }
    lastProfileRefreshAtRef.current = now;
    const p = await fetchProfile(user.id, user.email, user.user_metadata);
    if (p) {
      setProfile(p);
    }
  };

  // Referensi mutable user aktif & signOut terbaru agar event listener aman dari stale closure
  const activeUserRef = useRef(user);
  useEffect(() => {
    activeUserRef.current = user;
  }, [user]);

  const signOutRef = useRef<(options?: { isAutoLock?: boolean }) => Promise<void>>(async () => {});

  const handleBlockedDeviceAttempt = async (userId?: string | null) => {
    clearPrivateClientCaches(userId);
    activeSessionNonceRef.current = null;
    try {
      sessionStorage.removeItem('maktabah_login_transition');
      sessionStorage.removeItem('maktabah_active_tab_session');
      sessionStorage.removeItem('maktabah_session_locked');
      sessionStorage.removeItem('maktabah_lock_reason');
      localStorage.removeItem('maktabah_tab_hidden_at');
    } catch {}
    setDeviceLoginNotice('blocked_other_device');
    if (supabase) {
      try {
        await supabase.auth.signOut({ scope: 'local' });
      } catch {
        // Abaikan error saat membersihkan sesi lokal yang ditolak
      }
    }
    setUser(null);
    setSession(null);
    setProfile(null);
  };

  const handleSessionRevokedOnActiveDevice = async (kind: 'intrusion_kicked' | 'revoked') => {
    if (isHandlingIntrusionRef.current) return;
    isHandlingIntrusionRef.current = true;
    try {
      const prevUserId = activeUserRef.current?.id;
      clearPrivateClientCaches(prevUserId);
      activeSessionNonceRef.current = null;
      try {
        sessionStorage.removeItem('maktabah_active_tab_session');
        sessionStorage.removeItem('maktabah_login_transition');
        sessionStorage.removeItem('maktabah_session_locked');
        sessionStorage.removeItem('maktabah_lock_reason');
        localStorage.removeItem('maktabah_tab_hidden_at');
      } catch {}

      if (kind === 'intrusion_kicked') {
        setDeviceLoginNotice('intrusion_kicked');
      }

      if (supabase) {
        await stopDeviceSessionWatch(supabase);
        await stopUserPresenceSession(supabase, { touchServer: false });
        try {
          await supabase.auth.signOut({ scope: 'local' });
        } catch {
          // Abaikan error saat signOut lokal paksa
        }
      }
    } finally {
      setUser(null);
      setSession(null);
      setProfile(null);
      setRecoveryModeState(false);
      setIsLoading(false);
      isHandlingIntrusionRef.current = false;
    }
  };
  const handleSessionRevokedRef = useRef(handleSessionRevokedOnActiveDevice);
  handleSessionRevokedRef.current = handleSessionRevokedOnActiveDevice;

  // Handle focus window dengan cooldown 90 detik agar perpindahan tab tidak membanjiri query profiles
  useEffect(() => {
    const handleFocus = () => {
      void refreshProfile(false);
    };
    window.addEventListener('focus', handleFocus);
    return () => {
      window.removeEventListener('focus', handleFocus);
    };
  }, [user]);

  // 1. Sistem Keamanan Sesi:
  // - Pindah tab dan tidak kembali dalam waktu <= 2 menit (120.000 ms) -> Otomatis kunci sesi & kembali ke halaman Login.
  // - Keluar dari browser atau aplikasi -> Wajib mulai dari halaman Login tanpa terkecuali (walaupun kembali < 2 menit).
  // - Refresh halaman melalui logo Arab (مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ) -> Sesi tetap terjaga.
  useEffect(() => {
    let backgroundTimer: ReturnType<typeof setTimeout> | null = null;
    const TAB_INACTIVITY_LIMIT_MS = 2 * 60 * 1000; // 2 Menit (120.000 ms)

    const lockAndSignOut = (reason: 'tab_timeout_2m' | 'browser_closed') => {
      try {
        sessionStorage.setItem('maktabah_session_locked', 'true');
        sessionStorage.setItem('maktabah_lock_reason', reason);
        sessionStorage.removeItem('maktabah_active_tab_session');
        localStorage.removeItem('maktabah_tab_hidden_at');
      } catch {}
      signOutRef.current({ isAutoLock: true });
    };

    const handleVisibilityChange = () => {
      if (document.visibilityState === 'hidden') {
        if (activeUserRef.current) {
          const leaveTime = Date.now();
          try {
            localStorage.setItem('maktabah_tab_hidden_at', leaveTime.toString());
          } catch {}

          if (backgroundTimer) clearTimeout(backgroundTimer);
          backgroundTimer = setTimeout(() => {
            lockAndSignOut('tab_timeout_2m');
          }, TAB_INACTIVITY_LIMIT_MS);
        }
      } else if (document.visibilityState === 'visible') {
        if (backgroundTimer) {
          clearTimeout(backgroundTimer);
          backgroundTimer = null;
        }
        try {
          const hiddenAtStr = localStorage.getItem('maktabah_tab_hidden_at');
          if (hiddenAtStr && activeUserRef.current) {
            const elapsedMs = Date.now() - Number(hiddenAtStr);
            if (elapsedMs >= TAB_INACTIVITY_LIMIT_MS) {
              lockAndSignOut('tab_timeout_2m');
              return;
            }
          }
          localStorage.removeItem('maktabah_tab_hidden_at');
          if (activeUserRef.current) {
            void refreshPresenceTrack();
            void touchLastSeen(supabase);
          }
        } catch {}
      }
    };

    const handleBeforeUnloadOrPageHide = () => {
      try {
        // Jangan hapus maktabah_active_tab_session pada beforeunload/pagehide agar refresh (F5/pull-to-refresh)
        // tetap mempertahankan sesi di dashboard; sessionStorage otomatis terhapus saat tab/aplikasi benar-benar ditutup.
        if (activeUserRef.current) {
          localStorage.setItem('maktabah_had_prior_login', 'true');
          void untrackCurrentPresence();
          void touchLastSeen(supabase, { force: true });
        }
      } catch {}
    };

    const handlePageShow = () => {
      try {
        const hiddenAtStr = localStorage.getItem('maktabah_tab_hidden_at');
        if (hiddenAtStr && activeUserRef.current) {
          const elapsedMs = Date.now() - Number(hiddenAtStr);
          if (elapsedMs >= TAB_INACTIVITY_LIMIT_MS) {
            lockAndSignOut('tab_timeout_2m');
            return;
          }
        }
        localStorage.removeItem('maktabah_tab_hidden_at');
      } catch {}
    };

    document.addEventListener('visibilitychange', handleVisibilityChange);
    window.addEventListener('pagehide', handleBeforeUnloadOrPageHide);
    window.addEventListener('beforeunload', handleBeforeUnloadOrPageHide);
    window.addEventListener('pageshow', handlePageShow);

    return () => {
      if (backgroundTimer) clearTimeout(backgroundTimer);
      document.removeEventListener('visibilitychange', handleVisibilityChange);
      window.removeEventListener('pagehide', handleBeforeUnloadOrPageHide);
      window.removeEventListener('beforeunload', handleBeforeUnloadOrPageHide);
      window.removeEventListener('pageshow', handlePageShow);
    };
  }, []);

  useEffect(() => {
    if (!supabase) {
      setIsLoading(false);
      return;
    }

    // Periksa apakah URL memuat callback Supabase (implicit hash maupun PKCE ?code= / token_hash / OAuth / recovery)
    const searchParams = new URLSearchParams(window.location.search);
    const hashString = window.location.hash.replace(/^#/, '');
    const hashParams = new URLSearchParams(hashString);
    const urlErrorDesc = searchParams.get('error_description') || hashParams.get('error_description');
    const urlErrorCode = searchParams.get('error_code') || hashParams.get('error_code') || searchParams.get('error') || hashParams.get('error');

    const hasTokenOrCodeCallback =
      window.location.hash.includes('access_token=') ||
      searchParams.has('code') ||
      searchParams.has('token_hash');

    const isRecoveryCallback =
      hashParams.get('type') === 'recovery' ||
      searchParams.get('type') === 'recovery' ||
      (hasTokenOrCodeCallback && hasValidPasswordRecoveryPending());

    if (urlErrorDesc || urlErrorCode) {
      setError(
        urlErrorDesc
          ? decodeURIComponent(urlErrorDesc.replace(/\+/g, ' '))
          : 'Tautan autentikasi atau pemulihan kata sandi tidak valid atau telah kedaluwarsa.'
      );
      clearPasswordRecoveryPending();
      cleanRecoveryUrlParams();
    }

    let isOAuthPendingRecent = false;
    try {
      const oauthTs = Number(localStorage.getItem('maktabah_oauth_pending_ts') || '0');
      isOAuthPendingRecent =
        sessionStorage.getItem('maktabah_oauth_pending') === '1' ||
        (oauthTs > 0 && Date.now() - oauthTs < 5 * 60 * 1000);
      sessionStorage.removeItem('maktabah_oauth_pending');
      localStorage.removeItem('maktabah_oauth_pending_ts');
    } catch {}

    const isAuthHashCallback =
      isRecoveryCallback ||
      hasTokenOrCodeCallback ||
      isOAuthPendingRecent;

    if (isRecoveryCallback) {
      setRecoveryModeState(true);
    }

    // Cek flag refresh dan bersihkan sisa flag browser_closed lama agar refresh berjalan mulus
    let isWhitelistedRefresh = false;
    try {
      localStorage.removeItem('maktabah_browser_closed');
      if (sessionStorage.getItem('maktabah_manual_refresh') === '1') {
        isWhitelistedRefresh = true;
        sessionStorage.removeItem('maktabah_manual_refresh');
        sessionStorage.setItem('maktabah_active_tab_session', '1');
      } else if (isAuthHashCallback) {
        sessionStorage.setItem('maktabah_active_tab_session', '1');
      }
    } catch {}

    const bootstrapInitialSession = async () => {
      // Tangani alur link email recovery berbasis token_hash secara eksplisit bila tersedia
      const tokenHash = searchParams.get('token_hash');
      if (tokenHash && searchParams.get('type') === 'recovery') {
        setRecoveryModeState(true);
        const { error: otpErr } = await supabase.auth.verifyOtp({
          token_hash: tokenHash,
          type: 'recovery'
        });
        if (otpErr) {
          setError(otpErr.message);
          setRecoveryModeState(false);
          clearPasswordRecoveryPending();
        }
      }

      const { data: { session: initialSession }, error: sessionError } = await supabase.auth.getSession();
      if (sessionError) {
        setError(sessionError.message);
      }

      let hasActiveTabSession = false;
      let exceededTabTimeout = false;

      try {
        hasActiveTabSession = sessionStorage.getItem('maktabah_active_tab_session') === '1';
        const hiddenAtStr = localStorage.getItem('maktabah_tab_hidden_at');
        if (hiddenAtStr) {
          const elapsed = Date.now() - Number(hiddenAtStr);
          if (elapsed >= 2 * 60 * 1000) {
            exceededTabTimeout = true;
          }
          localStorage.removeItem('maktabah_tab_hidden_at');
        }
      } catch {}

      // Jika aplikasi/tab benar-benar ditutup (sessionStorage kosong) atau idle >= 2 menit:
      // wajib mulai kembali dari halaman publik awal. Refresh biasa mempertahankan sessionStorage sehingga tetap di dashboard.
      if (
        initialSession?.user &&
        !isWhitelistedRefresh &&
        !isAuthHashCallback &&
        !isRecoveryModeRef.current &&
        (!hasActiveTabSession || exceededTabTimeout)
      ) {
        try {
          if (exceededTabTimeout && hasActiveTabSession) {
            sessionStorage.setItem('maktabah_session_locked', 'true');
            sessionStorage.setItem('maktabah_lock_reason', 'tab_timeout_2m');
          } else {
            sessionStorage.removeItem('maktabah_session_locked');
            sessionStorage.removeItem('maktabah_lock_reason');
          }
          sessionStorage.removeItem('maktabah_active_tab_session');
          clearPrivateClientCaches(initialSession.user.id, { preservePersistentMedia: true });
          await releaseDeviceSession(supabase, deviceIdRef.current, 'manual_logout');
          activeSessionNonceRef.current = null;
          isAutoLockSignOutRef.current = true;
          await supabase.auth.signOut({ scope: 'local' });
          isAutoLockSignOutRef.current = false;
        } catch {
          isAutoLockSignOutRef.current = false;
        }
        setSession(null);
        setUser(null);
        setProfile(null);
        setIsLoading(false);
        return;
      }

      if (initialSession?.user && !isRecoveryCallback && !isRecoveryModeRef.current) {
        const claimRes = await claimDeviceSession(supabase, deviceIdRef.current);
        if (!claimRes.allowed && claimRes.reason === 'active_on_other_device') {
          await handleBlockedDeviceAttempt(initialSession.user.id);
          setIsLoading(false);
          return;
        }
        await reconcilePersistentCacheOwner(initialSession.user.id, PERSISTENT_CACHE_HOOKS);
        activeSessionNonceRef.current = claimRes.sessionNonce ?? null;
        setDeviceLoginNotice(null);
      }

      setSession(initialSession);
      setUser(initialSession?.user ?? null);
      if (initialSession?.user) {
        try {
          sessionStorage.setItem('maktabah_active_tab_session', '1');
          localStorage.setItem('maktabah_had_prior_login', 'true');
        } catch {}
        const p = await fetchProfile(
          initialSession.user.id,
          initialSession.user.email,
          initialSession.user.user_metadata
        );
        setProfile(p);
        if (hasBloatedAuthMetadata(initialSession.user, initialSession.access_token)) {
          void purgeLegacyBloatedAuthMetadata(supabase, initialSession.user, {
            onBeforeClearLegacySnapshot: (snap) => {
              try {
                localStorage.setItem(
                  `maktabah_streak_legacy_cloud_backup_${initialSession.user.id}`,
                  JSON.stringify(snap)
                );
              } catch {}
            }
          });
        }
        if (p && !isRecoveryCallback && !isRecoveryModeRef.current) {
          void startSessionMediaWarmup({
            userId: p.id,
            role: p.role,
            avatarPath: p.avatar_path
          });
        }
      }
      setIsLoading(false);
    };

    void bootstrapInitialSession();

    // Pasang listener perubahan status auth
    const { data: { subscription } } = supabase.auth.onAuthStateChange(
      (event, currentSession) => {
        // Biarkan bootstrapInitialSession memegang kendali penuh setIsLoading(false) awal
        // agar refresh halaman tidak sempat berkedip ke Login/Welcome.
        if (event === 'INITIAL_SESSION') {
          return;
        }

        if (event === 'PASSWORD_RECOVERY') {
          setRecoveryModeState(true);
          setSession(currentSession);
          setUser(currentSession?.user ?? null);
          setIsLoading(false);
          return;
        }

        if (event === 'SIGNED_OUT') {
          const preserveForAutoLock = isAutoLockSignOutRef.current;
          isAutoLockSignOutRef.current = false;
          activeSessionNonceRef.current = null;
          clearPrivateClientCaches(activeUserRef.current?.id, {
            preservePersistentMedia: preserveForAutoLock
          });
          setSession(null);
          setUser(null);
          setProfile(null);
          setRecoveryModeState(false);
          setIsLoading(false);
          return;
        }

        if (event === 'SIGNED_IN' || event === 'TOKEN_REFRESHED' || event === 'USER_UPDATED') {
          if (verifyingSignInRef.current) {
            return;
          }

          if (!currentSession?.user) {
            setSession(null);
            setUser(null);
            setIsLoading(false);
            return;
          }

          const sessionUser = currentSession.user;
          const isAlreadyVerifiedSameUser =
            activeUserRef.current?.id === sessionUser.id && Boolean(activeSessionNonceRef.current);
          const inRecoveryFlow = isRecoveryCallback || isRecoveryModeRef.current;

          if (isAlreadyVerifiedSameUser || inRecoveryFlow) {
            if (inRecoveryFlow) {
              setRecoveryModeState(true);
            }
            setSession(currentSession);
            setUser(sessionUser);
            try {
              sessionStorage.setItem('maktabah_active_tab_session', '1');
              localStorage.setItem('maktabah_had_prior_login', 'true');
            } catch {}

            window.setTimeout(async () => {
              if (hasBloatedAuthMetadata(sessionUser, currentSession.access_token)) {
                void purgeLegacyBloatedAuthMetadata(supabase, sessionUser, {
                  onBeforeClearLegacySnapshot: (snap) => {
                    try {
                      localStorage.setItem(
                        `maktabah_streak_legacy_cloud_backup_${sessionUser.id}`,
                        JSON.stringify(snap)
                      );
                    } catch {}
                  }
                });
              }
              const p = await fetchProfile(
                sessionUser.id,
                sessionUser.email,
                sessionUser.user_metadata
              );
              setProfile(p);
              if (p && !inRecoveryFlow) {
                void startSessionMediaWarmup({
                  userId: p.id,
                  role: p.role,
                  avatarPath: p.avatar_path
                });
              }
            }, 0);
            setIsLoading(false);
            return;
          }

          // Untuk SIGNED_IN eksternal (misal callback OAuth atau tab lain): tahan UI privat hingga klaim perangkat sah
          setIsLoading(true);
          window.setTimeout(async () => {
            if (verifyingSignInRef.current || isHandlingIntrusionRef.current) {
              setIsLoading(false);
              return;
            }
            const claimRes = await claimDeviceSession(supabase, deviceIdRef.current);
            if (!claimRes.allowed && claimRes.reason === 'active_on_other_device') {
              await handleBlockedDeviceAttempt(sessionUser.id);
              setIsLoading(false);
              return;
            }
            await reconcilePersistentCacheOwner(sessionUser.id, PERSISTENT_CACHE_HOOKS);
            activeSessionNonceRef.current = claimRes.sessionNonce ?? null;
            setDeviceLoginNotice(null);

            try {
              sessionStorage.setItem('maktabah_active_tab_session', '1');
              localStorage.setItem('maktabah_had_prior_login', 'true');
            } catch {}

            setSession(currentSession);
            setUser(sessionUser);

            if (hasBloatedAuthMetadata(sessionUser, currentSession.access_token)) {
              void purgeLegacyBloatedAuthMetadata(supabase, sessionUser, {
                onBeforeClearLegacySnapshot: (snap) => {
                  try {
                    localStorage.setItem(
                      `maktabah_streak_legacy_cloud_backup_${sessionUser.id}`,
                      JSON.stringify(snap)
                    );
                  } catch {}
                }
              });
            }
            const p = await fetchProfile(
              sessionUser.id,
              sessionUser.email,
              sessionUser.user_metadata
            );
            setProfile(p);
            if (p) {
              void startSessionMediaWarmup({
                userId: p.id,
                role: p.role,
                avatarPath: p.avatar_path
              });
            }
            setIsLoading(false);
          }, 0);
          return;
        }
      }
    );

    return () => {
      subscription.unsubscribe();
    };
  }, [supabase]);

  const signIn = async (email: string, password: string) => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    setDeviceLoginNotice(null);
    verifyingSignInRef.current = true;
    try {
      const { data, error: signInErr } = await supabase.auth.signInWithPassword({
        email: email.trim(),
        password
      });

      if (signInErr) {
        return { success: false, error: signInErr.message };
      }

      if (data.user) {
        // Verifikasi kunci sesi satu perangkat sebelum membuka UI privat atau animasi transisi
        const claimRes = await claimDeviceSession(supabase, deviceIdRef.current);
        if (!claimRes.allowed && claimRes.reason === 'active_on_other_device') {
          await handleBlockedDeviceAttempt(data.user.id);
          return {
            success: false,
            blockedByOtherDevice: true,
            error: 'Akun ini sudah login di device lain.'
          };
        }

        await reconcilePersistentCacheOwner(data.user.id, PERSISTENT_CACHE_HOOKS);
        activeSessionNonceRef.current = claimRes.sessionNonce ?? null;
        setDeviceLoginNotice(null);

        try {
          sessionStorage.setItem('maktabah_active_tab_session', '1');
          sessionStorage.removeItem('maktabah_session_locked');
          sessionStorage.removeItem('maktabah_lock_reason');
          localStorage.setItem('maktabah_had_prior_login', 'true');
          localStorage.removeItem('maktabah_browser_closed');
          localStorage.removeItem('maktabah_tab_hidden_at');
        } catch {}
        setUser(data.user);
        setSession(data.session);
        const p = await fetchProfile(data.user.id, data.user.email, data.user.user_metadata);
        setProfile(p);
        if (p) {
          void startSessionMediaWarmup({
            userId: p.id,
            role: p.role,
            avatarPath: p.avatar_path
          });
        }
      }

      return { success: true };
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Terjadi kesalahan saat masuk.';
      setError(msg);
      return { success: false, error: msg };
    } finally {
      verifyingSignInRef.current = false;
    }
  };

  const signUp = async (fullName: string, email: string, password: string) => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    verifyingSignInRef.current = true;
    try {
      // Role publik dipaksa ke 'member' secara mutlak
      const safeRole = sanitizePublicRole();

      const { data, error: signUpErr } = await supabase.auth.signUp({
        email: email.trim(),
        password,
        options: {
          data: {
            full_name: fullName.trim(),
            display_name: fullName.trim(),
            role: safeRole
          }
        }
      });

      if (signUpErr) {
        return { success: false, error: signUpErr.message };
      }

      // Jika auto-confirm aktif dan session langsung tersedia, klaim sesi perangkat & aktifkan sesi privat
      if (data.user && data.session) {
        const claimRes = await claimDeviceSession(supabase, deviceIdRef.current);
        if (!claimRes.allowed && claimRes.reason === 'active_on_other_device') {
          await handleBlockedDeviceAttempt(data.user.id);
          return {
            success: false,
            error: 'Akun ini sudah login di device lain.'
          };
        }
        await reconcilePersistentCacheOwner(data.user.id, PERSISTENT_CACHE_HOOKS);
        activeSessionNonceRef.current = claimRes.sessionNonce ?? null;
        setDeviceLoginNotice(null);

        try {
          sessionStorage.setItem('maktabah_active_tab_session', '1');
          localStorage.setItem('maktabah_had_prior_login', 'true');
          localStorage.removeItem('maktabah_browser_closed');
        } catch {}
        setUser(data.user);
        setSession(data.session);
        const p = await fetchProfile(data.user.id, data.user.email, data.user.user_metadata);
        setProfile(p);
      }

      const isEmailConfirmRequired = Boolean(data.user && !data.session);
      return { 
        success: true, 
        message: isEmailConfirmRequired 
          ? 'Pendaftaran berhasil. Silakan periksa inbox email Anda untuk verifikasi akun.'
          : 'Pendaftaran berhasil. Selamat datang di Maktabah Elektronik.'
      };
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Terjadi kesalahan saat mendaftar.';
      setError(msg);
      return { success: false, error: msg };
    } finally {
      verifyingSignInRef.current = false;
    }
  };

  const signInWithGoogle = async () => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    setDeviceLoginNotice(null);
    try {
      try {
        sessionStorage.setItem('maktabah_oauth_pending', '1');
        localStorage.setItem('maktabah_oauth_pending_ts', Date.now().toString());
        localStorage.removeItem('maktabah_browser_closed');
      } catch {}
      const { error: oauthErr } = await supabase.auth.signInWithOAuth({
        provider: 'google',
        options: {
          redirectTo: getOAuthRedirectUrl() || window.location.origin
        }
      });
      if (oauthErr) {
        try {
          sessionStorage.removeItem('maktabah_oauth_pending');
          localStorage.removeItem('maktabah_oauth_pending_ts');
        } catch {}
        return { success: false, error: oauthErr.message };
      }
      return { success: true };
    } catch (err) {
      try {
        sessionStorage.removeItem('maktabah_oauth_pending');
        localStorage.removeItem('maktabah_oauth_pending_ts');
      } catch {}
      const msg = err instanceof Error ? err.message : 'Gagal memulai masuk dengan Google.';
      setError(msg);
      return { success: false, error: msg };
    }
  };

  const signOut = async (options?: { isAutoLock?: boolean }) => {
    const prevUserId = activeUserRef.current?.id;
    const isAutoLock = Boolean(options?.isAutoLock);
    isAutoLockSignOutRef.current = isAutoLock;
    clearPrivateClientCaches(prevUserId, { preservePersistentMedia: isAutoLock });
    try {
      sessionStorage.removeItem('maktabah_active_tab_session');
      if (!isAutoLock) {
        sessionStorage.removeItem('maktabah_session_locked');
        sessionStorage.removeItem('maktabah_lock_reason');
        localStorage.removeItem('maktabah_browser_closed');
        localStorage.removeItem('maktabah_tab_hidden_at');
        setDeviceLoginNotice(null);
      }
    } catch {}
    if (!supabase) return;
    try {
      await stopDeviceSessionWatch(supabase);
      await releaseDeviceSession(supabase, deviceIdRef.current, 'manual_logout');
      activeSessionNonceRef.current = null;
      await stopUserPresenceSession(supabase, { touchServer: true });
      await supabase.auth.signOut();
    } catch (err) {
      console.warn('Sign out warning:', err);
    } finally {
      isAutoLockSignOutRef.current = false;
      setUser(null);
      setSession(null);
      setProfile(null);
      setRecoveryModeState(false);
    }
  };
  signOutRef.current = signOut;

  const resetPassword = async (email: string) => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    try {
      markPasswordRecoveryPending();
      const { error: resetErr } = await supabase.auth.resetPasswordForEmail(email.trim(), {
        redirectTo: getPasswordResetRedirectUrl() || `${window.location.origin}/?type=recovery`
      });
      if (resetErr) {
        clearPasswordRecoveryPending();
        return { success: false, error: resetErr.message };
      }
      return { success: true };
    } catch (err) {
      clearPasswordRecoveryPending();
      const msg = err instanceof Error ? err.message : 'Gagal mengirim email reset password.';
      return { success: false, error: msg };
    }
  };

  const updatePassword = async (newPassword: string) => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    try {
      const { data: updateData, error: updateErr } = await supabase.auth.updateUser({
        password: newPassword
      });
      if (updateErr) {
        return { success: false, error: updateErr.message };
      }

      clearPasswordRecoveryPending();
      cleanRecoveryUrlParams();

      const updatedUser = updateData?.user || activeUserRef.current;
      if (isRecoveryModeRef.current && updatedUser?.id) {
        const claimRes = await claimDeviceSession(supabase, deviceIdRef.current);
        if (!claimRes.allowed && claimRes.reason === 'active_on_other_device') {
          await handleBlockedDeviceAttempt(updatedUser.id);
          setRecoveryModeState(false);
          return { success: true };
        }
        await reconcilePersistentCacheOwner(updatedUser.id, PERSISTENT_CACHE_HOOKS);
        activeSessionNonceRef.current = claimRes.sessionNonce ?? null;
        setDeviceLoginNotice(null);
        try {
          sessionStorage.setItem('maktabah_active_tab_session', '1');
          localStorage.setItem('maktabah_had_prior_login', 'true');
        } catch {}
        const p = await fetchProfile(updatedUser.id, updatedUser.email, updatedUser.user_metadata);
        setProfile(p);
      }

      setRecoveryModeState(false);
      return { success: true };
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Gagal memperbarui password.';
      return { success: false, error: msg };
    }
  };

  const cancelRecoveryMode = async () => {
    clearPasswordRecoveryPending();
    cleanRecoveryUrlParams();
    setRecoveryModeState(false);
    await signOut();
  };

  const updateProfile = async (displayName: string, avatarPath?: string | null) => {
    if (!supabase || !user) {
      return { success: false, error: 'Pengguna belum terautentikasi.' };
    }
    try {
      const trimmedName = displayName.trim();
      const now = new Date().toISOString();

      // Update optimistik state profil lokal agar UI langsung berubah tanpa menunggu
      setProfile((prev) => {
        if (!prev) {
          return {
            id: user.id,
            email: user.email || null,
            display_name: trimmedName,
            avatar_path: avatarPath !== undefined ? avatarPath : null,
            role: (user.app_metadata?.role as UserRole) || (user.email?.toLowerCase() === 'pustakawanganteng.workspace@gmail.com' ? 'librarian' : 'member'),
            created_at: now,
            updated_at: now
          };
        }
        return {
          ...prev,
          display_name: trimmedName,
          avatar_path: avatarPath !== undefined ? avatarPath : prev.avatar_path,
          updated_at: now
        };
      });

      // Cek apakah baris profil sudah ada di tabel public.profiles
      const { data: existingProfile } = await supabase
        .from('profiles')
        .select('id, role')
        .eq('id', user.id)
        .maybeSingle();

      if (existingProfile) {
        const updates: { display_name: string; avatar_path?: string | null; updated_at: string } = {
          display_name: trimmedName,
          updated_at: now
        };
        if (avatarPath !== undefined) {
          updates.avatar_path = avatarPath;
        }

        const { error: updateErr } = await supabase
          .from('profiles')
          .update(updates)
          .eq('id', user.id);

        if (updateErr) {
          await refreshProfile(); // Kembalikan ke state DB jika gagal
          return { success: false, error: updateErr.message };
        }
      } else {
        // Jika baris belum ada di profiles, lakukan insert
        const isLibrarian =
          (user.email && user.email.toLowerCase() === 'pustakawanganteng.workspace@gmail.com') ||
          (user.app_metadata?.role === 'librarian') ||
          (profile?.role === 'librarian');

        const newRow: Profile = {
          id: user.id,
          email: user.email || null,
          display_name: trimmedName,
          avatar_path: avatarPath !== undefined ? avatarPath : null,
          role: isLibrarian ? 'librarian' : 'member',
          created_at: now,
          updated_at: now
        };

        const { error: insertErr } = await supabase
          .from('profiles')
          .insert(newRow);

        if (insertErr) {
          await refreshProfile();
          return { success: false, error: insertErr.message };
        }
      }

      // Sinkronisasikan juga metadata auth agar data user_metadata di Supabase Auth tetap seirama
      try {
        await supabase.auth.updateUser({
          data: {
            full_name: trimmedName,
            display_name: trimmedName
          }
        });
      } catch (authMetaErr) {
        console.warn('Catatan: Gagal memperbarui user_metadata di Auth:', authMetaErr);
      }

      await refreshProfile();
      return { success: true };
    } catch (err) {
      await refreshProfile();
      const msg = err instanceof Error ? err.message : 'Gagal memperbarui profil.';
      return { success: false, error: msg };
    }
  };

  const role = useMemo<UserRole | null>(() => {
    if (!user) return null;
    if (profile?.role) return profile.role;
    if (user.email?.toLowerCase() === 'pustakawanganteng.workspace@gmail.com') return 'librarian';
    const metaRole = user.app_metadata?.role as UserRole | undefined;
    if (metaRole === 'librarian') return 'librarian';
    return 'member';
  }, [user, profile]);

  // Kelola saluran tunggal Supabase Realtime Presence + heartbeat last_seen_at untuk sesi aktif
  useEffect(() => {
    if (!supabase || isLoading) return;

    if (!user?.id) {
      void stopUserPresenceSession(supabase, { touchServer: false });
      return;
    }

    startUserPresenceSession(supabase, {
      userId: user.id,
      role
    });

    const heartbeatTimer = setInterval(() => {
      if (document.visibilityState === 'visible') {
        void touchLastSeen(supabase);
        void refreshPresenceTrack();
      }
    }, PRESENCE_HEARTBEAT_INTERVAL_MS);

    return () => {
      clearInterval(heartbeatTimer);
    };
  }, [supabase, user?.id, role, isLoading]);

  // Pengawal sesi satu perangkat aktif: Realtime pencabutan + heartbeat 45 detik (TTL server 5 menit)
  useEffect(() => {
    if (!supabase || isLoading || isRecoveryMode || !user?.id) {
      void stopDeviceSessionWatch(supabase);
      return;
    }

    let cancelled = false;
    const currentDeviceId = deviceIdRef.current;

    const verifyHeartbeat = async () => {
      if (cancelled) return;
      const hb = await heartbeatDeviceSession(
        supabase,
        currentDeviceId,
        activeSessionNonceRef.current
      );
      if (cancelled || hb.unavailable || hb.valid) return;

      if (hb.reason === 'intrusion_attempt' || hb.reason === 'device_mismatch') {
        void handleSessionRevokedRef.current('intrusion_kicked');
      } else if (
        hb.reason === 'session_replaced' ||
        hb.reason === 'manual_logout' ||
        hb.reason === 'password_changed' ||
        hb.reason === 'revoked' ||
        (hb.reason === 'no_session' && Boolean(activeSessionNonceRef.current))
      ) {
        void handleSessionRevokedRef.current('revoked');
      }
    };

    const stopWatch = startDeviceSessionWatch(supabase, {
      userId: user.id,
      deviceId: currentDeviceId,
      sessionNonce: activeSessionNonceRef.current,
      onSessionRevoked: (kind) => {
        void handleSessionRevokedRef.current(kind);
      }
    });

    const deviceHeartbeatTimer = setInterval(() => {
      void verifyHeartbeat();
    }, DEVICE_SESSION_HEARTBEAT_INTERVAL_MS);

    const handleVisibilityOrFocus = () => {
      if (document.visibilityState === 'visible') {
        void verifyHeartbeat();
      }
    };

    document.addEventListener('visibilitychange', handleVisibilityOrFocus);
    window.addEventListener('focus', handleVisibilityOrFocus);

    return () => {
      cancelled = true;
      clearInterval(deviceHeartbeatTimer);
      document.removeEventListener('visibilitychange', handleVisibilityOrFocus);
      window.removeEventListener('focus', handleVisibilityOrFocus);
      stopWatch();
    };
  }, [supabase, user?.id, isLoading, isRecoveryMode]);

  // Perpanjang masa tenggang Brankas Offline 7 hari & jalankan auto-flush Offline Sync Queue saat online
  useEffect(() => {
    if (!user?.id || isLoading || isRecoveryMode) return;

    const handleOnlineSync = () => {
      if (!isNetworkOnline()) return;
      localFileVault.recordOnlineVerification(user.id);
      void offlineSyncService.flushOfflineSyncQueue(user.id);
    };

    handleOnlineSync();
    window.addEventListener('online', handleOnlineSync);
    return () => {
      window.removeEventListener('online', handleOnlineSync);
    };
  }, [user?.id, isLoading, isRecoveryMode]);

  // Tangani deep-link OAuth & Recovery callback pada aplikasi Native Tauri Desktop & Android (`maktabah://auth-callback`)
  useEffect(() => {
    if (!supabase || !isTauriRuntime()) return;
    let unlisten: (() => void) | null = null;

    void listenTauriEvent<string>('deep-link-oauth', async (callbackUrl) => {
      if (!callbackUrl || typeof callbackUrl !== 'string') return;
      try {
        const parsed = new URL(callbackUrl);
        const hashParams = new URLSearchParams(parsed.hash.replace(/^#/, ''));
        const cbError = parsed.searchParams.get('error_description') || hashParams.get('error_description');
        if (cbError) {
          setError(decodeURIComponent(cbError.replace(/\+/g, ' ')));
          clearPasswordRecoveryPending();
          setRecoveryModeState(false);
          return;
        }

        const isRecoveryDeepLink =
          parsed.searchParams.get('type') === 'recovery' ||
          hashParams.get('type') === 'recovery' ||
          hasValidPasswordRecoveryPending();

        if (isRecoveryDeepLink) {
          setRecoveryModeState(true);
        }

        const tokenHash = parsed.searchParams.get('token_hash');
        if (tokenHash && parsed.searchParams.get('type') === 'recovery') {
          await supabase.auth.verifyOtp({ token_hash: tokenHash, type: 'recovery' });
          return;
        }

        const code = parsed.searchParams.get('code');
        if (code) {
          await supabase.auth.exchangeCodeForSession(code);
          return;
        }
        const accessToken = hashParams.get('access_token');
        const refreshToken = hashParams.get('refresh_token');
        if (accessToken && refreshToken) {
          await supabase.auth.setSession({
            access_token: accessToken,
            refresh_token: refreshToken
          });
        }
      } catch (err) {
        console.warn('Gagal memproses callback OAuth/Recovery Tauri:', err);
      }
    }).then((fn) => {
      unlisten = fn;
    });

    return () => {
      unlisten?.();
    };
  }, [supabase]);

  // Pastikan saluran Presence & Device Guard dibersihkan saat AuthProvider di-unmount
  useEffect(() => {
    return () => {
      void stopDeviceSessionWatch(supabase);
      void stopUserPresenceSession(supabase, { touchServer: false });
    };
  }, [supabase]);

  const value = {
    user,
    session,
    profile,
    role,
    isLoading,
    error,
    isRecoveryMode,
    deviceNotice,
    clearDeviceNotice: () => setDeviceLoginNotice(null),
    signIn,
    signUp,
    signInWithGoogle,
    signOut,
    resetPassword,
    updatePassword,
    cancelRecoveryMode,
    updateProfile,
    refreshProfile,
    clearError: () => setError(null)
  };

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth() {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
}
