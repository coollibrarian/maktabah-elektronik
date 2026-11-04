import React, { useState } from 'react';
import { Eye, EyeOff, LogIn, AlertCircle, Loader2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { validateEmail, validatePassword } from '../../lib/auth-validation';

interface LoginFormProps {
  onNavigateToRegister: () => void;
  onNavigateToForgotPassword: () => void;
}

export function LoginForm({
  onNavigateToRegister,
  onNavigateToForgotPassword
}: LoginFormProps) {
  const { signIn, signInWithGoogle, error: authContextError, clearError } = useAuth();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [rememberMe, setRememberMe] = useState(true);
  const [localError, setLocalError] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isGoogleSubmitting, setIsGoogleSubmitting] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    clearError();

    const emailCheck = validateEmail(email);
    if (!emailCheck.isValid) {
      setLocalError(emailCheck.error || 'Format email tidak valid.');
      return;
    }

    const passCheck = validatePassword(password);
    if (!passCheck.isValid) {
      setLocalError(passCheck.error || 'Password wajib diisi.');
      return;
    }

    setIsSubmitting(true);
    try {
      const res = await signIn(email, password);
      if (!res.success) {
        setLocalError(res.error || 'Email atau password salah.');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleGoogleSignIn = async () => {
    setLocalError(null);
    clearError();
    setIsGoogleSubmitting(true);
    try {
      const res = await signInWithGoogle();
      if (!res.success) {
        setLocalError(res.error || 'Gagal memulai login dengan Google.');
      }
    } finally {
      setIsGoogleSubmitting(false);
    }
  };

  const activeError = localError || authContextError;
  const isUnconfirmed = activeError?.toLowerCase().includes('email not confirmed');
  const [resendStatus, setResendStatus] = useState<string | null>(null);
  const [isResending, setIsResending] = useState(false);

  const handleResendConfirmation = async () => {
    if (!email.trim()) {
      setResendStatus('Masukkan alamat email Anda terlebih dahulu.');
      return;
    }
    setIsResending(true);
    setResendStatus(null);
    try {
      const { getSupabaseClient } = await import('../../lib/supabase');
      const supabase = getSupabaseClient();
      if (!supabase) return;
      const { error } = await supabase.auth.resend({
        type: 'signup',
        email: email.trim()
      });
      if (error) {
        setResendStatus(`Gagal mengirim: ${error.message}`);
      } else {
        setResendStatus('Tautan konfirmasi baru telah dikirimkan ke email Anda.');
      }
    } catch (err) {
      setResendStatus('Gagal mengirim email konfirmasi.');
    } finally {
      setIsResending(false);
    }
  };

  return (
    <div className="space-y-5">
      <div>
        <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Masuk ke Akun</h2>
        <p className="text-xs text-[#594A3B] mt-1">
          Masukkan email dan kata sandi Anda untuk mengakses katalog perpustakaan.
        </p>
      </div>

      {activeError && (
        <div className="p-3.5 rounded-xl bg-amber-50 border border-amber-200 text-amber-900 text-xs space-y-2">
          <div className="flex items-start space-x-2">
            <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
            <div className="space-y-1">
              <p className="font-semibold">
                {isUnconfirmed ? 'Email Belum Dikonfirmasi' : 'Gagal Masuk'}
              </p>
              <p className="leading-snug text-[11px] text-amber-800">
                {isUnconfirmed 
                  ? 'Akun Anda memerlukan konfirmasi email sebelum dapat masuk. Silakan periksa inbox email Anda, atau klik tombol di bawah untuk mengirim ulang.'
                  : activeError}
              </p>
            </div>
          </div>

          {isUnconfirmed && (
            <div className="pt-1 border-t border-amber-200/60 flex items-center justify-between">
              <button
                type="button"
                onClick={handleResendConfirmation}
                disabled={isResending}
                className="text-xs font-bold text-[#174B35] hover:underline flex items-center space-x-1"
              >
                <span>{isResending ? 'Mengirim...' : 'Kirim Ulang Email Konfirmasi'}</span>
              </button>
              {resendStatus && (
                <span className="text-[10px] text-emerald-800 font-medium">{resendStatus}</span>
              )}
            </div>
          )}
        </div>
      )}

      <form onSubmit={handleSubmit} className="space-y-4">
        <div>
          <label className="block text-xs font-semibold text-[#211E19] mb-1.5" htmlFor="login-email">
            Alamat Email
          </label>
          <input
            id="login-email"
            type="email"
            required
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            placeholder="nama@email.com"
            className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all placeholder:text-gray-400"
          />
        </div>

        <div>
          <div className="flex items-center justify-between mb-1.5">
            <label className="block text-xs font-semibold text-[#211E19]" htmlFor="login-password">
              Kata Sandi
            </label>
            <button
              type="button"
              onClick={onNavigateToForgotPassword}
              className="text-xs font-medium text-[#174B35] hover:underline"
            >
              Lupa Kata Sandi?
            </button>
          </div>
          <div className="relative">
            <input
              id="login-password"
              type={showPassword ? 'text' : 'password'}
              required
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all pr-10 placeholder:text-gray-400"
            />
            <button
              type="button"
              onClick={() => setShowPassword(!showPassword)}
              className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-[#174B35] focus:outline-none"
              aria-label={showPassword ? 'Sembunyikan password' : 'Tampilkan password'}
            >
              {showPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
            </button>
          </div>
        </div>

        <div className="flex items-center">
          <input
            id="remember-me"
            type="checkbox"
            checked={rememberMe}
            onChange={(e) => setRememberMe(e.target.checked)}
            className="w-3.5 h-3.5 rounded text-[#174B35] border-gray-300 focus:ring-[#174B35]"
          />
          <label htmlFor="remember-me" className="ml-2 block text-xs text-[#594A3B]">
            Ingat sesi masuk saya
          </label>
        </div>

        <button
          type="submit"
          disabled={isSubmitting}
          className="w-full py-2.5 px-4 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-all shadow-md disabled:opacity-50"
        >
          {isSubmitting ? (
            <>
              <Loader2 className="w-4 h-4 animate-spin" />
              <span>Memverifikasi...</span>
            </>
          ) : (
            <>
              <LogIn className="w-4 h-4" />
              <span>Masuk Sekarang</span>
            </>
          )}
        </button>
      </form>

      <div className="relative flex py-1 items-center">
        <div className="flex-grow border-t border-gray-200"></div>
        <span className="flex-shrink mx-3 text-[11px] text-[#594A3B] uppercase font-semibold">atau</span>
        <div className="flex-grow border-t border-gray-200"></div>
      </div>

      <button
        type="button"
        onClick={handleGoogleSignIn}
        disabled={isGoogleSubmitting}
        className="w-full py-2.5 px-4 rounded-xl border border-gray-200 bg-white hover:bg-gray-50 text-xs font-semibold text-[#211E19] flex items-center justify-center space-x-2 transition-all shadow-sm disabled:opacity-50"
      >
        <svg className="w-4 h-4" viewBox="0 0 24 24">
          <path
            fill="#4285F4"
            d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"
          />
          <path
            fill="#34A853"
            d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"
          />
          <path
            fill="#FBBC05"
            d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z"
          />
          <path
            fill="#EA4335"
            d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z"
          />
        </svg>
        <span>Masuk dengan Google</span>
      </button>

      <div className="text-center pt-2">
        <p className="text-xs text-[#594A3B]">
          Belum memiliki akun?{' '}
          <button
            type="button"
            onClick={onNavigateToRegister}
            className="font-bold text-[#174B35] hover:underline"
          >
            Daftar Pemustaka Baru
          </button>
        </p>
      </div>
    </div>
  );
}
