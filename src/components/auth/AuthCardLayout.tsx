import React, { useEffect } from 'react';
import { Layers, ShieldCheck } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo } from '../common/MaktabahLogo';
import { scheduleLoginTransitionPreload } from '../../lib/loginTransitionPreload';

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

  useEffect(() => {
    scheduleLoginTransitionPreload();
  }, []);

  const badge = rightBadgeText || (isIndonesian ? 'Pusat Naskah & E-Book Terkurasi' : 'Curated Manuscript & E-Book Center');
  const title = rightTitle || (isIndonesian ? 'Selamat Datang di Maktabah Elektronik' : 'Welcome to Maktabah Elektronik');
  const description = rightDescription || (
    isIndonesian
      ? 'Akses koleksi pustaka digital, telaah literatur keilmuan, dan simpan bacaan pilihan Anda dalam lingkungan yang tenang dan beradab.'
      : 'Access digital library collections, review scholarly literature, and save your chosen reading in a serene environment.'
  );

  return (
    <div className="min-h-[100dvh] bg-[#FAF7F0] flex flex-col items-center justify-center p-3 sm:p-6 md:p-8 selection:bg-[#2EAF90]/30 selection:text-[#0D3222]">
      {/* Container Card Besar 2 Panel */}
      <main className="w-full max-w-4xl lg:max-w-5xl bg-white rounded-2xl shadow-sm overflow-hidden border border-[#2EAF90]/25 flex flex-col md:flex-row sm:min-h-[580px] justify-between transition-colors duration-200">
        
        {/* Panel Kiri: Formulir Autentikasi */}
        <section aria-label={isIndonesian ? 'Formulir Autentikasi' : 'Authentication Form'} className="w-full md:w-7/12 p-5 sm:p-8 md:p-11 flex-1 flex flex-col justify-between bg-white">
          <div className="flex-1 flex flex-col justify-center">
            {/* Header: Logo Resmi Maktabah Elektronik */}
            <div className="flex items-center justify-start mb-4 sm:mb-5">
              <MaktabahLogo
                size="lg"
                imageClassName="h-20 sm:h-24 md:h-28 w-auto"
                title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to refresh page'}
              />
            </div>

            {/* Area Formulir Dinamis */}
            {children}
          </div>

          {/* Footer Formulir */}
          <div className="pt-3.5 mt-5 sm:pt-4 sm:mt-6 border-t border-[#2EAF90]/15 flex items-center justify-between text-[11px] text-[#2E5244] shrink-0">
            <span>{isIndonesian ? 'Privat & Terproteksi' : 'Private & Protected'}</span>
            <span>Maktabah Elektronik &copy; 2026</span>
          </div>
        </section>

        {/* Panel Kanan: Visual Minimalis atau Dekorasi Bawaan */}
        {customRightPanel ? (
          <section aria-label={isIndonesian ? 'Visual Interaktif Maktabah' : 'Interactive Maktabah Visual'} className="w-full md:w-5/12 flex flex-col overflow-hidden shrink-0">
            {customRightPanel}
          </section>
        ) : (
          <section aria-label={isIndonesian ? 'Dekorasi Maktabah' : 'Maktabah Decoration'} className="w-full md:w-5/12 bg-[#0D3222] p-6 sm:p-8 md:p-10 flex flex-col justify-between text-white relative overflow-hidden shrink-0">
            {/* Motif Garis Geometris Statis Halus */}
            <svg
              aria-hidden="true"
              viewBox="0 0 240 240"
              className="hidden md:block absolute -right-12 -top-12 w-64 h-64 opacity-[0.08] pointer-events-none"
              fill="none"
              stroke="#2EAF90"
              strokeWidth="0.9"
            >
              <rect x="45" y="45" width="150" height="150" />
              <rect x="45" y="45" width="150" height="150" transform="rotate(45 120 120)" />
              <circle cx="120" cy="120" r="88" />
            </svg>

            {/* Konten Atas Panel Kanan */}
            <div className="relative z-10 space-y-3">
              <div className="flex items-center justify-between md:block">
                <span className="inline-block text-[10px] sm:text-[11px] font-semibold uppercase tracking-widest text-[#2EAF90]">
                  {badge}
                </span>
                <span className="md:hidden inline-flex items-center gap-1 text-[11px] font-medium text-[#2EAF90]">
                  <ShieldCheck className="w-3.5 h-3.5" />
                  <span>{isIndonesian ? 'Katalog Terlindung' : 'Protected Catalog'}</span>
                </span>
              </div>

              <h2 className="text-base sm:text-xl font-bold text-white tracking-tight leading-snug">
                {title}
              </h2>
              <p className="text-xs text-[#FAF7F0]/80 leading-relaxed line-clamp-2 md:line-clamp-none">
                {description}
              </p>
            </div>

            {/* Ringkasan Keamanan (Tampil Penuh di Tablet/Desktop) */}
            <div className="hidden md:block relative z-10 my-5 p-4 rounded-xl bg-white/[0.04] border border-white/10 space-y-2">
              <div className="flex items-center space-x-2 text-[#2EAF90]">
                <Layers className="w-4 h-4 shrink-0" />
                <span className="text-xs font-semibold text-white">
                  {isIndonesian ? 'Katalog Terlindung' : 'Protected Catalog'}
                </span>
              </div>
              <p className="text-[11px] text-[#FAF7F0]/75 leading-relaxed">
                {isIndonesian 
                  ? 'Koleksi e-book hanya dapat ditelusuri setelah masuk dengan akun pemustaka atau pustakawan terdaftar.'
                  : 'E-book collections can only be browsed after signing in with a registered member or librarian account.'}
              </p>
            </div>

            {/* Logo Resmi di Kanan Bawah */}
            <div className="hidden md:flex relative z-10 items-center justify-between border-t border-white/10 pt-3.5">
              <p className="text-[11px] text-white/60">
                {isIndonesian ? 'Hak Cipta' : 'Copyright'} &copy; 2026
              </p>
              <MaktabahLogo
                size="sm"
                imageClassName="h-12 sm:h-14 w-auto"
                title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to refresh page'}
              />
            </div>
          </section>
        )}

      </main>
    </div>
  );
}
