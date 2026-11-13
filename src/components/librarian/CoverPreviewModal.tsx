import React, { useState, useEffect } from 'react';
import { 
  X, 
  ExternalLink, 
  BookOpen, 
  Loader2, 
  AlertCircle, 
  Image as ImageIcon,
  CheckCircle2,
  Bookmark,
  Layers,
  FileText,
  Quote,
  Globe
} from 'lucide-react';
import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { formatBookLanguageLabel } from '../../lib/catalog-helpers';
import { CitationModal } from '../common/CitationModal';
import { useLanguage } from '../../contexts/LanguageContext';

interface CoverPreviewModalProps {
  book: Book | null;
  onClose: () => void;
  onOpenPdfReader?: (book: Book) => void;
}

export function CoverPreviewModal({
  book,
  onClose,
  onOpenPdfReader
}: CoverPreviewModalProps) {
  const { isIndonesian } = useLanguage();
  const [signedUrl, setSignedUrl] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [showCitationModal, setShowCitationModal] = useState(false);

  useEffect(() => {
    if (!book) {
      setSignedUrl(null);
      setError(null);
      return;
    }

    if (!book.cover_path) {
      setError(
        isIndonesian
          ? 'Buku ini belum memiliki berkas sampul yang diunggah.'
          : 'This book does not have an uploaded cover file yet.'
      );
      setSignedUrl(null);
      setLoading(false);
      return;
    }

    let isMounted = true;
    setLoading(true);
    setError(null);

    catalogService
      .getSignedMediaUrl('book-covers', book.cover_path, 3600)
      .then((url) => {
        if (!isMounted) return;
        if (url) {
          setSignedUrl(url);
        } else {
          setError(
            isIndonesian
              ? 'Gagal membuat signed URL untuk mengakses sampul privat.'
              : 'Failed to create signed URL to access private cover.'
          );
        }
      })
      .catch((err) => {
        if (!isMounted) return;
        setError(
          err instanceof Error
            ? err.message
            : isIndonesian
            ? 'Terjadi kendala saat memuat sampul.'
            : 'An error occurred while loading the cover.'
        );
      })
      .finally(() => {
        if (isMounted) setLoading(false);
      });

    return () => {
      isMounted = false;
    };
  }, [book, isIndonesian]);

  // Handle ESC key to close
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [onClose]);

  if (!book) return null;

  return (
    <div 
      className="fixed inset-0 bg-black/70 backdrop-blur-md z-50 flex items-center justify-center p-3 sm:p-6 overscroll-contain"
      onClick={onClose}
    >
      <div 
        className="bg-white rounded-3xl max-w-3xl w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[92dvh] overflow-hidden shadow-2xl border border-[#2EAF90]/30 flex flex-col"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header Modal */}
        <div className="flex items-center justify-between px-5 sm:px-6 py-3.5 sm:py-4 border-b border-gray-100 bg-[#FAF7F0] shrink-0">
          <div className="flex items-center space-x-2.5 min-w-0">
            <div className="w-9 h-9 rounded-xl bg-[#166554] flex items-center justify-center text-[#2EAF90] shrink-0">
              <ImageIcon className="w-5 h-5" />
            </div>
            <div className="min-w-0">
              <h3 className="font-bold text-sm sm:text-base text-[#166554] break-words">
                {isIndonesian ? 'Pratinjau Sampul & Detail 3D Buku' : 'Book Cover Preview & 3D Details'}
              </h3>
              <p className="text-[11px] text-[#2E5244] break-words">
                {isIndonesian ? (
                  <>
                    Penyimpanan aman Supabase Storage (Bucket privat: <code className="text-[#166554] font-semibold">book-covers</code>)
                  </>
                ) : (
                  <>
                    Secure Supabase Storage (Private bucket: <code className="text-[#166554] font-semibold">book-covers</code>)
                  </>
                )}
              </p>
            </div>
          </div>
          <button
            onClick={onClose}
            className="p-1.5 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 transition-colors shrink-0 cursor-pointer"
            title={isIndonesian ? 'Tutup' : 'Close'}
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Content Body */}
        <div className="p-4 sm:p-6 overflow-y-auto overscroll-contain flex-1 min-h-0">
          <div className="grid grid-cols-1 md:grid-cols-2 gap-5 sm:gap-6 items-start">
            {/* Kolom Kiri: Cover Image View */}
            <div className="flex flex-col items-center justify-center bg-[#FAF7F0]/50 rounded-2xl border border-[#2EAF90]/20 p-4 min-h-[280px] sm:min-h-[320px]">
              {loading ? (
                <div className="py-16 text-center text-[#2E5244] space-y-2">
                  <Loader2 className="w-8 h-8 animate-spin text-[#166554] mx-auto" />
                  <p className="text-xs font-medium">
                    {isIndonesian
                      ? 'Mengambil berkas sampul dari storage privat...'
                      : 'Fetching cover file from private storage...'}
                  </p>
                </div>
              ) : error ? (
                <div className="py-12 px-4 text-center text-stone-500 space-y-3">
                  <AlertCircle className="w-10 h-10 text-amber-600 mx-auto" />
                  <p className="text-xs text-amber-800 font-semibold break-words">{error}</p>
                  <p className="text-[11px] text-gray-400 break-all">
                    {isIndonesian ? 'Path berkas terdaftar:' : 'Registered file path:'}{' '}
                    <span className="font-mono">{book.cover_path || (isIndonesian ? 'Tidak ada' : 'None')}</span>
                  </p>
                </div>
              ) : signedUrl ? (
                <div className="relative group max-w-[240px] sm:max-w-[260px] w-full">
                  <img
                    src={signedUrl}
                    alt={book.title}
                    className="w-full h-auto max-h-[380px] object-contain rounded-xl shadow-lg border border-white"
                  />
                  <div className="absolute top-2 right-2 flex items-center space-x-1.5 bg-black/65 backdrop-blur-xs px-2 py-1 rounded-md text-[10px] text-white font-medium">
                    <CheckCircle2 className="w-3 h-3 text-emerald-400 shrink-0" />
                    <span>{isIndonesian ? 'Aman & Terverifikasi' : 'Secure & Verified'}</span>
                  </div>
                </div>
              ) : null}
            </div>

            {/* Kolom Kanan: Informasi Bibliografi Buku (Tampil Utuh Tanpa Terpotong) */}
            <div className="space-y-4 min-w-0">
              <div>
                <div className="flex flex-wrap items-center gap-1.5">
                  <span className={`inline-block px-2.5 py-0.5 rounded-full text-[10px] font-bold uppercase tracking-wider ${
                    book.status === 'published'
                      ? 'bg-emerald-50 text-emerald-700 border border-emerald-200'
                      : book.status === 'draft'
                      ? 'bg-amber-50 text-amber-700 border border-amber-200'
                      : 'bg-stone-100 text-stone-700 border border-stone-200'
                  }`}>
                    Status: {book.status}
                  </span>
                  <span className="inline-flex items-center space-x-1 px-2.5 py-0.5 rounded-full text-[10px] font-semibold bg-[#FAF7F0] border border-[#2EAF90]/30 text-[#166554]">
                    <Globe className="w-3 h-3 text-[#2EAF90]" />
                    <span>{formatBookLanguageLabel(book.language, isIndonesian)}</span>
                  </span>
                </div>
                <h4 className="text-base sm:text-lg font-bold text-[#166554] mt-1.5 leading-snug break-words">
                  {book.title}
                </h4>
                {book.subtitle && book.subtitle.trim() && (
                  <p className="text-xs italic text-[#166554]/90 mt-0.5 break-words">
                    {book.subtitle}
                  </p>
                )}
                <p className="text-xs text-[#2E5244] mt-1 font-medium break-words">
                  {isIndonesian ? `Karya ${book.author}` : `By ${book.author}`}
                </p>
                {book.translator && book.translator.trim() && (
                  <p className="text-[11px] text-[#2E5244] mt-0.5 break-words">
                    {isIndonesian ? `Penerjemah: ${book.translator}` : `Translator: ${book.translator}`}
                  </p>
                )}
                {book.original_title && book.original_title.trim() && (
                  <p className="text-[11px] text-stone-500 mt-0.5 break-words">
                    {isIndonesian ? `Judul Asli: ${book.original_title}` : `Original Title: ${book.original_title}`}
                  </p>
                )}
              </div>

              <div className="p-3.5 rounded-xl bg-[#FAF7F0]/60 border border-[#2EAF90]/20 space-y-2.5 text-xs">
                {book.category?.name && (
                  <div className="flex flex-wrap items-start justify-between gap-2 text-[#0D3222]">
                    <span className="text-[#2E5244] flex items-center space-x-1 shrink-0">
                      <Bookmark className="w-3.5 h-3.5 text-[#2EAF90]" />
                      <span>{isIndonesian ? 'Kategori:' : 'Category:'}</span>
                    </span>
                    <span className="font-bold text-[#166554] text-right break-words">{book.category.name}</span>
                  </div>
                )}

                {book.publisher && (
                  <div className="flex flex-wrap items-start justify-between gap-2 text-[#0D3222]">
                    <span className="text-[#2E5244] flex items-center space-x-1 shrink-0">
                      <Layers className="w-3.5 h-3.5 text-[#2EAF90]" />
                      <span>{isIndonesian ? 'Penerbit:' : 'Publisher:'}</span>
                    </span>
                    <span className="text-right break-words">{book.publisher} ({book.publication_year || '-'})</span>
                  </div>
                )}

                {book.isbn && (
                  <div className="flex flex-wrap items-start justify-between gap-2 text-[#0D3222]">
                    <span className="text-[#2E5244] flex items-center space-x-1 shrink-0">
                      <FileText className="w-3.5 h-3.5 text-[#2EAF90]" />
                      <span>ISBN:</span>
                    </span>
                    <span className="font-mono text-[11px] text-right break-all">{book.isbn}</span>
                  </div>
                )}

                {book.ddc_number && (
                  <div className="flex flex-wrap items-start justify-between gap-2 text-[#0D3222]">
                    <span className="text-[#2E5244] flex items-center space-x-1 shrink-0">
                      <span>{isIndonesian ? 'Klasifikasi DDC:' : 'DDC Classification:'}</span>
                    </span>
                    <span className="font-mono font-bold text-[#166554] text-right break-words">
                      {book.ddc_number} ({book.ddc_status})
                    </span>
                  </div>
                )}
              </div>

              {book.description && (
                <div className="p-3 rounded-xl bg-stone-50 border border-stone-200/80 text-xs text-[#2E5244] leading-relaxed break-words">
                  {book.description}
                </div>
              )}

              {/* Action Buttons */}
              <div className="pt-1 space-y-2">
                {signedUrl && (
                  <a
                    href={signedUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="w-full py-2.5 px-4 rounded-xl bg-[#166554] text-[#FAF7F0] font-semibold text-xs flex items-center justify-center space-x-2 hover:bg-[#0D3222] transition-colors shadow-sm"
                  >
                    <ExternalLink className="w-3.5 h-3.5 shrink-0" />
                    <span>
                      {isIndonesian
                        ? 'Buka Sampul Ukuran Penuh di Tab Baru'
                        : 'Open Full-Size Cover in New Tab'}
                    </span>
                  </a>
                )}

                {book.pdf_path && onOpenPdfReader && (
                  <button
                    onClick={() => {
                      onClose();
                      onOpenPdfReader(book);
                    }}
                    className="w-full py-2.5 px-4 rounded-xl bg-[#FAF7F0] text-[#166554] border border-[#2EAF90]/40 font-semibold text-xs flex items-center justify-center space-x-2 hover:bg-[#EDE5D8] transition-colors cursor-pointer"
                  >
                    <BookOpen className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
                    <span>
                      {isIndonesian
                        ? 'Buka Pembaca Flipbook Naskah PDF'
                        : 'Open PDF Manuscript Flipbook Reader'}
                    </span>
                  </button>
                )}

                <button
                  onClick={() => setShowCitationModal(true)}
                  data-testid="librarian-citation-btn"
                  className="w-full py-2.5 px-4 rounded-xl bg-white text-[#2E5244] border border-stone-300 font-semibold text-xs flex items-center justify-center space-x-2 hover:border-[#166554] hover:text-[#166554] transition-colors cursor-pointer"
                >
                  <Quote className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
                  <span>
                    {isIndonesian
                      ? 'Kutip / Salin Sitasi Resmi Naskah'
                      : 'Cite / Copy Official Manuscript Citation'}
                  </span>
                </button>
              </div>
            </div>
          </div>
        </div>

        {/* Footer Modal */}
        <div className="px-5 sm:px-6 py-3 border-t border-gray-100 bg-[#FAF7F0] flex flex-wrap items-center justify-between gap-2 text-xs text-[#2E5244] shrink-0">
          <span className="text-[11px]">
            {isIndonesian
              ? 'Akses privat terautentikasi (Signed URL berdurasi 60 menit)'
              : 'Authenticated private access (60-minute Signed URL)'}
          </span>
          <button
            onClick={onClose}
            className="px-4 py-1.5 rounded-xl border border-gray-300 font-semibold text-gray-700 hover:bg-gray-100 transition-colors cursor-pointer ml-auto"
          >
            {isIndonesian ? 'Tutup' : 'Close'}
          </button>
        </div>
      </div>

      {/* Modal Sitasi Akademik */}
      {showCitationModal && (
        <CitationModal
          book={book}
          onClose={() => setShowCitationModal(false)}
        />
      )}
    </div>
  );
}
