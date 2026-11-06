import React, { useState } from 'react';
import { 
  User, 
  KeyRound, 
  ShieldCheck, 
  CheckCircle2, 
  AlertCircle, 
  Loader2, 
  Upload,
  Camera,
  Sun,
  Moon,
  Palette,
  Check,
  CreditCard
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme, ThemeMode } from '../../contexts/ThemeContext';
import { validatePassword } from '../../lib/auth-validation';
import { getSupabaseClient } from '../../lib/supabase';
import { UserAvatar } from './UserAvatar';
import { MemberCardModal } from './MemberCardModal';
import { formatMemberNumber } from '../../services/memberCardService';


export function SettingsView() {
  const { user, profile, role, updateProfile, updatePassword } = useAuth();
  const { theme, setTheme } = useTheme();
  const supabase = getSupabaseClient();

  const [displayName, setDisplayName] = useState(profile?.display_name || '');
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

  const handleProfileSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setProfileMsg(null);
    if (!displayName.trim()) {
      setProfileMsg({ text: 'Nama tampilan tidak boleh kosong.', error: true });
      return;
    }

    setIsUpdatingProfile(true);
    try {
      const res = await updateProfile(displayName);
      if (res.success) {
        setProfileMsg({ text: 'Profil berhasil diperbarui.', error: false });
      } else {
        setProfileMsg({ text: res.error || 'Gagal memperbarui profil.', error: true });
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
      setPasswordMsg({ text: passCheck.error || 'Kata sandi minimal 8 karakter.', error: true });
      return;
    }

    if (newPassword !== confirmPassword) {
      setPasswordMsg({ text: 'Konfirmasi kata sandi tidak cocok.', error: true });
      return;
    }

    setIsUpdatingPassword(true);
    try {
      const res = await updatePassword(newPassword);
      if (res.success) {
        setPasswordMsg({ text: 'Kata sandi berhasil diperbarui.', error: false });
        setNewPassword('');
        setConfirmPassword('');
      } else {
        setPasswordMsg({ text: res.error || 'Gagal memperbarui kata sandi.', error: true });
      }
    } finally {
      setIsUpdatingPassword(false);
    }
  };

  const handleAvatarUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file || !user || !supabase) return;

    setAvatarMsg(null);

    // Validasi ukuran & tipe file (maksimal 2MB, gambar)
    if (!file.type.startsWith('image/')) {
      setAvatarMsg({ text: 'Hanya file gambar (JPEG, PNG, WebP) yang diizinkan.', error: true });
      return;
    }
    if (file.size > 2 * 1024 * 1024) {
      setAvatarMsg({ text: 'Ukuran foto maksimal 2 MB.', error: true });
      return;
    }

    // Preview lokal instan saat file dipilih
    const objectUrl = URL.createObjectURL(file);
    setLocalPreviewUrl(objectUrl);

    setIsUploadingAvatar(true);
    try {
      const fileExt = file.name.split('.').pop() || 'jpg';
      const fileName = `${Date.now()}.${fileExt}`;
      const filePath = `${user.id}/${fileName}`;

      const { error: uploadErr } = await supabase.storage
        .from('avatars')
        .upload(filePath, file, {
          cacheControl: '3600',
          upsert: true
        });

      if (uploadErr) {
        setAvatarMsg({ text: `Gagal mengunggah foto: ${uploadErr.message}`, error: true });
        return;
      }

      const updateRes = await updateProfile(displayName || user.email || 'Pengguna', filePath);
      if (updateRes.success) {
        setAvatarMsg({ text: 'Foto profil berhasil diperbarui.', error: false });
      } else {
        setAvatarMsg({ text: updateRes.error || 'Gagal menyimpan foto ke profil.', error: true });
      }
    } catch (err) {
      setAvatarMsg({ text: err instanceof Error ? err.message : 'Gagal mengunggah foto.', error: true });
    } finally {
      setIsUploadingAvatar(false);
    }
  };

  return (
    <div className="max-w-4xl mx-auto space-y-6">
      <div>
        <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Pengaturan Akun</h2>
        <p className="text-xs text-[#594A3B] mt-1">
          Kelola informasi profil, foto avatar, dan keamanan kata sandi Anda.
        </p>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {/* Kolom Kiri: Kartu Identitas Profil & Avatar */}
        <div className="p-6 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm flex flex-col items-center text-center space-y-4">
          <div className="relative group">
            <div className="relative">
              <UserAvatar
                avatarPath={profile?.avatar_path}
                previewUrl={localPreviewUrl}
                name={profile?.display_name || user?.email}
                size="2xl"
                showBorder={true}
                borderClassName="border-[#D9B76A] shadow-inner"
              />
              {isUploadingAvatar && (
                <div className="absolute inset-0 rounded-full bg-black/40 flex items-center justify-center">
                  <Loader2 className="w-8 h-8 text-[#D9B76A] animate-spin" />
                </div>
              )}
            </div>

            <label
              htmlFor="avatar-input"
              className="absolute bottom-0 right-0 p-2 rounded-full bg-[#174B35] text-[#D9B76A] shadow-md hover:bg-[#123d2b] cursor-pointer transition-all border border-white"
              title="Ganti Foto Profil"
            >
              <Camera className="w-4 h-4" />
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

          <div>
            <h3 className="font-bold text-base text-[#211E19]">
              {profile?.display_name || 'Pengguna'}
            </h3>
            <p className="text-xs text-[#594A3B] font-mono mt-0.5">{user?.email}</p>
          </div>

          <div className="inline-flex items-center space-x-1.5 px-3 py-1 rounded-full text-xs font-semibold bg-[#174B35]/10 text-[#174B35] border border-[#174B35]/20">
            <ShieldCheck className="w-3.5 h-3.5 text-[#D9B76A]" />
            <span className="capitalize">
              {role === 'librarian' ? 'Pustakawan' : 'Pemustaka (Member)'}
            </span>
          </div>

          {/* Nomor Anggota Resmi & Tombol Cetak Kartu Digital */}
          <div className="w-full pt-2 border-t border-gray-100 flex flex-col items-center space-y-3">
            <div className="text-center">
              <span className="text-[10px] uppercase font-bold text-[#594A3B] tracking-wider block mb-1">
                Nomor Anggota Resmi
              </span>
              <span className="font-mono font-bold text-xs text-[#174B35] bg-[#174B35]/10 py-1 px-3 rounded-xl border border-[#174B35]/20 inline-block">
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
              className="w-full py-2.5 px-4 rounded-xl bg-gradient-to-r from-[#174B35] to-[#0E3825] hover:from-[#123d2b] hover:to-[#0a271a] text-white text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-md border border-[#D9B76A]/40 group cursor-pointer"
            >
              <CreditCard className="w-4 h-4 text-[#D9B76A] group-hover:scale-110 transition-transform" />
              <span>Cetak Kartu Anggota Digital</span>
            </button>
          </div>

          {avatarMsg && (
            <div className={`p-2 rounded-xl text-xs flex items-center space-x-1.5 ${
              avatarMsg.error ? 'bg-red-50 text-red-700' : 'bg-emerald-50 text-emerald-800'
            }`}>
              {avatarMsg.error ? <AlertCircle className="w-3.5 h-3.5 shrink-0" /> : <CheckCircle2 className="w-3.5 h-3.5 shrink-0" />}
              <span>{avatarMsg.text}</span>
            </div>
          )}

          {isUploadingAvatar && (
            <div className="flex items-center space-x-1 text-xs text-[#174B35]">
              <Loader2 className="w-3.5 h-3.5 animate-spin" />
              <span>Mengunggah foto ke storage privat...</span>
            </div>
          )}
        </div>

        {/* Modal Cetak Kartu Anggota Digital */}
        <MemberCardModal
          isOpen={showCardModal}
          onClose={() => setShowCardModal(false)}
          profile={profile}
        />


        {/* Kolom Kanan: Formulir Pembaruan Nama & Kata Sandi & Mode Tampilan */}
        <div className="md:col-span-2 space-y-6">
          {/* Card Mode Tampilan / Theme Selector */}
          <div className="p-6 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm space-y-4">
            <div className="flex items-center justify-between pb-2 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Palette className="w-4 h-4 text-[#174B35]" />
                <h3 className="text-sm font-bold text-[#211E19]">Mode Tampilan (Theme)</h3>
              </div>
              <span className="text-[11px] font-medium text-[#594A3B]">
                Mode Aktif: <strong className="capitalize font-semibold text-[#174B35]">{theme === 'light' ? 'Terang' : theme === 'brown' ? 'Coklat' : 'Gelap'}</strong>
              </span>
            </div>

            <p className="text-xs text-[#594A3B]">
              Pilih mode warna tampilan aplikasi yang paling nyaman untuk membaca naskah dan mengelola pustaka:
            </p>

            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3 pt-1">
              {/* Option 1: Terang */}
              <button
                type="button"
                onClick={() => setTheme('light')}
                className={`p-4 rounded-2xl border text-left transition-all flex flex-col justify-between relative group ${
                  theme === 'light'
                    ? 'bg-[#F5F0E6] border-[#174B35] ring-2 ring-[#174B35]/20 shadow-sm'
                    : 'bg-white border-gray-200 hover:border-[#D9B76A]'
                }`}
              >
                <div className="flex items-center justify-between mb-3">
                  <div className="w-8 h-8 rounded-xl bg-[#174B35] text-[#D9B76A] flex items-center justify-center">
                    <Sun className="w-4 h-4" />
                  </div>
                  {theme === 'light' && (
                    <span className="p-1 rounded-full bg-[#174B35] text-white shadow-xs">
                      <Check className="w-3 h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className="text-xs font-bold text-[#211E19] flex items-center space-x-1">
                    <span>Terang</span>
                    <span className="text-[10px] text-[#D9B76A] font-semibold">(Default)</span>
                  </h4>
                  <p className="text-[11px] text-[#594A3B] mt-0.5">Krem hangat &amp; putih bersih</p>
                </div>
                {/* Color swatches preview */}
                <div className="flex items-center space-x-1.5 mt-3 pt-2 border-t border-gray-200/60">
                  <span className="w-3.5 h-3.5 rounded-full bg-[#F5F0E6] border border-gray-300" title="Krem" />
                  <span className="w-3.5 h-3.5 rounded-full bg-white border border-gray-300" title="Putih" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#174B35]" title="Hijau" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#D9B76A]" title="Emas" />
                </div>
              </button>

              {/* Option 2: Coklat (Warm Sepia) */}
              <button
                type="button"
                onClick={() => setTheme('brown')}
                className={`p-4 rounded-2xl border text-left transition-all flex flex-col justify-between relative group ${
                  theme === 'brown'
                    ? 'bg-[#EFE6D5] border-[#594A3B] ring-2 ring-[#594A3B]/20 shadow-sm'
                    : 'bg-white border-gray-200 hover:border-[#D9B76A]'
                }`}
              >
                <div className="flex items-center justify-between mb-3">
                  <div className="w-8 h-8 rounded-xl bg-[#594A3B] text-[#D9B76A] flex items-center justify-center">
                    <Palette className="w-4 h-4" />
                  </div>
                  {theme === 'brown' && (
                    <span className="p-1 rounded-full bg-[#594A3B] text-white shadow-xs">
                      <Check className="w-3 h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className="text-xs font-bold text-[#3D2E1E]">Coklat</h4>
                  <p className="text-[11px] text-[#6B5644] mt-0.5">Naskah klasik &amp; sepia hangat</p>
                </div>
                {/* Color swatches preview */}
                <div className="flex items-center space-x-1.5 mt-3 pt-2 border-t border-gray-300/60">
                  <span className="w-3.5 h-3.5 rounded-full bg-[#EFE6D5] border border-amber-900/20" title="Sepia" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#F7F2E7] border border-amber-900/20" title="Kertas Naskah" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#3D2E1E]" title="Cokelat Tua" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#C9A84C]" title="Emas Sepia" />
                </div>
              </button>

              {/* Option 3: Gelap (Dark Mode) */}
              <button
                type="button"
                onClick={() => setTheme('dark')}
                className={`p-4 rounded-2xl border text-left transition-all flex flex-col justify-between relative group ${
                  theme === 'dark'
                    ? 'bg-[#121315] border-[#D9B76A] ring-2 ring-[#D9B76A]/30 shadow-sm text-white'
                    : 'bg-white border-gray-200 hover:border-[#D9B76A]'
                }`}
              >
                <div className="flex items-center justify-between mb-3">
                  <div className="w-8 h-8 rounded-xl bg-[#1C1E24] text-[#D9B76A] flex items-center justify-center border border-gray-700">
                    <Moon className="w-4 h-4" />
                  </div>
                  {theme === 'dark' && (
                    <span className="p-1 rounded-full bg-[#D9B76A] text-[#121315] shadow-xs font-bold">
                      <Check className="w-3 h-3" />
                    </span>
                  )}
                </div>
                <div>
                  <h4 className={`text-xs font-bold ${theme === 'dark' ? 'text-white' : 'text-[#211E19]'}`}>Gelap</h4>
                  <p className={`text-[11px] mt-0.5 ${theme === 'dark' ? 'text-gray-400' : 'text-[#594A3B]'}`}>Mode malam kontras tinggi</p>
                </div>
                {/* Color swatches preview */}
                <div className="flex items-center space-x-1.5 mt-3 pt-2 border-t border-gray-700/60">
                  <span className="w-3.5 h-3.5 rounded-full bg-[#121315] border border-gray-700" title="Hitam Malam" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#1C1E24] border border-gray-700" title="Kartu Gelap" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#2D7A58]" title="Hijau Gelap" />
                  <span className="w-3.5 h-3.5 rounded-full bg-[#E2C175]" title="Emas Malam" />
                </div>
              </button>
            </div>
          </div>
          {/* Card Form Profil */}
          <div className="p-6 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm space-y-4">
            <div className="flex items-center space-x-2 pb-2 border-b border-gray-100">
              <User className="w-4 h-4 text-[#174B35]" />
              <h3 className="text-sm font-bold text-[#211E19]">Informasi Profil</h3>
            </div>

            {profileMsg && (
              <div className={`p-3 rounded-xl text-xs flex items-center space-x-2 ${
                profileMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
              }`}>
                {profileMsg.error ? <AlertCircle className="w-4 h-4 shrink-0" /> : <CheckCircle2 className="w-4 h-4 shrink-0" />}
                <span>{profileMsg.text}</span>
              </div>
            )}

            <form onSubmit={handleProfileSubmit} className="space-y-4">
              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1.5" htmlFor="settings-name">
                  Nama Tampilan
                </label>
                <input
                  id="settings-name"
                  type="text"
                  required
                  value={displayName}
                  onChange={(e) => setDisplayName(e.target.value)}
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1.5">
                  Alamat Email (Terkunci Sesuai Auth)
                </label>
                <input
                  type="email"
                  disabled
                  value={user?.email || ''}
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-gray-500 bg-gray-50 font-mono cursor-not-allowed"
                />
              </div>

              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={isUpdatingProfile}
                  className="py-2.5 px-5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center space-x-2 transition-all disabled:opacity-50"
                >
                  {isUpdatingProfile ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                  <span>Simpan Perubahan Profil</span>
                </button>
              </div>
            </form>
          </div>

          {/* Card Form Ganti Password */}
          <div className="p-6 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm space-y-4">
            <div className="flex items-center space-x-2 pb-2 border-b border-gray-100">
              <KeyRound className="w-4 h-4 text-[#174B35]" />
              <h3 className="text-sm font-bold text-[#211E19]">Ganti Kata Sandi</h3>
            </div>

            {passwordMsg && (
              <div className={`p-3 rounded-xl text-xs flex items-center space-x-2 ${
                passwordMsg.error ? 'bg-red-50 border border-red-200 text-red-700' : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
              }`}>
                {passwordMsg.error ? <AlertCircle className="w-4 h-4 shrink-0" /> : <CheckCircle2 className="w-4 h-4 shrink-0" />}
                <span>{passwordMsg.text}</span>
              </div>
            )}

            <form onSubmit={handlePasswordSubmit} className="space-y-4">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1.5" htmlFor="settings-password">
                    Kata Sandi Baru
                  </label>
                  <input
                    id="settings-password"
                    type="password"
                    required
                    value={newPassword}
                    onChange={(e) => setNewPassword(e.target.value)}
                    placeholder="Minimal 8 karakter"
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35]"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1.5" htmlFor="settings-confirm-password">
                    Konfirmasi Kata Sandi Baru
                  </label>
                  <input
                    id="settings-confirm-password"
                    type="password"
                    required
                    value={confirmPassword}
                    onChange={(e) => setConfirmPassword(e.target.value)}
                    placeholder="Ulangi kata sandi"
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35]"
                  />
                </div>
              </div>

              <div className="flex justify-end">
                <button
                  type="submit"
                  disabled={isUpdatingPassword}
                  className="py-2.5 px-5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center space-x-2 transition-all disabled:opacity-50"
                >
                  {isUpdatingPassword ? <Loader2 className="w-4 h-4 animate-spin" /> : null}
                  <span>Perbarui Kata Sandi</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  );
}
