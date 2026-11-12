import React, { useState } from 'react';
import { KeyRound, Eye, EyeOff, CheckCircle2, AlertCircle, Loader2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { validatePassword } from '../../lib/auth-validation';

interface ResetPasswordFormProps {
  onSuccess: () => void;
}

export function ResetPasswordForm({ onSuccess }: ResetPasswordFormProps) {
  const { updatePassword, error: authContextError, clearError } = useAuth();
  const { isIndonesian } = useLanguage();

  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [localError, setLocalError] = useState<string | null>(null);
  const [success, setSuccess] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    clearError();

    const passCheck = validatePassword(newPassword);
    if (!passCheck.isValid) {
      setLocalError(passCheck.error || (isIndonesian ? 'Kata sandi minimal 8 karakter.' : 'Password must be at least 8 characters.'));
      return;
    }

    if (newPassword !== confirmPassword) {
      setLocalError(isIndonesian ? 'Konfirmasi kata sandi baru tidak cocok.' : 'New password confirmation does not match.');
      return;
    }

    setIsSubmitting(true);
    try {
      const res = await updatePassword(newPassword);
      if (res.success) {
        setSuccess(true);
        setTimeout(() => {
          onSuccess();
        }, 2000);
      } else {
        setLocalError(res.error || (isIndonesian ? 'Gagal mengatur kata sandi baru.' : 'Failed to set new password.'));
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;

  return (
    <div className="space-y-4 animate-in fade-in-50 duration-500">
      {/* Bar Atas: Toggle Bahasa */}
      <div className="flex items-center justify-end pb-2 border-b border-[#FAF7F0]">
        <LanguageSwitcher />
      </div>

      <div>
        <h2 className="text-2xl font-bold text-[#166554] tracking-tight">
          {isIndonesian ? 'Atur Kata Sandi Baru' : 'Set New Password'}
        </h2>
        <p className="text-xs text-[#2E5244] mt-1 leading-relaxed">
          {isIndonesian 
            ? 'Masukkan kata sandi baru yang kuat untuk akun Maktabah Elektronik Anda.'
            : 'Enter a strong new password for your Maktabah Elektronik account.'}
        </p>
      </div>

      {activeError && (
        <div className="p-3.5 rounded-2xl bg-amber-50/90 border border-amber-200 text-amber-900 text-xs flex items-start space-x-2.5 shadow-xs">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
          <span className="leading-snug">{activeError}</span>
        </div>
      )}

      {success ? (
        <div className="p-4 rounded-2xl bg-emerald-50/90 border border-emerald-200 text-emerald-900 text-xs space-y-2 shadow-xs">
          <div className="flex items-center space-x-2">
            <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0" />
            <p className="font-semibold text-sm text-[#166554]">
              {isIndonesian ? 'Kata Sandi Berhasil Diperbarui!' : 'Password Successfully Updated!'}
            </p>
          </div>
          <p className="text-emerald-800 text-[11px]">
            {isIndonesian ? 'Mengarahkan Anda ke katalog...' : 'Redirecting you to the catalog...'}
          </p>
        </div>
      ) : (
        <form onSubmit={handleSubmit} className="space-y-3">
          <div>
            <label className="block text-xs font-semibold text-[#0D3222] mb-1" htmlFor="new-password">
              {isIndonesian ? 'Kata Sandi Baru (Minimal 8 Karakter)' : 'New Password (Min. 8 Characters)'}
            </label>
            <div className="relative">
              <input
                id="new-password"
                type={showPassword ? 'text' : 'password'}
                required
                value={newPassword}
                onChange={(e) => setNewPassword(e.target.value)}
                placeholder="••••••••"
                className="w-full px-3.5 py-2.5 rounded-xl border border-stone-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-2 focus:ring-[#166554]/15 transition-all pr-10 shadow-xs"
              />
              <button
                type="button"
                onClick={() => setShowPassword(!showPassword)}
                className="absolute right-3 top-1/2 -translate-y-1/2 text-stone-400 hover:text-[#166554] focus:outline-none p-1 rounded-md transition-colors"
                aria-label={showPassword ? 'Sembunyikan password' : 'Tampilkan password'}
              >
                {showPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
              </button>
            </div>
          </div>

          <div>
            <label className="block text-xs font-semibold text-[#0D3222] mb-1" htmlFor="confirm-new-password">
              {isIndonesian ? 'Konfirmasi Kata Sandi Baru' : 'Confirm New Password'}
            </label>
            <input
              id="confirm-new-password"
              type={showPassword ? 'text' : 'password'}
              required
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full px-3.5 py-2.5 rounded-xl border border-stone-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-2 focus:ring-[#166554]/15 transition-all shadow-xs"
            />
          </div>

          <div className="pt-2">
            <button
              type="submit"
              disabled={isSubmitting}
              className="relative w-full py-2.5 px-4 rounded-xl bg-gradient-to-r from-[#166554] to-[#0D3222] hover:from-[#0D3222] hover:to-[#0D3222] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-all duration-200 shadow-md hover:shadow-lg active:scale-[0.98] disabled:opacity-50 border border-[#2EAF90]/30 overflow-hidden group cursor-pointer"
            >
              {isSubmitting ? (
                <>
                  <Loader2 className="w-4 h-4 animate-spin text-[#2EAF90]" />
                  <span>{isIndonesian ? 'Menyimpan Kata Sandi...' : 'Saving Password...'}</span>
                </>
              ) : (
                <>
                  <KeyRound className="w-4 h-4 text-[#2EAF90]" />
                  <span>{isIndonesian ? 'Simpan Kata Sandi Baru' : 'Save New Password'}</span>
                </>
              )}
            </button>
          </div>
        </form>
      )}
    </div>
  );
}
