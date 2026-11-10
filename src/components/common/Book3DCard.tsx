import React, { useState, useRef } from 'react';
import { Book } from '../../types/database';
import { 
  Bookmark, 
  Check, 
  Heart, 
  BookmarkCheck, 
  Rotate3D, 
  RotateCcw, 
  BookOpen
} from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';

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

  // State interaksi 3D
  const [mouseOffset, setMouseOffset] = useState({ x: 0, y: 0 });
  const [isHovered, setIsHovered] = useState(false);
  const [isRotateActive, setIsRotateActive] = useState(false);
  const [customYAngle, setCustomYAngle] = useState(0); // Tambahan derajat rotasi manual
  const [imageError, setImageError] = useState(false);

  // State drag sentuh / mouse untuk putar 3D
  const [isDragging, setIsDragging] = useState(false);
  const [dragStartX, setDragStartX] = useState(0);
  const [touchStartY, setTouchStartY] = useState(0);
  const rafRef = useRef<number | null>(null);

  // Tangani gerak mouse pada hover dengan requestAnimationFrame agar bebas lag
  const handleMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    if (isDragging) return;
    if (!containerRef.current) return;
    const clientX = e.clientX;
    const clientY = e.clientY;
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    rafRef.current = requestAnimationFrame(() => {
      if (!containerRef.current) return;
      const rect = containerRef.current.getBoundingClientRect();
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
    setIsDragging(false);
  };

  // Tangani gestur sentuh (Touch) pada mobile tanpa mengganggu scroll native browser
  const handleTouchStart = (e: React.TouchEvent<HTMLDivElement>) => {
    setIsHovered(true);
    if (e.touches.length > 0) {
      const touch = e.touches[0];
      setDragStartX(touch.clientX);
      setTouchStartY(touch.clientY);
      if (containerRef.current) {
        const rect = containerRef.current.getBoundingClientRect();
        const x = (touch.clientX - rect.left) / rect.width - 0.5;
        const y = (touch.clientY - rect.top) / rect.height - 0.5;
        setMouseOffset({ x, y });
      }
      if (isRotateActive) {
        setIsDragging(true);
      }
    }
  };

  const handleTouchMove = (e: React.TouchEvent<HTMLDivElement>) => {
    if (e.touches.length > 0) {
      const clientX = e.touches[0].clientX;
      const clientY = e.touches[0].clientY;
      if (rafRef.current) cancelAnimationFrame(rafRef.current);
      rafRef.current = requestAnimationFrame(() => {
        const deltaX = clientX - dragStartX;
        const deltaY = clientY - touchStartY;

        if (isRotateActive && isDragging && Math.abs(deltaX) > Math.abs(deltaY)) {
          setCustomYAngle(prev => (prev + deltaX * 0.8) % 360);
          setDragStartX(clientX);
        } else if (!isRotateActive && containerRef.current) {
          const rect = containerRef.current.getBoundingClientRect();
          const x = (clientX - rect.left) / rect.width - 0.5;
          const y = (clientY - rect.top) / rect.height - 0.5;
          setMouseOffset({ x, y });
        }
      });
    }
  };

  const handleTouchEnd = () => {
    if (rafRef.current) cancelAnimationFrame(rafRef.current);
    setIsDragging(false);
    setTimeout(() => {
      setIsHovered(false);
      setMouseOffset({ x: 0, y: 0 });
    }, 180);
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

  // Reset Posisi 3D
  const handleReset3D = (e: React.MouseEvent) => {
    e.stopPropagation();
    setIsRotateActive(false);
    setCustomYAngle(0);
    setMouseOffset({ x: 0, y: 0 });
  };

  // Drag handler untuk rotasi 360 manual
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

  // Hitung sudut rotasi 3D dinamis
  const baseRotateY = -20 + customYAngle;
  const baseRotateX = 6;
  const hoverY = isHovered && !isDragging ? mouseOffset.x * 18 : 0;
  const hoverX = isHovered && !isDragging ? -mouseOffset.y * 14 : 0;

  const currentRotateY = baseRotateY + hoverY;
  const currentRotateX = baseRotateX + hoverX;
  const currentTranslateY = isHovered ? -6 : 0;

  const categoryName = book.category?.name || 'Umum';
  const pubYear = book.publication_year || 2026;
  const ddcCode = book.ddc_number || '297';

  return (
    <div
      ref={containerRef}
      onClick={() => onSelectBook(book)}
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
      onMouseMove={handleMouseMove}
      onTouchStart={handleTouchStart}
      onTouchMove={handleTouchMove}
      onTouchEnd={handleTouchEnd}
      className={`p-1.5 sm:p-2.5 lg:p-3.5 rounded-xl sm:rounded-2xl bg-white border border-[#D9B76A]/25 hover:border-[#174B35]/50 shadow-xs hover:shadow-xl active:scale-[0.99] transition-all duration-300 flex flex-col justify-between cursor-pointer group min-w-0 w-full select-none touch-pan-y touch-manipulation ${className}`}
    >
      <div>
        {/* Header Atas Kartu: Status Badge & Kontrol Putar 3D */}
        <div className="flex items-center justify-between gap-1 mb-1 sm:mb-1.5 lg:mb-2.5 z-20">
          {/* Status Badge */}
          <span className="inline-flex items-center space-x-1 px-1.5 lg:px-2 py-0.5 rounded-md text-[8px] sm:text-[9px] lg:text-[10px] font-bold bg-[#174B35]/10 text-[#174B35] border border-[#174B35]/20 truncate max-w-[55%]">
            <span className="w-1.5 h-1.5 rounded-full bg-emerald-600 animate-pulse shrink-0" />
            <span className="uppercase tracking-wider truncate">{book.status === 'published' ? 'PUBLISHED' : categoryName}</span>
          </span>

          {/* Tombol Putar 3D */}
          <div className="flex items-center space-x-1">
            {isRotateActive && (
              <button
                type="button"
                onClick={handleReset3D}
                className="p-0.5 lg:p-1 rounded-md text-stone-500 hover:text-[#174B35] hover:bg-stone-100 transition-colors text-[8px] sm:text-[9px] lg:text-[10px] font-semibold flex items-center space-x-0.5 cursor-pointer touch-manipulation"
                title={t('reset3D')}
              >
                <RotateCcw className="w-2.5 h-2.5 sm:w-3 sm:h-3 text-[#D9B76A]" />
              </button>
            )}

            <button
              type="button"
              onClick={handleToggleRotate3D}
              className={`px-1.5 lg:px-2 py-0.5 rounded-md text-[8px] sm:text-[9px] lg:text-[10px] font-bold flex items-center space-x-1 transition-all shadow-2xs border cursor-pointer touch-manipulation ${
                isRotateActive
                  ? 'bg-[#174B35] text-[#D9B76A] border-[#D9B76A]/50 ring-1 ring-[#D9B76A]/40'
                  : 'bg-stone-50 text-[#594A3B] hover:text-[#174B35] hover:bg-[#174B35]/10 border-stone-200'
              }`}
              title={isRotateActive ? `${t('mode3DActive')} (${Math.round(customYAngle)}°)` : t('rotate3D')}
            >
              <Rotate3D className={`w-2.5 h-2.5 lg:w-3 lg:h-3 ${isRotateActive ? 'animate-spin-slow text-[#D9B76A]' : 'text-[#174B35]'}`} />
              <span>{isRotateActive ? `${Math.round(customYAngle)}°` : t('rotate3D')}</span>
            </button>
          </div>
        </div>

        {/* Canvas Tempat Objek Buku 3D Ditempatkan */}
        <div 
          className="relative w-full h-[108px] sm:h-[136px] lg:h-[215px] bg-gradient-to-b from-[#FAF8F5] via-[#F5F0E6]/50 to-[#FAF8F5] rounded-lg sm:rounded-xl flex items-center justify-center p-1.5 sm:p-2.5 lg:p-4 overflow-hidden perspective-1000 shadow-inner group/canvas mb-1 sm:mb-1.5 lg:mb-2.5 touch-pan-y touch-manipulation"
          onMouseDown={handleMouseDown}
          onMouseMove={handleMouseMoveDrag}
          onMouseUp={handleMouseUp}
        >
          {/* Tombol Aksi Cepat pada Kartu (Bookmark & Heart) */}
          <div className="absolute top-1.5 right-1.5 sm:top-2 sm:right-2 flex flex-col space-y-1 sm:space-y-1.5 z-30">
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onToggleLibrary(book.id);
              }}
              className={`p-1 sm:p-1.5 rounded-full shadow-md transition-all cursor-pointer ${
                isLib
                  ? 'bg-[#174B35] text-[#D9B76A] ring-2 ring-[#D9B76A]'
                  : 'bg-white/90 text-stone-400 hover:bg-[#174B35] hover:text-[#D9B76A]'
              }`}
              title={isLib ? t('savedInLibrary') : t('saveToLibrary')}
            >
              {isLib ? <Check className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#D9B76A]" /> : <Bookmark className="w-3 h-3 sm:w-3.5 sm:h-3.5" />}
            </button>

            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onToggleFavourite(book.id);
              }}
              className={`p-1 sm:p-1.5 rounded-full shadow-md transition-all cursor-pointer ${
                isFav
                  ? 'bg-rose-600 text-white ring-2 ring-rose-300'
                  : 'bg-white/90 text-stone-400 hover:bg-rose-600 hover:text-white'
              }`}
              title={isFav ? t('myFavouriteBook') : t('addToFavourites')}
            >
              <Heart className={`w-3 h-3 sm:w-3.5 sm:h-3.5 ${isFav ? 'fill-white text-white' : ''}`} />
            </button>
          </div>

          {/* Kontainer Objek Buku 3D Fisik (Zoom-Out Proporsional agar Buku Utuh & Kartu Kompak di Mobile) */}
          <div className="relative flex items-center justify-center w-full h-full scale-[0.64] sm:scale-[0.76] lg:scale-[0.94] transition-transform duration-300">
            
            {/* Objek Buku 3D */}
            <div
              className="relative transform-style-3d transition-transform duration-300 ease-out cursor-grab active:cursor-grabbing"
              style={{
                transform: `rotateY(${currentRotateY}deg) rotateX(${currentRotateX}deg) translateY(${currentTranslateY}px) scale(${isHovered ? 1.04 : 1})`,
                width: '104px',
                height: '144px'
              }}
            >
              {/* 1. MUKA COVER DEPAN (Front Cover Face) */}
              <div
                className="absolute inset-0 rounded-r-md rounded-l-xs overflow-hidden shadow-md transform-style-3d"
                style={{
                  transform: 'translateZ(8px)',
                  background: '#174B35'
                }}
              >
                {coverUrl && !imageError ? (
                  <div className="relative w-full h-full bg-[#0E3825]">
                    <img
                      src={coverUrl}
                      alt={book.title}
                      onError={() => setImageError(true)}
                      className="w-full h-full object-fill rounded-r-md"
                    />
                    {/* Kilau & Gradien Punggung Buku Kiri Cover */}
                    <div 
                      className="absolute inset-0 pointer-events-none" 
                      style={{
                        background: 'linear-gradient(to right, rgba(0,0,0,0.42) 0%, rgba(0,0,0,0.08) 4%, transparent 12%, rgba(255,255,255,0.08) 85%, transparent 100%)'
                      }}
                    />
                  </div>
                ) : (
                  /* Hardcover Klasik Bertema Maktabah */
                  <div 
                    className="w-full h-full p-2.5 flex flex-col justify-between text-white relative"
                    style={{
                      background: 'linear-gradient(135deg, #2B2118 0%, #174B35 50%, #0E3825 100%)'
                    }}
                  >
                    {/* Border Emas Ganda Halus Cover */}
                    <div className="absolute inset-1.5 border border-[#D9B76A]/40 rounded-sm pointer-events-none" />

                    {/* Header Cover: Kode DDC Badge */}
                    <div className="flex items-center justify-between z-10">
                      <span className="text-[6.5px] font-bold tracking-widest text-[#D9B76A] uppercase truncate max-w-[50px]">
                        {book.author?.split(' ')[0] || 'MAKTABAH'}
                      </span>
                      <span className="text-[7px] font-mono font-bold bg-[#D9B76A]/20 text-[#D9B76A] px-1 py-0.5 rounded border border-[#D9B76A]/40">
                        {ddcCode}
                      </span>
                    </div>

                    {/* Judul & Penulis Naskah */}
                    <div className="my-auto text-center z-10 px-0.5 space-y-1">
                      <div className="w-5 h-0.5 bg-[#D9B76A] mx-auto rounded-full" />
                      <h3 className="text-[10px] font-bold text-white leading-tight line-clamp-3 drop-shadow-sm font-serif">
                        {book.title}
                      </h3>
                      <p className="text-[8px] text-[#D9B76A]/90 italic truncate">
                        {book.author}
                      </p>
                    </div>

                    {/* Footer Cover: Brand & Tahun */}
                    <div className="flex items-center justify-between text-[6.5px] font-mono text-[#D9B76A]/70 z-10 border-t border-[#D9B76A]/20 pt-1">
                      <span>MAKTABAH</span>
                      <span>{pubYear}</span>
                    </div>

                    {/* Kilauan Punggung Buku Kiri */}
                    <div 
                      className="absolute inset-0 pointer-events-none" 
                      style={{
                        background: 'linear-gradient(to right, rgba(0,0,0,0.5) 0%, transparent 8%, rgba(255,255,255,0.05) 50%, transparent 100%)'
                      }}
                    />
                  </div>
                )}
              </div>

              {/* 2. PUNGGUNG BUKU (Spine Face - Left Edge) */}
              <div
                className="absolute top-0 bottom-0 left-0 bg-[#0E3825] border-r border-black/30 flex items-center justify-center overflow-hidden transform-style-3d"
                style={{
                  width: '16px',
                  transform: 'rotateY(-90deg) translateZ(0px)',
                  transformOrigin: 'left center',
                  background: 'linear-gradient(to bottom, #113626 0%, #0A2419 100%)'
                }}
              >
                <div className="flex items-center space-x-1 rotate-90 whitespace-nowrap text-[7px] font-bold text-[#D9B76A] tracking-wider uppercase opacity-90">
                  <BookOpen className="w-2 h-2 text-[#D9B76A] -rotate-90 shrink-0" />
                  <span className="truncate max-w-[100px]">{book.title}</span>
                </div>
              </div>

              {/* 3. KETEBALAN HALAMAN (Page Stack Face - Right Edge) */}
              <div
                className="absolute top-1 bottom-1 right-0 border-l border-amber-900/20 shadow-inner transform-style-3d"
                style={{
                  width: '16px',
                  transform: 'rotateY(90deg) translateZ(104px)',
                  transformOrigin: 'right center',
                  background: 'repeating-linear-gradient(to right, #FAF7F0 0px, #FAF7F0 1.5px, #E5DFC8 2px, #E5DFC8 3px)',
                  boxShadow: 'inset 0 0 6px rgba(0,0,0,0.15)'
                }}
              >
                <div 
                  className="w-full h-full opacity-60 pointer-events-none" 
                  style={{
                    backgroundImage: 'linear-gradient(to bottom, rgba(0,0,0,0.08) 1px, transparent 1px)',
                    backgroundSize: '100% 4px'
                  }}
                />
              </div>

              {/* 4. MUKA BAGIAN ATAS (Top Page Edge Face) */}
              <div
                className="absolute top-0 left-0 right-0 transform-style-3d"
                style={{
                  height: '16px',
                  transform: 'rotateX(90deg) translateZ(0px)',
                  transformOrigin: 'top center',
                  background: 'repeating-linear-gradient(to bottom, #FAF7F0 0px, #FAF7F0 1.5px, #E5DFC8 2px, #E5DFC8 3px)'
                }}
              />

              {/* 5. MUKA BAGIAN BAWAH (Bottom Page Edge Face) */}
              <div
                className="absolute bottom-0 left-0 right-0 transform-style-3d"
                style={{
                  height: '16px',
                  transform: 'rotateX(-90deg) translateZ(144px)',
                  transformOrigin: 'bottom center',
                  background: 'repeating-linear-gradient(to top, #FAF7F0 0px, #FAF7F0 1.5px, #E5DFC8 2px, #E5DFC8 3px)'
                }}
              />

              {/* 6. MUKA COVER BELAKANG (Back Cover Face) */}
              <div
                className="absolute inset-0 bg-[#0E3825] rounded-l-md rounded-r-xs p-2.5 text-white/60 flex flex-col justify-between transform-style-3d border border-stone-800"
                style={{
                  transform: 'translateZ(-8px) rotateY(180deg)',
                  background: 'linear-gradient(135deg, #123324 0%, #091F16 100%)'
                }}
              >
                <div className="border border-[#D9B76A]/30 p-1.5 rounded h-full flex flex-col justify-between text-[6.5px] font-mono">
                  <div className="flex justify-between text-[#D9B76A]">
                    <span>CATALOG ID</span>
                    <span>{book.id.slice(0, 6)}</span>
                  </div>
                  <div className="text-center my-auto">
                    <p className="font-arabic text-[11px] text-[#D9B76A] block" dir="rtl">مَكْتَبَةٌ</p>
                    <p className="text-[5.5px] text-stone-300 line-clamp-3 mt-1 leading-tight">
                      {book.description || 'Naskah terverifikasi dalam katalog perpustakaan digital Maktabah Elektronik.'}
                    </p>
                  </div>
                  <div className="text-right text-[#D9B76A]/80">
                    ISBN: {book.isbn || 'TERPROTEKSI'}
                  </div>
                </div>
              </div>

            </div>

            {/* Kontak Bayangan Lembut di Bawah Buku 3D (Ambient Shadow) */}
            <div
              className="absolute -bottom-2 w-24 h-3.5 rounded-full bg-black/35 blur-md transition-transform duration-300 pointer-events-none"
              style={{
                transform: `scale(${isHovered ? 1.15 : 1}) translateY(${isHovered ? 3 : 0}px)`
              }}
            />

          </div>

          {/* Indikator Memori Terakhir Dibaca */}
          {progress && progress.page > 1 && (
            <div className="absolute bottom-0 inset-x-0 bg-gradient-to-t from-black/85 via-black/50 to-transparent p-1 sm:p-1.5 pt-3 sm:pt-4 text-[8.5px] sm:text-[9px] text-[#D9B76A] font-bold flex items-center justify-between z-30 pointer-events-none">
              <span className="flex items-center gap-1 font-mono">
                <BookmarkCheck className="w-2.5 h-2.5 sm:w-3 sm:h-3 text-[#D9B76A]" />
                {t('pageProgress')} {progress.page}
              </span>
              <span className="font-mono text-stone-200">{progress.progressPercent}%</span>
            </div>
          )}
        </div>
      </div>

      {/* Bagian Bawah Kartu: Judul, Penulis & Kategori (Desain Awal Bersih Tanpa Tombol Bawah) */}
      <div className="min-w-0">
        <span className="text-[9px] sm:text-[10px] font-bold text-[#D9B76A] uppercase block truncate tracking-wider leading-tight">
          {categoryName}
        </span>
        <h4 className="text-[11px] sm:text-xs font-bold text-[#211E19] line-clamp-1 group-hover:text-[#174B35] transition-colors leading-tight sm:leading-snug mt-0.5">
          {book.title}
        </h4>
        <p className="text-[10px] sm:text-[11px] text-[#594A3B] line-clamp-1 mt-0.5 leading-tight font-medium">
          {book.author}
        </p>
      </div>
    </div>
  );
}
