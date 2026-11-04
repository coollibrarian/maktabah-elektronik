import React, { useState } from 'react';
import { KeyRound, Eye, EyeOff, CheckCircle2, AlertCircle, Loader2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { validatePassword } from '../../lib/auth-validation';

interface ResetPasswordFormProps {
  onSuccess: () => void;
}

export function ResetPasswordForm({ onSuccess }: ResetPasswordFormProps) {
  const { updatePassword, error: authContextError, clearError } = useAuth();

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
      setLocalError(passCheck.error || 'Kata sandi minimal 8 karakter.');
      return;
    }

    if (newPassword !== confirmPassword) {
      setLocalError('Konfirmasi kata sandi baru tidak cocok.');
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
        setLocalError(res.error || 'Gagal mengatur kata sandi baru.');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;

  return (
    <div className="space-y-4">
      <div>
        <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Atur Kata Sandi Baru</h2>
        <p className="text-xs text-[#594A3B] mt-1">
          Masukkan kata sandi baru yang kuat untuk akun Maktabah Elektronik Anda.
        </p>
      </div>

      {activeError && (
        <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
          <span className="leading-snug">{activeError}</span>
        </div>
      )}

      {success ? (
        <div className="p-4 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-xs space-y-2">
          <div className="flex items-center space-x-2">
            <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0" />
            <p className="font-semibold text-sm">Kata Sandi Berhasil Diperbarui!</p>
          </div>
          <p className="text-emerald-700">Mengarahkan Anda ke katalog...</p>
        </div>
      ) : (
        <form onSubmit={handleSubmit} className="space-y-3">
          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="new-password">
              Kata Sandi Baru (Minimal 8 Karakter)
            </label>
            <div className="relative">
              <input
                id="new-password"
                type={showPassword ? 'text' : 'password'}
                required
                value={newPassword}
                onChange={(e) => setNewPassword(e.target.value)}
                placeholder="••••••••"
                className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all pr-10"
              />
              <button
                type="button"
                onClick={() => setShowPassword(!showPassword)}
                className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-[#174B35] focus:outline-none"
              >
                {showPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
              </button>
            </div>
          </div>

          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="confirm-new-password">
              Konfirmasi Kata Sandi Baru
            </label>
            <input
              id="confirm-new-password"
              type={showPassword ? 'text' : 'password'}
              required
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all"
            />
          </div>

          <div className="pt-2">
            <button
              type="submit"
              disabled={isSubmitting}
              className="w-full py-2.5 px-4 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-all shadow-md disabled:opacity-50"
            >
              {isSubmitting ? (
                <>
                  <Loader2 className="w-4 h-4 animate-spin" />
                  <span>Menyimpan Kata Sandi...</span>
                </>
              ) : (
                <>
                  <KeyRound className="w-4 h-4" />
                  <span>Simpan Kata Sandi Baru</span>
                </>
              )}
            </button>
          </div>
        </form>
      )}
    </div>
  );
}
