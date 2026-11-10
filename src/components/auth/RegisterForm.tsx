import React, { useState } from 'react';
import { 
  Eye, 
  EyeOff, 
  UserPlus, 
  AlertCircle, 
  CheckCircle2, 
  Loader2, 
  User, 
  Mail, 
  Lock, 
  ArrowLeft,
  ShieldCheck,
  Check
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { validateRegistration } from '../../lib/auth-validation';

interface RegisterFormProps {
  onNavigateToLogin: () => void;
  onNavigateToWelcome?: () => void;
}

export function RegisterForm({ onNavigateToLogin, onNavigateToWelcome }: RegisterFormProps) {
  const { signUp, error: authContextError, clearError } = useAuth();
  const { isIndonesian } = useLanguage();

  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [localError, setLocalError] = useState<string | null>(null);
  const [successMessage, setSuccessMessage] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    setSuccessMessage(null);
    clearError();

    const validation = validateRegistration(fullName, email, password, confirmPassword);
    if (!validation.isValid) {
      setLocalError(validation.error || (isIndonesian ? 'Mohon lengkapi data formulir dengan benar.' : 'Please complete the form properly.'));
      return;
    }

    setIsSubmitting(true);
    try {
      const res = await signUp(fullName, email, password);
      if (!res.success) {
        setLocalError(res.error || (isIndonesian ? 'Pendaftaran gagal. Silakan coba kembali.' : 'Registration failed. Please try again.'));
      } else {
        setSuccessMessage(res.message || (isIndonesian ? 'Pendaftaran berhasil. Silakan periksa email atau langsung masuk.' : 'Registration successful. Please check your email or proceed to log in.'));
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;
  const isPasswordMatch = password.length > 0 && confirmPassword.length > 0 && password === confirmPassword;

  return (
    <div className="space-y-4 animate-in fade-in-50 duration-500">
      {/* Bar Atas: Tombol Kembali & Toggle Bahasa */}
      <div className="flex items-center justify-between pb-2 border-b border-[#F5F0E6]">
        {onNavigateToWelcome ? (
          <button
            type="button"
            onClick={onNavigateToWelcome}
            className="inline-flex items-center space-x-1.5 text-xs font-semibold text-[#594A3B] hover:text-[#174B35] transition-colors group cursor-pointer"
          >
            <ArrowLeft className="w-3.5 h-3.5 transition-transform group-hover:-translate-x-1" />
            <span>{isIndonesian ? 'Beranda' : 'Home'}</span>
          </button>
        ) : (
          <button
            type="button"
            onClick={onNavigateToLogin}
            className="inline-flex items-center space-x-1.5 text-xs font-semibold text-[#594A3B] hover:text-[#174B35] transition-colors group cursor-pointer"
          >
            <ArrowLeft className="w-3.5 h-3.5 transition-transform group-hover:-translate-x-1" />
            <span>{isIndonesian ? 'Ke Login' : 'Back to Login'}</span>
          </button>
        )}

        <LanguageSwitcher />
      </div>

      {/* Header Form */}
      <div>
        <div className="flex items-center space-x-2">
          <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">
            {isIndonesian ? 'Daftar Akun Pemustaka' : 'Register Member Account'}
          </h2>
          <span className="w-2 h-2 rounded-full bg-[#D9B76A] animate-pulse" />
        </div>
        <p className="text-xs text-[#594A3B] mt-1 leading-relaxed">
          {isIndonesian 
            ? 'Daftarkan diri Anda untuk menjelajahi ribuan naskah klasik dan buku digital Maktabah.'
            : 'Register your account to explore thousands of classical manuscripts and digital books.'}
        </p>
      </div>

      {/* Error Alert */}
      {activeError && (
        <div className="p-3.5 rounded-2xl bg-amber-50/90 border border-amber-200 text-amber-900 text-xs flex items-start space-x-2.5 shadow-xs">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-amber-600" />
          <div className="space-y-0.5">
            <p className="font-bold">{isIndonesian ? 'Pendaftaran Belum Berhasil' : 'Registration Incomplete'}</p>
            <p className="leading-snug text-[11px] text-amber-800">{activeError}</p>
          </div>
        </div>
      )}

      {/* Success Notification */}
      {successMessage && (
        <div className="p-4 rounded-2xl bg-emerald-50/90 border border-emerald-200 text-emerald-900 text-xs space-y-3 shadow-xs">
          <div className="flex items-start space-x-2.5">
            <CheckCircle2 className="w-5 h-5 shrink-0 mt-0.5 text-emerald-600" />
            <div className="space-y-1">
              <p className="font-bold text-sm text-[#174B35]">
                {isIndonesian ? 'Akun Pemustaka Berhasil Didaftarkan!' : 'Member Account Created Successfully!'}
              </p>
              <p className="text-[11px] text-emerald-800 leading-relaxed">
                {successMessage}
              </p>
            </div>
          </div>
          <button
            type="button"
            onClick={onNavigateToLogin}
            className="w-full py-2.5 px-4 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center justify-center space-x-1.5 shadow-md transition-all cursor-pointer"
          >
            <span>{isIndonesian ? 'Lanjutkan ke Halaman Masuk' : 'Proceed to Sign In'}</span>
            <span>&rarr;</span>
          </button>
        </div>
      )}

      {/* Formulir Registrasi */}
      {!successMessage && (
        <form onSubmit={handleSubmit} className="space-y-3">
          {/* Input Nama Lengkap */}
          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-fullname">
              {isIndonesian ? 'Nama Lengkap' : 'Full Name'}
            </label>
            <div className="relative group">
              <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#174B35] transition-colors">
                <User className="w-4 h-4" />
              </div>
              <input
                id="reg-fullname"
                type="text"
                required
                value={fullName}
                onChange={(e) => setFullName(e.target.value)}
                placeholder={isIndonesian ? 'Contoh: Ahmad Al-Farisi' : 'e.g. Ahmad Al-Farisi'}
                className="w-full pl-10 pr-3.5 py-2 rounded-xl border border-stone-200 text-xs text-[#211E19] bg-[#FAF8F5] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-2 focus:ring-[#174B35]/15 transition-all placeholder:text-stone-400 shadow-xs"
              />
            </div>
          </div>

          {/* Input Alamat Email */}
          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-email">
              {isIndonesian ? 'Alamat Email' : 'Email Address'}
            </label>
            <div className="relative group">
              <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#174B35] transition-colors">
                <Mail className="w-4 h-4" />
              </div>
              <input
                id="reg-email"
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="nama@email.com"
                className="w-full pl-10 pr-3.5 py-2 rounded-xl border border-stone-200 text-xs text-[#211E19] bg-[#FAF8F5] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-2 focus:ring-[#174B35]/15 transition-all placeholder:text-stone-400 shadow-xs"
              />
            </div>
          </div>

          {/* Input Kata Sandi */}
          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-password">
              {isIndonesian ? 'Kata Sandi (Minimal 8 Karakter)' : 'Password (Min. 8 Characters)'}
            </label>
            <div className="relative group">
              <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#174B35] transition-colors">
                <Lock className="w-4 h-4" />
              </div>
              <input
                id="reg-password"
                type={showPassword ? 'text' : 'password'}
                required
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="••••••••"
                className="w-full pl-10 pr-10 py-2 rounded-xl border border-stone-200 text-xs text-[#211E19] bg-[#FAF8F5] hover:border-stone-300 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-2 focus:ring-[#174B35]/15 transition-all placeholder:text-stone-400 shadow-xs"
              />
              <button
                type="button"
                onClick={() => setShowPassword(!showPassword)}
                className="absolute right-3 top-1/2 -translate-y-1/2 text-stone-400 hover:text-[#174B35] focus:outline-none p-1 rounded-md transition-colors"
                aria-label={showPassword ? 'Sembunyikan password' : 'Tampilkan password'}
              >
                {showPassword ? <EyeOff className="w-4 h-4" /> : <Eye className="w-4 h-4" />}
              </button>
            </div>
          </div>

          {/* Input Konfirmasi Kata Sandi */}
          <div>
            <div className="flex items-center justify-between mb-1">
              <label className="block text-xs font-semibold text-[#211E19]" htmlFor="reg-confirm-password">
                {isIndonesian ? 'Konfirmasi Kata Sandi' : 'Confirm Password'}
              </label>
              {isPasswordMatch && (
                <span className="text-[10px] text-emerald-700 font-semibold flex items-center space-x-1">
                  <Check className="w-3 h-3 text-emerald-600" />
                  <span>{isIndonesian ? 'Cocok' : 'Matches'}</span>
                </span>
              )}
            </div>
            <div className="relative group">
              <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-stone-400 group-focus-within:text-[#174B35] transition-colors">
                <ShieldCheck className="w-4 h-4" />
              </div>
              <input
                id="reg-confirm-password"
                type={showPassword ? 'text' : 'password'}
                required
                value={confirmPassword}
                onChange={(e) => setConfirmPassword(e.target.value)}
                placeholder="••••••••"
                className={`w-full pl-10 pr-3.5 py-2 rounded-xl border text-xs text-[#211E19] bg-[#FAF8F5] hover:border-stone-300 focus:bg-white focus:outline-none transition-all placeholder:text-stone-400 shadow-xs ${
                  isPasswordMatch 
                    ? 'border-emerald-300 focus:border-emerald-600 focus:ring-2 focus:ring-emerald-500/15'
                    : 'border-stone-200 focus:border-[#174B35] focus:ring-2 focus:ring-[#174B35]/15'
                }`}
              />
            </div>
          </div>

          {/* Tombol Buat Akun dengan Shimmer & Tactile Feedback */}
          <div className="pt-2">
            <button
              type="submit"
              disabled={isSubmitting}
              className="relative w-full py-2.5 px-4 rounded-xl bg-gradient-to-r from-[#174B35] to-[#0E3825] hover:from-[#133F2D] hover:to-[#0A2619] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-all duration-200 shadow-md hover:shadow-lg active:scale-[0.98] disabled:opacity-50 border border-[#D9B76A]/30 overflow-hidden group cursor-pointer"
            >
              {/* Shimmer effect */}
              <div className="absolute inset-0 w-1/3 h-full bg-gradient-to-r from-transparent via-white/20 to-transparent -skew-x-12 -translate-x-full group-hover:animate-shimmer pointer-events-none" />

              {isSubmitting ? (
                <>
                  <Loader2 className="w-4 h-4 animate-spin text-[#D9B76A]" />
                  <span>{isIndonesian ? 'Mendaftarkan Akun...' : 'Registering Account...'}</span>
                </>
              ) : (
                <>
                  <UserPlus className="w-4 h-4 text-[#D9B76A] group-hover:scale-110 transition-transform" />
                  <span>{isIndonesian ? 'Buat Akun Pemustaka' : 'Create Member Account'}</span>
                </>
              )}
            </button>
          </div>
        </form>
      )}

      {/* Link Kembali ke Login */}
      <div className="text-center pt-2 border-t border-[#F5F0E6]">
        <p className="text-xs text-[#594A3B]">
          {isIndonesian ? 'Sudah memiliki akun?' : 'Already have an account?'}{' '}
          <button
            type="button"
            onClick={onNavigateToLogin}
            className="font-bold text-[#174B35] hover:text-[#0E3825] hover:underline transition-colors cursor-pointer"
          >
            {isIndonesian ? 'Masuk ke Akun' : 'Sign In to Account'}
          </button>
        </p>
      </div>
    </div>
  );
}
