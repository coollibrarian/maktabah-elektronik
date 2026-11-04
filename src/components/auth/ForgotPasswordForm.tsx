import React, { useState } from 'react';
import { Mail, ArrowLeft, CheckCircle2, AlertCircle, Loader2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { validateEmail } from '../../lib/auth-validation';

interface ForgotPasswordFormProps {
  onNavigateToLogin: () => void;
}

export function ForgotPasswordForm({ onNavigateToLogin }: ForgotPasswordFormProps) {
  const { resetPassword, error: authContextError, clearError } = useAuth();

  const [email, setEmail] = useState('');
  const [localError, setLocalError] = useState<string | null>(null);
  const [success, setSuccess] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    clearError();

    const emailCheck = validateEmail(email);
    if (!emailCheck.isValid) {
      setLocalError(emailCheck.error || 'Format email tidak valid.');
      return;
    }

    setIsSubmitting(true);
    try {
      const res = await resetPassword(email);
      if (res.success) {
        setSuccess(true);
      } else {
        setLocalError(res.error || 'Gagal mengirim instruksi pemulihan kata sandi.');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;

  return (
    <div className="space-y-4">
      <div>
        <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Pemulihan Kata Sandi</h2>
        <p className="text-xs text-[#594A3B] mt-1">
          Masukkan alamat email Anda untuk menerima tautan pemulihan kata sandi yang aman.
        </p>
      </div>

      {activeError && (
        <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
          <span className="leading-snug">{activeError}</span>
        </div>
      )}

      {success ? (
        <div className="p-4 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-xs space-y-3">
          <div className="flex items-start space-x-2">
            <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0 mt-0.5" />
            <div>
              <p className="font-semibold text-sm">Tautan Terkirim!</p>
              <p className="mt-1 text-emerald-700 leading-relaxed">
                Silakan periksa kotak masuk email <span className="font-mono font-semibold">{email}</span>. Klik tautan di dalam email untuk mengatur kata sandi baru.
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onNavigateToLogin}
            className="w-full py-2 px-3 rounded-lg bg-emerald-700 text-white font-semibold text-xs hover:bg-emerald-800 transition-all text-center"
          >
            Kembali ke Halaman Masuk
          </button>
        </div>
      ) : (
        <form onSubmit={handleSubmit} className="space-y-4">
          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1.5" htmlFor="forgot-email">
              Alamat Email Terdaftar
            </label>
            <input
              id="forgot-email"
              type="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="nama@email.com"
              className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all placeholder:text-gray-400"
            />
          </div>

          <button
            type="submit"
            disabled={isSubmitting}
            className="w-full py-2.5 px-4 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-all shadow-md disabled:opacity-50"
          >
            {isSubmitting ? (
              <>
                <Loader2 className="w-4 h-4 animate-spin" />
                <span>Mengirim Tautan...</span>
              </>
            ) : (
              <>
                <Mail className="w-4 h-4" />
                <span>Kirim Tautan Pemulihan</span>
              </>
            )}
          </button>

          <button
            type="button"
            onClick={onNavigateToLogin}
            className="w-full py-2 text-xs font-semibold text-[#594A3B] hover:text-[#174B35] flex items-center justify-center space-x-1.5 transition-all"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span>Kembali ke Halaman Masuk</span>
          </button>
        </form>
      )}
    </div>
  );
}
