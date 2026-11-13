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
  Globe2
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LANGUAGE_OPTIONS } from '../../lib/translations';
import { validatePassword } from '../../lib/auth-validation';
import { getSupabaseClient } from '../../lib/supabase';
import { UserAvatar } from './UserAvatar';
import { MemberCardModal } from './MemberCardModal';
import { formatMemberNumber } from '../../services/memberCardService';
import { extractSafeImageExtension } from '../../lib/catalog-helpers';

export function SettingsView() {
  const { user, profile, role, updateProfile, updatePassword } = useAuth();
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
      const fileExt = extractSafeImageExtension(file);
      const fileName = `${Date.now()}.${fileExt}`;
      const filePath = `${user.id}/${fileName}`;

      const { error: uploadErr } = await supabase.storage
        .from('avatars')
        .upload(filePath, file, {
          cacheControl: '3600',
          upsert: true
        });

      if (uploadErr) {
        setLocalPreviewUrl(null);
        setAvatarMsg({ text: `Gagal: ${uploadErr.message}`, error: true });
        return;
      }

      const updateRes = await updateProfile(safeDisplayName, filePath);
      if (updateRes.success) {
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
    <div className="max-w-4xl w-full mx-auto space-y-4 lg:space-y-6">
      {/* Toast Notifikasi Pergantian Bahasa */}
      {langToast && (
        <div className="fixed top-6 right-6 z-50 p-3.5 px-4 rounded-2xl bg-[#166554] text-[#2EAF90] border border-[#2EAF90]/40 shadow-xl text-xs font-bold flex items-center space-x-2 animate-bounce">
          <Check className="w-4 h-4 text-[#2EAF90]" />
          <span>{langToast}</span>
        </div>
      )}

      {/* Header Ringkas */}
      <div className="flex items-center justify-between gap-2 bg-white lg:bg-transparent p-2.5 sm:p-3 lg:p-0 rounded-2xl border border-[#2EAF90]/20 lg:border-0 shadow-2xs lg:shadow-none shrink-0">
        <div>
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight">{t('settingsTitle')}</h2>
          <p className="text-[10px] sm:text-xs text-[#2E5244] mt-0.5 line-clamp-1">
            {t('settingsSubtitle')}
          </p>
        </div>
      </div>

      {/* Segmented Tab Switcher khusus Mobile & Tablet (< 1024px) */}
      <div className="lg:hidden grid grid-cols-3 gap-1.5 p-1 rounded-2xl bg-white border border-[#2EAF90]/30 shadow-2xs shrink-0">
        <button
          type="button"
          onClick={() => setMobileSettingsTab('profile')}
          className={`py-1.5 px-2 rounded-xl text-[11px] sm:text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobileSettingsTab === 'profile'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <User className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Profil & Kartu' : 'Profile & Card'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileSettingsTab('appearance')}
          className={`py-1.5 px-2 rounded-xl text-[11px] sm:text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobileSettingsTab === 'appearance'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <Palette className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Tema & Bahasa' : 'Theme & Language'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileSettingsTab('security')}
          className={`py-1.5 px-2 rounded-xl text-[11px] sm:text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobileSettingsTab === 'security'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <KeyRound className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Kata Sandi' : 'Password'}</span>
        </button>
      </div>

      <div className="flex-1 min-h-0 grid grid-cols-1 lg:grid-cols-3 gap-3 lg:gap-6 items-start">
        {/* Kolom Kiri: Kartu Identitas Profil & Avatar */}
        <div className={`${mobileSettingsTab === 'profile' ? 'flex' : 'hidden lg:flex'} p-3.5 sm:p-4 lg:p-6 rounded-2xl sm:rounded-3xl bg-white border border-[#2EAF90]/20 shadow-sm flex-col sm:flex-row lg:flex-col items-center justify-between lg:justify-start text-center sm:text-left lg:text-center gap-3 lg:space-y-4`}>
          <div className="flex flex-col sm:flex-row lg:flex-col items-center gap-3">
            <div className="relative group shrink-0">
              <div className="relative">
                <UserAvatar
                  avatarPath={profile?.avatar_path}
                  previewUrl={localPreviewUrl}
                  name={profile?.display_name || user?.email}
                  size="xl"
                  showBorder={true}
                  borderClassName="border-[#2EAF90] shadow-inner"
                />
                {isUploadingAvatar && (
                  <div className="absolute inset-0 rounded-full bg-black/40 flex items-center justify-center">
                    <Loader2 className="w-6 h-6 text-[#2EAF90] animate-spin" />
                  </div>
                )}
              </div>

              <label
                htmlFor="avatar-input"
                className="absolute bottom-0 right-0 p-1.5 sm:p-2 rounded-full bg-[#166554] text-[#2EAF90] shadow-md hover:bg-[#0D3222] cursor-pointer transition-all border border-white"
                title={t('changeAvatarTitle')}
              >
                <Camera className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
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
              <p className="text-[11px] sm:text-xs text-[#2E5244] font-mono">{user?.email}</p>
              <div className="inline-flex items-center space-x-1.5 px-2.5 py-0.5 rounded-full text-[10px] sm:text-xs font-semibold bg-[#166554]/10 text-[#166554] border border-[#166554]/20">
                <ShieldCheck className="w-3 h-3 text-[#2EAF90]" />
                <span>
                  {role === 'librarian' ? t('librarianRoleFull') : t('memberRoleFull')}
                </span>
              </div>
            </div>
          </div>

          {/* Nomor Anggota Resmi & Tombol Cetak Kartu Digital */}
          <div className="w-full sm:w-auto lg:w-full pt-2 sm:pt-0 lg:pt-2 border-t sm:border-t-0 lg:border-t border-gray-100 flex flex-col items-center sm:items-end lg:items-center space-y-2">
            <div className="text-center sm:text-right lg:text-center">
              <span className="text-[9px] sm:text-[10px] uppercase font-bold text-[#2E5244] tracking-wider block mb-0.5">
                {t('officialMemberNumber')}
              </span>
              <span className="font-mono font-bold text-[11px] sm:text-xs text-[#166554] bg-[#166554]/10 py-0.5 px-2.5 rounded-xl border border-[#166554]/20 inline-block">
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
              className="w-full sm:w-auto lg:w-full py-2 px-3.5 rounded-xl bg-gradient-to-r from-[#166554] to-[#0D3222] hover:from-[#0D3222] hover:to-[#0a271a] text-white text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-md border border-[#2EAF90]/40 group cursor-pointer"
            >
              <CreditCard className="w-3.5 h-3.5 text-[#2EAF90] group-hover:scale-110 transition-transform" />
              <span>{t('printMemberCardBtn')}</span>
            </button>
          </div>

          {avatarMsg && (
            <div className={`p-2 rounded-xl text-[11px] flex items-center space-x-1.5 ${
              avatarMsg.error ? 'bg-red-50 text-red-700' : 'bg-emerald-50 text-emerald-800'
            }`}>
              {avatarMsg.error ? <AlertCircle className="w-3.5 h-3.5 shrink-0" /> : <CheckCircle2 className="w-3.5 h-3.5 shrink-0" />}
              <span>{avatarMsg.text}</span>
            </div>
          )}

          {isUploadingAvatar && (
            <div className="flex items-center space-x-1 text-xs text-[#166554]">
              <Loader2 className="w-3.5 h-3.5 animate-spin" />
              <span>{t('avatarUploading')}</span>
            </div>
          )}
        </div>

        {/* Modal Cetak Kartu Anggota Digital */}
        <MemberCardModal
          isOpen={showCardModal}
          onClose={() => setShowCardModal(false)}
          profile={profile}
        />

        {/* Kolom Kanan: Pengaturan Bahasa, Mode Tampilan, Form Profil & Kata Sandi */}
        <div className="lg:col-span-2 space-y-3 lg:space-y-6">
          {/* Card Pengaturan Bahasa */}
          <div className={`${mobileSettingsTab === 'appearance' ? 'block' : 'hidden lg:block'} p-3.5 sm:p-4 lg:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-xs space-y-2.5`}>
            <div className="flex items-center justify-between pb-1.5 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Languages className="w-4 h-4 text-[#166554]" />
                <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('languageTitle')}</h3>
              </div>
              <div className="flex items-center space-x-1.5 text-[10px] text-[#2E5244]">
                <span className="hidden sm:inline">{t('languageActive')}:</span>
                <span className="font-semibold text-[#166554] bg-[#166554]/10 px-2 py-0.5 rounded-md border border-[#166554]/20 flex items-center space-x-1">
                  <span>{currentOption.flag}</span>
                  <span>{currentOption.label}</span>
                </span>
              </div>
            </div>

            <div className="grid grid-cols-2 gap-2">
              {LANGUAGE_OPTIONS.map((opt) => {
                const isSelected = language === opt.code;
                return (
                  <button
                    key={opt.code}
                    type="button"
                    onClick={() => handleSelectLanguage(opt.code)}
                    className={`p-2 sm:p-2.5 rounded-xl border text-left transition-all flex items-center justify-between cursor-pointer ${
                      isSelected
                        ? 'bg-[#FAF7F0] border-[#166554] ring-1.5 ring-[#166554]/25 shadow-xs'
                        : 'bg-white border-gray-200 hover:border-[#2EAF90] hover:bg-gray-50/60'
                    }`}
                  >
                    <div className="flex items-center space-x-2 min-w-0">
                      <div className="w-6 h-4 sm:w-7 sm:h-5 rounded shadow-xs overflow-hidden shrink-0 border border-black/10 flex items-center justify-center bg-gray-100">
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
                        <span className="text-[11px] sm:text-xs font-bold text-[#0D3222] truncate block">{opt.label}</span>
                        <p className="text-[9px] sm:text-[10px] text-[#2E5244] truncate">{opt.sublabel}</p>
                      </div>
                    </div>

                    <div className="ml-1.5 shrink-0">
                      {isSelected ? (
                        <span className="w-4 h-4 sm:w-5 sm:h-5 rounded-full bg-[#166554] text-white flex items-center justify-center shadow-2xs">
                          <Check className="w-2.5 h-2.5 sm:w-3 sm:h-3" />
                        </span>
                      ) : (
                        <span className="text-[9px] sm:text-[10px] text-gray-400 font-semibold uppercase px-1.5 py-0.5 rounded bg-gray-100">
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
          <div className={`${mobileSettingsTab === 'appearance' ? 'block' : 'hidden lg:block'} p-3.5 sm:p-4 lg:p-6 rounded-2xl sm:rounded-3xl bg-white border border-[#2EAF90]/20 shadow-sm space-y-2.5 lg:space-y-4`}>
            <div className="flex items-center justify-between pb-1.5 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Palette className="w-4 h-4 text-[#166554]" />
                <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('themeTitle')}</h3>
              </div>
              <span className="text-[10px] sm:text-[11px] font-medium text-[#2E5244]">
                {t('themeActive')}: <strong className="capitalize font-semibold text-[#166554]">{theme === 'light' ? t('themeLight') : theme === 'brown' ? t('themeBrown') : t('themeDark')}</strong>
              </span>
            </div>

            <div className="grid grid-cols-3 gap-2 sm:gap-3 pt-0.5">
              {/* Option 1: Terang */}
              <button
                type="button"
                onClick={() => setTheme('light')}
                className={`p-2.5 sm:p-3.5 lg:p-4 rounded-2xl border text-left transition-all flex flex-col justify-between relative group cursor-pointer ${
                  theme === 'light'
                    ? 'bg-[#FAF7F0] border-[#166554] ring-2 ring-[#166554]/20 shadow-sm'
                    : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                }`}
              >
                <div className="flex items-center justify-between mb-1.5 sm:mb-2.5">
                  <div className="w-6 h-6 sm:w-8 sm:h-8 rounded-xl bg-[#166554] text-[#2EAF90] flex items-center justify-center">
                    <Sun className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
                  </div>
                  {theme === 'light' && (
                    <span className="p-0.5 sm:p-1 rounded-full bg-[#166554] text-white shadow-xs">
                      <Check className="w-2.5 h-2.5 sm:w-3 sm:h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className="text-[11px] sm:text-xs font-bold text-[#0D3222] truncate">{t('themeLight')}</h4>
                  <p className="text-[9px] sm:text-[11px] text-[#2E5244] mt-0.5 line-clamp-1">{t('themeLightDesc')}</p>
                </div>
              </button>

              {/* Option 2: Coklat (Warm Sepia) */}
              <button
                type="button"
                onClick={() => setTheme('brown')}
                className={`p-2.5 sm:p-3.5 lg:p-4 rounded-2xl border text-left transition-all flex flex-col justify-between relative group cursor-pointer ${
                  theme === 'brown'
                    ? 'bg-[#EFE6D5] border-[#2E5244] ring-2 ring-[#2E5244]/20 shadow-sm'
                    : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                }`}
              >
                <div className="flex items-center justify-between mb-1.5 sm:mb-2.5">
                  <div className="w-6 h-6 sm:w-8 sm:h-8 rounded-xl bg-[#2E5244] text-[#2EAF90] flex items-center justify-center">
                    <Palette className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
                  </div>
                  {theme === 'brown' && (
                    <span className="p-0.5 sm:p-1 rounded-full bg-[#2E5244] text-white shadow-xs">
                      <Check className="w-2.5 h-2.5 sm:w-3 sm:h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className="text-[11px] sm:text-xs font-bold text-[#3D2E1E] truncate">{t('themeBrown')}</h4>
                  <p className="text-[9px] sm:text-[11px] text-[#6B5644] mt-0.5 line-clamp-1">{t('themeBrownDesc')}</p>
                </div>
              </button>

              {/* Option 3: Gelap (Dark Mode) */}
              <button
                type="button"
                onClick={() => setTheme('dark')}
                className={`p-2.5 sm:p-3.5 lg:p-4 rounded-2xl border text-left transition-all flex flex-col justify-between relative group cursor-pointer ${
                  theme === 'dark'
                    ? 'bg-[#121315] border-[#2EAF90] ring-2 ring-[#2EAF90]/30 shadow-sm text-white'
                    : 'bg-white border-gray-200 hover:border-[#2EAF90]'
                }`}
              >
                <div className="flex items-center justify-between mb-1.5 sm:mb-2.5">
                  <div className="w-6 h-6 sm:w-8 sm:h-8 rounded-xl bg-[#1C1E24] text-[#2EAF90] flex items-center justify-center border border-gray-700">
                    <Moon className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
                  </div>
                  {theme === 'dark' && (
                    <span className="p-0.5 sm:p-1 rounded-full bg-[#2EAF90] text-[#121315] shadow-xs font-bold">
                      <Check className="w-2.5 h-2.5 sm:w-3 sm:h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className={`text-[11px] sm:text-xs font-bold truncate ${theme === 'dark' ? 'text-white' : 'text-[#0D3222]'}`}>{t('themeDark')}</h4>
                  <p className={`text-[9px] sm:text-[11px] mt-0.5 line-clamp-1 ${theme === 'dark' ? 'text-gray-400' : 'text-[#2E5244]'}`}>{t('themeDarkDesc')}</p>
                </div>
              </button>
            </div>
          </div>

          {/* Card Form Profil */}
          <div className={`${mobileSettingsTab === 'profile' ? 'block' : 'hidden lg:block'} p-3.5 sm:p-4 lg:p-6 rounded-2xl sm:rounded-3xl bg-white border border-[#2EAF90]/20 shadow-sm space-y-3 lg:space-y-4`}>
            <div className="flex items-center space-x-2 pb-1.5 border-b border-gray-100">
              <User className="w-4 h-4 text-[#166554]" />
              <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('profileInfo')}</h3>
            </div>

            {profileMsg && (
              <div className={`p-2.5 rounded-xl text-xs flex items-center space-x-2 ${
                profileMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
              }`}>
                {profileMsg.error ? <AlertCircle className="w-4 h-4 shrink-0" /> : <CheckCircle2 className="w-4 h-4 shrink-0" />}
                <span>{profileMsg.text}</span>
              </div>
            )}

            <form onSubmit={handleProfileSubmit} className="space-y-3">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-[11px] sm:text-xs font-semibold text-[#0D3222] mb-1" htmlFor="settings-name">
                    {t('displayNameLabel')}
                  </label>
                  <input
                    id="settings-name"
                    type="text"
                    required
                    value={displayName}
                    onChange={(e) => setDisplayName(e.target.value)}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]"
                  />
                </div>

                <div>
                  <label className="block text-[11px] sm:text-xs font-semibold text-[#0D3222] mb-1">
                    {t('emailLockedLabel')}
                  </label>
                  <input
                    type="email"
                    disabled
                    value={user?.email || ''}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs text-gray-500 bg-gray-50 font-mono cursor-not-allowed"
                  />
                </div>
              </div>

              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={isUpdatingProfile}
                  className="py-2 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-2 transition-all disabled:opacity-50 cursor-pointer"
                >
                  {isUpdatingProfile ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                  <span>{t('saveProfileBtn')}</span>
                </button>
              </div>
            </form>
          </div>

          {/* Card Form Ganti Password */}
          <div className={`${mobileSettingsTab === 'security' ? 'block' : 'hidden lg:block'} p-3.5 sm:p-4 lg:p-6 rounded-2xl sm:rounded-3xl bg-white border border-[#2EAF90]/20 shadow-sm space-y-3 lg:space-y-4`}>
            <div className="flex items-center space-x-2 pb-1.5 border-b border-gray-100">
              <KeyRound className="w-4 h-4 text-[#166554]" />
              <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">{t('changePasswordTitle')}</h3>
            </div>

            {passwordMsg && (
              <div className={`p-2.5 rounded-xl text-xs flex items-center space-x-2 ${
                passwordMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
              }`}>
                {passwordMsg.error ? <AlertCircle className="w-4 h-4 shrink-0" /> : <CheckCircle2 className="w-4 h-4 shrink-0" />}
                <span>{passwordMsg.text}</span>
              </div>
            )}

            <form onSubmit={handlePasswordSubmit} className="space-y-3">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-[11px] sm:text-xs font-semibold text-[#0D3222] mb-1" htmlFor="settings-password">
                    {t('newPasswordLabel')}
                  </label>
                  <input
                    id="settings-password"
                    type="password"
                    required
                    value={newPassword}
                    onChange={(e) => setNewPassword(e.target.value)}
                    placeholder={t('newPasswordPlaceholder')}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]"
                  />
                </div>

                <div>
                  <label className="block text-[11px] sm:text-xs font-semibold text-[#0D3222] mb-1" htmlFor="settings-confirm-password">
                    {t('confirmPasswordLabel')}
                  </label>
                  <input
                    id="settings-confirm-password"
                    type="password"
                    required
                    value={confirmPassword}
                    onChange={(e) => setConfirmPassword(e.target.value)}
                    placeholder={t('confirmPasswordPlaceholder')}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]"
                  />
                </div>
              </div>

              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={isUpdatingPassword}
                  className="py-2 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-2 transition-all disabled:opacity-50 cursor-pointer"
                >
                  {isUpdatingPassword ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                  <span>{t('savePasswordBtn')}</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  );
}
