import React, { useState } from 'react';
import { BookOpen, ChevronRight, Sparkles, BookMarked, Layers } from 'lucide-react';
import { Book } from '../../types/database';
import { BookReadingProgress } from '../../services/readingProgressService';
import { Interactive3DBook } from './Interactive3DBook';
import { useLanguage } from '../../contexts/LanguageContext';

interface Bookshelf3DCanvasProps {
  recentBooks?: { book: Book; progress: BookReadingProgress; coverUrl?: string | null }[];
  onReadBook?: (book: Book, startPage?: number) => void;
  onNavigateDiscover?: () => void;
  loading?: boolean;
}

export function Bookshelf3DCanvas({
  recentBooks = [],
  onReadBook,
  onNavigateDiscover,
  loading = false
}: Bookshelf3DCanvasProps) {
  const { t } = useLanguage();
  const [activeTab, setActiveTab] = useState<'shelf' | 'grid'>('shelf');

  return (
    <div className="bg-[#FAF8F5] rounded-2xl sm:rounded-3xl p-3 sm:p-4 lg:p-5 border border-[#D9B76A]/40 shadow-sm space-y-2.5 sm:space-y-4 h-full lg:h-auto flex flex-col justify-between">
      {/* HEADER SECTION */}
      <div className="flex flex-wrap items-center justify-between gap-2 shrink-0">
        <div className="flex items-center space-x-2">
          <div className="p-2 rounded-xl sm:rounded-2xl bg-[#174B35] text-[#D9B76A] shadow-xs">
            <BookOpen className="w-4 h-4 sm:w-5 sm:h-5" />
          </div>
          <div>
            <h3 className="text-xs sm:text-base font-bold font-serif text-[#174B35] tracking-wide">
              {t('bookshelf3dTitle')}
            </h3>
            <p className="text-[10px] sm:text-[11px] text-[#594A3B] line-clamp-1">
              {t('bookshelf3dSubtitle')}
            </p>
          </div>
        </div>

        <div className="flex items-center space-x-1.5 sm:space-x-2">
          {/* Toggle Tab View */}
          <div className="flex items-center p-0.5 sm:p-1 rounded-xl bg-stone-200/80 border border-[#D9B76A]/30 text-[11px] sm:text-xs">
            <button
              onClick={() => setActiveTab('shelf')}
              className={`px-2.5 py-1 rounded-lg font-bold transition-all cursor-pointer ${
                activeTab === 'shelf'
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
                  : 'text-stone-600 hover:text-[#174B35]'
              }`}
            >
              {t('bookshelfTab3d')}
            </button>
            <button
              onClick={() => setActiveTab('grid')}
              className={`px-2.5 py-1 rounded-lg font-bold transition-all cursor-pointer ${
                activeTab === 'grid'
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
                  : 'text-stone-600 hover:text-[#174B35]'
              }`}
            >
              {t('bookshelfTabMatrix')}
            </button>
          </div>

          {onNavigateDiscover && (
            <button
              onClick={onNavigateDiscover}
              className="px-2.5 sm:px-3 py-1 sm:py-1.5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-[11px] sm:text-xs font-bold transition-all shadow-xs flex items-center space-x-1 cursor-pointer"
            >
              <span className="hidden xs:inline">{t('dashboardExploreCatalogBtn')}</span>
              <ChevronRight className="w-3.5 h-3.5 text-[#D9B76A]" />
            </button>
          )}
        </div>
      </div>

      {/* 3D BOOKSHELF RACK DISPLAY */}
      {activeTab === 'shelf' ? (
        <div className="relative p-3.5 sm:p-5 lg:p-7 rounded-2xl sm:rounded-3xl bg-gradient-to-b from-[#3b2515] via-[#24170d] to-[#150d07] border-2 sm:border-4 border-[#D9B76A]/50 shadow-2xl overflow-hidden flex-1 flex flex-col justify-center">
          {/* GOLD ORNAMENT CORNERS */}
          <div className="absolute top-2 left-2 w-3.5 h-3.5 border-t-2 border-l-2 border-[#D9B76A]" />
          <div className="absolute top-2 right-2 w-3.5 h-3.5 border-t-2 border-r-2 border-[#D9B76A]" />
          <div className="absolute bottom-2 left-2 w-3.5 h-3.5 border-b-2 border-l-2 border-[#D9B76A]" />
          <div className="absolute bottom-2 right-2 w-3.5 h-3.5 border-b-2 border-r-2 border-[#D9B76A]" />

          {/* BACK WALL WOOD TEXTURE & AMBIENT WARMLIGHT */}
          <div className="absolute inset-0 bg-[radial-gradient(circle_at_50%_30%,rgba(217,183,106,0.15)_0%,transparent_70%)] pointer-events-none" />

          {/* WOODEN SHELF PLANK 3D SURFACE */}
          <div className="relative z-10">
            {loading ? (
              <div className="py-10 lg:py-16 text-center text-xs text-[#D9B76A] animate-pulse">
                {t('bookshelfLoading')}
              </div>
            ) : recentBooks.length > 0 ? (
              <div className="flex items-end justify-center sm:justify-start space-x-4 sm:space-x-8 lg:space-x-10 overflow-x-auto pb-3 pt-1 px-2 scrollbar-thin scrollbar-thumb-[#D9B76A]/40">
                {recentBooks.map(({ book, progress, coverUrl }) => (
                  <Interactive3DBook
                    key={book.id}
                    book={book}
                    progress={progress}
                    coverUrl={coverUrl}
                    onReadBook={onReadBook}
                    size="md"
                  />
                ))}
              </div>
            ) : (
              <div className="py-8 lg:py-12 text-center text-xs text-stone-300 space-y-2.5">
                <p className="italic text-stone-200">{t('bookshelfEmpty')}</p>
                {onNavigateDiscover && (
                  <button
                    onClick={onNavigateDiscover}
                    className="px-4 py-2 rounded-xl bg-[#D9B76A] text-[#174B35] font-bold text-xs shadow-md cursor-pointer hover:bg-[#cbb061] transition-all"
                  >
                    {t('bookshelfStartFirst')}
                  </button>
                )}
              </div>
            )}
          </div>

          {/* WOODEN SHELF BASE PLANK (SOLID MAHOGANY WITH GOLD TRIM EDGE) */}
          <div className="mt-1.5 h-3.5 sm:h-4 w-full bg-gradient-to-r from-[#59381e] via-[#7d512d] to-[#59381e] rounded-b-lg border-t-2 border-[#D9B76A]/60 shadow-lg relative flex items-center justify-between px-4 shrink-0">
            <div className="h-1 w-8 sm:w-12 bg-[#D9B76A] rounded-full opacity-80" />
            <span className="text-[8px] sm:text-[9px] font-serif font-bold text-[#D9B76A]/80 tracking-widest uppercase truncate">
              {t('bookshelfPlankTitle')}
            </span>
            <div className="h-1 w-8 sm:w-12 bg-[#D9B76A] rounded-full opacity-80" />
          </div>
        </div>
      ) : (
        /* GRID MATRIKS MODE */
        <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5 sm:gap-4 p-3 sm:p-4 rounded-2xl sm:rounded-3xl bg-white border border-[#D9B76A]/30 flex-1 items-center">
          {recentBooks.map(({ book, progress, coverUrl }) => (
            <div
              key={book.id}
              onClick={() => onReadBook && onReadBook(book, progress.page)}
              className="p-2 sm:p-3 rounded-xl sm:rounded-2xl border border-[#D9B76A]/30 bg-[#FAF8F5] hover:bg-[#174B35]/5 transition-all cursor-pointer space-y-1.5 group shadow-2xs"
            >
              <div className="aspect-[3/4] max-h-28 sm:max-h-36 lg:max-h-none mx-auto rounded-lg sm:rounded-xl overflow-hidden bg-[#174B35] relative">
                {coverUrl ? (
                  <img src={coverUrl} alt={book.title} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
                ) : (
                  <div className="w-full h-full p-2 flex flex-col justify-between text-white text-[9px] sm:text-[10px] font-serif">
                    <span>DDC {book.ddc_number || '-'}</span>
                    <span className="font-bold line-clamp-2 sm:line-clamp-3">{book.title}</span>
                  </div>
                )}
                <span className="absolute top-1.5 right-1.5 px-1.5 py-0.5 rounded-md bg-black/80 text-[#D9B76A] font-mono font-bold text-[8px] sm:text-[9px]">
                  {progress.progressPercent}%
                </span>
              </div>
              <h5 className="text-[11px] sm:text-xs font-bold font-serif text-[#174B35] truncate">{book.title}</h5>
              <div className="w-full bg-stone-200 h-1.5 rounded-full overflow-hidden">
                <div className="bg-[#174B35] h-full rounded-full" style={{ width: `${progress.progressPercent}%` }} />
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}
