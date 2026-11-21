import React, { useState } from 'react';
import { 
  Eye, 
  EyeOff, 
  LogIn, 
  AlertCircle, 
  AlertTriangle,
  Loader2, 
  ShieldAlert, 
  Mail, 
  Lock, 
  ArrowLeft,
  X
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { validateEmail, validatePassword } from '../../lib/auth-validation';
import { preloadLoginTransitionVideo } from '../../lib/loginTransitionPreload';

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
  const { signIn, error: authContextError, clearError, deviceNotice, clearDeviceNotice } = useAuth();
  const { isIndonesian } = useLanguage();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [localError, setLocalError] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    clearError();
    clearDeviceNotice();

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
      // Pasang bendera transisi & pastikan preload video berjalan paralel saat kredensial diverifikasi
      try {
        sessionStorage.setItem('maktabah_login_transition', 'true');
      } catch {}
      void preloadLoginTransitionVideo();

      const res = await signIn(email, password);
      if (!res.success) {
        try {
          sessionStorage.removeItem('maktabah_login_transition');
        } catch {}
        if (!res.blockedByOtherDevice) {
          setLocalError(res.error || (isIndonesian ? 'Email atau kata sandi salah.' : 'Incorrect email or password.'));
        }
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
    <div className="space-y-5">
      {/* Bar Atas: Tombol Kembali & Toggle Bahasa Cepat */}
      <div className="flex items-center justify-between pb-3 border-b border-[#2EAF90]/15">
        {onNavigateToWelcome ? (
          <button
            type="button"
            onClick={onNavigateToWelcome}
            className="inline-flex items-center space-x-1.5 text-xs font-semibold text-[#2E5244] hover:text-[#166554] transition-colors duration-150 cursor-pointer"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span>{isIndonesian ? 'Beranda' : 'Home'}</span>
          </button>
        ) : (
          <div />
        )}

        <LanguageSwitcher />
      </div>

      {/* Header Form */}
      <div>
        <h2 className="text-2xl font-bold text-[#0D3222] tracking-tight">
          {isIndonesian ? 'Masuk ke Akun' : 'Sign In to Account'}
        </h2>
        <p className="text-xs text-[#2E5244] mt-1 leading-relaxed">
          {isIndonesian 
            ? 'Masukkan email dan kata sandi Anda untuk mengakses katalog perpustakaan terlindung.' 
            : 'Enter your email and password to access the protected library catalog.'}
        </p>
      </div>

      {/* Notifikasi Bar Keamanan Login Perangkat Ganda */}
      {deviceNotice === 'intrusion_kicked' && (
        <div
          role="alert"
          aria-live="assertive"
          className="p-3.5 rounded-xl bg-rose-50/95 border border-rose-200 text-rose-950 text-xs shadow-xs"
        >
          <div className="flex items-start justify-between gap-2.5">
            <div className="flex items-start gap-2.5">
              <ShieldAlert className="w-4 h-4 shrink-0 mt-0.5 text-rose-600" />
              <div className="space-y-1">
                <p className="font-bold text-rose-900">
                  {isIndonesian ? 'Peringatan Keamanan Akun' : 'Account Security Alert'}
                </p>
                <p className="text-[11px] font-medium text-rose-900 leading-relaxed">
                  {isIndonesian
                    ? 'Ada upaya mencoba masuk akunmu. Silahkan login kembali atau ganti password.'
                    : 'There was an attempt to sign in to your account. Please sign in again or change your password.'}
                </p>
                <p className="text-[11px] text-rose-800/90 leading-snug">
                  {isIndonesian
                    ? 'Rekomendasi: Segera ganti password Anda setelah masuk untuk menjaga keamanan akun.'
                    : 'Recommendation: Please change your password immediately after signing in to keep your account secure.'}
                </p>
              </div>
            </div>
            <button
              type="button"
              onClick={clearDeviceNotice}
              aria-label={isIndonesian ? 'Tutup notifikasi' : 'Dismiss notification'}
              title={isIndonesian ? 'Tutup notifikasi' : 'Dismiss notification'}
              className="shrink-0 min-h-[36px] min-w-[36px] -mt-1 -mr-1 rounded-lg flex items-center justify-center text-rose-700 hover:text-rose-950 hover:bg-rose-100/80 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-rose-400 transition-colors cursor-pointer"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        </div>
      )}

      {deviceNotice === 'blocked_other_device' && (
        <div
          role="alert"
          aria-live="assertive"
          className="p-3.5 rounded-xl bg-amber-50/95 border border-amber-200 text-amber-950 text-xs shadow-xs"
        >
          <div className="flex items-start justify-between gap-2.5">
            <div className="flex items-start gap-2.5">
              <AlertTriangle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
              <div className="space-y-1">
                <p className="font-bold text-amber-900">
                  {isIndonesian ? 'Login Dibatalkan' : 'Sign In Blocked'}
                </p>
                <p className="text-[11px] font-medium text-amber-900 leading-relaxed">
                  {isIndonesian
                    ? 'Akun ini sudah login di device lain.'
                    : 'This account is already logged in on another device.'}
                </p>
              </div>
            </div>
            <button
              type="button"
              onClick={clearDeviceNotice}
              aria-label={isIndonesian ? 'Tutup notifikasi' : 'Dismiss notification'}
              title={isIndonesian ? 'Tutup notifikasi' : 'Dismiss notification'}
              className="shrink-0 min-h-[36px] min-w-[36px] -mt-1 -mr-1 rounded-lg flex items-center justify-center text-amber-700 hover:text-amber-950 hover:bg-amber-100/80 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-amber-400 transition-colors cursor-pointer"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        </div>
      )}

      {deviceNotice === 'inactivity_14d' && (
        <div
          role="alert"
          aria-live="polite"
          className="p-3.5 rounded-xl bg-emerald-50/90 border border-emerald-200 text-emerald-950 text-xs shadow-xs"
        >
          <div className="flex items-start justify-between gap-2.5">
            <div className="flex items-start gap-2.5">
              <ShieldAlert className="w-4 h-4 shrink-0 mt-0.5 text-[#166554]" />
              <div className="space-y-1">
                <p className="font-bold text-[#166554]">
                  {isIndonesian
                    ? 'Sesi Berakhir (14 Hari Tidak Aktif)'
                    : 'Session Expired (14 Days Inactive)'}
                </p>
                <p className="text-[11px] text-emerald-900 leading-snug">
                  {isIndonesian
                    ? 'Akun Anda tidak aktif selama 14 hari berturut-turut sehingga sesi keluar otomatis demi keamanan. Silakan masuk kembali.'
                    : 'Your account was inactive for 14 consecutive days, so your session was signed out for security. Please sign in again.'}
                </p>
              </div>
            </div>
            <button
              type="button"
              onClick={clearDeviceNotice}
              aria-label={isIndonesian ? 'Tutup notifikasi' : 'Dismiss notification'}
              title={isIndonesian ? 'Tutup notifikasi' : 'Dismiss notification'}
              className="shrink-0 min-h-[36px] min-w-[36px] -mt-1 -mr-1 rounded-lg flex items-center justify-center text-emerald-700 hover:text-emerald-950 hover:bg-emerald-100/80 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-emerald-400 transition-colors cursor-pointer"
            >
              <X className="w-4 h-4" />
            </button>
          </div>
        </div>
      )}

      {/* Error Notice */}
      {activeError && (
        <div className="p-3.5 rounded-xl bg-amber-50/90 border border-amber-200 text-amber-900 text-xs space-y-2">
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
                className="text-xs font-bold text-[#166554] hover:underline flex items-center space-x-1 cursor-pointer"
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
        {/* Field Email */}
        <div>
          <label className="block text-xs font-semibold text-[#0D3222] mb-1.5" htmlFor="login-email">
            {isIndonesian ? 'Alamat Email' : 'Email Address'}
          </label>
          <div className="relative group">
            <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400 group-focus-within:text-[#166554] transition-colors duration-150">
              <Mail className="w-4 h-4" />
            </div>
            <input
              id="login-email"
              name="email"
              type="email"
              required
              autoComplete="username"
              spellCheck={false}
              enterKeyHint="next"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="nama@email.com"
              className="w-full pl-10 pr-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-[#2EAF90]/50 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/30 transition-colors duration-150 placeholder:text-gray-400"
            />
          </div>
        </div>

        {/* Field Kata Sandi */}
        <div>
          <div className="flex items-center justify-between mb-1.5">
            <label className="block text-xs font-semibold text-[#0D3222]" htmlFor="login-password">
              {isIndonesian ? 'Kata Sandi' : 'Password'}
            </label>
            <button
              type="button"
              onClick={onNavigateToForgotPassword}
              className="text-xs font-medium text-[#166554] hover:text-[#0D3222] hover:underline transition-colors cursor-pointer"
            >
              {isIndonesian ? 'Lupa Kata Sandi?' : 'Forgot Password?'}
            </button>
          </div>
          <div className="relative group">
            <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400 group-focus-within:text-[#166554] transition-colors duration-150">
              <Lock className="w-4 h-4" />
            </div>
            <input
              id="login-password"
              name="password"
              type={showPassword ? 'text' : 'password'}
              required
              autoComplete="current-password"
              enterKeyHint="done"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full pl-10 pr-10 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] bg-[#FAF7F0] hover:border-[#2EAF90]/50 focus:bg-white focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]/30 transition-colors duration-150 placeholder:text-gray-400"
            />
            <button
              type="button"
              onClick={() => setShowPassword(!showPassword)}
              className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-[#166554] focus:outline-none p-1 rounded-md transition-colors cursor-pointer"
              aria-label={showPassword ? 'Sembunyikan password' : 'Tampilkan password'}
            >
              {showPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
            </button>
          </div>
        </div>

        {/* Tombol Submit */}
        <button
          type="submit"
          disabled={isSubmitting}
          className="w-full py-2.5 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-colors duration-150 disabled:opacity-50 cursor-pointer"
        >
          {isSubmitting ? (
            <>
              <Loader2 className="w-4 h-4 animate-spin text-[#2EAF90]" />
              <span>{isIndonesian ? 'Memverifikasi Akses...' : 'Verifying Access...'}</span>
            </>
          ) : (
            <>
              <LogIn className="w-4 h-4 text-[#2EAF90]" />
              <span>{isIndonesian ? 'Masuk Sekarang' : 'Sign In Now'}</span>
            </>
          )}
        </button>
      </form>

      {/* Link Registrasi Baru */}
      <div className="text-center pt-3 border-t border-[#2EAF90]/15">
        <p className="text-xs text-[#2E5244]">
          {isIndonesian ? 'Belum memiliki akun?' : "Don't have an account?"}{' '}
          <button
            type="button"
            onClick={onNavigateToRegister}
            className="font-semibold text-[#166554] hover:text-[#0D3222] hover:underline transition-colors cursor-pointer"
          >
            {isIndonesian ? 'Daftar Pemustaka Baru' : 'Register New Member'}
          </button>
        </p>
      </div>
    </div>
  );
}
