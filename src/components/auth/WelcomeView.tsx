import React from 'react';
import { LogIn, UserPlus, ShieldCheck, Sparkles, BookOpen, Layers, Award } from 'lucide-react';
import { AuthCardLayout } from './AuthCardLayout';
import { Login3DVisual } from './Login3DVisual';
import { useLanguage } from '../../contexts/LanguageContext';
import { LanguageSwitcher } from '../common/LanguageSwitcher';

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
      <div className="space-y-5 animate-in fade-in-50 duration-500">
        {/* Bar Atas: Language Selector Pill */}
        <div className="flex items-center justify-between pb-2 border-b border-[#F5F0E6]">
          <span className="inline-flex items-center space-x-1.5 px-2.5 py-0.5 rounded-full text-[10px] font-semibold bg-[#174B35]/10 text-[#174B35] border border-[#174B35]/20">
            <Sparkles className="w-3 h-3 text-[#D9B76A]" />
            <span>{isIndonesian ? 'Gerbang Resmi Maktabah' : 'Official Library Portal'}</span>
          </span>

          <LanguageSwitcher />
        </div>

        {/* Judul & Penjelasan */}
        <div>
          <div className="flex items-center space-x-2">
            <h2 className="text-2xl sm:text-3xl font-bold text-[#174B35] tracking-tight leading-tight">
              {isIndonesian ? 'Selamat Datang di Maktabah Elektronik' : 'Welcome to Maktabah Elektronik'}
            </h2>
            <span className="w-2 h-2 rounded-full bg-[#D9B76A] animate-pulse shrink-0" />
          </div>
          <p className="text-xs text-[#594A3B] mt-2 leading-relaxed">
            {isIndonesian
              ? 'Sistem perpustakaan digital terintegrasi yang menghadirkan bacaan ilmiah, naskah klasik, dan literatur modern dalam lingkungan yang aman, tertib, dan beradab.'
              : 'An integrated digital library system presenting scholarly literature, classical texts, and modern knowledge in a serene, orderly environment.'}
          </p>
        </div>

        {/* Kartu Kebijakan Keamanan / Akses Terautentikasi */}
        <div className="p-3.5 rounded-2xl bg-[#FAF8F5] border border-[#D9B76A]/35 space-y-1.5 shadow-xs transition-transform duration-300 hover:border-[#D9B76A]/60">
          <div className="flex items-center space-x-2 text-[#174B35]">
            <div className="w-6 h-6 rounded-lg bg-[#174B35]/10 flex items-center justify-center shrink-0">
              <ShieldCheck className="w-3.5 h-3.5 text-[#174B35]" />
            </div>
            <h3 className="text-xs font-bold tracking-wide">
              {isIndonesian ? 'Akses Katalog Terautentikasi' : 'Authenticated Catalog Access'}
            </h3>
          </div>
          <p className="text-[11px] text-[#594A3B] leading-relaxed pl-8">
            {isIndonesian
              ? 'Demi menjaga integritas dan ketertiban pustaka, seluruh katalog naskah dan berkas e-book hanya dapat diakses setelah Anda masuk ke dalam akun.'
              : 'To preserve catalog integrity, manuscript collections and e-book files are accessible exclusively after signing in.'}
          </p>
        </div>

        {/* Tombol Aksi Utama (Masuk & Daftar) dengan Efek Motion */}
        <div className="space-y-3 pt-1">
          {/* Tombol Masuk ke Akun Anda */}
          <button
            type="button"
            onClick={onGoToLogin}
            className="relative w-full py-3 px-4 rounded-xl bg-gradient-to-r from-[#174B35] to-[#0E3825] hover:from-[#133F2D] hover:to-[#0A2619] text-white text-xs font-bold flex items-center justify-center space-x-2 transition-all duration-200 shadow-md hover:shadow-lg active:scale-[0.98] border border-[#D9B76A]/30 overflow-hidden group cursor-pointer"
          >
            {/* Shimmer sweep effect */}
            <div className="absolute inset-0 w-1/3 h-full bg-gradient-to-r from-transparent via-white/20 to-transparent -skew-x-12 -translate-x-full group-hover:animate-shimmer pointer-events-none" />

            <LogIn className="w-4 h-4 text-[#D9B76A] group-hover:translate-x-1 transition-transform" />
            <span>{isIndonesian ? 'Masuk ke Akun Anda' : 'Sign In to Your Account'}</span>
          </button>

          {/* Tombol Daftar Sebagai Pemustaka Baru */}
          <button
            type="button"
            onClick={onGoToRegister}
            className="relative w-full py-3 px-4 rounded-xl border border-[#174B35]/25 bg-white hover:bg-[#FAF8F5] hover:border-[#174B35]/50 text-[#174B35] text-xs font-bold flex items-center justify-center space-x-2 transition-all duration-200 shadow-xs hover:shadow-md active:scale-[0.98] group cursor-pointer"
          >
            <UserPlus className="w-4 h-4 text-[#174B35] group-hover:scale-110 transition-transform" />
            <span>{isIndonesian ? 'Daftar Sebagai Pemustaka Baru' : 'Register as New Member'}</span>
          </button>
        </div>

        {/* Highlight Singkat di Bawah */}
        <div className="pt-2 text-center">
          <p className="text-[10px] text-[#594A3B]/70 tracking-wide font-medium">
            {isIndonesian
              ? '✦ Naskah Terkurasi • Berstandar DDC • Bebas Akses Pustaka'
              : '✦ Curated Works • DDC Standards • Open Scholarly Access'}
          </p>
        </div>
      </div>
    </AuthCardLayout>
  );
}
