import React, { useState } from 'react';
import { BookOpen, ChevronRight, Sparkles, BookMarked, Layers } from 'lucide-react';
import { Book } from '../../types/database';
import { BookReadingProgress } from '../../services/readingProgressService';
import { Interactive3DBook } from './Interactive3DBook';
import { Css3DBook } from './Css3DBook';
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
  const { t, isIndonesian } = useLanguage();
  const [activeTab, setActiveTab] = useState<'shelf' | 'grid'>('shelf');
  const [hoveredBookId, setHoveredBookId] = useState<string | null>(null);

  const avgProgress = recentBooks.length > 0
    ? Math.round(recentBooks.reduce((acc, item) => acc + (item.progress.progressPercent || 0), 0) / recentBooks.length)
    : 0;

  return (
    <div className="bg-[#FAF7F0] rounded-2xl sm:rounded-3xl p-3 sm:p-4 lg:p-5 border border-[#2EAF90]/40 shadow-sm space-y-2.5 sm:space-y-4 flex-1 min-w-0 h-full lg:h-auto flex flex-col justify-between">
      {/* HEADER SECTION */}
      <div className="flex flex-wrap items-center justify-between gap-2 shrink-0">
        <div className="flex items-center space-x-2">
          <div className="p-2 rounded-xl sm:rounded-2xl bg-[#166554] text-[#2EAF90] shadow-xs">
            <BookOpen className="w-4 h-4 sm:w-5 sm:h-5" />
          </div>
          <div>
            <h3 className="text-xs sm:text-base font-bold font-serif text-[#166554] tracking-wide">
              {t('bookshelf3dTitle')}
            </h3>
            <p className="text-[10px] sm:text-[11px] text-[#2E5244] line-clamp-1">
              {t('bookshelf3dSubtitle')}
            </p>
          </div>
        </div>

        <div className="flex items-center space-x-1.5 sm:space-x-2">
          {/* Toggle Tab View */}
          <div className="flex items-center p-0.5 sm:p-1 rounded-xl bg-stone-200/80 border border-[#2EAF90]/30 text-[11px] sm:text-xs">
            <button
              onClick={() => setActiveTab('shelf')}
              className={`px-2.5 py-1 rounded-lg font-bold transition-all cursor-pointer ${
                activeTab === 'shelf'
                  ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
                  : 'text-stone-600 hover:text-[#166554]'
              }`}
            >
              {t('bookshelfTab3d')}
            </button>
            <button
              onClick={() => setActiveTab('grid')}
              className={`px-2.5 py-1 rounded-lg font-bold transition-all cursor-pointer ${
                activeTab === 'grid'
                  ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
                  : 'text-stone-600 hover:text-[#166554]'
              }`}
            >
              {t('bookshelfTabMatrix')}
            </button>
          </div>

          {onNavigateDiscover && (
            <button
              onClick={onNavigateDiscover}
              className="px-2.5 sm:px-3 py-1 sm:py-1.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-[11px] sm:text-xs font-bold transition-all shadow-xs flex items-center space-x-1 cursor-pointer"
            >
              <span>{t('dashboardExploreCatalogBtn')}</span>
              <ChevronRight className="w-3.5 h-3.5 text-[#2EAF90]" />
            </button>
          )}
        </div>
      </div>

      {/* 3D BOOKSHELF RACK DISPLAY */}
      {activeTab === 'shelf' ? (
        <div className="relative p-3.5 sm:p-5 lg:p-7 rounded-2xl sm:rounded-3xl bg-gradient-to-b from-[#3b2515] via-[#24170d] to-[#150d07] border-2 sm:border-4 border-[#2EAF90]/50 shadow-2xl overflow-hidden flex-1 min-w-0 flex flex-col justify-between min-h-[250px] sm:min-h-[280px] lg:min-h-0">
          {/* GOLD ORNAMENT CORNERS */}
          <div className="absolute top-2 left-2 w-3.5 h-3.5 border-t-2 border-l-2 border-[#2EAF90]" />
          <div className="absolute top-2 right-2 w-3.5 h-3.5 border-t-2 border-r-2 border-[#2EAF90]" />
          <div className="absolute bottom-2 left-2 w-3.5 h-3.5 border-b-2 border-l-2 border-[#2EAF90]" />
          <div className="absolute bottom-2 right-2 w-3.5 h-3.5 border-b-2 border-r-2 border-[#2EAF90]" />

          {/* BACK WALL WOOD TEXTURE & AMBIENT WARMLIGHT */}
          <div className="absolute inset-0 bg-[radial-gradient(circle_at_50%_30%,rgba(46,175,144,0.15)_0%,transparent_70%)] pointer-events-none" />

          {/* TOP CABINET CROWN BAR */}
          <div className="relative z-10 flex items-center justify-between px-2.5 py-1.5 rounded-xl bg-black/30 border border-[#2EAF90]/25 text-[10px] font-mono text-[#2EAF90] shrink-0">
            <span className="flex items-center gap-1.5 font-bold">
              <BookMarked className="w-3.5 h-3.5 text-[#2EAF90]" />
              <span>{isIndonesian ? `${recentBooks.length} Naskah Aktif` : `${recentBooks.length} Active Manuscripts`}</span>
            </span>
            <span className="text-amber-300 font-semibold">
              {isIndonesian ? `Rata-rata Progres: ${avgProgress}%` : `Avg Progress: ${avgProgress}%`}
            </span>
          </div>

          {/* WOODEN SHELF PLANK 3D SURFACE */}
          <div className="relative z-10 flex-1 min-w-0 w-full flex flex-col justify-center my-2">
            {loading ? (
              <div className="py-10 lg:py-16 text-center text-xs text-[#2EAF90] animate-pulse">
                {t('bookshelfLoading')}
              </div>
            ) : recentBooks.length > 0 ? (
              <div className="w-full min-w-0 overflow-x-auto pb-3 pt-2 overscroll-x-contain shelf-scrollbar scrollbar-thin scrollbar-thumb-[#2EAF90]/40">
                <div className="flex items-end justify-center sm:justify-start gap-4 sm:gap-8 lg:gap-10 w-max min-w-full px-3 sm:px-2">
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
              </div>
            ) : (
              <div className="py-6 sm:py-8 lg:py-12 text-center text-xs text-stone-300 space-y-3 flex flex-col items-center justify-center">
                <div className="w-12 h-12 rounded-2xl bg-[#166554]/40 border border-[#2EAF90]/40 flex items-center justify-center text-[#2EAF90] shadow-inner">
                  <Layers className="w-6 h-6" />
                </div>
                <p className="italic text-stone-200 max-w-xs">{t('bookshelfEmpty')}</p>
                {onNavigateDiscover && (
                  <button
                    onClick={onNavigateDiscover}
                    className="px-4 py-2 rounded-xl bg-[#2EAF90] text-[#0D3222] font-bold text-xs shadow-md cursor-pointer hover:bg-[#25967b] hover:text-white transition-all"
                  >
                    {t('bookshelfStartFirst')}
                  </button>
                )}
              </div>
            )}
          </div>

          {/* WOODEN SHELF BASE PLANK (SOLID MAHOGANY WITH GOLD TRIM EDGE) */}
          <div className="mt-1 h-3.5 sm:h-4 w-full bg-gradient-to-r from-[#59381e] via-[#7d512d] to-[#59381e] rounded-b-lg border-t-2 border-[#2EAF90]/60 shadow-lg relative flex items-center justify-between px-4 shrink-0">
            <div className="h-1 w-8 sm:w-12 bg-[#2EAF90] rounded-full opacity-80" />
            <span className="text-[8px] sm:text-[9px] font-serif font-bold text-[#2EAF90]/80 tracking-widest uppercase truncate">
              {t('bookshelfPlankTitle')}
            </span>
            <div className="h-1 w-8 sm:w-12 bg-[#2EAF90] rounded-full opacity-80" />
          </div>
        </div>
      ) : (
        /* GRID MATRIKS MODE (Menggunakan Elemen Buku 3D Seragam) */
        <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5 sm:gap-4 p-3 sm:p-4 rounded-2xl sm:rounded-3xl bg-white border border-[#2EAF90]/30 flex-1 items-center min-h-[250px] lg:min-h-0">
          {recentBooks.length === 0 ? (
            <div className="col-span-2 sm:col-span-4 text-center py-8 space-y-2.5">
              <p className="text-xs text-[#2E5244] italic">{t('bookshelfEmpty')}</p>
              {onNavigateDiscover && (
                <button
                  onClick={onNavigateDiscover}
                  className="px-4 py-2 rounded-xl bg-[#166554] text-white font-bold text-xs shadow-xs cursor-pointer"
                >
                  {t('bookshelfStartFirst')}
                </button>
              )}
            </div>
          ) : (
            recentBooks.map(({ book, progress, coverUrl }) => (
              <div
                key={book.id}
                onClick={() => onReadBook && onReadBook(book, progress.page)}
                onMouseEnter={() => setHoveredBookId(book.id)}
                onMouseLeave={() => setHoveredBookId(null)}
                onTouchStart={() => setHoveredBookId(book.id)}
                onTouchEnd={() => setTimeout(() => setHoveredBookId(null), 350)}
                className="p-2 sm:p-3 rounded-xl sm:rounded-2xl border border-[#2EAF90]/30 bg-[#F2EFE9] hover:border-[#166554]/50 transition-all cursor-pointer space-y-1.5 group shadow-2xs"
              >
                <div className="h-32 sm:h-40 lg:h-44 mx-auto rounded-lg sm:rounded-xl overflow-hidden relative flex items-center justify-center">
                  <Css3DBook
                    book={book}
                    coverUrl={coverUrl}
                    isHovered={hoveredBookId === book.id}
                    scaleClassName="scale-[0.36] sm:scale-[0.44] lg:scale-[0.48]"
                    badgeText={`${progress.progressPercent}%`}
                  />
                </div>
                <h5 className="text-[11px] sm:text-xs font-bold font-serif text-[#166554] truncate">{book.title}</h5>
                <div className="w-full bg-stone-200 h-1.5 rounded-full overflow-hidden">
                  <div className="bg-[#166554] h-full rounded-full" style={{ width: `${progress.progressPercent}%` }} />
                </div>
              </div>
            ))
          )}
        </div>
      )}

      {/* QUICK FOOTER INFO STRIP ON MOBILE/TABLET SO CARD IS BALANCED */}
      <div className="lg:hidden flex items-center justify-between gap-2 px-3 py-2 rounded-xl bg-white border border-[#2EAF90]/25 text-[10px] text-[#2E5244] shrink-0">
        <span className="flex items-center gap-1.5 truncate">
          <Sparkles className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
          <span className="truncate">
            {isIndonesian
              ? 'Ketuk buku 3D untuk melanjutkan halaman terakhir'
              : 'Tap any 3D book to resume from your last page'}
          </span>
        </span>
        {onNavigateDiscover && (
          <button
            type="button"
            onClick={onNavigateDiscover}
            className="font-bold text-[#166554] hover:underline shrink-0 cursor-pointer"
          >
            {isIndonesian ? '+ Tambah' : '+ Add'}
          </button>
        )}
      </div>
    </div>
  );
}
