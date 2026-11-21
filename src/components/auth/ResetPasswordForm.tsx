import React, { useState } from 'react';
import { KeyRound, Eye, EyeOff, CheckCircle2, AlertCircle, Loader2, ArrowLeft, ShieldCheck } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { validatePassword } from '../../lib/auth-validation';

interface ResetPasswordFormProps {
  onSuccess: () => void;
  onCancel?: () => void;
}

export function ResetPasswordForm({ onSuccess, onCancel }: ResetPasswordFormProps) {
  const { updatePassword, cancelRecoveryMode, error: authContextError, clearError } = useAuth();
  const { isIndonesian } = useLanguage();

  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [localError, setLocalError] = useState<string | null>(null);
  const [success, setSuccess] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const handleBackToLogin = () => {
    clearError();
    cancelRecoveryMode();
    if (onCancel) {
      onCancel();
    } else {
      onSuccess();
    }
  };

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
        }, 1600);
      } else {
        setLocalError(res.error || (isIndonesian ? 'Gagal mengatur kata sandi baru.' : 'Failed to set new password.'));
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;

  return (
    <div className="space-y-4">
      {/* Bar Atas: Kembali ke Masuk & Toggle Bahasa */}
      <div className="flex items-center justify-between pb-3 border-b border-[#2EAF90]/15">
        <button
          type="button"
          onClick={handleBackToLogin}
          className="inline-flex items-center space-x-1.5 text-xs font-semibold text-[#2E5244] hover:text-[#166554] transition-colors duration-150 cursor-pointer"
        >
          <ArrowLeft className="w-3.5 h-3.5" />
          <span>{isIndonesian ? 'Ke Halaman Masuk' : 'Back to Sign In'}</span>
        </button>

        <LanguageSwitcher />
      </div>

      <div>
        <div className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-[#166554]/10 text-[#166554] text-[11px] font-semibold mb-2">
          <ShieldCheck className="w-3.5 h-3.5 text-[#2EAF90]" />
          <span>
            {isIndonesian ? 'Tautan Pemulihan Terverifikasi' : 'Recovery Link Verified'}
          </span>
        </div>
        <h2 className="text-2xl font-bold text-[#0D3222] tracking-tight">
          {isIndonesian ? 'Atur Kata Sandi Baru' : 'Set New Password'}
        </h2>
        <p className="text-xs text-[#2E5244] mt-1 leading-relaxed">
          {isIndonesian
            ? 'Masukkan kata sandi baru yang kuat untuk menggantikan kata sandi lama akun Maktabah Elektronik Anda.'
            : 'Enter a strong new password to replace the old password for your Maktabah Elektronik account.'}
        </p>
      </div>

      {activeError && (
        <div className="p-3.5 rounded-xl bg-amber-50/90 border border-amber-200 text-amber-900 text-xs flex items-start space-x-2.5">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
          <span className="leading-snug">{activeError}</span>
        </div>
      )}

      {success ? (
        <div className="p-4 rounded-xl bg-emerald-50/90 border border-emerald-200 text-emerald-900 text-xs space-y-2">
          <div className="flex items-center space-x-2">
            <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0" />
            <p className="font-semibold text-sm text-[#166554]">
              {isIndonesian ? 'Kata Sandi Berhasil Diperbarui!' : 'Password Successfully Updated!'}
            </p>
          </div>
          <p className="text-emerald-800 text-[11px]">
            {isIndonesian ? 'Mengarahkan Anda ke halaman berikutnya...' : 'Redirecting you to your workspace...'}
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
                name="new-password"
                type={showPassword ? 'text' : 'password'}
                required
                minLength={8}
                autoComplete="new-password"
                enterKeyHint="next"
                value={newPassword}
                onChange={(e) => setNewPassword(e.target.value)}
                placeholder="••••••••"
                className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-[#2EAF90]/50 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/30 transition-colors duration-150 pr-10"
              />
              <button
                type="button"
                onClick={() => setShowPassword(!showPassword)}
                className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-[#166554] focus:outline-none p-1 rounded-md transition-colors cursor-pointer"
                aria-label={
                  showPassword
                    ? isIndonesian ? 'Sembunyikan kata sandi' : 'Hide password'
                    : isIndonesian ? 'Tampilkan kata sandi' : 'Show password'
                }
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
              name="confirm-password"
              type={showPassword ? 'text' : 'password'}
              required
              minLength={8}
              autoComplete="new-password"
              enterKeyHint="done"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-[#2EAF90]/50 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/30 transition-colors duration-150"
            />
          </div>

          <div className="pt-2">
            <button
              type="submit"
              disabled={isSubmitting}
              className="w-full py-2.5 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-colors duration-150 disabled:opacity-50 cursor-pointer"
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
