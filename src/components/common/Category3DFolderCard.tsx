import React, { useState, useRef, useEffect } from 'react';
import { Category } from '../../types/database';
import { BookOpen, ChevronRight, Folder, Binary, Sparkles } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';

interface Category3DFolderCardProps {
  category: Category & { book_count?: number };
  onSelectCategory: (categoryId: string) => void;
  onSwipeLeft?: () => void;
  onSwipeRight?: () => void;
  className?: string;
}

export function Category3DFolderCard({
  category,
  onSelectCategory,
  onSwipeLeft,
  onSwipeRight,
  className = ''
}: Category3DFolderCardProps) {
  const { t, language } = useLanguage();
  const cardRef = useRef<HTMLDivElement>(null);

  // State interaksi 3D tilt & gestur swipe
  const [mouseOffset, setMouseOffset] = useState({ x: 0, y: 0 });
  const [isHovered, setIsHovered] = useState(false);
  const [touchStartX, setTouchStartX] = useState(0);
  const [touchStartY, setTouchStartY] = useState(0);
  const [swipeDeltaX, setSwipeDeltaX] = useState(0);

  const count = category.book_count ?? 0;
  const ddcCode = category.ddc_class_code || '000';

  // Event listener non-pasif untuk mendeteksi swipe horizontal & mencegah scroll vertikal browser
  useEffect(() => {
    const el = cardRef.current;
    if (!el) return;

    let startX = 0;
    let startY = 0;

    const handleNativeTouchStart = (e: TouchEvent) => {
      if (e.touches.length === 1) {
        startX = e.touches[0].clientX;
        startY = e.touches[0].clientY;
      }
    };

    const handleNativeTouchMove = (e: TouchEvent) => {
      if (e.touches.length === 1) {
        const dx = e.touches[0].clientX - startX;
        const dy = e.touches[0].clientY - startY;

        if (Math.abs(dx) > Math.abs(dy) && Math.abs(dx) > 12) {
          if (e.cancelable) {
            e.preventDefault();
          }
        }
      }
    };

    el.addEventListener('touchstart', handleNativeTouchStart, { passive: true });
    el.addEventListener('touchmove', handleNativeTouchMove, { passive: false });

    return () => {
      el.removeEventListener('touchstart', handleNativeTouchStart);
      el.removeEventListener('touchmove', handleNativeTouchMove);
    };
  }, []);

  const rafRef = useRef<number | null>(null);

  useEffect(() => {
    return () => {
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
    };
  }, []);

  const handleMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    if (!cardRef.current) return;
    const clientX = e.clientX;
    const clientY = e.clientY;
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    rafRef.current = requestAnimationFrame(() => {
      if (!cardRef.current) return;
      const rect = cardRef.current.getBoundingClientRect();
      const x = (clientX - rect.left) / rect.width - 0.5;
      const y = (clientY - rect.top) / rect.height - 0.5;
      setMouseOffset({ x, y });
    });
  };

  const handleMouseEnter = () => {
    setIsHovered(true);
  };

  const handleMouseLeave = () => {
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    setIsHovered(false);
    setMouseOffset({ x: 0, y: 0 });
  };

  const handleTouchStart = (e: React.TouchEvent<HTMLDivElement>) => {
    setIsHovered(true);
    if (e.touches.length > 0 && cardRef.current) {
      const touch = e.touches[0];
      setTouchStartX(touch.clientX);
      setTouchStartY(touch.clientY);
      setSwipeDeltaX(0);

      const rect = cardRef.current.getBoundingClientRect();
      const x = (touch.clientX - rect.left) / rect.width - 0.5;
      const y = (touch.clientY - rect.top) / rect.height - 0.5;
      setMouseOffset({ x, y });
    }
  };

  const handleTouchMove = (e: React.TouchEvent<HTMLDivElement>) => {
    if (e.touches.length > 0 && cardRef.current) {
      const clientX = e.touches[0].clientX;
      const clientY = e.touches[0].clientY;
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
      rafRef.current = requestAnimationFrame(() => {
        if (!cardRef.current) return;
        const dx = clientX - touchStartX;
        const dy = clientY - touchStartY;

        if (Math.abs(dx) > Math.abs(dy)) {
          setSwipeDeltaX(dx);
        }

        const rect = cardRef.current.getBoundingClientRect();
        const x = (clientX - rect.left) / rect.width - 0.5;
        const y = (clientY - rect.top) / rect.height - 0.5;
        setMouseOffset({ x, y });
      });
    }
  };

  const handleTouchEnd = () => {
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    const threshold = 40;
    if (swipeDeltaX < -threshold && onSwipeLeft) {
      onSwipeLeft();
    } else if (swipeDeltaX > threshold && onSwipeRight) {
      onSwipeRight();
    }

    setSwipeDeltaX(0);
    setTimeout(() => {
      setIsHovered(false);
      setMouseOffset({ x: 0, y: 0 });
    }, 180);
  };

  // Sudut rotasi 3D dinamis
  const swipeRotationY = (swipeDeltaX / 120) * 25;
  const rotateY = isHovered ? (mouseOffset.x * 14 + swipeRotationY) : 0;
  const rotateX = isHovered ? -mouseOffset.y * 10 : 0;
  const translateY = isHovered ? -8 : 0;

  return (
    <div
      ref={cardRef}
      onClick={() => onSelectCategory(category.id)}
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
      onMouseMove={handleMouseMove}
      onTouchStart={handleTouchStart}
      onTouchMove={handleTouchMove}
      onTouchEnd={handleTouchEnd}
      className={`group relative perspective-1000 cursor-pointer select-none touch-pan-y touch-manipulation w-full ${className}`}
      title={`${category.name} (${count} ${t('readyBooksBadge')})`}
    >
      {/* Kontainer Objek Folder 3D dengan Ukuran & Tinggi Identik */}
      <div
        className="relative transform-style-3d transition-transform duration-200 flex flex-col justify-end pt-5 lg:pt-7 w-full gpu-smooth"
        style={{
          transform: `translate3d(0, ${translateY}px, 0) rotateY(${rotateY}deg) rotateX(${rotateX}deg)`
        }}
      >
        {/* 1. TAB INDEX ATAS FOLDER (Top Folder Tab - DDC Notation) */}
        <div className="absolute top-0 left-3 z-20 flex items-center space-x-1 px-2.5 lg:px-3.5 py-0.5 lg:py-1 rounded-t-xl bg-gradient-to-r from-[#0D3323] via-[#14422F] to-[#1B523B] border-t-2 border-l border-r border-[#D9B76A]/60 text-[#D9B76A] font-mono font-bold text-[9px] lg:text-[11px] shadow-sm transform-style-3d group-hover:border-[#D9B76A] transition-colors">
          <Binary className="w-2.5 h-2.5 lg:w-3 lg:h-3 text-[#D9B76A] shrink-0" />
          <span>DDC {ddcCode}</span>
        </div>

        {/* 2. LEMBARAN DOKUMEN/NASKAH DI DALAM FOLDER (Inner Document Paper) */}
        <div 
          className="absolute inset-x-2.5 lg:inset-x-3 top-2.5 lg:top-3.5 h-14 lg:h-20 rounded-t-xl bg-[#FAF7F0] border border-[#D9B76A]/40 p-2 lg:p-3 shadow-inner transform-style-3d transition-transform duration-300 ease-out group-hover:-translate-y-3 z-0 overflow-hidden"
          style={{
            backgroundImage: 'radial-gradient(#D9B76A 0.5px, transparent 0.5px)',
            backgroundSize: '8px 8px',
            opacity: 0.95
          }}
        >
          {/* Garis halus dokumen & cap emas */}
          <div className="flex items-center justify-between opacity-50">
            <div className="h-1 bg-stone-300 rounded-full w-16 lg:w-24" />
            <div className="w-3.5 h-3.5 lg:w-4 lg:h-4 rounded-full border border-[#D9B76A] flex items-center justify-center bg-[#D9B76A]/10">
              <Sparkles className="w-2 h-2 lg:w-2.5 lg:h-2.5 text-[#D9B76A]" />
            </div>
          </div>
          <div className="h-1 bg-stone-200 rounded-full w-20 lg:w-32 mt-1.5 opacity-50" />
        </div>

        {/* 3. COVER DEPAN FOLDER 3D DENGAN UKURAN DAN TINGGI IDENTIK (Standardized Uniform Dimensions) */}
        <div 
          className="relative z-10 w-full h-[148px] sm:h-[168px] lg:h-[235px] rounded-2xl bg-gradient-to-br from-[#1B523B] via-[#14422F] to-[#0B2A1C] border border-[#D9B76A]/40 p-3 sm:p-3.5 lg:p-5 shadow-xl flex flex-col justify-between overflow-hidden transform-style-3d group-hover:border-[#D9B76A]/90 transition-all duration-300"
          style={{
            boxShadow: isHovered 
              ? '0 20px 30px -10px rgba(11, 42, 28, 0.45), 0 0 18px rgba(217, 183, 106, 0.3)' 
              : '0 10px 20px -5px rgba(11, 42, 28, 0.3)'
          }}
        >
          {/* Ornamen Garis Bingkai Emas Dalam Cover */}
          <div className="absolute inset-2 border border-[#D9B76A]/25 rounded-xl pointer-events-none group-hover:border-[#D9B76A]/50 transition-colors" />

          {/* Tekstur Kilau Diagonal */}
          <div 
            className="absolute inset-0 pointer-events-none" 
            style={{
              background: 'linear-gradient(120deg, rgba(255,255,255,0.08) 0%, transparent 40%, rgba(0,0,0,0.25) 100%)'
            }}
          />

          {/* Sisi Kiri Lipatan Folder (Spine Fold) */}
          <div className="absolute left-0 top-0 bottom-0 w-1.5 lg:w-2 bg-[#081F15] border-r border-[#D9B76A]/30 opacity-90" />

          {/* BAGIAN ATAS COVER: ICON, SLUG, JUDUL & DESKRIPSI */}
          <div className="relative z-10 space-y-1 pl-1">
            <div className="flex items-center justify-between gap-1.5 mb-0.5">
              <div className="p-1.5 lg:p-2 rounded-lg lg:rounded-xl bg-[#0B281B] border border-[#D9B76A]/30 text-[#D9B76A] shadow-inner group-hover:bg-[#174B35] group-hover:border-[#D9B76A] transition-colors shrink-0">
                <Folder className="w-3.5 h-3.5 lg:w-5 lg:h-5 text-[#D9B76A]" />
              </div>
              <span className="text-[9px] lg:text-[10px] font-mono font-semibold text-[#D9B76A] bg-[#092217]/90 px-1.5 py-0.5 rounded border border-[#D9B76A]/30 truncate max-w-[95px] lg:max-w-[120px]">
                /{category.slug}
              </span>
            </div>

            {/* Nama Kategori */}
            <div className="h-8 sm:h-9 lg:h-12 flex items-center">
              <h3 className="text-xs sm:text-sm lg:text-lg font-bold text-white font-serif tracking-wide leading-tight group-hover:text-[#F4E6C8] transition-colors line-clamp-2 drop-shadow-sm">
                {category.name}
              </h3>
            </div>

            {/* Deskripsi Kategori */}
            <div className="hidden sm:block sm:h-7 lg:h-10">
              <p className="text-[10px] lg:text-xs text-[#E3D7BF]/80 line-clamp-2 leading-snug font-normal">
                {category.description || (language === 'en' ? 'Explore books and research in this subject category.' : 'Jelajahi naskah dan literatur dalam kategori bidang keilmuan ini.')}
              </p>
            </div>
          </div>

          {/* BAGIAN BAWAH COVER: JUMLAH BUKU BADGE & TOMBOL JELAJAHI */}
          <div className="relative z-10 pt-1.5 lg:pt-3 border-t border-[#D9B76A]/25 flex items-center justify-between pl-1">
            {/* Jumlah Buku Badge */}
            <span className={`text-[9px] sm:text-[10px] lg:text-[11px] font-bold px-2 py-0.5 lg:py-1 rounded-lg flex items-center space-x-1 border shadow-inner ${
              count > 0 
                ? 'bg-[#0B251A] text-[#D9B76A] border-[#D9B76A]/40' 
                : 'bg-[#092016] text-stone-400 border-stone-800'
            }`}>
              <BookOpen className="w-3 h-3 text-[#D9B76A] shrink-0" />
              <span className="font-mono">{count} {t('readyBooksBadge')}</span>
            </span>

            {/* Action Link: Buka Buku */}
            <div className="flex items-center space-x-0.5 text-[10px] lg:text-xs font-bold text-white group-hover:text-[#D9B76A] transition-colors">
              <span className="hidden xs:inline">{t('openCategoryBooks')}</span>
              <ChevronRight className="w-3.5 h-3.5 lg:w-4 lg:h-4 text-[#D9B76A] group-hover:translate-x-1 transition-transform duration-200" />
            </div>
          </div>
        </div>

        {/* 4. BAYANGAN UTAMA BUKU FOLDER (Ambient Drop Shadow) */}
        <div 
          className="w-[90%] mx-auto h-3.5 rounded-full bg-black/50 blur-md mt-1 transition-all duration-300 pointer-events-none transform-style-3d"
          style={{
            transform: isHovered ? 'scale(1.04) translateY(3px)' : 'scale(0.96) translateY(0px)',
            opacity: isHovered ? 0.65 : 0.4
          }}
        />
      </div>
    </div>
  );
}
