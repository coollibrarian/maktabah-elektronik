import React, { createContext, useContext, useEffect, useState, useMemo, useRef } from 'react';
import { User, Session } from '@supabase/supabase-js';
import { getSupabaseClient } from '../lib/supabase';
import { Profile, UserRole } from '../types/database';
import { sanitizePublicRole } from '../lib/auth-validation';
import { hasBloatedAuthMetadata, purgeLegacyBloatedAuthMetadata } from '../lib/authHeaderGuard';
import { clearAllFlipbookCache } from '../lib/flipbookPageCache';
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

function clearPrivateClientCaches(userId?: string | null): void {
  clearSessionWarmup(userId);
  clearLocalBookExtendedMetadataCache();
  bookmarkService.clearLocalBookmarkCache(userId);
  clearAllFlipbookCache().catch(() => {});
}

interface AuthContextType {
  user: User | null;
  session: Session | null;
  profile: Profile | null;
  role: UserRole | null;
  isLoading: boolean;
  error: string | null;
  isRecoveryMode: boolean;
  signIn: (email: string, password: string) => Promise<{ success: boolean; error?: string }>;
  signUp: (fullName: string, email: string, password: string) => Promise<{ success: boolean; error?: string; message?: string }>;
  signInWithGoogle: () => Promise<{ success: boolean; error?: string }>;
  signOut: (options?: { isAutoLock?: boolean }) => Promise<void>;
  resetPassword: (email: string) => Promise<{ success: boolean; error?: string }>;
  updatePassword: (newPassword: string) => Promise<{ success: boolean; error?: string }>;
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

  const supabase = getSupabaseClient();

  const fetchProfile = async (userId: string, userEmail?: string, rawMetadata?: Record<string, unknown>) => {
    if (!supabase) return null;
    try {
      const { data, error: profileErr } = await supabase
        .from('profiles')
        .select('*')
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

  const refreshProfile = async () => {
    if (user) {
      const p = await fetchProfile(user.id, user.email, user.user_metadata);
      if (p) {
        setProfile(p);
      }
    }
  };

  // Referensi mutable user aktif & signOut terbaru agar event listener aman dari stale closure
  const activeUserRef = useRef(user);
  useEffect(() => {
    activeUserRef.current = user;
  }, [user]);

  const signOutRef = useRef<(options?: { isAutoLock?: boolean }) => Promise<void>>(async () => {});

  // Handle focus window
  useEffect(() => {
    const handleFocus = () => {
      refreshProfile();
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
        const isManualRefresh = sessionStorage.getItem('maktabah_manual_refresh') === '1';
        const isOAuthRedirect = sessionStorage.getItem('maktabah_oauth_pending') === '1';
        if (!isManualRefresh && !isOAuthRedirect) {
          // Tandai bahwa tab/browser/aplikasi ditutup agar saat dibuka kembali wajib mulai dari Login
          sessionStorage.removeItem('maktabah_active_tab_session');
          if (activeUserRef.current) {
            localStorage.setItem('maktabah_browser_closed', 'true');
            localStorage.setItem('maktabah_had_prior_login', 'true');
            void untrackCurrentPresence();
            void touchLastSeen(supabase, { force: true });
          }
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

    // Periksa apakah URL memuat callback Supabase (implicit hash maupun PKCE ?code= / token_hash / OAuth redirect)
    const searchParams = new URLSearchParams(window.location.search);
    const isRecoveryCallback =
      window.location.hash.includes('type=recovery') ||
      searchParams.get('type') === 'recovery';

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
      window.location.hash.includes('access_token=') ||
      searchParams.has('code') ||
      searchParams.has('token_hash') ||
      isOAuthPendingRecent;

    if (isRecoveryCallback) {
      setIsRecoveryMode(true);
    }

    // Cek apakah ini hasil refresh resmi dari logo Arab (مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ)
    let isWhitelistedRefresh = false;
    try {
      if (sessionStorage.getItem('maktabah_manual_refresh') === '1') {
        isWhitelistedRefresh = true;
        sessionStorage.removeItem('maktabah_manual_refresh');
        sessionStorage.setItem('maktabah_active_tab_session', '1');
        localStorage.removeItem('maktabah_browser_closed');
      } else if (isAuthHashCallback) {
        sessionStorage.setItem('maktabah_active_tab_session', '1');
        localStorage.removeItem('maktabah_browser_closed');
      }
    } catch {}

    // Ambil sesi awal dan periksa gerbang penutupan browser/aplikasi
    supabase.auth.getSession().then(async ({ data: { session: initialSession }, error: sessionError }) => {
      if (sessionError) {
        setError(sessionError.message);
      }

      let hasActiveTabSession = false;
      let wasBrowserClosed = false;
      let exceededTabTimeout = false;

      try {
        hasActiveTabSession = sessionStorage.getItem('maktabah_active_tab_session') === '1';
        wasBrowserClosed = localStorage.getItem('maktabah_browser_closed') === 'true';
        const hiddenAtStr = localStorage.getItem('maktabah_tab_hidden_at');
        if (hiddenAtStr) {
          const elapsed = Date.now() - Number(hiddenAtStr);
          if (elapsed >= 2 * 60 * 1000) {
            exceededTabTimeout = true;
          }
          localStorage.removeItem('maktabah_tab_hidden_at');
        }
      } catch {}

      // Jika pengguna keluar dari browser/app (walaupun < 2 menit) atau melewati batas 2 menit pindah tab:
      // wajib mulai kembali dari halaman publik awal (Selamat Datang / Login jika timeout tab aktif)
      if (
        initialSession?.user &&
        !isWhitelistedRefresh &&
        !isAuthHashCallback &&
        (!hasActiveTabSession || wasBrowserClosed || exceededTabTimeout)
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
          localStorage.removeItem('maktabah_browser_closed');
          clearPrivateClientCaches(initialSession.user.id);
          await supabase.auth.signOut();
        } catch {}
        setSession(null);
        setUser(null);
        setProfile(null);
        setIsLoading(false);
        return;
      }

      setSession(initialSession);
      setUser(initialSession?.user ?? null);
      if (initialSession?.user) {
        try {
          sessionStorage.setItem('maktabah_active_tab_session', '1');
          localStorage.setItem('maktabah_had_prior_login', 'true');
          localStorage.removeItem('maktabah_browser_closed');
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
        if (p && !isRecoveryCallback) {
          void startSessionMediaWarmup({
            userId: p.id,
            role: p.role,
            avatarPath: p.avatar_path
          });
        }
      }
      setIsLoading(false);
    });

    // Pasang listener perubahan status auth
    const { data: { subscription } } = supabase.auth.onAuthStateChange(
      (event, currentSession) => {
        setSession(currentSession);
        setUser(currentSession?.user ?? null);

        if (event === 'PASSWORD_RECOVERY') {
          setIsRecoveryMode(true);
        }

        if (event === 'SIGNED_IN' || event === 'TOKEN_REFRESHED' || event === 'USER_UPDATED') {
          if (currentSession?.user) {
            try {
              sessionStorage.setItem('maktabah_active_tab_session', '1');
              localStorage.setItem('maktabah_had_prior_login', 'true');
              localStorage.removeItem('maktabah_browser_closed');
            } catch {}
            const sessionUser = currentSession.user;
            // Jalankan di macrotask terpisah di luar callback onAuthStateChange agar tidak bentrok dengan auth lock internal Supabase v2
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
              if (p) {
                void startSessionMediaWarmup({
                  userId: p.id,
                  role: p.role,
                  avatarPath: p.avatar_path
                });
              }
            }, 0);
          }
        } else if (event === 'SIGNED_OUT') {
          clearPrivateClientCaches(activeUserRef.current?.id);
          setProfile(null);
          setIsRecoveryMode(false);
        }

        setIsLoading(false);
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
    try {
      const { data, error: signInErr } = await supabase.auth.signInWithPassword({
        email: email.trim(),
        password
      });

      if (signInErr) {
        return { success: false, error: signInErr.message };
      }

      if (data.user) {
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
    }
  };

  const signUp = async (fullName: string, email: string, password: string) => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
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

      // Jika auto-confirm aktif dan session langsung tersedia, baru aktifkan sesi privat
      if (data.user && data.session) {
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
    }
  };

  const signInWithGoogle = async () => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    try {
      try {
        sessionStorage.setItem('maktabah_oauth_pending', '1');
        localStorage.setItem('maktabah_oauth_pending_ts', Date.now().toString());
        localStorage.removeItem('maktabah_browser_closed');
      } catch {}
      const { error: oauthErr } = await supabase.auth.signInWithOAuth({
        provider: 'google',
        options: {
          redirectTo: window.location.origin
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
    clearPrivateClientCaches(prevUserId);
    try {
      sessionStorage.removeItem('maktabah_active_tab_session');
      if (!options?.isAutoLock) {
        sessionStorage.removeItem('maktabah_session_locked');
        sessionStorage.removeItem('maktabah_lock_reason');
        localStorage.removeItem('maktabah_browser_closed');
        localStorage.removeItem('maktabah_tab_hidden_at');
      }
    } catch {}
    if (!supabase) return;
    try {
      await stopUserPresenceSession(supabase, { touchServer: true });
      await supabase.auth.signOut();
    } catch (err) {
      console.warn('Sign out warning:', err);
    } finally {
      setUser(null);
      setSession(null);
      setProfile(null);
      setIsRecoveryMode(false);
    }
  };
  signOutRef.current = signOut;

  const resetPassword = async (email: string) => {
    if (!supabase) {
      return { success: false, error: 'Klien Supabase belum terhubung.' };
    }
    setError(null);
    try {
      const { error: resetErr } = await supabase.auth.resetPasswordForEmail(email.trim(), {
        redirectTo: `${window.location.origin}/?type=recovery`
      });
      if (resetErr) {
        return { success: false, error: resetErr.message };
      }
      return { success: true };
    } catch (err) {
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
      const { error: updateErr } = await supabase.auth.updateUser({
        password: newPassword
      });
      if (updateErr) {
        return { success: false, error: updateErr.message };
      }
      setIsRecoveryMode(false);
      return { success: true };
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Gagal memperbarui password.';
      return { success: false, error: msg };
    }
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

  // Pastikan saluran Presence dibersihkan saat AuthProvider di-unmount
  useEffect(() => {
    return () => {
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
    signIn,
    signUp,
    signInWithGoogle,
    signOut,
    resetPassword,
    updatePassword,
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
