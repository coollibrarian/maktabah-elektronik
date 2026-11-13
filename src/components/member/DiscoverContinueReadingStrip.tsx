import React from 'react';
import { BookOpen, Info } from 'lucide-react';
import { Book } from '../../types/database';
import { BookReadingProgress } from '../../services/readingProgressService';
import { BookCoverImage } from '../common/BookCoverImage';

export interface ContinueReadingStripItem {
  book: Book;
  progress: BookReadingProgress;
}

interface DiscoverContinueReadingStripProps {
  items: ContinueReadingStripItem[];
  onReadBook: (book: Book, startPage?: number) => void;
  onSelectBook: (book: Book) => void;
  isIndonesian: boolean;
}

export function DiscoverContinueReadingStrip({
  items,
  onReadBook,
  onSelectBook,
  isIndonesian
}: DiscoverContinueReadingStripProps) {
  if (items.length === 0) return null;

  return (
    <section
      aria-label={isIndonesian ? 'Lanjutkan Membaca' : 'Continue Reading'}
      className="bg-white rounded-2xl border border-[#2EAF90]/25 p-3 sm:p-4 shadow-2xs space-y-2.5 shrink-0"
    >
      <div className="flex items-center justify-between gap-2">
        <div className="flex items-center gap-2 min-w-0">
          <BookOpen className="w-4 h-4 text-[#166554] shrink-0" />
          <h3 className="text-xs sm:text-sm font-bold font-serif text-[#0D3222] truncate">
            {isIndonesian ? 'Lanjutkan Membaca' : 'Continue Reading'}
          </h3>
          <span className="hidden md:inline text-[11px] text-[#2E5244] truncate">
            <span aria-hidden="true" className="mr-1.5">·</span>
            {isIndonesian
              ? 'Ketuk naskah untuk langsung kembali ke halaman terakhir'
              : 'Tap a manuscript to resume from your last page'}
          </span>
        </div>

        <span className="text-[11px] font-mono tabular-nums text-[#2E5244] whitespace-nowrap shrink-0">
          {items.length} {isIndonesian ? 'aktif' : 'active'}
        </span>
      </div>

      <div className="w-full min-w-0 overflow-x-auto sm:overflow-visible overscroll-x-contain pb-1 sm:pb-0 shelf-scrollbar">
        <div className="flex sm:grid sm:grid-cols-2 lg:grid-cols-4 gap-2.5 sm:gap-3 w-max sm:w-full min-w-full">
          {items.map(({ book, progress }) => {
            const currentPage = Math.max(1, progress.page || 1);
            const totalPages = Math.max(currentPage, progress.totalPages || book.page_count || currentPage);
            const percent = Math.min(100, Math.max(1, progress.progressPercent || 1));

            return (
              <div
                key={book.id}
                role="button"
                tabIndex={0}
                onClick={() => onReadBook(book, currentPage)}
                onKeyDown={(e) => {
                  if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    onReadBook(book, currentPage);
                  }
                }}
                className="group w-[236px] sm:w-auto shrink-0 rounded-xl bg-[#FAF7F0] hover:bg-[#F3EDE0] border border-[#2EAF90]/25 hover:border-[#166554]/50 p-2.5 transition-colors duration-150 cursor-pointer flex items-center gap-2.5 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#166554]"
                title={
                  isIndonesian
                    ? `Lanjutkan membaca "${book.title}" dari halaman ${currentPage}`
                    : `Resume reading "${book.title}" at page ${currentPage}`
                }
              >
                <BookCoverImage
                  coverPath={book.cover_path}
                  alt={book.title}
                  containerClassName="w-11 h-16 rounded-lg overflow-hidden bg-[#0D3222] border border-[#2EAF90]/30 shrink-0 flex items-center justify-center"
                  className="w-full h-full object-cover"
                  fallbackIconClassName="w-4 h-4 text-[#2EAF90]"
                />

                <div className="min-w-0 flex-1 space-y-1">
                  <div className="flex items-start justify-between gap-1">
                    <h4 className="text-xs font-bold font-serif text-[#0D3222] group-hover:text-[#166554] line-clamp-1 leading-tight">
                      {book.title}
                    </h4>
                    <button
                      type="button"
                      onClick={(e) => {
                        e.stopPropagation();
                        onSelectBook(book);
                      }}
                      className="p-1 -m-0.5 rounded-md text-[#2E5244] hover:text-[#166554] hover:bg-white/80 shrink-0 cursor-pointer"
                      title={isIndonesian ? 'Lihat detail buku' : 'View book details'}
                      aria-label={isIndonesian ? `Detail ${book.title}` : `Details for ${book.title}`}
                    >
                      <Info className="w-3.5 h-3.5" />
                    </button>
                  </div>

                  <p className="text-[10px] text-[#2E5244] truncate">
                    {book.author}
                  </p>

                  <div className="flex items-center justify-between gap-2 text-[10px] font-mono tabular-nums text-[#166554] font-semibold">
                    <span>
                      {isIndonesian ? 'Hal.' : 'P.'} {currentPage}/{totalPages}
                    </span>
                    <span>{percent}%</span>
                  </div>

                  <div className="w-full h-1.5 rounded-full bg-stone-200/80 overflow-hidden">
                    <div
                      className="h-full rounded-full bg-[#166554] transition-all duration-300"
                      style={{ width: `${percent}%` }}
                    />
                  </div>
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </section>
  );
}
