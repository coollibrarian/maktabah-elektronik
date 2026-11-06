import React, { useState, useEffect } from 'react';
import { 
  X, 
  BookOpen, 
  Bookmark, 
  Heart, 
  Calendar, 
  Globe, 
  FileText, 
  Binary, 
  Building2, 
  Loader2,
  Check,
  BookmarkCheck,
  Quote
} from 'lucide-react';
import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { CitationModal } from '../common/CitationModal';

interface BookDetailModalProps {
  book: Book;
  userId?: string;
  isSavedInLibrary: boolean;
  isFavourite: boolean;
  onClose: () => void;
  onToggleLibrary: (bookId: string) => Promise<void> | void;
  onToggleFavourite: (bookId: string) => Promise<void> | void;
  onReadBook: (book: Book, startPage?: number) => void;
}

export function BookDetailModal({
  book,
  userId,
  isSavedInLibrary,
  isFavourite,
  onClose,
  onToggleLibrary,
  onToggleFavourite,
  onReadBook
}: BookDetailModalProps) {
  const [coverUrl, setCoverUrl] = useState<string | null>(null);
  const [loadingCover, setLoadingCover] = useState(false);
  const [loadingLibrary, setLoadingLibrary] = useState(false);
  const [loadingFavourite, setLoadingFavourite] = useState(false);
  const [showCitationModal, setShowCitationModal] = useState(false);
  const [readingProgress, setReadingProgress] = useState<BookReadingProgress | null>(() =>
    readingProgressService.getProgress(book.id, userId)
  );

  useEffect(() => {
    setReadingProgress(readingProgressService.getProgress(book.id, userId));
  }, [book.id, userId]);

  useEffect(() => {
    async function loadCover() {
      if (book.cover_path) {
        setLoadingCover(true);
        const signed = await catalogService.getSignedMediaUrl('book-covers', book.cover_path);
        setCoverUrl(signed);
        setLoadingCover(false);
      }
    }
    loadCover();
  }, [book.cover_path]);

  const handleToggleLib = async () => {
    if (loadingLibrary) return;
    setLoadingLibrary(true);
    try {
      await onToggleLibrary(book.id);
    } finally {
      setLoadingLibrary(false);
    }
  };

  const handleToggleFav = async () => {
    if (loadingFavourite) return;
    setLoadingFavourite(true);
    try {
      await onToggleFavourite(book.id);
    } finally {
      setLoadingFavourite(false);
    }
  };

  return (
    <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-3 sm:p-5">
      <div className="bg-white rounded-3xl max-w-2xl w-full max-h-[90vh] overflow-y-auto shadow-2xl border border-[#D9B76A]/20 flex flex-col justify-between">
        <div className="p-6 md:p-8 space-y-6">
          {/* Header Modal */}
          <div className="flex items-start justify-between">
            <div>
              <span className="inline-block px-2.5 py-0.5 rounded-full text-[10px] font-bold bg-[#174B35]/10 text-[#174B35] border border-[#174B35]/20 mb-2">
                {book.category?.name || 'Katalog Umum'}
              </span>
              <h2 className="text-xl md:text-2xl font-bold text-[#174B35] leading-snug">
                {book.title}
              </h2>
              <p className="text-xs text-[#594A3B] mt-1 font-medium">
                Penulis: <span className="font-semibold text-[#211E19]">{book.author}</span>
              </p>
            </div>
            <button
              onClick={onClose}
              className="p-2 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 transition-all"
            >
              <X className="w-5 h-5" />
            </button>
          </div>

          {/* Konten 2 Kolom: Cover & Detail Bibliografi */}
          <div className="flex flex-col sm:flex-row gap-6">
            {/* Sampul Buku */}
            <div className="w-full sm:w-44 aspect-[3/4] rounded-2xl bg-[#F5F0E6] flex items-center justify-center border border-[#D9B76A]/20 overflow-hidden shrink-0 shadow-sm">
              {loadingCover ? (
                <Loader2 className="w-6 h-6 animate-spin text-[#174B35]" />
              ) : coverUrl ? (
                <img src={coverUrl} alt={book.title} className="w-full h-full object-cover" />
              ) : (
                <div className="text-center p-4">
                  <BookOpen className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
                  <span className="text-[10px] text-[#594A3B] font-medium">Tanpa Sampul</span>
                </div>
              )}
            </div>

            {/* Spesifikasi Buku */}
            <div className="flex-1 space-y-3 text-xs">
              <div className="grid grid-cols-2 gap-2.5 p-3.5 rounded-2xl bg-[#F5F0E6]/50 border border-[#D9B76A]/20">
                <div>
                  <span className="text-[10px] text-gray-400 block">Penerbit</span>
                  <span className="font-semibold text-[#211E19]">{book.publisher || '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">Tahun Terbit</span>
                  <span className="font-semibold text-[#211E19]">{book.publication_year || '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">ISBN</span>
                  <span className="font-semibold font-mono text-[#211E19]">{book.isbn || '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">Halaman</span>
                  <span className="font-semibold text-[#211E19]">{book.page_count ? `${book.page_count} Hal.` : '-'}</span>
                </div>
              </div>

              {/* Info DDC */}
              {book.ddc_number && (
                <div className="p-3 rounded-2xl bg-white border border-[#D9B76A]/20 flex items-center justify-between">
                  <div className="flex items-center space-x-2">
                    <Binary className="w-4 h-4 text-[#174B35]" />
                    <div>
                      <span className="text-[10px] text-gray-400 block">Klasifikasi DDC</span>
                      <span className="font-mono font-bold text-[#174B35]">{book.ddc_number}</span>
                      {book.ddc_subject_label && (
                        <span className="text-gray-500 text-[11px] ml-2 font-normal">({book.ddc_subject_label})</span>
                      )}
                    </div>
                  </div>
                  {book.ddc_status === 'verified' && (
                    <span className="text-[10px] font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded border border-emerald-200">
                      Terverifikasi
                    </span>
                  )}
                </div>
              )}

              {/* Indikator Memori Terakhir Dibaca (Resume Reading Memory) */}
              {readingProgress && readingProgress.page > 1 && (
                <div 
                  data-testid="detail-reading-progress"
                  className="p-3 rounded-2xl bg-gradient-to-r from-[#174B35]/10 via-[#D9B76A]/10 to-[#F5F0E6] border border-[#174B35]/25 space-y-1.5"
                >
                  <div className="flex items-center justify-between text-xs">
                    <span className="font-bold text-[#174B35] flex items-center gap-1.5">
                      <BookmarkCheck className="w-4 h-4 text-[#D9B76A]" />
                      <span>Terakhir Dibaca</span>
                    </span>
                    <span className="font-mono font-bold text-[#174B35]">
                      Hal. {readingProgress.page} dari {readingProgress.totalPages || book.page_count || '-'} ({readingProgress.progressPercent}%)
                    </span>
                  </div>
                  <div className="w-full bg-stone-200/80 h-1.5 rounded-full overflow-hidden">
                    <div 
                      className="bg-gradient-to-r from-[#174B35] to-[#D9B76A] h-1.5 rounded-full transition-all duration-300"
                      style={{ width: `${readingProgress.progressPercent}%` }} 
                    />
                  </div>
                </div>
              )}

              {/* Deskripsi / Sinopsis */}
              <div>
                <h4 className="font-bold text-[#174B35] mb-1">Sinopsis Buku</h4>
                <p className="text-[#594A3B] leading-relaxed text-[11px] max-h-36 overflow-y-auto whitespace-pre-wrap">
                  {book.description || 'Tidak ada ringkasan sinopsis untuk buku ini.'}
                </p>
              </div>
            </div>
          </div>
        </div>

        {/* Footer Tombol Aksi - Touch Friendly untuk Mobile & Tablet */}
        <div className="p-4 sm:p-5 border-t border-gray-100 bg-gray-50/70 rounded-b-3xl flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
          <div className="flex items-center space-x-2 w-full sm:w-auto">
            <button
              onClick={handleToggleLib}
              disabled={loadingLibrary}
              className={`flex-1 sm:flex-initial py-2.5 px-4 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-xs border ${
                isSavedInLibrary
                  ? 'bg-[#174B35] text-[#D9B76A] border-[#174B35] hover:bg-[#123d2b]'
                  : 'bg-white text-[#594A3B] border-gray-200 hover:border-[#174B35] hover:text-[#174B35] active:bg-gray-100'
              } ${loadingLibrary ? 'opacity-70 cursor-wait' : ''}`}
            >
              {loadingLibrary ? (
                <Loader2 className={`w-4 h-4 animate-spin ${isSavedInLibrary ? 'text-[#D9B76A]' : 'text-[#174B35]'}`} />
              ) : isSavedInLibrary ? (
                <Check className="w-4 h-4 text-[#D9B76A]" />
              ) : (
                <Bookmark className="w-4 h-4 text-[#174B35]" />
              )}
              <span>{isSavedInLibrary ? 'Tersimpan di Library' : 'Simpan Library'}</span>
            </button>

            <button
              onClick={handleToggleFav}
              disabled={loadingFavourite}
              className={`flex-1 sm:flex-initial py-2.5 px-4 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-xs border ${
                isFavourite
                  ? 'bg-rose-600 text-white border-rose-600 hover:bg-rose-700'
                  : 'bg-white text-[#594A3B] border-gray-200 hover:border-rose-400 hover:text-rose-600 active:bg-gray-100'
              } ${loadingFavourite ? 'opacity-70 cursor-wait' : ''}`}
            >
              {loadingFavourite ? (
                <Loader2 className={`w-4 h-4 animate-spin ${isFavourite ? 'text-white' : 'text-rose-600'}`} />
              ) : (
                <Heart className={`w-4 h-4 ${isFavourite ? 'fill-white text-white' : 'text-rose-500'}`} />
              )}
              <span>{isFavourite ? 'Buku Favorit Saya' : 'Tambah Favorit'}</span>
            </button>

            <button
              onClick={() => setShowCitationModal(true)}
              data-testid="detail-citation-btn"
              className="flex-1 sm:flex-initial py-2.5 px-3.5 rounded-xl text-xs font-bold flex items-center justify-center space-x-1.5 transition-all shadow-xs border bg-white text-[#594A3B] border-gray-200 hover:border-[#174B35] hover:text-[#174B35] active:bg-gray-100 cursor-pointer"
              title="Salin kutipan & sitasi ilmiah buku ini (APA, Chicago, MLA, Turats, BibTeX)"
            >
              <Quote className="w-4 h-4 text-[#D9B76A]" />
              <span className="hidden sm:inline">Kutip / Sitasi</span>
              <span className="sm:hidden">Sitasi</span>
            </button>
          </div>

          {/* Tombol Baca: Prioritaskan Lanjutkan Membaca jika ada memori tersimpan */}
          {readingProgress && readingProgress.page > 1 ? (
            <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2 w-full sm:w-auto">
              <button
                onClick={() => onReadBook(book, readingProgress.page)}
                disabled={!book.pdf_path}
                data-testid="detail-resume-btn"
                className={`py-2.5 px-5 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 shadow-sm transition-all ${
                  book.pdf_path
                    ? 'bg-[#174B35] hover:bg-[#123d2b] active:bg-[#0d2a1e] text-[#D9B76A] border border-[#D9B76A]/40 cursor-pointer'
                    : 'bg-stone-200 text-stone-400 border border-stone-300 cursor-not-allowed'
                }`}
              >
                <BookmarkCheck className={`w-4 h-4 ${book.pdf_path ? 'text-[#D9B76A]' : 'text-stone-400'}`} />
                <span>Lanjutkan ke Hal. {readingProgress.page}</span>
              </button>
              {book.pdf_path && (
                <button
                  onClick={() => onReadBook(book, 1)}
                  data-testid="detail-read-start-btn"
                  className="text-[11px] text-[#594A3B] hover:text-[#174B35] hover:underline font-medium text-center px-2 py-1 cursor-pointer"
                >
                  Mulai dari Hal. 1
                </button>
              )}
            </div>
          ) : (
            <button
              onClick={() => onReadBook(book, 1)}
              disabled={!book.pdf_path}
              title={book.pdf_path ? 'Baca naskah buku digital' : 'Naskah PDF belum diunggah ke repositori privat'}
              data-testid="detail-read-start-btn"
              className={`w-full sm:w-auto py-2.5 px-6 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 shadow-sm transition-all ${
                book.pdf_path
                  ? 'bg-[#174B35] hover:bg-[#123d2b] active:bg-[#0d2a1e] text-white cursor-pointer'
                  : 'bg-stone-200 text-stone-400 border border-stone-300 cursor-not-allowed'
              }`}
            >
              <BookOpen className={`w-4 h-4 ${book.pdf_path ? 'text-[#D9B76A]' : 'text-stone-400'}`} />
              <span>{book.pdf_path ? 'Baca Sekarang' : 'Naskah Belum Tersedia'}</span>
            </button>
          )}
        </div>
      </div>

      {/* Modal Sitasi & Kutipan Ilmiah */}
      {showCitationModal && (
        <CitationModal
          book={book}
          page={readingProgress?.page}
          onClose={() => setShowCitationModal(false)}
        />
      )}
    </div>
  );
}
