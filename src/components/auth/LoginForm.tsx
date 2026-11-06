import React, { useState } from 'react';
import { Eye, EyeOff, LogIn, AlertCircle, Loader2, ShieldAlert } from 'lucide-react';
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
  const { signIn, error: authContextError, clearError } = useAuth();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [rememberMe, setRememberMe] = useState(true);
  const [localError, setLocalError] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isSessionLocked] = useState(() => {
    try {
      return sessionStorage.getItem('maktabah_session_locked') === 'true';
    } catch {
      return false;
    }
  });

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
      } else {
        try {
          sessionStorage.removeItem('maktabah_session_locked');
          sessionStorage.removeItem('maktabah_lock_reason');
        } catch {}
      }
    } finally {
      setIsSubmitting(false);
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

      {isSessionLocked && (
        <div className="p-3.5 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-900 text-xs space-y-1">
          <div className="flex items-start space-x-2">
            <ShieldAlert className="w-4 h-4 shrink-0 mt-0.5 text-[#174B35]" />
            <div className="space-y-0.5">
              <p className="font-semibold text-[#174B35]">Kunci Keamanan Sesi Aktif</p>
              <p className="text-[11px] text-emerald-800 leading-snug">
                Anda telah meninggalkan tab atau aplikasi sebelumnya. Demi keamanan akses naskah dan privasi akun, silakan masuk kembali dengan email dan kata sandi Anda.
              </p>
            </div>
          </div>
        </div>
      )}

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
