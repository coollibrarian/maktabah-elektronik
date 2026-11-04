import React from 'react';
import { LogIn, UserPlus, Shield, Sparkles } from 'lucide-react';
import { AuthCardLayout } from './AuthCardLayout';

interface WelcomeViewProps {
  onGoToLogin: () => void;
  onGoToRegister: () => void;
}

export function WelcomeView({ onGoToLogin, onGoToRegister }: WelcomeViewProps) {
  return (
    <AuthCardLayout
      rightBadgeText="Pusat Naskah & E-Book Terkurasi"
      rightTitle="Pustaka Digital Keilmuan & Peradaban"
      rightDescription="Jelajahi karya-karya terpilih dalam format e-book berkualitas tinggi. Koleksi privat dan terlindung bagi para penuntut ilmu."
    >
      <div className="space-y-6">
        <div>
          <span className="inline-flex items-center space-x-1.5 px-3 py-1 rounded-full text-xs font-semibold bg-[#174B35]/10 text-[#174B35] border border-[#174B35]/20 mb-3">
            <Sparkles className="w-3.5 h-3.5 text-[#D9B76A]" />
            <span>Gerbang Resmi Maktabah</span>
          </span>
          <h2 className="text-2xl sm:text-3xl font-bold text-[#174B35] tracking-tight leading-tight">
            Selamat Datang di Maktabah Elektronik
          </h2>
          <p className="text-xs text-[#594A3B] mt-2 leading-relaxed">
            Sistem perpustakaan digital terintegrasi yang menghadirkan bacaan ilmiah, naskah klasik, dan literatur modern dalam lingkungan yang aman, tertib, dan beradab.
          </p>
        </div>

        <div className="p-4 rounded-2xl bg-[#F5F0E6]/70 border border-[#D9B76A]/30 space-y-2">
          <div className="flex items-center space-x-2 text-[#174B35]">
            <Shield className="w-4 h-4 text-[#D9B76A]" />
            <h3 className="text-xs font-bold uppercase tracking-wider">Akses Terautentikasi</h3>
          </div>
          <p className="text-[11px] text-[#594A3B] leading-relaxed">
            Demi menjaga integritas pustaka, seluruh katalog, data koleksi, dan naskah PDF hanya dapat diakses setelah Anda masuk ke dalam akun.
          </p>
        </div>

        <div className="space-y-3 pt-2">
          <button
            type="button"
            onClick={onGoToLogin}
            className="w-full py-3 px-4 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-md"
          >
            <LogIn className="w-4 h-4 text-[#D9B76A]" />
            <span>Masuk ke Akun Anda</span>
          </button>

          <button
            type="button"
            onClick={onGoToRegister}
            className="w-full py-3 px-4 rounded-xl border border-[#174B35]/30 bg-white hover:bg-[#F5F0E6]/40 text-[#174B35] text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-sm"
          >
            <UserPlus className="w-4 h-4" />
            <span>Daftar Sebagai Pemustaka Baru</span>
          </button>
        </div>
      </div>
    </AuthCardLayout>
  );
}
