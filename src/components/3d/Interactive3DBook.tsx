import React, { useState } from 'react';
import { Book } from '../../types/database';
import { BookReadingProgress } from '../../services/readingProgressService';
import { Css3DBook } from './Css3DBook';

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

  const currentPage = progress?.page || 1;
  const totalPages = progress?.totalPages || book.page_count || 1;
  const progressPercent =
    progress?.progressPercent ||
    Math.min(100, Math.round((currentPage / totalPages) * 100));

  const heightClass = size === 'sm' ? 'h-40' : size === 'lg' ? 'h-60' : 'h-48 sm:h-52';
  const widthClass = size === 'sm' ? 'w-28' : size === 'lg' ? 'w-44' : 'w-32 sm:w-36';
  const scaleClass =
    size === 'sm'
      ? 'scale-[0.42]'
      : size === 'lg'
      ? 'scale-[0.58]'
      : 'scale-[0.48] sm:scale-[0.54]';

  return (
    <div
      className={`group relative flex flex-col items-center justify-between cursor-pointer select-none transition-all duration-300 shrink-0 ${widthClass}`}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      onTouchStart={() => setIsHovered(true)}
      onTouchEnd={() => setTimeout(() => setIsHovered(false), 350)}
      onClick={() => onReadBook && onReadBook(book, currentPage)}
    >
      {/* 3D PERSPECTIVE BOOK CONTAINER (Rotate: -26deg -> Hover: 0deg, Perspective: 500px, Thickness: 50px) */}
      <div className={`relative ${heightClass} ${widthClass}`}>
        <Css3DBook
          book={book}
          coverUrl={coverUrl}
          isHovered={isHovered}
          scaleClassName={scaleClass}
          badgeText={`${progressPercent}%`}
        />
      </div>

      {/* METADATA INFO BELOW 3D BOOK */}
      <div className="mt-2 text-center space-y-1 w-full px-1">
        <h5 className="text-xs font-bold font-serif text-[#FAF7F0] sm:text-white truncate leading-tight group-hover:text-[#2EAF90] transition-colors drop-shadow-xs">
          {book.title}
        </h5>
        <div className="flex items-center justify-center space-x-1 text-[10px] text-[#2EAF90]/90 font-mono">
          <span>Hal. {currentPage}</span>
          <span>&bull;</span>
          <span className="font-bold text-amber-300">{progressPercent}%</span>
        </div>

        {/* Progress bar */}
        <div className="w-full bg-black/40 h-1.5 rounded-full overflow-hidden border border-[#2EAF90]/40 mt-1">
          <div
            className="bg-gradient-to-r from-emerald-500 to-[#2EAF90] h-full rounded-full transition-all duration-500"
            style={{ width: `${progressPercent}%` }}
          />
        </div>
      </div>
    </div>
  );
}
