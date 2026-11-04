import React, { useState } from 'react';
import { Eye, EyeOff, UserPlus, AlertCircle, CheckCircle2, Loader2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { validateRegistration } from '../../lib/auth-validation';

interface RegisterFormProps {
  onNavigateToLogin: () => void;
}

export function RegisterForm({ onNavigateToLogin }: RegisterFormProps) {
  const { signUp, error: authContextError, clearError } = useAuth();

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
      setLocalError(validation.error || 'Mohon lengkapi data formulir.');
      return;
    }

    setIsSubmitting(true);
    try {
      const res = await signUp(fullName, email, password);
      if (!res.success) {
        setLocalError(res.error || 'Pendaftaran gagal. Silakan coba kembali.');
      } else {
        setSuccessMessage(res.message || 'Pendaftaran berhasil. Silakan periksa email atau langsung masuk.');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const activeError = localError || authContextError;

  return (
    <div className="space-y-4">
      <div>
        <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Daftar Akun Pemustaka</h2>
        <p className="text-xs text-[#594A3B] mt-1">
          Daftarkan akun untuk menjelajahi ribuan naskah dan buku digital Maktabah.
        </p>
      </div>

      {activeError && (
        <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
          <span className="leading-snug">{activeError}</span>
        </div>
      )}

      {successMessage && (
        <div className="p-3 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-xs flex items-start space-x-2">
          <CheckCircle2 className="w-4 h-4 shrink-0 mt-0.5 text-emerald-600" />
          <div>
            <p className="font-semibold">{successMessage}</p>
            <button
              type="button"
              onClick={onNavigateToLogin}
              className="mt-2 text-xs font-bold text-[#174B35] underline"
            >
              Lanjutkan ke Halaman Masuk &rarr;
            </button>
          </div>
        </div>
      )}

      {!successMessage && (
        <form onSubmit={handleSubmit} className="space-y-3">
          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-fullname">
              Nama Lengkap
            </label>
            <input
              id="reg-fullname"
              type="text"
              required
              value={fullName}
              onChange={(e) => setFullName(e.target.value)}
              placeholder="Contoh: Ahmad Al-Farisi"
              className="w-full px-3.5 py-2 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all placeholder:text-gray-400"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-email">
              Alamat Email
            </label>
            <input
              id="reg-email"
              type="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="nama@email.com"
              className="w-full px-3.5 py-2 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all placeholder:text-gray-400"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-password">
              Kata Sandi (Minimal 8 Karakter)
            </label>
            <div className="relative">
              <input
                id="reg-password"
                type={showPassword ? 'text' : 'password'}
                required
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="••••••••"
                className="w-full px-3.5 py-2 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all pr-10 placeholder:text-gray-400"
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

          <div>
            <label className="block text-xs font-semibold text-[#211E19] mb-1" htmlFor="reg-confirm-password">
              Konfirmasi Kata Sandi
            </label>
            <input
              id="reg-confirm-password"
              type={showPassword ? 'text' : 'password'}
              required
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              placeholder="••••••••"
              className="w-full px-3.5 py-2 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-[#F5F0E6]/30 focus:bg-white focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] transition-all placeholder:text-gray-400"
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
                  <span>Mendaftarkan Akun...</span>
                </>
              ) : (
                <>
                  <UserPlus className="w-4 h-4" />
                  <span>Buat Akun Pemustaka</span>
                </>
              )}
            </button>
          </div>
        </form>
      )}

      <div className="text-center pt-2">
        <p className="text-xs text-[#594A3B]">
          Sudah memiliki akun?{' '}
          <button
            type="button"
            onClick={onNavigateToLogin}
            className="font-bold text-[#174B35] hover:underline"
          >
            Masuk ke Akun
          </button>
        </p>
      </div>
    </div>
  );
}
