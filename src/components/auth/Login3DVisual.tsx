import React, { useState, useRef } from 'react';
import { ShieldCheck, Award, BookMarked, Sparkles } from 'lucide-react';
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
  const containerRef = useRef<HTMLDivElement>(null);
  const { isIndonesian } = useLanguage();

  const badgeText = rightBadgeText || (isIndonesian ? 'Pusat Naskah & E-Book Terkurasi' : 'Curated Manuscript & E-Book Center');
  const titleText = rightTitle || (isIndonesian ? 'Akses Pustaka Terlindungi' : 'Protected Library Access');
  const descText = rightDescription || (
    isIndonesian 
      ? 'Masuk dengan akun terdaftar untuk menikmati kemudahan membaca koleksi naskah klasik dan literatur modern.'
      : 'Sign in with a registered account to enjoy reading classical manuscripts and modern literature.'
  );

  // State interaksi mouse untuk efek parallax 3D
  const [mouseOffset, setMouseOffset] = useState({ x: 0, y: 0 });
  const [isHovered, setIsHovered] = useState(false);
  const [activeBadge, setActiveBadge] = useState<number | null>(null);

  const handleMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    if (!containerRef.current) return;
    const rect = containerRef.current.getBoundingClientRect();
    const x = (e.clientX - rect.left) / rect.width - 0.5;
    const y = (e.clientY - rect.top) / rect.height - 0.5;
    setMouseOffset({ x, y });
  };

  const handleMouseEnter = () => {
    setIsHovered(true);
  };

  const handleMouseLeave = () => {
    setIsHovered(false);
    setMouseOffset({ x: 0, y: 0 });
  };

  const rotateX = -mouseOffset.y * 16;
  const rotateY = mouseOffset.x * 20;

  const handleTouchStart = (e: React.TouchEvent<HTMLDivElement>) => {
    setIsHovered(true);
    if (e.touches.length > 0 && containerRef.current) {
      const touch = e.touches[0];
      const rect = containerRef.current.getBoundingClientRect();
      const x = (touch.clientX - rect.left) / rect.width - 0.5;
      const y = (touch.clientY - rect.top) / rect.height - 0.5;
      setMouseOffset({ x, y });
    }
  };

  const handleTouchMove = (e: React.TouchEvent<HTMLDivElement>) => {
    if (e.touches.length > 0 && containerRef.current) {
      const touch = e.touches[0];
      const rect = containerRef.current.getBoundingClientRect();
      const x = (touch.clientX - rect.left) / rect.width - 0.5;
      const y = (touch.clientY - rect.top) / rect.height - 0.5;
      setMouseOffset({ x, y });
    }
  };

  const handleTouchEnd = () => {
    setTimeout(() => {
      setIsHovered(false);
      setMouseOffset({ x: 0, y: 0 });
    }, 250);
  };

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
    <div
      ref={containerRef}
      onMouseMove={handleMouseMove}
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
      onTouchStart={handleTouchStart}
      onTouchMove={handleTouchMove}
      onTouchEnd={handleTouchEnd}
      className="relative w-full h-full min-h-[280px] sm:min-h-[380px] md:min-h-[580px] bg-gradient-to-br from-[#0D3222] via-[#166554] to-[#0D3222] p-6 sm:p-8 md:p-10 flex flex-col justify-between text-white overflow-hidden select-none touch-pan-y touch-manipulation"
    >
      {/* Background Radial Glow & Soft Ambient Lights */}
      <div 
        className="absolute -top-24 -right-24 w-80 h-80 rounded-full bg-[#2EAF90]/15 blur-3xl pointer-events-none transition-transform duration-700 ease-out"
        style={{
          transform: `translate(${mouseOffset.x * 30}px, ${mouseOffset.y * 30}px)`
        }}
      />
      <div 
        className="absolute -bottom-20 -left-20 w-72 h-72 rounded-full bg-[#166554]/60 blur-2xl pointer-events-none transition-transform duration-700 ease-out"
        style={{
          transform: `translate(${-mouseOffset.x * 25}px, ${-mouseOffset.y * 25}px)`
        }}
      />

      {/* Ornamen Geometris Islami Berputar Halus (Rub el Hizb / 8-pointed star) */}
      <div 
        className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-96 h-96 pointer-events-none opacity-20 transition-transform duration-500 ease-out"
        style={{
          transform: `translate(calc(-50% + ${mouseOffset.x * 15}px), calc(-50% + ${mouseOffset.y * 15}px))`
        }}
      >
        <svg 
          viewBox="0 0 200 200" 
          className="w-full h-full animate-spin-arabesque"
          fill="none" 
          stroke="#2EAF90" 
          strokeWidth="0.8"
        >
          <rect x="50" y="50" width="100" height="100" rx="4" />
          <rect x="50" y="50" width="100" height="100" rx="4" transform="rotate(45 100 100)" />
          <circle cx="100" cy="100" r="30" stroke="#2EAF90" strokeWidth="0.5" strokeDasharray="3 3" />
          <circle cx="100" cy="100" r="65" stroke="#2EAF90" strokeWidth="0.5" />
          <circle cx="100" cy="100" r="85" stroke="#2EAF90" strokeWidth="0.4" strokeDasharray="4 4" />
        </svg>
      </div>

      {/* Vibrant Mint Floating Particles */}
      <div className="absolute inset-0 pointer-events-none overflow-hidden">
        <div className="absolute top-1/4 left-1/5 w-1.5 h-1.5 rounded-full bg-[#2EAF90] animate-pulse-glow" style={{ animationDelay: '0.2s' }} />
        <div className="absolute top-2/3 left-1/4 w-2 h-2 rounded-full bg-[#2EAF90]/70 animate-pulse-glow" style={{ animationDelay: '1.2s' }} />
        <div className="absolute top-1/3 right-1/4 w-1.5 h-1.5 rounded-full bg-[#2EAF90]/80 animate-pulse-glow" style={{ animationDelay: '2.1s' }} />
        <div className="absolute bottom-1/4 right-1/6 w-1 h-1 rounded-full bg-[#2EAF90] animate-pulse-glow" style={{ animationDelay: '3s' }} />
      </div>

      {/* Bagian Atas: Badge & Deskripsi */}
      <div className="relative z-10 transition-transform duration-500 ease-out" style={{ transform: `translateY(${mouseOffset.y * -6}px)` }}>
        <div className="flex items-center space-x-2 mb-3">
          <span className="inline-flex items-center space-x-1.5 px-3 py-1 rounded-full text-[10px] font-semibold bg-[#2EAF90]/20 text-[#2EAF90] border border-[#2EAF90]/40 backdrop-blur-md shadow-sm">
            <Sparkles className="w-3 h-3 text-[#2EAF90]" />
            <span>{badgeText}</span>
          </span>
        </div>

        <h2 className="text-xl md:text-2xl font-bold text-white tracking-tight leading-snug drop-shadow-sm">
          {titleText}
        </h2>
        <p className="text-xs text-[#FAF7F0]/85 mt-1.5 leading-relaxed max-w-sm">
          {descText}
        </p>
      </div>

      {/* Bagian Tengah: Emblem Logo 3D Resmi Transparan (Tanpa Bungkus Kotak, Lebih Besar & Jelas) */}
      <div 
        className="relative z-20 my-2 flex items-center justify-center perspective-1000 py-2"
        style={{ minHeight: '240px' }}
      >
        {/* Ambient Glow Lembut Hijau Toska di Belakang Logo 3D (Tanpa Kotak) */}
        <div 
          className="absolute w-64 h-64 rounded-full bg-[#2EAF90]/20 blur-3xl transition-transform duration-500 ease-out pointer-events-none"
          style={{
            transform: `scale(${isHovered ? 1.12 : 1}) translate(${mouseOffset.x * 16}px, ${mouseOffset.y * 12}px)`
          }}
        />

        {/* Logo 3D Murni Melayang Tanpa Bungkus Kotak */}
        <div 
          className="relative transform-style-3d transition-transform duration-500 ease-out cursor-pointer flex items-center justify-center"
          style={{
            transform: `rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale(${isHovered ? 1.06 : 1})`
          }}
        >
          <img
            src={OFFICIAL_LOGO_3D_URL}
            alt="مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ"
            decoding="async"
            draggable={false}
            className="w-64 sm:w-72 md:w-80 h-auto object-contain select-none animate-float-slow drop-shadow-[0_22px_36px_rgba(0,0,0,0.5)]"
          />
        </div>
      </div>

      {/* Bagian Bawah: Interaktif 3 Kartu Ringkasan Fitur */}
      <div className="relative z-10 space-y-2.5">
        <div className="grid grid-cols-3 gap-2">
          {badges.map((b) => {
            const Icon = b.icon;
            const isSelected = activeBadge === b.id;
            return (
              <button
                key={b.id}
                type="button"
                onMouseEnter={() => setActiveBadge(b.id)}
                onMouseLeave={() => setActiveBadge(null)}
                onClick={() => setActiveBadge(isSelected ? null : b.id)}
                className={`p-2.5 rounded-xl border text-left transition-all duration-300 backdrop-blur-md flex flex-col justify-between ${
                  isSelected
                    ? 'bg-[#0D3222]/80 border-[#2EAF90] shadow-md scale-[1.03]'
                    : 'bg-[#0D3222]/45 border-[#2EAF90]/25 hover:bg-[#0D3222]/65 hover:border-[#2EAF90]/50'
                }`}
              >
                <div className="flex items-center space-x-1.5 text-[#2EAF90]">
                  <Icon className="w-3.5 h-3.5 shrink-0" />
                  <span className="text-[10px] font-bold truncate text-white">{b.title}</span>
                </div>
                <p className="text-[9px] text-[#FAF7F0]/80 mt-1 leading-snug line-clamp-2">
                  {b.desc}
                </p>
              </button>
            );
          })}
        </div>

        {/* Footer Brand Panel Kanan (Tanpa Bungkus Kotak) */}
        <div className="flex items-center justify-between border-t border-white/15 pt-3 text-[10px] text-white/70">
          <span className="tracking-wide">
            {isIndonesian ? 'Koleksi Terverifikasi' : 'Verified Collection'}
          </span>
          <div className="flex items-center gap-2.5">
            <span className="text-[9px] text-white/55">
              {isIndonesian ? 'Hak Cipta' : 'Copyright'} &copy; 2026
            </span>
            <MaktabahLogo
              size="xs"
              imageClassName="h-12 w-auto"
            />
          </div>
        </div>
      </div>
    </div>
  );
}
