import React, { useState, useEffect, useRef } from 'react';
import {
  Sparkles,
  BookOpen,
  Bookmark,
  BookmarkCheck,
  Heart
} from 'lucide-react';
import { Book } from '../../types/database';
import { BookReadingProgress } from '../../services/readingProgressService';
import {
  MAX_FOLDERS_PER_SHELF,
  chunkCategoriesIntoShelves
} from '../../services/categoryColorService';
import { Librarian3DBook } from '../librarian/Librarian3DBook';
import { useLanguage } from '../../contexts/LanguageContext';

export interface Member3DBookShelfProps {
  mode: 'library' | 'favourites';
  books: Book[];
  libraryBookIds: string[];
  favouriteBookIds: string[];
  readingProgressMap: Record<string, BookReadingProgress>;
  onSelectBook: (book: Book) => void;
  onReadBook: (book: Book, startPage?: number) => void;
  onToggleLibrary: (bookId: string) => void;
  onToggleFavourite: (bookId: string) => void;
}

interface ShelfBookItemProps {
  book: Book;
  isLib: boolean;
  isFav: boolean;
  progress?: BookReadingProgress;
  isIndonesian: boolean;
  onSelectBook: (book: Book) => void;
  onReadBook: (book: Book, startPage?: number) => void;
  onToggleLibrary: (bookId: string) => void;
  onToggleFavourite: (bookId: string) => void;
}

const ShelfBookItem: React.FC<ShelfBookItemProps> = ({
  book,
  isLib,
  isFav,
  progress,
  isIndonesian,
  onSelectBook,
  onReadBook,
  onToggleLibrary,
  onToggleFavourite
}) => {
  const ddcText = book.ddc_number || '000';
  const hasProgress = Boolean(progress && progress.progressPercent > 0);

  return (
    <div
      onClick={() => onSelectBook(book)}
      className="group/shelfbook relative inline-flex flex-col items-center justify-end select-none cursor-pointer shrink-0 pt-5"
      title={
        isIndonesian
          ? `Klik untuk membuka detail buku "${book.title}" — ${book.author}`
          : `Click to open book details "${book.title}" — ${book.author}`
      }
    >
      {/* Tab Indeks Emas DDC di Atas Buku 3D (Serupa dengan Konsep Categories) */}
      <div
        className="absolute top-1 right-3 z-20 px-2 py-0.5 rounded-t-md font-mono font-extrabold text-[8.5px] tracking-tight text-[#1E150C] shadow-xs pointer-events-none truncate max-w-[100px]"
        style={{
          background: 'linear-gradient(180deg, #E5C87E 0%, #CFA853 65%, #B58C38 100%)',
          borderTop: '1px solid rgba(255, 255, 255, 0.45)',
          borderLeft: '1px solid rgba(255, 255, 255, 0.25)',
          borderRight: '1px solid rgba(255, 255, 255, 0.25)'
        }}
      >
        DDC {ddcText}
      </div>

      {/* Tombol Aksi Cepat Pemustaka (Baca, Simpan Pustaka, Favorit) Saat Hover/Sentuh */}
      <div
        onClick={(e) => e.stopPropagation()}
        className="absolute top-0.5 left-1 z-30 flex items-center space-x-1 opacity-90 sm:opacity-0 group-hover/shelfbook:opacity-100 transition-opacity duration-200"
      >
        {book.pdf_path && (
          <button
            type="button"
            onClick={(e) => {
              e.stopPropagation();
              onReadBook(book, progress?.page);
            }}
            className="p-1.5 rounded-lg bg-[#174B35] hover:bg-[#123d2b] text-[#D9B76A] border border-[#D9B76A]/50 shadow-md cursor-pointer transition-colors"
            title={isIndonesian ? 'Baca Naskah Buku' : 'Read Book Manuscript'}
          >
            <BookOpen className="w-3 h-3" />
          </button>
        )}

        <button
          type="button"
          onClick={(e) => {
            e.stopPropagation();
            onToggleLibrary(book.id);
          }}
          className={`p-1.5 rounded-lg border shadow-md cursor-pointer transition-colors ${
            isLib
              ? 'bg-[#174B35] text-[#D9B76A] border-[#D9B76A]/50 hover:bg-red-950 hover:text-red-200'
              : 'bg-[#1E160E]/90 text-stone-200 border-white/20 hover:bg-[#174B35] hover:text-[#D9B76A]'
          }`}
          title={
            isLib
              ? isIndonesian
                ? 'Hapus dari Pustaka Saya'
                : 'Remove from My Library'
              : isIndonesian
              ? 'Simpan ke Pustaka Saya'
              : 'Save to My Library'
          }
        >
          {isLib ? (
            <BookmarkCheck className="w-3 h-3" />
          ) : (
            <Bookmark className="w-3 h-3" />
          )}
        </button>

        <button
          type="button"
          onClick={(e) => {
            e.stopPropagation();
            onToggleFavourite(book.id);
          }}
          className={`p-1.5 rounded-lg border shadow-md cursor-pointer transition-colors ${
            isFav
              ? 'bg-rose-900/95 text-rose-200 border-rose-400/50 hover:bg-rose-950'
              : 'bg-[#1E160E]/90 text-stone-200 border-white/20 hover:bg-rose-900 hover:text-rose-200'
          }`}
          title={
            isFav
              ? isIndonesian
                ? 'Hapus dari Favorit'
                : 'Remove from Favourites'
              : isIndonesian
              ? 'Tambahkan ke Favorit'
              : 'Add to Favourites'
          }
        >
          <Heart className={`w-3 h-3 ${isFav ? 'fill-current' : ''}`} />
        </button>
      </div>

      {/* Objek Buku 3D dengan Cover Asli */}
      <div className="relative">
        <Librarian3DBook
          book={book}
          size="md"
          onClick={() => onSelectBook(book)}
          titleHint={book.title}
        />

        {/* Badge Progres Baca (Apabila Sudah Mulai Dibaca) */}
        {hasProgress && progress && (
          <div className="absolute bottom-2.5 left-1.5 right-3.5 z-20 px-2 py-0.5 rounded-md bg-black/80 backdrop-blur-xs border border-[#D9B76A]/45 flex items-center justify-between text-[8.5px] font-mono text-[#D9B76A] pointer-events-none shadow-sm">
            <span>
              {isIndonesian ? 'Hal.' : 'P.'} {progress.page}
            </span>
            <span className="font-extrabold text-white">{progress.progressPercent}%</span>
          </div>
        )}
      </div>
    </div>
  );
};

/**
 * Rak Perpustakaan 3D untuk Menu "My Library" & "Favourites" pada Role Member
 * (Mengikuti konsep Rak 3D pada menu Categories):
 * - Desktop & Tablet (>= 640px):
 *   Tampilan HANYA SATU RAK 3D (maksimal 6 buku per tingkat rak).
 *   Apabila jumlah buku > 6, dapat di-scroll vertikal ke bawah untuk memunculkan Rak Tingkat 2
 *   (sementara Rak Tingkat 1 bergeser ke atas), dan sebaliknya saat di-scroll ke atas,
 *   TANPA mempengaruhi scroll halaman utama.
 * - Mobile (< 640px):
 *   Tidak menggunakan tingkat rak; menampilkan satu rak 3D default.
 */
export const Member3DBookShelf: React.FC<Member3DBookShelfProps> = ({
  mode,
  books,
  libraryBookIds,
  favouriteBookIds,
  readingProgressMap,
  onSelectBook,
  onReadBook,
  onToggleLibrary,
  onToggleFavourite
}) => {
  const { isIndonesian } = useLanguage();
  const shelfTiers = chunkCategoriesIntoShelves(books, MAX_FOLDERS_PER_SHELF);
  const totalTiers = Math.max(1, shelfTiers.length);

  const [activeTierIndex, setActiveTierIndex] = useState(0);
  const shelfScrollRef = useRef<HTMLDivElement | null>(null);
  const wheelLockRef = useRef<number>(0);

  useEffect(() => {
    if (activeTierIndex >= totalTiers) {
      const clamped = Math.max(0, totalTiers - 1);
      setActiveTierIndex(clamped);
      if (shelfScrollRef.current) {
        shelfScrollRef.current.scrollTo({
          top: clamped * shelfScrollRef.current.clientHeight,
          behavior: 'smooth'
        });
      }
    }
  }, [totalTiers, activeTierIndex]);

  // Kunci event wheel pada rak 3D ketika memiliki > 1 tingkat rak untuk menggeser
  // Rak Tingkat 1 ke atas dan memunculkan Rak Tingkat 2 (dan sebaliknya),
  // tanpa menghambat scroll halaman utama jika hanya ada 1 tingkat rak atau di batas akhir.
  useEffect(() => {
    const el = shelfScrollRef.current;
    if (!el || totalTiers <= 1) return;

    const handleWheel = (e: WheelEvent) => {
      if (Math.abs(e.deltaX) > Math.abs(e.deltaY)) return;
      if (Math.abs(e.deltaY) < 6) return;

      const tierHeight = el.clientHeight || 260;
      const currentIdx = Math.round(el.scrollTop / tierHeight);
      const isScrollingDown = e.deltaY > 0;
      const canScrollTier = isScrollingDown
        ? currentIdx < totalTiers - 1
        : currentIdx > 0;

      if (!canScrollTier) {
        return;
      }

      e.preventDefault();
      e.stopPropagation();

      const now = Date.now();
      if (now - wheelLockRef.current < 240) return;
      wheelLockRef.current = now;

      const nextIdx = isScrollingDown
        ? Math.min(totalTiers - 1, currentIdx + 1)
        : Math.max(0, currentIdx - 1);

      setActiveTierIndex(nextIdx);
      el.scrollTo({
        top: nextIdx * tierHeight,
        behavior: 'smooth'
      });
    };

    el.addEventListener('wheel', handleWheel, { passive: false });
    return () => {
      el.removeEventListener('wheel', handleWheel);
    };
  }, [totalTiers]);

  const handleScroll = () => {
    const el = shelfScrollRef.current;
    if (!el || !el.clientHeight) return;
    const idx = Math.min(
      totalTiers - 1,
      Math.max(0, Math.round(el.scrollTop / el.clientHeight))
    );
    if (idx !== activeTierIndex) {
      setActiveTierIndex(idx);
    }
  };

  const shelfTitle =
    mode === 'library'
      ? isIndonesian
        ? 'Rak Koleksi Pustaka Saya 3D'
        : 'My 3D Personal Library Bookshelf'
      : isIndonesian
      ? 'Rak Koleksi Buku Favorit 3D'
      : 'My 3D Favourite Bookshelf';

  const shelfSubtitle =
    mode === 'library'
      ? isIndonesian
        ? 'Klik salah satu jilid buku di rak bawah untuk melihat detail bibliografi, membaca naskah PDF, atau mengelola koleksi Pustaka Saya.'
        : 'Click any 3D book volume on the shelf below to view bibliographic details, read the PDF manuscript, or manage your saved library.'
      : isIndonesian
      ? 'Klik salah satu jilid buku favorit di rak bawah untuk membuka detail buku atau melanjutkan pembacaan naskah.'
      : 'Click any favourite 3D book volume on the shelf below to open book details or continue reading the manuscript.';

  return (
    <div className="rounded-3xl bg-[#19120D] border border-[#D9B76A]/30 p-4 sm:p-6 lg:p-7 shadow-xl space-y-4 sm:space-y-5">
      {/* Header Rak Perpustakaan 3D (Serupa dengan Categories) */}
      <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3 pb-4 border-b border-white/10">
        <div className="flex items-start sm:items-center space-x-3.5">
          <div className="w-10 h-10 sm:w-12 sm:h-12 rounded-2xl bg-[#174B35] border border-[#D9B76A]/50 flex items-center justify-center text-[#D9B76A] shrink-0 shadow-md">
            <span className="font-mono font-extrabold text-sm sm:text-base tracking-tighter">
              |||\
            </span>
          </div>
          <div className="space-y-1">
            <div className="flex items-center flex-wrap gap-2">
              <h3 className="font-serif font-bold text-base sm:text-xl text-white tracking-tight">
                {shelfTitle}
              </h3>
              <span className="px-2.5 py-0.5 rounded-md bg-[#2E2213] border border-[#B8923A]/60 text-[#D9B76A] font-mono font-bold text-[9px] sm:text-[10px] tracking-widest uppercase">
                {isIndonesian ? 'INTERAKTIF' : 'INTERACTIVE'}
              </span>
            </div>
            <p className="text-[11px] sm:text-xs text-stone-300/85 leading-relaxed">
              {shelfSubtitle}
            </p>
          </div>
        </div>

        <div className="flex items-center space-x-2 text-[#D9B76A] font-mono text-[11px] sm:text-xs shrink-0 self-end lg:self-center">
          <Sparkles className="w-3.5 h-3.5 text-[#D9B76A]" />
          <span>
            {isIndonesian ? 'Pilih Buku untuk Membuka' : 'Select a Book to Open'}
          </span>
        </div>
      </div>

      {/* =================================================================== */}
      {/* 1. TAMPILAN MOBILE (< 640px): DEFAULT SATU RAK 3D (TANPA TINGKAT)   */}
      {/* =================================================================== */}
      <div
        className="sm:hidden rounded-2xl bg-[#0F0B08] border border-white/5 pt-4 pb-2.5 px-3 shadow-inner"
        data-testid={`member-3d-shelf-${mode}-mobile-single`}
      >
        <div className="w-full overflow-x-auto pb-2 pt-1 scrollbar-thin scrollbar-thumb-[#D9B76A]/40">
          <div className="min-w-max flex items-end justify-around gap-4 mx-auto px-1">
            {books.map((b) => (
              <ShelfBookItem
                key={b.id}
                book={b}
                isLib={libraryBookIds.includes(b.id)}
                isFav={favouriteBookIds.includes(b.id)}
                progress={readingProgressMap[b.id]}
                isIndonesian={isIndonesian}
                onSelectBook={onSelectBook}
                onReadBook={onReadBook}
                onToggleLibrary={onToggleLibrary}
                onToggleFavourite={onToggleFavourite}
              />
            ))}
          </div>
        </div>

        {/* Satu Papan Rak Kayu Cokelat Tua Default pada Mobile */}
        <div
          className="w-full h-3.5 rounded-xs mt-1"
          style={{
            background: 'linear-gradient(180deg, #4A3423 0%, #362518 60%, #24170E 100%)',
            boxShadow:
              '0 6px 14px rgba(0, 0, 0, 0.7), inset 0 1px 0 rgba(217, 183, 106, 0.25)'
          }}
        />
      </div>

      {/* =================================================================== */}
      {/* 2. TAMPILAN TABLET & DESKTOP (>= 640px):                            */}
      {/*    HANYA SATU RAK YANG TAMPIL (6 BUKU/TINGKAT), BISA DI-SCROLL      */}
      {/*    KE TINGKAT 2 DST. TANPA MEMPENGARUHI HALAMAN UTAMA               */}
      {/* =================================================================== */}
      <div className="hidden sm:block relative">
        <div
          ref={shelfScrollRef}
          onScroll={handleScroll}
          data-testid={`member-3d-shelf-${mode}-single-scroll`}
          className="h-[252px] lg:h-[264px] overflow-y-auto overscroll-contain snap-y snap-mandatory scroll-smooth rounded-2xl bg-[#0F0B08] border border-white/5 shadow-inner scrollbar-thin scrollbar-thumb-[#D9B76A]/40"
        >
          {shelfTiers.map((tierBooks, tierIdx) => {
            const tierNumber = tierIdx + 1;

            return (
              <div
                key={`${mode}-shelf-tier-${tierNumber}`}
                className="h-[252px] lg:h-[264px] w-full snap-start snap-always shrink-0 pt-5 pb-3 px-4 lg:px-5 flex flex-col justify-end relative"
              >
                {/* Deretan Maksimal 6 Buku 3D di Atas Rak */}
                <div className="w-full overflow-x-auto lg:overflow-x-visible pb-2 pt-1 scrollbar-thin scrollbar-thumb-[#D9B76A]/40">
                  <div className="min-w-max lg:min-w-0 grid grid-cols-6 gap-3 lg:gap-4 xl:gap-6 items-end justify-items-center mx-auto px-1">
                    {tierBooks.map((b) => (
                      <ShelfBookItem
                        key={b.id}
                        book={b}
                        isLib={libraryBookIds.includes(b.id)}
                        isFav={favouriteBookIds.includes(b.id)}
                        progress={readingProgressMap[b.id]}
                        isIndonesian={isIndonesian}
                        onSelectBook={onSelectBook}
                        onReadBook={onReadBook}
                        onToggleLibrary={onToggleLibrary}
                        onToggleFavourite={onToggleFavourite}
                      />
                    ))}
                  </div>
                </div>

                {/* Papan Rak Kayu Cokelat Tua di Bawah Deretan 6 Buku */}
                <div
                  className="w-full h-4 rounded-xs mt-1 relative shrink-0"
                  style={{
                    background:
                      'linear-gradient(180deg, #4A3423 0%, #362518 60%, #24170E 100%)',
                    boxShadow:
                      '0 8px 18px rgba(0, 0, 0, 0.7), inset 0 1px 0 rgba(217, 183, 106, 0.25)'
                  }}
                >
                  {totalTiers > 1 && (
                    <span className="absolute right-3 top-1/2 -translate-y-1/2 text-[8px] font-mono font-bold text-[#D9B76A]/80 tracking-widest uppercase">
                      {isIndonesian ? 'Tingkat' : 'Tier'} {tierNumber} / {totalTiers}
                    </span>
                  )}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
};
