import React, { useState } from 'react';
import { 
  Mail, 
  ArrowLeft, 
  CheckCircle2, 
  AlertCircle, 
  Loader2, 
  KeyRound,
  Send,
  RefreshCw
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { validateEmail } from '../../lib/auth-validation';

interface ForgotPasswordFormProps {
  onNavigateToLogin: () => void;
  onNavigateToWelcome?: () => void;
}

export function ForgotPasswordForm({ 
  onNavigateToLogin,
  onNavigateToWelcome
}: ForgotPasswordFormProps) {
  const { resetPassword, error: authContextError, clearError } = useAuth();
  const { isIndonesian } = useLanguage();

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
      setLocalError(emailCheck.error || (isIndonesian ? 'Format email tidak valid.' : 'Invalid email format.'));
      return;
    }

    setIsSubmitting(true);
    try {
      const res = await resetPassword(email);
      if (res.success) {
        setSuccess(true);
      } else {
        setLocalError(res.error || (isIndonesian ? 'Gagal mengirim instruksi pemulihan kata sandi.' : 'Failed to send recovery instructions.'));
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;

  return (
    <div className="space-y-4 animate-in fade-in-50 duration-500">
      {/* Bar Atas: Tombol Kembali & Toggle Bahasa */}
      <div className="flex items-center justify-between pb-2 border-b border-[#FAF7F0]">
        <button
          type="button"
          onClick={onNavigateToLogin}
          className="inline-flex items-center space-x-1.5 text-xs font-semibold text-[#2E5244] hover:text-[#166554] transition-colors group cursor-pointer"
        >
          <ArrowLeft className="w-3.5 h-3.5 transition-transform group-hover:-translate-x-1" />
          <span>{isIndonesian ? 'Ke Halaman Masuk' : 'Back to Sign In'}</span>
        </button>

        <LanguageSwitcher />
      </div>

      {/* Header Form */}
      <div>
        <div className="flex items-center space-x-2">
          <h2 className="text-2xl font-bold text-[#166554] tracking-tight">
            {isIndonesian ? 'Pemulihan Kata Sandi' : 'Password Recovery'}
          </h2>
          <span className="w-2 h-2 rounded-full bg-[#2EAF90] animate-pulse" />
        </div>
        <p className="text-xs text-[#2E5244] mt-1 leading-relaxed">
          {isIndonesian
            ? 'Masukkan alamat email Anda untuk menerima instruksi pemulihan kata sandi yang aman.'
            : 'Enter your email address to receive secure password recovery instructions.'}
        </p>
      </div>

      {/* Alert Error */}
      {activeError && (
        <div className="p-3.5 rounded-2xl bg-amber-50/90 border border-amber-200 text-amber-900 text-xs flex items-start space-x-2.5 shadow-xs">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
          <div className="space-y-0.5">
            <p className="font-bold">{isIndonesian ? 'Gagal Mengirim' : 'Delivery Failed'}</p>
            <p className="leading-snug text-[11px] text-amber-800">{activeError}</p>
          </div>
        </div>
      )}

      {/* State Sukses */}
      {success ? (
        <div className="p-4 rounded-2xl bg-emerald-50/90 border border-emerald-200 text-emerald-900 text-xs space-y-3.5 shadow-xs">
          <div className="flex items-start space-x-2.5">
            <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0 mt-0.5" />
            <div className="space-y-1">
              <p className="font-bold text-sm text-[#166554]">
                {isIndonesian ? 'Tautan Pemulihan Terkirim!' : 'Recovery Link Sent!'}
              </p>
              <p className="text-[11px] text-emerald-800 leading-relaxed">
                {isIndonesian ? (
                  <>
                    Silakan periksa kotak masuk email <span className="font-semibold text-[#166554] underline">{email}</span>. Klik tautan di dalam email untuk mengatur kata sandi baru Anda.
                  </>
                ) : (
                  <>
                    Please check the inbox for <span className="font-semibold text-[#166554] underline">{email}</span>. Click the link in the email to set your new password.
                  </>
                )}
              </p>
            </div>
          </div>

          <div className="pt-1 flex flex-col sm:flex-row gap-2">
            <button
              type="button"
              onClick={onNavigateToLogin}
              className="flex-1 py-2.5 px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white font-semibold text-xs transition-all shadow-md text-center cursor-pointer"
            >
              {isIndonesian ? 'Kembali ke Halaman Masuk' : 'Return to Sign In'}
            </button>
            <button
              type="button"
              onClick={() => setSuccess(false)}
              className="py-2.5 px-3 rounded-xl border border-emerald-300 text-emerald-800 hover:bg-emerald-100 font-semibold text-xs transition-all text-center flex items-center justify-center space-x-1 cursor-pointer"
            >
              <RefreshCw className="w-3.5 h-3.5" />
              <span>{isIndonesian ? 'Kirim Ulang' : 'Resend'}</span>
            </button>
          </div>
        </div>
      ) : (
        /* Formulir Permintaan Reset */
        <form onSubmit={handleSubmit} className="space-y-4">
          <div>
            <label className="block text-xs font-semibold text-[#0D3222] mb-1.5" htmlFor="forgot-email">
              {isIndonesian ? 'Alamat Email Terdaftar' : 'Registered Email Address'}
            </label>
            <div className="relative group">
              <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#166554] transition-colors">
                <Mail className="w-4 h-4" />
              </div>
              <input
                id="forgot-email"
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="nama@email.com"
                className="w-full pl-10 pr-3.5 py-2.5 rounded-xl border border-stone-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-2 focus:ring-[#166554]/15 transition-all placeholder:text-stone-400 shadow-xs"
              />
            </div>
            <p className="text-[11px] text-[#2E5244]/80 mt-1.5 leading-relaxed">
              {isIndonesian 
                ? 'Kami akan mengirimkan instruksi bertanda tangan digital langsung ke email akun Anda.'
                : 'We will send a cryptographically signed reset link directly to your account email.'}
            </p>
          </div>

          {/* Tombol Kirim */}
          <button
            type="submit"
            disabled={isSubmitting}
            className="relative w-full py-2.5 px-4 rounded-xl bg-gradient-to-r from-[#166554] to-[#0D3222] hover:from-[#0D3222] hover:to-[#0D3222] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-all duration-200 shadow-md hover:shadow-lg active:scale-[0.98] disabled:opacity-50 border border-[#2EAF90]/30 overflow-hidden group cursor-pointer"
          >
            {/* Shimmer sweep effect */}
            <div className="absolute inset-0 w-1/3 h-full bg-gradient-to-r from-transparent via-white/20 to-transparent -skew-x-12 -translate-x-full group-hover:animate-shimmer pointer-events-none" />

            {isSubmitting ? (
              <>
                <Loader2 className="w-4 h-4 animate-spin text-[#2EAF90]" />
                <span>{isIndonesian ? 'Mengirim Instruksi...' : 'Sending Instructions...'}</span>
              </>
            ) : (
              <>
                <Send className="w-4 h-4 text-[#2EAF90] group-hover:translate-x-0.5 transition-transform" />
                <span>{isIndonesian ? 'Kirim Tautan Pemulihan' : 'Send Recovery Link'}</span>
              </>
            )}
          </button>
        </form>
      )}

      {/* Footer Navigasi */}
      <div className="text-center pt-2 border-t border-[#FAF7F0]">
        <p className="text-xs text-[#2E5244]">
          {isIndonesian ? 'Ingat kata sandi Anda?' : 'Remember your password?'}{' '}
          <button
            type="button"
            onClick={onNavigateToLogin}
            className="font-bold text-[#166554] hover:text-[#0D3222] hover:underline transition-colors cursor-pointer"
          >
            {isIndonesian ? 'Masuk ke Akun' : 'Sign In'}
          </button>
        </p>
      </div>
    </div>
  );
}
