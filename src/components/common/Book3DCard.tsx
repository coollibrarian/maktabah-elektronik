import React, { useState, useRef } from 'react';
import { Book } from '../../types/database';
import { 
  Bookmark, 
  Check, 
  Heart, 
  BookmarkCheck, 
  Rotate3D, 
  RotateCcw
} from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { Css3DBook } from '../3d/Css3DBook';

interface Book3DCardProps {
  book: Book;
  coverUrl?: string | null;
  isLib?: boolean;
  isFav?: boolean;
  progress?: { page: number; progressPercent: number };
  onSelectBook: (book: Book) => void;
  onReadBook?: (book: Book) => void;
  onToggleLibrary: (bookId: string) => void;
  onToggleFavourite: (bookId: string) => void;
  className?: string;
}

export function Book3DCard({
  book,
  coverUrl,
  isLib = false,
  isFav = false,
  progress,
  onSelectBook,
  onToggleLibrary,
  onToggleFavourite,
  className = ''
}: Book3DCardProps) {
  const { t } = useLanguage();
  const containerRef = useRef<HTMLDivElement>(null);

  // State interaksi 3D (Default: -26deg -> Hover: 0deg sesuai referensi 3D Book CSS)
  const [isHovered, setIsHovered] = useState(false);
  const [isRotateActive, setIsRotateActive] = useState(false);
  const [customYAngle, setCustomYAngle] = useState(0);

  // State drag sentuh / mouse untuk putar 3D manual
  const [isDragging, setIsDragging] = useState(false);
  const [dragStartX, setDragStartX] = useState(0);
  const [touchStartY, setTouchStartY] = useState(0);
  const rafRef = useRef<number | null>(null);

  const handleMouseEnter = () => {
    setIsHovered(true);
  };

  const handleMouseLeave = () => {
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    setIsHovered(false);
    setIsDragging(false);
  };

  const handleTouchStart = (e: React.TouchEvent<HTMLDivElement>) => {
    setIsHovered(true);
    if (e.touches.length > 0) {
      const touch = e.touches[0];
      setDragStartX(touch.clientX);
      setTouchStartY(touch.clientY);
      if (isRotateActive) {
        setIsDragging(true);
      }
    }
  };

  const handleTouchMove = (e: React.TouchEvent<HTMLDivElement>) => {
    if (!isRotateActive || !isDragging) return;
    if (e.touches.length > 0) {
      const clientX = e.touches[0].clientX;
      const clientY = e.touches[0].clientY;
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
      rafRef.current = requestAnimationFrame(() => {
        const deltaX = clientX - dragStartX;
        const deltaY = clientY - touchStartY;
        if (Math.abs(deltaX) > Math.abs(deltaY)) {
          setCustomYAngle(prev => (prev + deltaX * 0.8) % 360);
          setDragStartX(clientX);
        }
      });
    }
  };

  const handleTouchEnd = () => {
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    setIsDragging(false);
    setTimeout(() => {
      setIsHovered(false);
    }, 350);
  };

  // Tombol Putar 3D: Tambahkan 45 derajat setiap klik atau reset jika > 360
  const handleToggleRotate3D = (e: React.MouseEvent) => {
    e.stopPropagation();
    if (!isRotateActive) {
      setIsRotateActive(true);
      setCustomYAngle(prev => (prev === 0 ? 45 : (prev + 45) % 360));
    } else {
      const nextAngle = (customYAngle + 45) % 360;
      if (nextAngle === 0) {
        setIsRotateActive(false);
        setCustomYAngle(0);
      } else {
        setCustomYAngle(nextAngle);
      }
    }
  };

  const handleReset3D = (e: React.MouseEvent) => {
    e.stopPropagation();
    setIsRotateActive(false);
    setCustomYAngle(0);
  };

  const handleMouseDown = (e: React.MouseEvent) => {
    if (!isRotateActive) return;
    setIsDragging(true);
    setDragStartX(e.clientX);
  };

  const handleMouseMoveDrag = (e: React.MouseEvent) => {
    if (!isDragging || !isRotateActive) return;
    const deltaX = e.clientX - dragStartX;
    setCustomYAngle(prev => (prev + deltaX * 0.8) % 360);
    setDragStartX(e.clientX);
  };

  const handleMouseUp = () => {
    setIsDragging(false);
  };

  const categoryName = book.category?.name || 'Umum';
  const pubYear = book.publication_year || 2026;
  const ddcCode = book.ddc_number || '297';

  return (
    <div
      ref={containerRef}
      onClick={() => onSelectBook(book)}
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
      onTouchStart={handleTouchStart}
      onTouchMove={handleTouchMove}
      onTouchEnd={handleTouchEnd}
      className={`h-full p-2 sm:p-3 lg:p-3.5 rounded-2xl bg-white border border-[#2EAF90]/35 hover:border-[#166554]/60 shadow-xs hover:shadow-xl active:scale-[0.99] transition-all duration-300 flex flex-col justify-between cursor-pointer group min-w-0 w-full overflow-hidden select-none touch-pan-y touch-manipulation ${className}`}
    >
      <div className="flex-1 min-h-0 flex flex-col">
        {/* Header Atas Kartu: Status Badge & Kontrol Putar 3D */}
        <div className="flex items-center justify-between gap-1 mb-1.5 sm:mb-2 z-20 shrink-0">
          <span className="inline-flex items-center space-x-1 px-1.5 sm:px-2 py-0.5 rounded-md text-[8.5px] sm:text-[9.5px] lg:text-[10px] font-bold bg-[#166554]/10 text-[#166554] border border-[#166554]/20 truncate max-w-[56%]">
            <span className="w-1.5 h-1.5 rounded-full bg-emerald-600 animate-pulse shrink-0" />
            <span className="uppercase tracking-wider truncate">{book.status === 'published' ? 'PUBLISHED' : categoryName}</span>
          </span>

          <div className="flex items-center space-x-1 shrink-0">
            {isRotateActive && (
              <button
                type="button"
                onClick={handleReset3D}
                className="p-0.5 lg:p-1 rounded-md text-stone-500 hover:text-[#166554] hover:bg-stone-100 transition-colors text-[8.5px] sm:text-[9.5px] lg:text-[10px] font-semibold flex items-center space-x-0.5 cursor-pointer touch-manipulation"
                title={t('reset3D')}
              >
                <RotateCcw className="w-2.5 h-2.5 sm:w-3 sm:h-3 text-[#2EAF90]" />
              </button>
            )}

            <button
              type="button"
              onClick={handleToggleRotate3D}
              className={`px-1.5 sm:px-2 py-0.5 rounded-md text-[8.5px] sm:text-[9.5px] lg:text-[10px] font-bold flex items-center space-x-1 transition-all shadow-2xs border cursor-pointer touch-manipulation ${
                isRotateActive
                  ? 'bg-[#166554] text-[#2EAF90] border-[#2EAF90]/50 ring-1 ring-[#2EAF90]/40'
                  : 'bg-[#FAF7F0] text-[#2E5244] hover:text-[#166554] hover:bg-[#166554]/10 border-[#2EAF90]/30'
              }`}
              title={isRotateActive ? `${t('mode3DActive')} (${Math.round(customYAngle)}°)` : t('rotate3D')}
            >
              <Rotate3D className={`w-2.5 h-2.5 lg:w-3 lg:h-3 ${isRotateActive ? 'animate-spin-slow text-[#2EAF90]' : 'text-[#166554]'}`} />
              <span>{isRotateActive ? `${Math.round(customYAngle)}°` : t('rotate3D')}</span>
            </button>
          </div>
        </div>

        {/* Panggung Studio 3D Book (Sesuai Konsep Referensi: Permukaan Krem Hangat #F2EFE9 + Buku 3D Perspective 500px) */}
        <div
          className="relative w-full flex-1 min-h-[124px] sm:min-h-[160px] lg:h-[212px] lg:flex-none bg-[#F2EFE9] border border-[#2EAF90]/25 rounded-xl flex items-center justify-center p-2 sm:p-3 overflow-hidden group/canvas mb-1.5 sm:mb-2 touch-pan-y touch-manipulation"
          onMouseDown={handleMouseDown}
          onMouseMove={handleMouseMoveDrag}
          onMouseUp={handleMouseUp}
        >
          {/* Badge DDC Kiri Atas */}
          <div className="absolute top-1.5 left-1.5 sm:top-2 sm:left-2 z-20 pointer-events-none">
            <span className="px-1.5 py-0.5 rounded-md bg-[#166554]/90 text-[#2EAF90] font-mono font-bold text-[8px] sm:text-[9px] shadow-2xs border border-[#2EAF90]/40">
              DDC {ddcCode}
            </span>
          </div>

          {/* Tombol Aksi Cepat Kanan Atas (Bookmark & Heart) */}
          <div className="absolute top-1.5 right-1.5 sm:top-2 sm:right-2 flex flex-col space-y-1 sm:space-y-1.5 z-30">
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onToggleLibrary(book.id);
              }}
              className={`p-1.5 rounded-full shadow-md transition-all cursor-pointer ${
                isLib
                  ? 'bg-[#166554] text-[#2EAF90] ring-2 ring-[#2EAF90]'
                  : 'bg-white/95 text-stone-400 hover:bg-[#166554] hover:text-[#2EAF90] border border-stone-200/80'
              }`}
              title={isLib ? t('savedInLibrary') : t('saveToLibrary')}
            >
              {isLib ? <Check className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#2EAF90]" /> : <Bookmark className="w-3 h-3 sm:w-3.5 sm:h-3.5" />}
            </button>

            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onToggleFavourite(book.id);
              }}
              className={`p-1.5 rounded-full shadow-md transition-all cursor-pointer ${
                isFav
                  ? 'bg-rose-600 text-white ring-2 ring-rose-300'
                  : 'bg-white/95 text-stone-400 hover:bg-rose-600 hover:text-white border border-stone-200/80'
              }`}
              title={isFav ? t('myFavouriteBook') : t('addToFavourites')}
            >
              <Heart className={`w-3 h-3 sm:w-3.5 sm:h-3.5 ${isFav ? 'fill-white text-white' : ''}`} />
            </button>
          </div>

          {/* Komponen Buku 3D Presisi (Rotate: -26deg -> Hover: 0deg, Perspective: 500px, Thickness: 50px, 200x300) */}
          <Css3DBook
            book={book}
            coverUrl={coverUrl}
            isHovered={isHovered}
            isDragging={isDragging}
            customYAngle={customYAngle}
            scaleClassName="scale-[0.38] sm:scale-[0.47] lg:scale-[0.56]"
          />

          {/* Indikator Memori Terakhir Dibaca */}
          {progress && progress.page > 1 && (
            <div className="absolute bottom-0 inset-x-0 bg-gradient-to-t from-black/85 via-black/55 to-transparent p-1.5 pt-3.5 text-[8.5px] sm:text-[9px] text-[#2EAF90] font-bold flex items-center justify-between z-30 pointer-events-none">
              <span className="flex items-center gap-1 font-mono">
                <BookmarkCheck className="w-2.5 h-2.5 sm:w-3 sm:h-3 text-[#2EAF90]" />
                {t('pageProgress')} {progress.page}
              </span>
              <span className="font-mono text-stone-200">{progress.progressPercent}%</span>
            </div>
          )}
        </div>
      </div>

      {/* Bagian Bawah Kartu: Kategori, Tahun, Judul & Penulis */}
      <div className="min-w-0 shrink-0 pt-1 border-t border-[#2EAF90]/15">
        <div className="flex items-center justify-between gap-1">
          <span className="text-[9px] sm:text-[10px] font-extrabold text-[#2EAF90] uppercase block truncate tracking-wider leading-tight">
            {categoryName}
          </span>
          <span className="text-[8.5px] sm:text-[9px] font-mono font-semibold text-[#2E5244]/80 shrink-0">
            {pubYear}
          </span>
        </div>
        <h4
          title={book.title}
          className="text-[11px] sm:text-xs font-bold text-[#0D3222] line-clamp-2 group-hover:text-[#166554] transition-colors leading-snug mt-0.5 break-words"
        >
          {book.title}
        </h4>
        {book.subtitle && book.subtitle.trim() && (
          <p
            title={book.subtitle}
            data-testid="card-book-subtitle"
            className="text-[10px] sm:text-[10.5px] text-[#2E5244]/90 italic line-clamp-1 mt-0.5 leading-tight break-words"
          >
            {book.subtitle}
          </p>
        )}
        <p
          title={book.author}
          className="text-[10px] sm:text-[11px] text-[#2E5244] line-clamp-1 mt-0.5 leading-tight font-medium break-words"
        >
          {book.author}
        </p>
      </div>
    </div>
  );
}
