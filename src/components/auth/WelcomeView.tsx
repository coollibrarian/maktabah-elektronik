import React from 'react';
import { LogIn, UserPlus, ShieldCheck, BookOpen, Award } from 'lucide-react';
import { AuthCardLayout } from './AuthCardLayout';
import { Login3DVisual } from './Login3DVisual';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';
import { PWAInstallButton } from '../common/PWAInstallButton';

interface WelcomeViewProps {
  onGoToLogin: () => void;
  onGoToRegister: () => void;
}

export function WelcomeView({ onGoToLogin, onGoToRegister }: WelcomeViewProps) {
  const { isIndonesian } = useLanguage();

  return (
    <AuthCardLayout
      rightBadgeText={isIndonesian ? "Pusat Naskah & E-Book Terkurasi" : "Curated Manuscript & E-Book Center"}
      rightTitle={isIndonesian ? "Pustaka Digital Keilmuan & Peradaban" : "Digital Library of Knowledge & Civilization"}
      rightDescription={
        isIndonesian
          ? "Jelajahi karya-karya terpilih dalam format e-book berkualitas tinggi. Koleksi privat dan terlindung bagi para penuntut ilmu."
          : "Explore selected scholarly works in high-quality digital format. A protected private collection for seekers of knowledge."
      }
      customRightPanel={
        <Login3DVisual
          rightBadgeText={isIndonesian ? "Pusat Naskah & E-Book Terkurasi" : "Curated Manuscript & E-Book Center"}
          rightTitle={isIndonesian ? "Pustaka Keilmuan & Peradaban" : "Library of Knowledge & Civilization"}
          rightDescription={
            isIndonesian
              ? "Jelajahi karya-karya terpilih dalam format digital bermutu tinggi. Koleksi privat dan terlindung bagi para penuntut ilmu."
              : "Explore selected scholarly works in high-quality digital format. A protected private collection for seekers of knowledge."
          }
          customBadges={[
            {
              id: 1,
              icon: BookOpen,
              title: isIndonesian ? 'Naskah Klasik & Modern' : 'Classic & Modern Works',
              desc: isIndonesian ? 'Koleksi e-book bermutu tinggi berformat PDF' : 'High-quality e-books in standardized PDF'
            },
            {
              id: 2,
              icon: ShieldCheck,
              title: isIndonesian ? 'Katalog Terproteksi' : 'Protected Catalog',
              desc: isIndonesian ? 'Akses privat aman khusus pengguna terdaftar' : 'Secure private access for registered users'
            },
            {
              id: 3,
              icon: Award,
              title: isIndonesian ? 'Klasifikasi DDC' : 'DDC Classification',
              desc: isIndonesian ? 'Taksonomi terstruktur standar perpustakaan' : 'Structured library classification system'
            }
          ]}
        />
      }
    >
      <div className="space-y-5">
        {/* Bar Atas: Language Selector & PWA Install */}
        <div className="flex flex-wrap items-center justify-between gap-2 pb-3 border-b border-[#2EAF90]/15">
          <span className="text-[11px] font-semibold uppercase tracking-wider text-[#166554]">
            {isIndonesian ? 'Gerbang Resmi Maktabah' : 'Official Library Portal'}
          </span>

          <div className="flex items-center gap-2">
            <PWAInstallButton variant="compact" />
            <LanguageSwitcher />
          </div>
        </div>

        {/* Judul & Penjelasan */}
        <div>
          <h2 className="text-2xl sm:text-3xl font-bold text-[#0D3222] tracking-tight leading-tight">
            {isIndonesian ? 'Selamat Datang di Maktabah Elektronik' : 'Welcome to Maktabah Elektronik'}
          </h2>
          <p className="text-xs sm:text-[13px] text-[#2E5244] mt-2 leading-relaxed">
            {isIndonesian
              ? 'Sistem perpustakaan digital terintegrasi yang menghadirkan bacaan ilmiah, naskah klasik, dan literatur modern dalam lingkungan yang aman, tertib, dan beradab.'
              : 'An integrated digital library system presenting scholarly literature, classical texts, and modern knowledge in a serene, orderly environment.'}
          </p>
        </div>

        {/* Kebijakan Keamanan / Akses Terautentikasi */}
        <div className="p-4 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25 space-y-1.5">
          <div className="flex items-center space-x-2 text-[#0D3222]">
            <ShieldCheck className="w-4 h-4 text-[#166554] shrink-0" />
            <h3 className="text-xs font-bold tracking-wide">
              {isIndonesian ? 'Akses Katalog Terautentikasi' : 'Authenticated Catalog Access'}
            </h3>
          </div>
          <p className="text-[11px] text-[#2E5244] leading-relaxed pl-6">
            {isIndonesian
              ? 'Demi menjaga integritas dan ketertiban pustaka, seluruh katalog naskah dan berkas e-book hanya dapat diakses setelah Anda masuk ke dalam akun.'
              : 'To preserve catalog integrity, manuscript collections and e-book files are accessible exclusively after signing in.'}
          </p>
        </div>

        {/* Tombol Aksi Utama (Masuk & Daftar) */}
        <div className="space-y-2.5 pt-1">
          <button
            type="button"
            onClick={onGoToLogin}
            className="w-full py-3 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center justify-center space-x-2 transition-colors duration-150 cursor-pointer"
          >
            <LogIn className="w-4 h-4 text-[#2EAF90]" />
            <span>{isIndonesian ? 'Masuk ke Akun Anda' : 'Sign In to Your Account'}</span>
          </button>

          <button
            type="button"
            onClick={onGoToRegister}
            className="w-full py-3 px-4 rounded-xl border border-[#2EAF90]/35 bg-white hover:bg-[#FAF7F0] text-[#0D3222] text-xs font-semibold flex items-center justify-center space-x-2 transition-colors duration-150 cursor-pointer"
          >
            <UserPlus className="w-4 h-4 text-[#166554]" />
            <span>{isIndonesian ? 'Daftar Sebagai Pemustaka Baru' : 'Register as New Member'}</span>
          </button>
        </div>

        {/* Highlight Singkat di Bawah */}
        <div className="pt-1 text-center">
          <p className="text-[11px] text-[#2E5244]/80 tracking-wide font-medium">
            {isIndonesian
              ? 'Naskah Terkurasi · Berstandar DDC · Akses Pustaka Privat'
              : 'Curated Works · DDC Standards · Private Library Access'}
          </p>
        </div>
      </div>
    </AuthCardLayout>
  );
}
