import React, { useState } from 'react';
import { BookOpen, Sparkles, Book as BookIcon } from 'lucide-react';
import { Book } from '../../types/database';
import { BookReadingProgress } from '../../services/readingProgressService';

interface Interactive3DBookProps {
  book: Book;
  progress?: BookReadingProgress;
  coverUrl?: string | null;
  onReadBook?: (book: Book, startPage?: number) => void;
  size?: 'sm' | 'md' | 'lg';
}

export function Interactive3DBook({
  book,
  progress,
  coverUrl,
  onReadBook,
  size = 'md'
}: Interactive3DBookProps) {
  const [isHovered, setIsHovered] = useState<boolean>(false);
  const [rotationY, setRotationY] = useState<number>(24);

  const currentPage = progress?.page || 1;
  const totalPages = progress?.totalPages || book.page_count || 1;
  const progressPercent = progress?.progressPercent || Math.min(100, Math.round((currentPage / totalPages) * 100));

  // Dimensi berdasarkan prop size
  const heightClass = size === 'sm' ? 'h-48' : size === 'lg' ? 'h-64' : 'h-56';
  const widthClass = size === 'sm' ? 'w-32' : size === 'lg' ? 'w-44' : 'w-36';

  return (
    <div
      className={`group relative flex flex-col items-center justify-between cursor-pointer select-none transition-all duration-300 ${widthClass}`}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => {
        setIsHovered(false);
        setRotationY(24);
      }}
      onClick={() => onReadBook && onReadBook(book, currentPage)}
    >
      {/* 3D PERSPECTIVE BOOK CONTAINER */}
      <div
        className={`relative ${heightClass} ${widthClass} transition-transform duration-500 ease-out`}
        style={{
          perspective: '1200px',
          transformStyle: 'preserve-3d',
        }}
      >
        {/* 3D BOOK OBJECT */}
        <div
          className="relative w-full h-full rounded-r-md transition-all duration-500"
          style={{
            transformStyle: 'preserve-3d',
            transform: `rotateY(${isHovered ? rotationY - 14 : rotationY}deg) rotateX(3deg) translateZ(${isHovered ? '20px' : '0px'})`,
            boxShadow: isHovered
              ? '-18px 30px 45px -10px rgba(0,0,0,0.7), 0 0 25px rgba(217,183,106,0.4)'
              : '-8px 14px 25px -5px rgba(0,0,0,0.55)'
          }}
        >
          {/* 1. FRONT COVER */}
          <div
            className="absolute inset-0 rounded-r-md overflow-hidden bg-[#174B35] border-r-2 border-[#D9B76A]/50 flex flex-col justify-between p-3"
            style={{
              backfaceVisibility: 'hidden',
              transform: 'translateZ(14px)',
            }}
          >
            {coverUrl ? (
              <img
                src={coverUrl}
                alt={book.title}
                className="absolute inset-0 w-full h-full object-cover rounded-r-md"
              />
            ) : (
              <div className="w-full h-full bg-gradient-to-br from-[#174B35] via-[#0E3825] to-[#0A2217] text-white flex flex-col justify-between p-3 rounded-r-md border border-[#D9B76A]/40 shadow-inner">
                <div>
                  <span className="text-[9px] font-mono font-bold text-[#D9B76A] uppercase tracking-wider block">
                    {book.ddc_number ? `DDC ${book.ddc_number}` : 'Naskah Digital'}
                  </span>
                  <h4 className="text-xs font-bold font-serif leading-tight mt-1 line-clamp-3 text-white">
                    {book.title}
                  </h4>
                </div>
                <div className="pt-2 border-t border-[#D9B76A]/20">
                  <span className="text-[10px] text-stone-300 block truncate font-serif italic">
                    {book.author || 'Pustakawan'}
                  </span>
                </div>
              </div>
            )}

            {/* Overlaid Gold Badge / Progress Badge */}
            <div className="absolute top-2 right-2 z-10">
              <span className="px-2 py-0.5 rounded-md bg-black/80 backdrop-blur-md text-[#D9B76A] font-mono font-bold text-[9px] border border-[#D9B76A]/50 shadow-md">
                {progressPercent}%
              </span>
            </div>
          </div>

          {/* 2. BOOK SPINE (KETEBALAN TULANG BELAKANG BUKU 3D) */}
          <div
            className="absolute top-0 bottom-0 left-0 w-[28px] bg-gradient-to-r from-[#0a2217] via-[#174B35] to-[#0a2217] text-[#D9B76A] flex items-center justify-center border-y border-l border-[#D9B76A]/40 shadow-md"
            style={{
              transform: 'translateX(-14px) rotateY(-90deg)',
              transformOrigin: 'right center',
            }}
          >
            <span className="text-[8px] font-bold font-serif uppercase tracking-widest text-[#D9B76A] whitespace-nowrap rotate-90 truncate max-w-[145px]">
              {book.title}
            </span>
          </div>

          {/* 3. PAGE EDGE STACK (KETEBALAN TUMPUKAN KERTAS HALAMAN 3D) */}
          <div
            className="absolute top-1 bottom-1 right-0 w-[26px] rounded-r-xs shadow-inner"
            style={{
              transform: 'translateZ(0px) rotateY(90deg)',
              transformOrigin: 'right center',
              backgroundColor: '#faf5e8',
              backgroundImage: 'repeating-linear-gradient(0deg, #d9d0ba, #d9d0ba 2px, #faf5e8 2px, #faf5e8 4px)'
            }}
          />

          {/* 4. BACK COVER */}
          <div
            className="absolute inset-0 rounded-l-md bg-[#0a2217] border border-[#D9B76A]/30"
            style={{
              transform: 'translateZ(-14px) rotateY(180deg)',
            }}
          />
        </div>
      </div>

      {/* METADATA INFO BELOW 3D BOOK */}
      <div className="mt-3 text-center space-y-1 w-full px-1">
        <h5 className="text-xs font-bold font-serif text-[#174B35] truncate leading-tight group-hover:text-[#D9B76A] transition-colors">
          {book.title}
        </h5>
        <div className="flex items-center justify-center space-x-1 text-[10px] text-stone-500 font-mono">
          <span>Hal. {currentPage}</span>
          <span>&bull;</span>
          <span className="font-bold text-[#174B35]">{progressPercent}%</span>
        </div>

        {/* Progress bar */}
        <div className="w-full bg-stone-200 h-1.5 rounded-full overflow-hidden border border-[#D9B76A]/30 mt-1">
          <div
            className="bg-gradient-to-r from-[#174B35] to-[#D9B76A] h-full rounded-full transition-all duration-500"
            style={{ width: `${progressPercent}%` }}
          />
        </div>
      </div>
    </div>
  );
}
