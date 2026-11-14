import React, { useState } from 'react';
import { ShieldCheck, Award, BookMarked } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo, OFFICIAL_LOGO_3D_URL } from '../common/MaktabahLogo';

export interface VisualBadgeItem {
  id: number;
  icon: React.ComponentType<{ className?: string }>;
  title: string;
  desc: string;
}

interface Login3DVisualProps {
  rightBadgeText?: string;
  rightTitle?: string;
  rightDescription?: string;
  customBadges?: VisualBadgeItem[];
}

export function Login3DVisual({
  rightBadgeText,
  rightTitle,
  rightDescription,
  customBadges
}: Login3DVisualProps) {
  const { isIndonesian } = useLanguage();
  const [tilt, setTilt] = useState({ rotateX: 0, rotateY: 0 });

  const handleMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    const rect = e.currentTarget.getBoundingClientRect();
    const x = (e.clientX - rect.left) / rect.width - 0.5;
    const y = (e.clientY - rect.top) / rect.height - 0.5;
    setTilt({
      rotateX: Number((-y * 12).toFixed(2)),
      rotateY: Number((x * 12).toFixed(2)),
    });
  };

  const handleMouseLeave = () => {
    setTilt({ rotateX: 0, rotateY: 0 });
  };

  const badgeText = rightBadgeText || (isIndonesian ? 'Pusat Naskah & E-Book Terkurasi' : 'Curated Manuscript & E-Book Center');
  const titleText = rightTitle || (isIndonesian ? 'Akses Pustaka Terlindungi' : 'Protected Library Access');
  const descText = rightDescription || (
    isIndonesian 
      ? 'Masuk dengan akun terdaftar untuk menikmati kemudahan membaca koleksi naskah klasik dan literatur modern.'
      : 'Sign in with a registered account to enjoy reading classical manuscripts and modern literature.'
  );

  const defaultBadges: VisualBadgeItem[] = [
    {
      id: 1,
      icon: ShieldCheck,
      title: isIndonesian ? 'Katalog Terproteksi' : 'Protected Catalog',
      desc: isIndonesian ? 'Hanya dapat diakses melalui otentikasi resmi' : 'Accessible exclusively via official authentication'
    },
    {
      id: 2,
      icon: Award,
      title: isIndonesian ? 'Naskah Terverifikasi' : 'Verified Manuscripts',
      desc: isIndonesian ? 'Koleksi e-book bermutu & berotentisitas tinggi' : 'High-quality e-books with verified authenticity'
    },
    {
      id: 3,
      icon: BookMarked,
      title: isIndonesian ? 'Klasifikasi DDC' : 'DDC Classification',
      desc: isIndonesian ? 'Terstruktur rapi sesuai standar pustaka global' : 'Neatly structured according to global library standards'
    }
  ];

  const badges = customBadges || defaultBadges;

  return (
    <div className="relative w-full h-full md:min-h-[580px] bg-[#0D3222] p-6 sm:p-8 md:p-10 flex flex-col justify-between text-white overflow-hidden select-none">
      {/* Motif Garis Geometris Statis Minimalis */}
      <svg
        aria-hidden="true"
        viewBox="0 0 320 320"
        className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-80 h-80 opacity-[0.07] pointer-events-none"
        fill="none"
        stroke="#2EAF90"
        strokeWidth="0.75"
      >
        <rect x="65" y="65" width="190" height="190" />
        <rect x="65" y="65" width="190" height="190" transform="rotate(45 160 160)" />
        <circle cx="160" cy="160" r="115" />
        <circle cx="160" cy="160" r="68" strokeDasharray="3 4" />
      </svg>

      {/* Bagian Atas: Eyebrow & Deskripsi */}
      <div className="relative z-10 space-y-2.5">
        <span className="inline-block text-[10px] sm:text-[11px] font-semibold uppercase tracking-widest text-[#2EAF90]">
          {badgeText}
        </span>

        <h2 className="text-lg sm:text-xl md:text-2xl font-bold text-white tracking-tight leading-snug">
          {titleText}
        </h2>
        <p className="text-xs text-[#FAF7F0]/75 leading-relaxed max-w-sm">
          {descText}
        </p>
      </div>

      {/* Bagian Tengah: Emblem Resmi Beranimasi 3D (Desktop/Tablet) */}
      <div
        onMouseMove={handleMouseMove}
        onMouseLeave={handleMouseLeave}
        className="hidden md:flex relative z-10 my-4 items-center justify-center py-4 perspective-1200"
      >
        <div
          aria-hidden="true"
          className="absolute w-44 h-44 rounded-full bg-[#2EAF90]/20 blur-2xl pointer-events-none animate-pulse-glow"
        />
        <div
          className="transform-style-3d transition-transform duration-300 ease-out"
          style={{
            transform: `rotateX(${tilt.rotateX}deg) rotateY(${tilt.rotateY}deg)`,
          }}
        >
          <img
            src={OFFICIAL_LOGO_3D_URL}
            alt="مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ"
            decoding="async"
            draggable={false}
            className="w-52 lg:w-60 h-auto object-contain select-none opacity-95 animate-float-slow drop-shadow-[0_14px_28px_rgba(0,0,0,0.45)] transition-transform duration-300 hover:scale-105"
          />
        </div>
      </div>

      {/* Bagian Bawah: Ringkasan Fitur Minimalis Berbatas Garis */}
      <div className="relative z-10 space-y-4 mt-5 md:mt-0">
        <div className="divide-y divide-white/10 border-t border-white/10">
          {badges.map((b) => {
            const Icon = b.icon;
            return (
              <div key={b.id} className="py-2.5 flex items-start space-x-3">
                <Icon className="w-4 h-4 text-[#2EAF90] shrink-0 mt-0.5" />
                <div className="min-w-0">
                  <h3 className="text-xs font-semibold text-white leading-tight">{b.title}</h3>
                  <p className="text-[11px] text-[#FAF7F0]/70 mt-0.5 leading-snug">
                    {b.desc}
                  </p>
                </div>
              </div>
            );
          })}
        </div>

        {/* Footer Brand Panel Kanan */}
        <div className="flex items-center justify-between border-t border-white/10 pt-3 text-[11px] text-white/60">
          <span className="tracking-wide">
            {isIndonesian ? 'Koleksi Terverifikasi' : 'Verified Collection'}
          </span>
          <div className="flex items-center gap-2.5">
            <span className="text-[10px] text-white/55">
              {isIndonesian ? 'Hak Cipta' : 'Copyright'} &copy; 2026
            </span>
            <MaktabahLogo
              size="xs"
              imageClassName="h-10 w-auto"
            />
          </div>
        </div>
      </div>
    </div>
  );
}
