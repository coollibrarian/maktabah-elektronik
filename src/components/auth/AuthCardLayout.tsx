import React from 'react';
import { Layers, ShieldCheck } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo } from '../common/MaktabahLogo';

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
    <div className="min-h-[100dvh] bg-[#FAF7F0] flex flex-col items-center justify-center p-2 sm:p-5 md:p-8 selection:bg-[#2EAF90]/30 selection:text-[#0D3222]">
      {/* Container Card Besar 2 Panel */}
      <main className="w-full max-w-4xl lg:max-w-5xl bg-white rounded-2xl sm:rounded-3xl shadow-[0_24px_60px_rgba(13,50,34,0.14)] overflow-hidden border border-[#0D3222]/15 flex flex-col md:flex-row min-h-[calc(100dvh-1rem)] sm:min-h-[580px] justify-between transition-all duration-300">
        
        {/* Panel Kiri: Formulir Autentikasi */}
        <section aria-label="Formulir Autentikasi" className="w-full md:w-7/12 p-4 sm:p-7 md:p-10 flex-1 flex flex-col justify-between bg-white">
          <div className="flex-1 flex flex-col justify-center">
            {/* Header: Logo 3D Transparan Resmi Maktabah Elektronik (Besar & Tanpa Bungkus Kotak) */}
            <div className="flex items-center justify-start mb-3 sm:mb-4">
              <MaktabahLogo
                size="lg"
                imageClassName="h-20 sm:h-28 md:h-32 w-auto"
                title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to refresh page'}
              />
            </div>

            {/* Area Formulir Dinamis */}
            {children}
          </div>

          {/* Footer Formulir */}
          <div className="pt-3 mt-4 sm:pt-4 sm:mt-6 border-t border-[#FAF7F0] flex items-center justify-between text-[10px] sm:text-[11px] text-[#2E5244] shrink-0">
            <span>{isIndonesian ? 'Privat & Terproteksi' : 'Private & Protected'}</span>
            <span>Maktabah Elektronik &copy; 2026</span>
          </div>
        </section>

        {/* Panel Kanan: Visual Interaktif 3D atau Dekorasi Bawaan */}
        {customRightPanel ? (
          <section aria-label="Visual Interaktif Maktabah" className="w-full md:w-5/12 flex flex-col overflow-hidden shrink-0">
            {customRightPanel}
          </section>
        ) : (
          <section aria-label="Dekorasi Maktabah" className="w-full md:w-5/12 bg-gradient-to-br from-[#0D3222] via-[#166554] to-[#0D3222] p-4 sm:p-7 md:p-10 flex flex-col justify-between text-white relative overflow-hidden shrink-0">
            {/* Ornamen Geometris Abstrak */}
            <div className="absolute -top-14 -right-14 w-44 h-44 rounded-full border border-[#2EAF90]/25 pointer-events-none" />
            <div className="absolute top-1/2 -left-10 w-32 h-32 rounded-full border border-[#2EAF90]/20 pointer-events-none" />
            <div className="absolute -bottom-8 right-8 w-36 h-36 rounded-full border border-[#2EAF90]/25 pointer-events-none" />

            {/* Konten Atas Panel Kanan */}
            <div className="relative z-10">
              <div className="hidden md:flex w-11 h-11 rounded-2xl bg-white/10 backdrop-blur-sm border border-[#2EAF90]/35 items-center justify-center mb-5">
                <Layers className="w-5 h-5 text-[#2EAF90]" />
              </div>

              <div className="flex items-center justify-between md:block mb-1.5 md:mb-3">
                <span className="inline-block px-2.5 py-0.5 sm:py-1 rounded-full text-[9px] sm:text-[10px] font-semibold bg-[#2EAF90]/20 text-[#2EAF90] border border-[#2EAF90]/35">
                  {badge}
                </span>
                <span className="md:hidden inline-flex items-center gap-1 text-[10px] font-bold text-[#2EAF90]">
                  <ShieldCheck className="w-3.5 h-3.5" />
                  <span>{isIndonesian ? 'Katalog Terlindung' : 'Protected Catalog'}</span>
                </span>
              </div>

              <h2 className="text-sm sm:text-lg md:text-xl font-bold text-white tracking-tight leading-snug mb-1 md:mb-2">
                {title}
              </h2>
              <p className="text-[11px] sm:text-xs text-[#FAF7F0]/85 leading-relaxed line-clamp-2 md:line-clamp-none">
                {description}
              </p>
            </div>

            {/* Kartu Ringkasan Keamanan (Tampil Penuh di Tablet/Desktop) */}
            <div className="hidden md:block relative z-10 my-4 p-3.5 rounded-2xl bg-[#0D3222]/55 backdrop-blur-md border border-[#2EAF90]/25 space-y-2">
              <div className="flex items-center space-x-1.5 text-[#2EAF90]">
                <ShieldCheck className="w-4 h-4 shrink-0" />
                <span className="text-[11px] font-bold">
                  {isIndonesian ? 'Katalog Terlindung' : 'Protected Catalog'}
                </span>
              </div>
              <p className="text-[11px] text-[#FAF7F0]/90 leading-relaxed">
                {isIndonesian 
                  ? 'Koleksi e-book hanya dapat ditelusuri setelah masuk dengan akun pemustaka atau pustakawan terdaftar.'
                  : 'E-book collections can only be browsed after signing in with a registered member or librarian account.'}
              </p>
            </div>

            {/* Logo 3D Transparan di Kanan Bawah */}
            <div className="hidden md:flex relative z-10 items-center justify-between border-t border-white/10 pt-3">
              <p className="text-[10px] text-white/60">
                {isIndonesian ? 'Hak Cipta' : 'Copyright'} &copy; 2026
              </p>
              <MaktabahLogo
                size="sm"
                imageClassName="h-14 sm:h-16 w-auto"
                title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to refresh page'}
              />
            </div>
          </section>
        )}

      </main>
    </div>
  );
}
