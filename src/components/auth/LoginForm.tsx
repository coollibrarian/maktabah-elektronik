import React, { useState } from 'react';
import { 
  Eye, 
  EyeOff, 
  LogIn, 
  AlertCircle, 
  Loader2, 
  ShieldAlert, 
  Mail, 
  Lock, 
  ArrowLeft,
  Sparkles,
  Check
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { validateEmail, validatePassword } from '../../lib/auth-validation';

interface LoginFormProps {
  onNavigateToRegister: () => void;
  onNavigateToForgotPassword: () => void;
  onNavigateToWelcome?: () => void;
}

export function LoginForm({
  onNavigateToRegister,
  onNavigateToForgotPassword,
  onNavigateToWelcome
}: LoginFormProps) {
  const { signIn, error: authContextError, clearError } = useAuth();
  const { isIndonesian } = useLanguage();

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
  const [lockReason] = useState(() => {
    try {
      return sessionStorage.getItem('maktabah_lock_reason') || 'browser_closed';
    } catch {
      return 'browser_closed';
    }
  });

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    clearError();

    const emailCheck = validateEmail(email);
    if (!emailCheck.isValid) {
      setLocalError(emailCheck.error || (isIndonesian ? 'Format email tidak valid.' : 'Invalid email format.'));
      return;
    }

    const passCheck = validatePassword(password);
    if (!passCheck.isValid) {
      setLocalError(passCheck.error || (isIndonesian ? 'Kata sandi wajib diisi.' : 'Password is required.'));
      return;
    }

    setIsSubmitting(true);
    try {
      // Pasang bendera transisi SEBELUM memanggil signIn agar siap saat auth listener memicu render ulang
      try {
        sessionStorage.setItem('maktabah_login_transition', 'true');
      } catch {}

      const res = await signIn(email, password);
      if (!res.success) {
        try {
          sessionStorage.removeItem('maktabah_login_transition');
        } catch {}
        setLocalError(res.error || (isIndonesian ? 'Email atau kata sandi salah.' : 'Incorrect email or password.'));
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
      setResendStatus(isIndonesian ? 'Masukkan alamat email Anda terlebih dahulu.' : 'Please enter your email first.');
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
        setResendStatus(`${isIndonesian ? 'Gagal mengirim' : 'Failed to send'}: ${error.message}`);
      } else {
        setResendStatus(isIndonesian ? 'Tautan konfirmasi baru telah dikirimkan ke email Anda.' : 'New confirmation link sent to your email.');
      }
    } catch {
      setResendStatus(isIndonesian ? 'Gagal mengirim email konfirmasi.' : 'Failed to send confirmation email.');
    } finally {
      setIsResending(false);
    }
  };

  return (
    <div className="space-y-5 animate-in fade-in-50 duration-500">
      {/* Bar Atas: Tombol Kembali & Toggle Bahasa Cepat */}
      <div className="flex items-center justify-between pb-2 border-b border-[#FAF7F0]">
        {onNavigateToWelcome ? (
          <button
            type="button"
            onClick={onNavigateToWelcome}
            className="inline-flex items-center space-x-1.5 text-xs font-semibold text-[#2E5244] hover:text-[#166554] transition-colors group cursor-pointer"
          >
            <ArrowLeft className="w-3.5 h-3.5 transition-transform group-hover:-translate-x-1" />
            <span>{isIndonesian ? 'Beranda' : 'Home'}</span>
          </button>
        ) : (
          <div />
        )}

        <LanguageSwitcher />
      </div>

      {/* Header Form */}
      <div>
        <div className="flex items-center space-x-2">
          <h2 className="text-2xl font-bold text-[#166554] tracking-tight">
            {isIndonesian ? 'Masuk ke Akun' : 'Sign In to Account'}
          </h2>
          <span className="w-2 h-2 rounded-full bg-[#2EAF90] animate-pulse" />
        </div>
        <p className="text-xs text-[#2E5244] mt-1 leading-relaxed">
          {isIndonesian 
            ? 'Masukkan email dan kata sandi Anda untuk mengakses katalog perpustakaan terlindung.' 
            : 'Enter your email and password to access the protected library catalog.'}
        </p>
      </div>

      {/* Session Locked Notice */}
      {isSessionLocked && (
        <div className="p-3.5 rounded-2xl bg-emerald-50/80 border border-emerald-200 text-emerald-900 text-xs space-y-1 shadow-xs">
          <div className="flex items-start space-x-2.5">
            <ShieldAlert className="w-4 h-4 shrink-0 mt-0.5 text-[#166554]" />
            <div className="space-y-0.5">
              <p className="font-bold text-[#166554]">
                {isIndonesian ? 'Kunci Keamanan Sesi Aktif' : 'Active Session Lock'}
              </p>
              <p className="text-[11px] text-emerald-800 leading-snug">
                {lockReason === 'tab_timeout_2m'
                  ? (isIndonesian
                      ? 'Anda berpindah tab selama 2 menit atau lebih. Demi keamanan akun, silakan masuk kembali.'
                      : 'You switched tabs for 2 minutes or longer. For account security, please sign back in.')
                  : (isIndonesian 
                      ? 'Sesi ditutup saat keluar dari browser atau aplikasi. Silakan masuk kembali untuk memulihkan akses.'
                      : 'Your session ended when exiting the browser or app. Please sign back in to restore access.')}
              </p>
            </div>
          </div>
        </div>
      )}

      {/* Error Notice */}
      {activeError && (
        <div className="p-3.5 rounded-2xl bg-amber-50/90 border border-amber-200 text-amber-900 text-xs space-y-2 shadow-xs">
          <div className="flex items-start space-x-2.5">
            <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
            <div className="space-y-1">
              <p className="font-bold">
                {isUnconfirmed 
                  ? (isIndonesian ? 'Email Belum Dikonfirmasi' : 'Email Not Confirmed') 
                  : (isIndonesian ? 'Gagal Masuk' : 'Authentication Failed')}
              </p>
              <p className="leading-snug text-[11px] text-amber-800">
                {isUnconfirmed 
                  ? (isIndonesian 
                      ? 'Akun Anda memerlukan konfirmasi email sebelum dapat masuk. Silakan periksa inbox email Anda, atau klik tombol di bawah untuk mengirim ulang.'
                      : 'Your account requires email confirmation before signing in. Please check your inbox or click below to resend.')
                  : activeError}
              </p>
            </div>
          </div>

          {isUnconfirmed && (
            <div className="pt-2 border-t border-amber-200/60 flex items-center justify-between">
              <button
                type="button"
                onClick={handleResendConfirmation}
                disabled={isResending}
                className="text-xs font-bold text-[#166554] hover:underline flex items-center space-x-1"
              >
                <span>{isResending ? (isIndonesian ? 'Mengirim...' : 'Sending...') : (isIndonesian ? 'Kirim Ulang Email Konfirmasi' : 'Resend Confirmation Email')}</span>
              </button>
              {resendStatus && (
                <span className="text-[10px] text-emerald-800 font-medium">{resendStatus}</span>
              )}
            </div>
          )}
        </div>
      )}

      {/* Formulir Login */}
      <form onSubmit={handleSubmit} className="space-y-4">
        {/* Field Email dengan Icon & Micro-Interaction */}
        <div>
          <label className="block text-xs font-semibold text-[#0D3222] mb-1.5" htmlFor="login-email">
            {isIndonesian ? 'Alamat Email' : 'Email Address'}
          </label>
          <div className="relative group">
            <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#166554] transition-colors">
              <Mail className="w-4 h-4" />
            </div>
            <input
              id="login-email"
              type="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="nama@email.com"
              className="w-full pl-10 pr-3.5 py-2.5 rounded-xl border border-stone-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-2 focus:ring-[#166554]/15 transition-all placeholder:text-stone-400 shadow-xs"
            />
          </div>
        </div>

        {/* Field Kata Sandi dengan Icon, Toggle Show/Hide, dan Link Lupa Sandi */}
        <div>
          <div className="flex items-center justify-between mb-1.5">
            <label className="block text-xs font-semibold text-[#0D3222]" htmlFor="login-password">
              {isIndonesian ? 'Kata Sandi' : 'Password'}
            </label>
            <button
              type="button"
              onClick={onNavigateToForgotPassword}
              className="text-xs font-medium text-[#166554] hover:text-[#0D3222] hover:underline transition-colors"
            >
              {isIndonesian ? 'Lupa Kata Sandi?' : 'Forgot Password?'}
            </button>
          </div>
          <div className="relative group">
            <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#166554] transition-colors">
              <Lock className="w-4 h-4" />
            </div>
            <input
              id="login-password"
              type={showPassword ? 'text' : 'password'}
              required
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full pl-10 pr-10 py-2.5 rounded-xl border border-stone-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-2 focus:ring-[#166554]/15 transition-all placeholder:text-stone-400 shadow-xs"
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

        {/* Checkbox Ingat Sesi */}
        <div className="flex items-center justify-between py-1">
          <label className="flex items-center space-x-2 cursor-pointer select-none">
            <input
              id="remember-me"
              type="checkbox"
              checked={rememberMe}
              onChange={(e) => setRememberMe(e.target.checked)}
              className="w-4 h-4 rounded text-[#166554] border-stone-300 focus:ring-[#166554] transition-all accent-[#166554]"
            />
            <span className="text-xs text-[#2E5244]">
              {isIndonesian ? 'Ingat sesi masuk saya' : 'Remember my session'}
            </span>
          </label>
        </div>

        {/* Tombol Submit dengan Efek Shimmer & Tactile Feedback */}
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
              <span>{isIndonesian ? 'Memverifikasi Akses...' : 'Verifying Access...'}</span>
            </>
          ) : (
            <>
              <LogIn className="w-4 h-4 text-[#2EAF90] group-hover:translate-x-0.5 transition-transform" />
              <span>{isIndonesian ? 'Masuk Sekarang' : 'Sign In Now'}</span>
            </>
          )}
        </button>
      </form>

      {/* Link Registrasi Baru */}
      <div className="text-center pt-2 border-t border-[#FAF7F0]">
        <p className="text-xs text-[#2E5244]">
          {isIndonesian ? 'Belum memiliki akun?' : "Don't have an account?"}{' '}
          <button
            type="button"
            onClick={onNavigateToRegister}
            className="font-bold text-[#166554] hover:text-[#0D3222] hover:underline transition-colors cursor-pointer"
          >
            {isIndonesian ? 'Daftar Pemustaka Baru' : 'Register New Member'}
          </button>
        </p>
      </div>
    </div>
  );
}
