import React, { useState, useEffect } from 'react';
import { Book } from '../../types/database';
import { Bookmark, Check, Heart } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { BookCoverImage, getSyncCachedCoverUrl } from './BookCoverImage';
import { getPreferBlobUrl, isImagePreloaded } from '../../lib/mediaPreloadCache';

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
  const [imgFailed, setImgFailed] = useState(false);

  const syncCached = getSyncCachedCoverUrl(book.cover_path);
  const preferredPropUrl = getPreferBlobUrl(coverUrl);
  const effectiveCoverUrl =
    (syncCached && syncCached.startsWith('blob:'))
      ? syncCached
      : (preferredPropUrl || syncCached);

  useEffect(() => {
    setImgFailed(false);
  }, [book.id, effectiveCoverUrl]);

  const categoryName = book.category?.name || t('catalogGeneral');
  const pubYear = book.publication_year || 2026;
  const ddcCode = book.ddc_number || '297';

  return (
    <article
      onClick={() => onSelectBook(book)}
      role="button"
      tabIndex={0}
      onKeyDown={(e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          onSelectBook(book);
        }
      }}
      className={`h-full rounded-2xl bg-white border border-[#2EAF90]/20 hover:border-[#166554]/55 p-2.5 sm:p-3 transition-colors duration-150 flex flex-col justify-between cursor-pointer group min-w-0 w-full overflow-hidden select-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#166554] ${className}`}
    >
      {/* Cover Frame 3:4 */}
      <div className="relative w-full aspect-[3/4] rounded-xl overflow-hidden bg-[#FAF7F0] border border-[#2EAF90]/15 mb-2.5 shrink-0">
        {effectiveCoverUrl && isImagePreloaded(effectiveCoverUrl) && !imgFailed ? (
          <img
            src={effectiveCoverUrl}
            alt={book.title}
            loading="eager"
            decoding="sync"
            onError={() => setImgFailed(true)}
            className="w-full h-full object-cover transition-transform duration-200 group-hover:scale-[1.02]"
          />
        ) : book.cover_path && !imgFailed ? (
          <BookCoverImage
            coverPath={book.cover_path}
            alt={book.title}
            containerClassName="w-full h-full flex items-center justify-center bg-[#FAF7F0]"
            className="w-full h-full object-cover transition-transform duration-200 group-hover:scale-[1.02]"
            fallbackIconClassName="w-6 h-6 text-[#166554]"
          />
        ) : (
          <div className="w-full h-full bg-[#0D3222] p-3 sm:p-4 flex flex-col justify-between text-[#FAF7F0]">
            <span className="text-[9px] font-mono font-semibold text-[#2EAF90] tracking-wider">
              DDC {ddcCode}
            </span>
            <p className="font-serif font-bold text-xs sm:text-sm leading-snug line-clamp-4 text-white">
              {book.title}
            </p>
            <span className="text-[10px] text-[#FAF7F0]/75 truncate">
              {book.author}
            </span>
          </div>
        )}

        {/* Top-Left Minimal DDC Tag */}
        <span className="absolute top-2 left-2 z-10 pointer-events-none px-1.5 py-0.5 rounded-md bg-[#0D3222]/85 text-[#FAF7F0] font-mono font-semibold text-[9px] tabular-nums border border-[#2EAF90]/30">
          {ddcCode}
        </span>

        {/* Top-Right Quick Actions */}
        <div className="absolute top-2 right-2 z-20 flex flex-col gap-1.5">
          <button
            type="button"
            onClick={(e) => {
              e.stopPropagation();
              onToggleLibrary(book.id);
            }}
            className={`w-7 h-7 rounded-lg flex items-center justify-center transition-colors duration-150 cursor-pointer border ${
              isLib
                ? 'bg-[#166554] text-[#2EAF90] border-[#166554]'
                : 'bg-white/95 text-[#2E5244] border-gray-200 hover:bg-[#166554] hover:text-white hover:border-[#166554]'
            }`}
            title={isLib ? t('savedInLibrary') : t('saveToLibrary')}
            aria-label={isLib ? t('savedInLibrary') : t('saveToLibrary')}
          >
            {isLib ? <Check className="w-3.5 h-3.5" /> : <Bookmark className="w-3.5 h-3.5" />}
          </button>

          <button
            type="button"
            onClick={(e) => {
              e.stopPropagation();
              onToggleFavourite(book.id);
            }}
            className={`w-7 h-7 rounded-lg flex items-center justify-center transition-colors duration-150 cursor-pointer border ${
              isFav
                ? 'bg-rose-600 text-white border-rose-600'
                : 'bg-white/95 text-[#2E5244] border-gray-200 hover:bg-rose-600 hover:text-white hover:border-rose-600'
            }`}
            title={isFav ? t('myFavouriteBook') : t('addToFavourites')}
            aria-label={isFav ? t('myFavouriteBook') : t('addToFavourites')}
          >
            <Heart className={`w-3.5 h-3.5 ${isFav ? 'fill-white text-white' : ''}`} />
          </button>
        </div>

        {/* Bottom Reading Progress Strip */}
        {progress && progress.page > 1 && (
          <div className="absolute inset-x-0 bottom-0 z-10 pointer-events-none bg-[#0D3222]/90 px-2 py-1.5 space-y-1">
            <div className="flex items-center justify-between text-[9.5px] font-mono tabular-nums text-[#FAF7F0]">
              <span>
                {t('pageProgress')} {progress.page}
              </span>
              <span className="text-[#2EAF90] font-semibold">{progress.progressPercent}%</span>
            </div>
            <div className="w-full h-1 rounded-full bg-white/20 overflow-hidden">
              <div
                className="h-full rounded-full bg-[#2EAF90]"
                style={{ width: `${Math.min(100, Math.max(4, progress.progressPercent))}%` }}
              />
            </div>
          </div>
        )}
      </div>

      {/* Editorial Metadata Footer */}
      <div className="flex-1 flex flex-col justify-between min-w-0 pt-0.5 space-y-1">
        <div className="space-y-0.5 min-w-0">
          <div className="flex items-center justify-between gap-1.5 text-[10px]">
            <span className="font-semibold uppercase tracking-wider text-[#166554] truncate">
              {categoryName}
            </span>
            <span className="font-mono tabular-nums text-[#2E5244] shrink-0">
              {pubYear}
            </span>
          </div>

          <h4
            title={book.title}
            className="text-xs sm:text-[13px] font-bold font-serif text-[#0D3222] group-hover:text-[#166554] transition-colors leading-snug line-clamp-2 break-words"
          >
            {book.title}
          </h4>

          {book.subtitle && book.subtitle.trim() && (
            <p
              title={book.subtitle}
              data-testid="card-book-subtitle"
              className="text-[10.5px] text-[#2E5244] italic line-clamp-1 leading-tight break-words"
            >
              {book.subtitle}
            </p>
          )}
        </div>

        <p
          title={book.author}
          className="text-[11px] text-[#2E5244] line-clamp-1 leading-tight pt-1 border-t border-[#2EAF90]/15 break-words"
        >
          {book.author}
        </p>
      </div>
    </article>
  );
}
