import React from 'react';
import { BookOpen, Layers, ShieldCheck } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { triggerMaktabahRefresh } from '../../lib/navigation-helpers';

interface AuthCardLayoutProps {
  children: React.ReactNode;
  rightBadgeText?: string;
  rightTitle?: string;
  rightDescription?: string;
  customRightPanel?: React.ReactNode;
}

export function AuthCardLayout({
  children,
  rightBadgeText,
  rightTitle,
  rightDescription,
  customRightPanel
}: AuthCardLayoutProps) {
  const { isIndonesian } = useLanguage();

  const badge = rightBadgeText || (isIndonesian ? 'Pusat Naskah & E-Book Terkurasi' : 'Curated Manuscript & E-Book Center');
  const title = rightTitle || (isIndonesian ? 'Selamat Datang di Maktabah Elektronik' : 'Welcome to Maktabah Elektronik');
  const description = rightDescription || (
    isIndonesian
      ? 'Akses koleksi pustaka digital, telaah literatur keilmuan, dan simpan bacaan pilihan Anda dalam lingkungan yang tenang dan beradab.'
      : 'Access digital library collections, review scholarly literature, and save your chosen reading in a serene environment.'
  );

  return (
    <div className="min-h-screen bg-[#F5F0E6] flex flex-col items-center justify-center p-3 sm:p-6 md:p-8 selection:bg-[#D9B76A]/30 selection:text-[#174B35]">
      {/* Container Card Besar 2 Panel Mengikuti Komposisi Gambar Referensi */}
      <main className="w-full max-w-4xl lg:max-w-5xl bg-white rounded-3xl shadow-2xl overflow-hidden border border-[#D9B76A]/20 flex flex-col md:flex-row min-h-[580px] transition-all duration-300">
        
        {/* Panel Kiri: Formulir Autentikasi */}
        <section aria-label="Formulir Autentikasi" className="w-full md:w-7/12 p-6 sm:p-8 md:p-10 flex flex-col justify-between bg-white">
          <div>
            {/* Header: Logo Arab saja sesuai pedoman merek (Klik untuk Refresh Halaman) */}
            <div className="flex items-center space-x-3 mb-6">
              <button
                type="button"
                onClick={triggerMaktabahRefresh}
                title="Klik untuk memuat ulang halaman (Refresh)"
                className="w-10 h-10 rounded-2xl bg-[#174B35] flex items-center justify-center shadow-md border border-[#D9B76A]/30 shrink-0 cursor-pointer hover:opacity-90 active:scale-95 transition-all"
              >
                <BookOpen className="w-5 h-5 text-[#D9B76A]" />
              </button>
              <div>
                <button
                  type="button"
                  onClick={triggerMaktabahRefresh}
                  title="Klik untuk memuat ulang halaman (Refresh)"
                  className="font-arabic text-2xl font-bold text-[#174B35] tracking-wide cursor-pointer hover:text-[#123d2b] active:scale-95 transition-all block text-left"
                  dir="rtl"
                >
                  مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
                </button>
                <p className="text-[10px] text-[#594A3B] tracking-wider uppercase font-semibold">
                  {isIndonesian ? 'Perpustakaan Digital' : 'Digital Library'}
                </p>
              </div>
            </div>

            {/* Area Formulir Dinamis */}
            {children}
          </div>

          {/* Footer Formulir */}
          <div className="pt-4 mt-6 border-t border-[#F5F0E6] flex items-center justify-between text-[11px] text-[#594A3B]">
            <span>{isIndonesian ? 'Privat & Terproteksi' : 'Private & Protected'}</span>
            <span>Maktabah Elektronik &copy; 2026</span>
          </div>
        </section>

        {/* Panel Kanan: Visual Interaktif 3D atau Dekorasi Bawaan */}
        {customRightPanel ? (
          <section aria-label="Visual Interaktif Maktabah" className="w-full md:w-5/12 flex flex-col overflow-hidden">
            {customRightPanel}
          </section>
        ) : (
          <section aria-label="Dekorasi Maktabah" className="w-full md:w-5/12 bg-[#174B35] p-8 md:p-10 flex flex-col justify-between text-white relative overflow-hidden">
            {/* Ornamen Geometris Abstrak */}
            <div className="absolute -top-14 -right-14 w-44 h-44 rounded-full border border-[#D9B76A]/20 pointer-events-none" />
            <div className="absolute top-1/2 -left-10 w-32 h-32 rounded-full border border-[#D9B76A]/15 pointer-events-none" />
            <div className="absolute -bottom-8 right-8 w-36 h-36 rounded-full border border-[#D9B76A]/20 pointer-events-none" />

            {/* Konten Atas Panel Kanan */}
            <div className="relative z-10">
              <div className="w-11 h-11 rounded-2xl bg-white/10 backdrop-blur-sm border border-[#D9B76A]/30 flex items-center justify-center mb-5">
                <Layers className="w-5 h-5 text-[#D9B76A]" />
              </div>

              <span className="inline-block px-2.5 py-1 rounded-full text-[10px] font-semibold bg-[#D9B76A]/20 text-[#D9B76A] border border-[#D9B76A]/30 mb-3">
                {badge}
              </span>

              <h2 className="text-xl font-bold text-white tracking-tight leading-snug mb-2">
                {title}
              </h2>
              <p className="text-xs text-[#F5F0E6]/80 leading-relaxed">
                {description}
              </p>
            </div>

            {/* Kartu Ringkasan Keamanan */}
            <div className="relative z-10 my-4 p-3.5 rounded-2xl bg-black/25 backdrop-blur-md border border-[#D9B76A]/20 space-y-2">
              <div className="flex items-center space-x-1.5 text-[#D9B76A]">
                <ShieldCheck className="w-4 h-4 shrink-0" />
                <span className="text-[11px] font-bold">
                  {isIndonesian ? 'Katalog Terlindung' : 'Protected Catalog'}
                </span>
              </div>
              <p className="text-[11px] text-[#F5F0E6]/90 leading-relaxed">
                {isIndonesian 
                  ? 'Koleksi e-book hanya dapat ditelusuri setelah masuk dengan akun pemustaka atau pustakawan terdaftar.'
                  : 'E-book collections can only be browsed after signing in with a registered member or librarian account.'}
              </p>
            </div>

            {/* Logo Arab Kaligrafi di Kanan Bawah */}
            <div className="relative z-10 text-right border-t border-white/10 pt-3">
              <button
                type="button"
                onClick={triggerMaktabahRefresh}
                title="Klik untuk memuat ulang halaman (Refresh)"
                className="font-arabic text-xl font-bold text-[#D9B76A] tracking-wider cursor-pointer hover:opacity-80 active:scale-95 transition-all ml-auto block"
                dir="rtl"
              >
                مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
              </button>
              <p className="text-[10px] text-white/50">
                {isIndonesian ? 'Hak Cipta' : 'Copyright'} &copy; 2026
              </p>
            </div>
          </section>
        )}

      </main>
    </div>
  );
}
