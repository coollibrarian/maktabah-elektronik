import React, { useState, useRef } from 'react';
import { ShieldCheck, Award, BookMarked, Sparkles } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { triggerMaktabahRefresh } from '../../lib/navigation-helpers';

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

  // Hitung parallax mengikuti koordinat kursor mouse
  const handleMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    if (!containerRef.current) return;
    const rect = containerRef.current.getBoundingClientRect();
    const x = (e.clientX - rect.left) / rect.width - 0.5; // -0.5 sampai 0.5
    const y = (e.clientY - rect.top) / rect.height - 0.5; // -0.5 sampai 0.5
    setMouseOffset({ x, y });
  };

  const handleMouseEnter = () => {
    setIsHovered(true);
  };

  const handleMouseLeave = () => {
    setIsHovered(false);
    setMouseOffset({ x: 0, y: 0 });
  };

  // Efek rotasi dinamis 3D berdasarkan gerakan mouse & touch
  const rotateX = -mouseOffset.y * 18;
  const rotateY = mouseOffset.x * 24;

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
      className="relative w-full h-full min-h-[580px] bg-gradient-to-br from-[#0B2E1E] via-[#174B35] to-[#0A2619] p-8 md:p-10 flex flex-col justify-between text-white overflow-hidden select-none touch-pan-y touch-manipulation"
    >
      {/* Background Radial Glow & Soft Ambient Lights */}
      <div 
        className="absolute -top-24 -right-24 w-80 h-80 rounded-full bg-[#D9B76A]/10 blur-3xl pointer-events-none transition-transform duration-700 ease-out"
        style={{
          transform: `translate(${mouseOffset.x * 30}px, ${mouseOffset.y * 30}px)`
        }}
      />
      <div 
        className="absolute -bottom-20 -left-20 w-72 h-72 rounded-full bg-[#174B35]/60 blur-2xl pointer-events-none transition-transform duration-700 ease-out"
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
          stroke="#D9B76A" 
          strokeWidth="0.8"
        >
          {/* Dua Bujursangkar Konsentris Membentuk Bintang 8 */}
          <rect x="50" y="50" width="100" height="100" rx="4" />
          <rect x="50" y="50" width="100" height="100" rx="4" transform="rotate(45 100 100)" />
          <circle cx="100" cy="100" r="30" stroke="#D9B76A" strokeWidth="0.5" strokeDasharray="3 3" />
          <circle cx="100" cy="100" r="65" stroke="#D9B76A" strokeWidth="0.5" />
          <circle cx="100" cy="100" r="85" stroke="#D9B76A" strokeWidth="0.4" strokeDasharray="4 4" />
        </svg>
      </div>

      {/* Golden Floating Particles (Partikel Cahaya) */}
      <div className="absolute inset-0 pointer-events-none overflow-hidden">
        <div className="absolute top-1/4 left-1/5 w-1.5 h-1.5 rounded-full bg-[#D9B76A] animate-pulse-glow" style={{ animationDelay: '0.2s' }} />
        <div className="absolute top-2/3 left-1/4 w-2 h-2 rounded-full bg-[#D9B76A]/70 animate-pulse-glow" style={{ animationDelay: '1.2s' }} />
        <div className="absolute top-1/3 right-1/4 w-1.5 h-1.5 rounded-full bg-[#D9B76A]/80 animate-pulse-glow" style={{ animationDelay: '2.1s' }} />
        <div className="absolute bottom-1/4 right-1/6 w-1 h-1 rounded-full bg-[#D9B76A] animate-pulse-glow" style={{ animationDelay: '3s' }} />
      </div>

      {/* Bagian Atas: Badge & Deskripsi */}
      <div className="relative z-10 transition-transform duration-500 ease-out" style={{ transform: `translateY(${mouseOffset.y * -6}px)` }}>
        <div className="flex items-center space-x-2 mb-3">
          <span className="inline-flex items-center space-x-1.5 px-3 py-1 rounded-full text-[10px] font-semibold bg-[#D9B76A]/20 text-[#D9B76A] border border-[#D9B76A]/40 backdrop-blur-md shadow-sm">
            <Sparkles className="w-3 h-3 text-[#D9B76A]" />
            <span>{badgeText}</span>
          </span>
        </div>

        <h2 className="text-xl md:text-2xl font-bold text-white tracking-tight leading-snug drop-shadow-sm">
          {titleText}
        </h2>
        <p className="text-xs text-[#F5F0E6]/80 mt-1.5 leading-relaxed max-w-sm">
          {descText}
        </p>
      </div>

      {/* Bagian Tengah: Visual 3D Interaktif (Buku Terbuka & Tumpukan Naskah Melayang) */}
      <div 
        className="relative z-20 my-6 flex items-center justify-center perspective-1000 py-4"
        style={{ minHeight: '230px' }}
      >
        {/* Kontak Bayangan Lembut di Bawah Buku */}
        <div 
          className="absolute bottom-0 w-64 h-8 rounded-full bg-black/45 blur-lg transition-transform duration-500 ease-out pointer-events-none"
          style={{
            transform: `scale(${isHovered ? 1.08 : 1}) translate(${mouseOffset.x * 20}px, ${mouseOffset.y * 10}px)`
          }}
        />

        {/* Kontainer Utama Objek 3D dengan Transform Style Preserve-3D */}
        <div 
          className="relative transform-style-3d transition-transform duration-500 ease-out cursor-pointer"
          style={{
            transform: `rotateX(${rotateX + 14}deg) rotateY(${rotateY - 8}deg) rotateZ(${mouseOffset.x * 4}deg) scale(${isHovered ? 1.04 : 1})`
          }}
        >
          {/* Buku Terbuka 3D Utama (Open Book 3D) */}
          <div className="relative w-72 sm:w-80 h-44 flex transform-style-3d animate-float-slow shadow-2xl">
            {/* Sayap Kiri Buku (Left Page) */}
            <div 
              className="w-1/2 h-full bg-[#FAF7F0] rounded-l-md border-l-4 border-y border-[#174B35] p-3.5 flex flex-col justify-between shadow-inner relative transform-style-3d origin-right transition-transform duration-500"
              style={{
                transform: `rotateY(${isHovered ? -12 : -18}deg)`,
                background: 'linear-gradient(to right, #F4EEDC 0%, #FAF7F0 85%, #E6DDCC 100%)'
              }}
            >
              {/* Garis Border Emas Halus Halaman */}
              <div className="absolute inset-1.5 border border-[#D9B76A]/30 rounded-sm pointer-events-none" />
              
              {/* Ornamen Sudut Halaman Kiri */}
              <div className="flex items-center justify-between text-[#D9B76A]/80 border-b border-[#D9B76A]/20 pb-1">
                <span className="text-[7px] tracking-wider font-semibold text-[#174B35]/70 uppercase">
                  {isIndonesian ? 'Juz 1 • Mukaddimah' : 'Juz 1 • Preface'}
                </span>
                <span className="text-[8px] font-arabic">١</span>
              </div>

              {/* Kaligrafi Naskah Kiri: Iqra Bismirabbika */}
              <div className="my-auto text-center px-1">
                <p className="font-arabic text-sm sm:text-base font-bold text-[#174B35] leading-relaxed tracking-wide" dir="rtl">
                  اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ
                </p>
                <div className="w-12 h-0.5 bg-[#D9B76A] mx-auto my-1.5 rounded-full" />
                <p className="text-[8px] text-[#594A3B] italic leading-tight">
                  {isIndonesian 
                    ? '“Bacalah dengan menyebut nama Tuhanmu yang menciptakan.”' 
                    : '“Read in the name of your Lord who created.”'}
                </p>
              </div>

              {/* Catatan Kaki Halaman Kiri */}
              <div className="text-[7px] text-[#594A3B]/60 text-center font-mono">
                [Maktabah Elektronik Codex #001]
              </div>
            </div>

            {/* Tulang Punggung Buku Tengah (Center Spine Gutter) */}
            <div className="w-2.5 h-full bg-gradient-to-r from-[#D0C4AC] via-[#3D2E1E] to-[#D0C4AC] shadow-inner relative z-20">
              {/* Pita Penanda Buku Emas (Gold Bookmark Ribbon) */}
              <div 
                className="absolute top-0 left-1/2 -translate-x-1/2 w-2.5 h-28 bg-[#D9B76A] shadow-md rounded-b transition-transform duration-500"
                style={{
                  clipPath: 'polygon(0 0, 100% 0, 100% 85%, 50% 100%, 0 85%)',
                  transform: `translateY(${isHovered ? 6 : 0}px)`
                }}
              />
            </div>

            {/* Sayap Kanan Buku (Right Page) */}
            <div 
              className="w-1/2 h-full bg-[#FAF7F0] rounded-r-md border-r-4 border-y border-[#174B35] p-3.5 flex flex-col justify-between shadow-inner relative transform-style-3d origin-left transition-transform duration-500"
              style={{
                transform: `rotateY(${isHovered ? 12 : 18}deg)`,
                background: 'linear-gradient(to left, #F4EEDC 0%, #FAF7F0 85%, #E6DDCC 100%)'
              }}
            >
              {/* Garis Border Emas Halus Halaman */}
              <div className="absolute inset-1.5 border border-[#D9B76A]/30 rounded-sm pointer-events-none" />

              {/* Ornamen Sudut Halaman Kanan */}
              <div className="flex items-center justify-between text-[#D9B76A]/80 border-b border-[#D9B76A]/20 pb-1">
                <span className="text-[8px] font-arabic">٢</span>
                <span className="text-[7px] tracking-wider font-semibold text-[#174B35]/70 uppercase">
                  {isIndonesian ? 'DDC 297 • Pustaka' : 'DDC 297 • Library'}
                </span>
              </div>

              {/* Kepala Hiasan Islami (Unwan) & Logo Arab */}
              <div className="my-auto text-center px-1">
                <div className="inline-block p-1 rounded-full bg-[#174B35]/5 border border-[#D9B76A]/30 mb-1">
                  <span className="text-[9px] font-arabic text-[#D9B76A]">۞</span>
                </div>
                <h3 className="font-arabic text-sm sm:text-base font-bold text-[#174B35] leading-snug" dir="rtl">
                  مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
                </h3>
                <p className="text-[8px] text-[#594A3B] font-medium tracking-wide mt-1">
                  خِزَانَةُ الْعِلْمِ وَالْمَعْرِفَةِ
                </p>
              </div>

              {/* Nomor Halaman */}
              <div className="text-[7px] text-[#594A3B]/60 text-center font-mono">
                {isIndonesian ? 'Hal. 2 • Terproteksi' : 'Page 2 • Protected'}
              </div>
            </div>
          </div>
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
                    ? 'bg-black/40 border-[#D9B76A] shadow-md scale-[1.03]'
                    : 'bg-black/20 border-[#D9B76A]/20 hover:bg-black/30 hover:border-[#D9B76A]/40'
                }`}
              >
                <div className="flex items-center space-x-1.5 text-[#D9B76A]">
                  <Icon className="w-3.5 h-3.5 shrink-0" />
                  <span className="text-[10px] font-bold truncate text-white">{b.title}</span>
                </div>
                <p className="text-[9px] text-[#F5F0E6]/75 mt-1 leading-snug line-clamp-2">
                  {b.desc}
                </p>
              </button>
            );
          })}
        </div>

        {/* Footer Brand Panel Kanan: Logo Arab Resmi (Klik untuk Refresh Halaman) */}
        <div className="flex items-center justify-between border-t border-white/10 pt-3 text-[10px] text-white/60">
          <span className="tracking-wide">
            {isIndonesian ? 'Koleksi Terverifikasi' : 'Verified Collection'}
          </span>
          <div className="text-right">
            <button
              type="button"
              onClick={triggerMaktabahRefresh}
              title="Klik untuk memuat ulang halaman (Refresh)"
              className="font-arabic text-base font-bold text-[#D9B76A] tracking-wider block ml-auto cursor-pointer hover:opacity-80 active:scale-95 transition-all"
              dir="rtl"
            >
              مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
            </button>
            <span className="text-[9px] text-white/40">
              {isIndonesian ? 'Hak Cipta' : 'Copyright'} &copy; 2026
            </span>
          </div>
        </div>
      </div>
    </div>
  );
}
