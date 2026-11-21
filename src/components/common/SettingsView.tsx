import React, { useState, useEffect, useRef } from 'react';
import { 
  User, 
  KeyRound, 
  ShieldCheck, 
  CheckCircle2, 
  AlertCircle, 
  Loader2, 
  Camera,
  Sun,
  Moon,
  Palette,
  Check,
  CreditCard,
  Languages,
  Globe2,
  LogOut
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LANGUAGE_OPTIONS } from '../../lib/translations';
import { validatePassword } from '../../lib/auth-validation';
import { getSupabaseClient } from '../../lib/supabase';
import { UserAvatar } from './UserAvatar';
import { MemberCardModal } from './MemberCardModal';
import { LocalVaultSettingsCard } from './LocalVaultSettingsCard';
import { formatMemberNumber } from '../../services/memberCardService';
import { extractSafeImageExtension } from '../../lib/catalog-helpers';
import { batchResolveAvatarUrls, invalidateAvatarUrl } from '../../lib/mediaPreloadCache';
import { compressImageForUpload } from '../../lib/imageCompression';
import { invalidateMembersPrefetchCache } from '../../services/sessionWarmupService';
import {
  formatHeaderSizeErrorMessage,
  hasBloatedAuthMetadata,
  isJwtOrHeaderSizeError,
  purgeLegacyBloatedAuthMetadata
} from '../../lib/authHeaderGuard';

export function SettingsView() {
  const { user, profile, role, updateProfile, updatePassword, signOut } = useAuth();
  const { theme, setTheme } = useTheme();
  const { language, setLanguage, t, isIndonesian, currentOption } = useLanguage();
  const supabase = getSupabaseClient();

  const [displayName, setDisplayName] = useState(profile?.display_name || '');
  const lastSyncedNameRef = useRef<string>(profile?.display_name || '');
  const [isUpdatingProfile, setIsUpdatingProfile] = useState(false);
  const [profileMsg, setProfileMsg] = useState<{ text: string; error?: boolean } | null>(null);

  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [isUpdatingPassword, setIsUpdatingPassword] = useState(false);
  const [passwordMsg, setPasswordMsg] = useState<{ text: string; error?: boolean } | null>(null);

  const [isUploadingAvatar, setIsUploadingAvatar] = useState(false);
  const [localPreviewUrl, setLocalPreviewUrl] = useState<string | null>(null);
  const [avatarMsg, setAvatarMsg] = useState<{ text: string; error?: boolean } | null>(null);
  const [showCardModal, setShowCardModal] = useState(false);
  const [langToast, setLangToast] = useState<string | null>(null);
  const langToastTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);

  useEffect(() => {
    const incomingName = profile?.display_name || '';
    if (incomingName && (displayName === '' || displayName === lastSyncedNameRef.current)) {
      setDisplayName(incomingName);
      lastSyncedNameRef.current = incomingName;
    }
  }, [profile?.display_name]);

  useEffect(() => {
    return () => {
      if (localPreviewUrl && localPreviewUrl.startsWith('blob:')) {
        URL.revokeObjectURL(localPreviewUrl);
      }
    };
  }, [localPreviewUrl]);

  useEffect(() => {
    return () => {
      if (langToastTimerRef.current) {
        clearTimeout(langToastTimerRef.current);
      }
    };
  }, []);

  const handleProfileSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setProfileMsg(null);
    if (!displayName.trim()) {
      setProfileMsg({ text: t('profileNameEmpty'), error: true });
      return;
    }

    setIsUpdatingProfile(true);
    try {
      const res = await updateProfile(displayName);
      if (res.success) {
        setProfileMsg({ text: t('profileUpdatedSuccess'), error: false });
      } else {
        setProfileMsg({ text: res.error || t('profileUpdateFailed'), error: true });
      }
    } finally {
      setIsUpdatingProfile(false);
    }
  };

  const handlePasswordSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setPasswordMsg(null);

    const passCheck = validatePassword(newPassword);
    if (!passCheck.isValid) {
      setPasswordMsg({ text: passCheck.error || t('passwordTooShort'), error: true });
      return;
    }

    if (newPassword !== confirmPassword) {
      setPasswordMsg({ text: t('passwordMismatch'), error: true });
      return;
    }

    setIsUpdatingPassword(true);
    try {
      const res = await updatePassword(newPassword);
      if (res.success) {
        setPasswordMsg({ text: t('passwordUpdatedSuccess'), error: false });
        setNewPassword('');
        setConfirmPassword('');
      } else {
        setPasswordMsg({ text: res.error || t('error'), error: true });
      }
    } finally {
      setIsUpdatingPassword(false);
    }
  };

  const handleAvatarUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = '';
    if (!file || !user || !supabase) return;

    setAvatarMsg(null);

    // Validasi ukuran & tipe file (maksimal 2MB, gambar)
    if (!file.type.startsWith('image/')) {
      setAvatarMsg({ text: t('avatarUploadInvalidType'), error: true });
      return;
    }
    if (file.size > 2 * 1024 * 1024) {
      setAvatarMsg({ text: t('avatarUploadMaxLimit'), error: true });
      return;
    }

    // Preview lokal instan saat file dipilih (URL lama otomatis direvoke oleh useEffect cleanup)
    const objectUrl = URL.createObjectURL(file);
    setLocalPreviewUrl(objectUrl);

    const prevAvatarPath = profile?.avatar_path;
    const safeDisplayName =
      displayName.trim() ||
      profile?.display_name?.trim() ||
      user.email?.split('@')[0] ||
      'Pengguna';

    setIsUploadingAvatar(true);
    try {
      // Pastikan JWT header ramping sebelum mengunggah ke Supabase Storage
      const { data: sessionSnapshot } = await supabase.auth.getSession();
      const activeUserForPurge = sessionSnapshot?.session?.user || user;
      const activeAccessToken = sessionSnapshot?.session?.access_token;
      if (hasBloatedAuthMetadata(activeUserForPurge, activeAccessToken)) {
        await purgeLegacyBloatedAuthMetadata(supabase, activeUserForPurge, {
          force: true,
          onBeforeClearLegacySnapshot: (snap) => {
            try {
              localStorage.setItem(
                `maktabah_streak_legacy_cloud_backup_${activeUserForPurge.id}`,
                JSON.stringify(snap)
              );
            } catch {}
          }
        });
      }

      const compressedResult = await compressImageForUpload(file, 'avatar');
      const uploadFile = compressedResult.file;
      const fileExt = extractSafeImageExtension(uploadFile);
      const fileName = `${Date.now()}.${fileExt}`;
      const filePath = `${user.id}/${fileName}`;

      let { error: uploadErr } = await supabase.storage
        .from('avatars')
        .upload(filePath, uploadFile, {
          cacheControl: '31536000',
          upsert: true
        });

      // Jika masih terkena batas HTTP header, coba bersihkan metadata + refresh sesi sekali lalu ulangi
      if (uploadErr && isJwtOrHeaderSizeError(uploadErr.message)) {
        const { data: latestUserRes } = await supabase.auth.getUser().catch(() => ({ data: { user: null } }));
        const candidateUser = latestUserRes?.user || user;
        const purgeRes = await purgeLegacyBloatedAuthMetadata(supabase, candidateUser, { force: true });
        if (!purgeRes.cleaned || !purgeRes.refreshed) {
          await supabase.auth.refreshSession().catch(() => {});
        }
        const retryRes = await supabase.storage
          .from('avatars')
          .upload(filePath, uploadFile, {
            cacheControl: '31536000',
            upsert: true
          });
        uploadErr = retryRes.error;
      }

      if (uploadErr) {
        setLocalPreviewUrl(null);
        const message = isJwtOrHeaderSizeError(uploadErr.message)
          ? formatHeaderSizeErrorMessage(isIndonesian)
          : `Gagal: ${uploadErr.message}`;
        setAvatarMsg({ text: message, error: true });
        return;
      }

      const updateRes = await updateProfile(safeDisplayName, filePath);
      if (updateRes.success) {
        if (prevAvatarPath && prevAvatarPath !== filePath) {
          invalidateAvatarUrl(prevAvatarPath);
        }
        invalidateMembersPrefetchCache();
        void batchResolveAvatarUrls([filePath], { waitForPixels: true });
        setAvatarMsg({ text: t('avatarUploadSuccess'), error: false });
        if (prevAvatarPath && prevAvatarPath !== filePath && prevAvatarPath.startsWith(`${user.id}/`)) {
          supabase.storage.from('avatars').remove([prevAvatarPath]).catch(() => {});
        }
      } else {
        // Kompensasi hapus berkas orphan jika pembaruan profil gagal
        await supabase.storage.from('avatars').remove([filePath]).catch(() => {});
        setLocalPreviewUrl(null);
        setAvatarMsg({ text: updateRes.error || t('error'), error: true });
      }
    } catch (err) {
      setLocalPreviewUrl(null);
      setAvatarMsg({ text: err instanceof Error ? err.message : t('error'), error: true });
    } finally {
      setIsUploadingAvatar(false);
    }
  };

  const handleSelectLanguage = (code: 'id' | 'en') => {
    setLanguage(code);
    const selected = LANGUAGE_OPTIONS.find(o => o.code === code);
    if (selected) {
      setLangToast(`${t('languageChangedToast')} ${selected.flag} ${selected.label}`);
      if (langToastTimerRef.current) {
        clearTimeout(langToastTimerRef.current);
      }
      langToastTimerRef.current = setTimeout(() => setLangToast(null), 3000);
    }
  };

  const [mobileSettingsTab, setMobileSettingsTab] = useState<'profile' | 'appearance' | 'security'>('profile');

  return (
    <div className="max-w-4xl w-full mx-auto space-y-5 lg:space-y-6">
      {/* Toast Notifikasi Pergantian Bahasa */}
      {langToast && (
        <div className="fixed top-6 right-6 z-50 py-2.5 px-4 rounded-xl bg-[#0D3222] text-[#FAF7F0] border border-[#2EAF90]/40 shadow-md text-xs font-semibold flex items-center space-x-2">
          <Check className="w-4 h-4 text-[#2EAF90] shrink-0" />
          <span>{langToast}</span>
        </div>
      )}

      {/* Header Ringkas */}
      <div className="flex items-center justify-between gap-3 pb-3 border-b border-[#2EAF90]/20 shrink-0">
        <div>
          <h2 className="text-lg sm:text-xl lg:text-2xl font-bold text-[#0D3222] tracking-tight">{t('settingsTitle')}</h2>
          <p className="text-xs text-[#2E5244] mt-0.5 line-clamp-1">
            {t('settingsSubtitle')}
          </p>
        </div>
      </div>

      {/* Segmented Tab Switcher khusus Mobile & Tablet (< 1024px) */}
      <div className="lg:hidden grid grid-cols-3 gap-1 p-1 rounded-xl bg-white border border-[#2EAF90]/20 shrink-0">
        <button
          type="button"
          onClick={() => setMobileSettingsTab('profile')}
          className={`py-2 px-2 rounded-lg text-[11px] sm:text-xs font-semibold flex items-center justify-center space-x-1.5 transition-colors duration-150 cursor-pointer ${
            mobileSettingsTab === 'profile'
              ? 'bg-[#166554] text-white'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <User className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Profil & Kartu' : 'Profile & Card'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileSettingsTab('appearance')}
          className={`py-2 px-2 rounded-lg text-[11px] sm:text-xs font-semibold flex items-center justify-center space-x-1.5 transition-colors duration-150 cursor-pointer ${
            mobileSettingsTab === 'appearance'
              ? 'bg-[#166554] text-white'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <Palette className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Tema & Bahasa' : 'Theme & Language'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileSettingsTab('security')}
          className={`py-2 px-2 rounded-lg text-[11px] sm:text-xs font-semibold flex items-center justify-center space-x-1.5 transition-colors duration-150 cursor-pointer ${
            mobileSettingsTab === 'security'
              ? 'bg-[#166554] text-white'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <KeyRound className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Keamanan & Lokal' : 'Security & Local'}</span>
        </button>
      </div>

      <div className="flex-1 min-h-0 grid grid-cols-1 lg:grid-cols-3 gap-4 lg:gap-6 items-start">
        {/* Kolom Kiri (Tab Profil & Kartu): Kartu Identitas Profil, Kartu Anggota, dan Tombol Logout Eksklusif */}
        <div className={`${mobileSettingsTab === 'profile' ? 'flex' : 'hidden lg:flex'} flex-col gap-4`}>
          <div className="p-4 sm:p-5 lg:p-6 rounded-2xl bg-white border border-[#2EAF90]/20 flex flex-col sm:flex-row lg:flex-col items-center justify-between lg:justify-start text-center sm:text-left lg:text-center gap-4 lg:space-y-4">
          <div className="flex flex-col sm:flex-row lg:flex-col items-center gap-3.5">
            <div className="relative group shrink-0">
              <div className="relative">
                <UserAvatar
                  avatarPath={profile?.avatar_path}
                  previewUrl={localPreviewUrl}
                  name={profile?.display_name || user?.email}
                  size="xl"
                  showBorder={true}
                  borderClassName="border-[#2EAF90]/60"
                />
                {isUploadingAvatar && (
                  <div className="absolute inset-0 rounded-full bg-black/40 flex items-center justify-center">
                    <Loader2 className="w-6 h-6 text-[#2EAF90] animate-spin" />
                  </div>
                )}
              </div>

              <label
                htmlFor="avatar-input"
                className="absolute bottom-0 right-0 p-1.5 sm:p-2 rounded-full bg-[#166554] text-white hover:bg-[#0D3222] cursor-pointer transition-colors duration-150 border-2 border-white"
                title={t('changeAvatarTitle')}
              >
                <Camera className="w-3.5 h-3.5" />
              </label>
              <input
                id="avatar-input"
                type="file"
                accept="image/png, image/jpeg, image/webp"
                onChange={handleAvatarUpload}
                disabled={isUploadingAvatar}
                className="hidden"
              />
            </div>

            <div className="space-y-1">
              <h3 className="font-bold text-sm sm:text-base text-[#0D3222]">
                {profile?.display_name || user?.email?.split('@')[0] || 'User'}
              </h3>
              <p className="text-xs text-[#2E5244] font-mono break-all">{user?.email}</p>
              <div className="inline-flex items-center space-x-1.5 text-[11px] font-semibold text-[#166554] pt-0.5">
                <ShieldCheck className="w-3.5 h-3.5 text-[#2EAF90]" />
                <span>
                  {role === 'librarian' ? t('librarianRoleFull') : t('memberRoleFull')}
                </span>
              </div>
            </div>
          </div>

          {/* Nomor Anggota Resmi & Tombol Cetak Kartu Digital */}
          <div className="w-full sm:w-auto lg:w-full pt-3 sm:pt-0 lg:pt-4 border-t sm:border-t-0 lg:border-t border-[#2EAF90]/15 flex flex-col items-center sm:items-end lg:items-center space-y-2.5">
            <div className="text-center sm:text-right lg:text-center">
              <span className="text-[10px] uppercase font-semibold text-[#2E5244] tracking-wider block mb-1">
                {t('officialMemberNumber')}
              </span>
              <span className="font-mono tabular-nums font-bold text-xs text-[#0D3222] bg-[#FAF7F0] py-1 px-3 rounded-lg border border-[#2EAF90]/25 inline-block">
                {formatMemberNumber({
                  role: profile?.role,
                  createdAt: profile?.created_at,
                  id: profile?.id
                })}
              </span>
            </div>

            <button
              type="button"
              onClick={() => setShowCardModal(true)}
              className="w-full sm:w-auto lg:w-full py-2.5 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-colors duration-150 cursor-pointer"
            >
              <CreditCard className="w-3.5 h-3.5 text-[#2EAF90]" />
              <span>{t('printMemberCardBtn')}</span>
            </button>
          </div>

          {avatarMsg && (
            <div className={`w-full p-2.5 rounded-xl text-xs flex items-center space-x-2 ${
              avatarMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
            }`}>
              {avatarMsg.error ? <AlertCircle className="w-3.5 h-3.5 shrink-0" /> : <CheckCircle2 className="w-3.5 h-3.5 shrink-0" />}
              <span>{avatarMsg.text}</span>
            </div>
          )}

          {isUploadingAvatar && (
            <div className="flex items-center space-x-1.5 text-xs text-[#166554]">
              <Loader2 className="w-3.5 h-3.5 animate-spin" />
              <span>{t('avatarUploading')}</span>
            </div>
          )}
          </div>

          {/* Card Keluar dari Akun (Logout) — Eksklusif hanya di menu Setting > Profil & Kartu */}
          <div
            data-testid="settings-logout-card"
            className="p-4 sm:p-5 rounded-2xl bg-white border border-rose-200/80 flex flex-col justify-between gap-3"
          >
            <div className="space-y-1 min-w-0">
              <div className="flex items-center space-x-2">
                <LogOut className="w-4 h-4 text-rose-600 shrink-0" />
                <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">
                  {isIndonesian ? 'Keluar dari Akun' : 'Sign Out of Account'}
                </h3>
              </div>
              <p className="text-[11px] text-[#2E5244] leading-relaxed">
                {isIndonesian
                  ? 'Akhiri sesi aktif pada perangkat ini secara manual dan kunci kembali katalog privat.'
                  : 'Manually end your active session on this device and lock the private catalog.'}
              </p>
            </div>
            <button
              type="button"
              onClick={() => void signOut()}
              className="w-full min-h-[44px] py-2.5 px-4 rounded-xl bg-rose-600 hover:bg-rose-700 text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-colors duration-150 cursor-pointer"
            >
              <LogOut className="w-4 h-4" />
              <span>{t('navLogout')}</span>
            </button>
          </div>
        </div>

        {/* Modal Cetak Kartu Anggota Digital */}
        <MemberCardModal
          isOpen={showCardModal}
          onClose={() => setShowCardModal(false)}
          profile={profile}
        />

        {/* Kolom Kanan: Pengaturan Bahasa, Mode Tampilan, Form Profil & Kata Sandi */}
        <div className="lg:col-span-2 space-y-4 lg:space-y-5">
          {/* Card Pengaturan Bahasa */}
          <div className={`${mobileSettingsTab === 'appearance' ? 'block' : 'hidden lg:block'} p-4 sm:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 space-y-3`}>
            <div className="flex items-center justify-between pb-2.5 border-b border-[#2EAF90]/15">
              <div className="flex items-center space-x-2">
                <Languages className="w-4 h-4 text-[#166554]" />
                <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('languageTitle')}</h3>
              </div>
              <div className="flex items-center space-x-1.5 text-[11px] text-[#2E5244]">
                <span className="hidden sm:inline">{t('languageActive')}:</span>
                <span className="font-semibold text-[#166554]">
                  {currentOption.flag} {currentOption.label}
                </span>
              </div>
            </div>

            <div className="grid grid-cols-2 gap-2.5">
              {LANGUAGE_OPTIONS.map((opt) => {
                const isSelected = language === opt.code;
                return (
                  <button
                    key={opt.code}
                    type="button"
                    onClick={() => handleSelectLanguage(opt.code)}
                    className={`p-2.5 sm:p-3 rounded-xl border text-left transition-colors duration-150 flex items-center justify-between cursor-pointer ${
                      isSelected
                        ? 'bg-[#FAF7F0] border-[#166554]'
                        : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                    }`}
                  >
                    <div className="flex items-center space-x-2.5 min-w-0">
                      <div className="w-6 h-4 sm:w-7 sm:h-5 rounded overflow-hidden shrink-0 border border-black/10 flex items-center justify-center bg-gray-100">
                        {opt.code === 'id' ? (
                          <svg className="w-full h-full" viewBox="0 0 3 2">
                            <rect width="3" height="1" fill="#E70011" />
                            <rect y="1" width="3" height="1" fill="#FFFFFF" />
                          </svg>
                        ) : (
                          <svg className="w-full h-full" viewBox="0 0 19 10">
                            <rect width="19" height="10" fill="#B22234" />
                            <rect y="0.77" width="19" height="0.77" fill="#FFFFFF" />
                            <rect y="2.31" width="19" height="0.77" fill="#FFFFFF" />
                            <rect y="3.85" width="19" height="0.77" fill="#FFFFFF" />
                            <rect y="5.38" width="19" height="0.77" fill="#FFFFFF" />
                            <rect y="6.92" width="19" height="0.77" fill="#FFFFFF" />
                            <rect y="8.46" width="19" height="0.77" fill="#FFFFFF" />
                            <rect width="7.6" height="5.38" fill="#3C3B6E" />
                            <circle cx="1.9" cy="1.3" r="0.45" fill="#FFFFFF" />
                            <circle cx="3.8" cy="1.3" r="0.45" fill="#FFFFFF" />
                            <circle cx="5.7" cy="1.3" r="0.45" fill="#FFFFFF" />
                            <circle cx="2.8" cy="2.7" r="0.45" fill="#FFFFFF" />
                            <circle cx="4.7" cy="2.7" r="0.45" fill="#FFFFFF" />
                            <circle cx="1.9" cy="4.0" r="0.45" fill="#FFFFFF" />
                            <circle cx="3.8" cy="4.0" r="0.45" fill="#FFFFFF" />
                            <circle cx="5.7" cy="4.0" r="0.45" fill="#FFFFFF" />
                          </svg>
                        )}
                      </div>

                      <div className="min-w-0">
                        <span className="text-xs font-bold text-[#0D3222] truncate block">{opt.label}</span>
                        <p className="text-[10px] text-[#2E5244] truncate">{opt.sublabel}</p>
                      </div>
                    </div>

                    <div className="ml-2 shrink-0">
                      {isSelected ? (
                        <span className="w-5 h-5 rounded-full bg-[#166554] text-white flex items-center justify-center">
                          <Check className="w-3 h-3" />
                        </span>
                      ) : (
                        <span className="text-[10px] text-[#2E5244] font-semibold uppercase">
                          {opt.code}
                        </span>
                      )}
                    </div>
                  </button>
                );
              })}
            </div>
          </div>

          {/* Card Mode Tampilan / Theme Selector */}
          <div className={`${mobileSettingsTab === 'appearance' ? 'block' : 'hidden lg:block'} p-4 sm:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 space-y-3`}>
            <div className="flex items-center justify-between pb-2.5 border-b border-[#2EAF90]/15">
              <div className="flex items-center space-x-2">
                <Palette className="w-4 h-4 text-[#166554]" />
                <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('themeTitle')}</h3>
              </div>
              <span className="text-[11px] font-medium text-[#2E5244]">
                {t('themeActive')}: <strong className="capitalize font-semibold text-[#166554]">{theme === 'light' ? t('themeLight') : theme === 'brown' ? t('themeBrown') : t('themeDark')}</strong>
              </span>
            </div>

            <div className="grid grid-cols-3 gap-2.5 pt-0.5">
              {/* Option 1: Terang */}
              <button
                type="button"
                onClick={() => setTheme('light')}
                className={`p-3 sm:p-3.5 rounded-xl border text-left transition-colors duration-150 flex flex-col justify-between cursor-pointer ${
                  theme === 'light'
                    ? 'bg-[#FAF7F0] border-[#166554]'
                    : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                }`}
              >
                <div className="flex items-center justify-between mb-2">
                  <div className="w-7 h-7 rounded-lg bg-[#166554] text-[#2EAF90] flex items-center justify-center">
                    <Sun className="w-3.5 h-3.5" />
                  </div>
                  {theme === 'light' && (
                    <span className="p-0.5 rounded-full bg-[#166554] text-white">
                      <Check className="w-3 h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className="text-xs font-bold text-[#0D3222] truncate">{t('themeLight')}</h4>
                  <p className="text-[10px] text-[#2E5244] mt-0.5 line-clamp-1">{t('themeLightDesc')}</p>
                </div>
              </button>

              {/* Option 2: Coklat (Warm Sepia) */}
              <button
                type="button"
                onClick={() => setTheme('brown')}
                className={`p-3 sm:p-3.5 rounded-xl border text-left transition-colors duration-150 flex flex-col justify-between cursor-pointer ${
                  theme === 'brown'
                    ? 'bg-[#EFE6D5] border-[#2E5244]'
                    : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                }`}
              >
                <div className="flex items-center justify-between mb-2">
                  <div className="w-7 h-7 rounded-lg bg-[#2E5244] text-[#2EAF90] flex items-center justify-center">
                    <Palette className="w-3.5 h-3.5" />
                  </div>
                  {theme === 'brown' && (
                    <span className="p-0.5 rounded-full bg-[#2E5244] text-white">
                      <Check className="w-3 h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className="text-xs font-bold text-[#3D2E1E] truncate">{t('themeBrown')}</h4>
                  <p className="text-[10px] text-[#6B5644] mt-0.5 line-clamp-1">{t('themeBrownDesc')}</p>
                </div>
              </button>

              {/* Option 3: Gelap (Dark Mode) */}
              <button
                type="button"
                onClick={() => setTheme('dark')}
                className={`p-3 sm:p-3.5 rounded-xl border text-left transition-colors duration-150 flex flex-col justify-between cursor-pointer ${
                  theme === 'dark'
                    ? 'bg-[#071B12] border-[#2EAF90] text-white'
                    : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                }`}
              >
                <div className="flex items-center justify-between mb-2">
                  <div className="w-7 h-7 rounded-lg bg-[#0D3222] text-[#2EAF90] flex items-center justify-center border border-[#2EAF90]/30">
                    <Moon className="w-3.5 h-3.5" />
                  </div>
                  {theme === 'dark' && (
                    <span className="p-0.5 rounded-full bg-[#2EAF90] text-[#0D3222] font-bold">
                      <Check className="w-3 h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className={`text-xs font-bold truncate ${theme === 'dark' ? 'text-white' : 'text-[#0D3222]'}`}>{t('themeDark')}</h4>
                  <p className={`text-[10px] mt-0.5 line-clamp-1 ${theme === 'dark' ? 'text-[#9CD5C4]' : 'text-[#2E5244]'}`}>{t('themeDarkDesc')}</p>
                </div>
              </button>
            </div>
          </div>

          {/* Card Form Profil */}
          <div className={`${mobileSettingsTab === 'profile' ? 'block' : 'hidden lg:block'} p-4 sm:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 space-y-3.5`}>
            <div className="flex items-center space-x-2 pb-2.5 border-b border-[#2EAF90]/15">
              <User className="w-4 h-4 text-[#166554]" />
              <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('profileInfo')}</h3>
            </div>

            {profileMsg && (
              <div className={`p-3 rounded-xl text-xs flex items-center space-x-2 ${
                profileMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
              }`}>
                {profileMsg.error ? <AlertCircle className="w-4 h-4 shrink-0" /> : <CheckCircle2 className="w-4 h-4 shrink-0" />}
                <span>{profileMsg.text}</span>
              </div>
            )}

            <form onSubmit={handleProfileSubmit} className="space-y-3.5">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1.5" htmlFor="settings-name">
                    {t('displayNameLabel')}
                  </label>
                  <input
                    id="settings-name"
                    name="display-name"
                    type="text"
                    required
                    autoComplete="name"
                    value={displayName}
                    onChange={(e) => setDisplayName(e.target.value)}
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/40 transition-colors duration-150"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1.5">
                    {t('emailLockedLabel')}
                  </label>
                  <input
                    type="email"
                    disabled
                    value={user?.email || ''}
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-gray-500 bg-gray-50 font-mono cursor-not-allowed"
                  />
                </div>
              </div>

              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={isUpdatingProfile}
                  className="py-2.5 px-5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-2 transition-colors duration-150 disabled:opacity-50 cursor-pointer"
                >
                  {isUpdatingProfile ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                  <span>{t('saveProfileBtn')}</span>
                </button>
              </div>
            </form>
          </div>

          {/* Card Form Ganti Password */}
          <div className={`${mobileSettingsTab === 'security' ? 'block' : 'hidden lg:block'} p-4 sm:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 space-y-3.5`}>
            <div className="flex items-center space-x-2 pb-2.5 border-b border-[#2EAF90]/15">
              <KeyRound className="w-4 h-4 text-[#166554]" />
              <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('changePasswordTitle')}</h3>
            </div>

            {passwordMsg && (
              <div className={`p-3 rounded-xl text-xs flex items-center space-x-2 ${
                passwordMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
              }`}>
                {passwordMsg.error ? <AlertCircle className="w-4 h-4 shrink-0" /> : <CheckCircle2 className="w-4 h-4 shrink-0" />}
                <span>{passwordMsg.text}</span>
              </div>
            )}

            <form onSubmit={handlePasswordSubmit} className="space-y-3.5">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3.5">
                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1.5" htmlFor="settings-password">
                    {t('newPasswordLabel')}
                  </label>
                  <input
                    id="settings-password"
                    name="new-password"
                    type="password"
                    required
                    minLength={8}
                    autoComplete="new-password"
                    enterKeyHint="next"
                    value={newPassword}
                    onChange={(e) => setNewPassword(e.target.value)}
                    placeholder={t('newPasswordPlaceholder')}
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/40 transition-colors duration-150"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1.5" htmlFor="settings-confirm-password">
                    {t('confirmPasswordLabel')}
                  </label>
                  <input
                    id="settings-confirm-password"
                    name="confirm-password"
                    type="password"
                    required
                    minLength={8}
                    autoComplete="new-password"
                    enterKeyHint="done"
                    value={confirmPassword}
                    onChange={(e) => setConfirmPassword(e.target.value)}
                    placeholder={t('confirmPasswordPlaceholder')}
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/40 transition-colors duration-150"
                  />
                </div>
              </div>

              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={isUpdatingPassword}
                  className="py-2.5 px-5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-2 transition-colors duration-150 disabled:opacity-50 cursor-pointer"
                >
                  {isUpdatingPassword ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                  <span>{t('savePasswordBtn')}</span>
                </button>
              </div>
            </form>
          </div>

          {/* Card Penyimpanan Lokal: Brankas PDF Terenkripsi & Antrean Sinkronisasi Offline */}
          <LocalVaultSettingsCard
            className={mobileSettingsTab === 'security' ? 'block' : 'hidden lg:block'}
          />
        </div>
      </div>
    </div>
  );
}
