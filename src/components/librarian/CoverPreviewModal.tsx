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
  Calendar,
  Layers,
  FileText,
  Quote
} from 'lucide-react';
import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { CitationModal } from '../common/CitationModal';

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
      setError('Buku ini belum memiliki berkas sampul yang diunggah.');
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
          setError('Gagal membuat signed URL untuk mengakses sampul privat.');
        }
      })
      .catch((err) => {
        if (!isMounted) return;
        setError(err instanceof Error ? err.message : 'Terjadi kendala saat memuat sampul.');
      })
      .finally(() => {
        if (isMounted) setLoading(false);
      });

    return () => {
      isMounted = false;
    };
  }, [book]);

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
      className="fixed inset-0 bg-black/70 backdrop-blur-md z-50 flex items-center justify-center p-4 sm:p-6"
      onClick={onClose}
    >
      <div 
        className="bg-white rounded-3xl max-w-3xl w-full max-h-[92vh] overflow-hidden shadow-2xl border border-[#D9B76A]/30 flex flex-col"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header Modal */}
        <div className="flex items-center justify-between px-6 py-4 border-b border-gray-100 bg-[#FAF7F2]">
          <div className="flex items-center space-x-2.5">
            <div className="w-9 h-9 rounded-xl bg-[#174B35] flex items-center justify-center text-[#D9B76A]">
              <ImageIcon className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-bold text-sm sm:text-base text-[#174B35]">
                Pratinjau Sampul Buku (Cover)
              </h3>
              <p className="text-[11px] text-[#594A3B]">
                Penyimpanan aman Supabase Storage (Bucket privat: <code className="text-[#174B35] font-semibold">book-covers</code>)
              </p>
            </div>
          </div>
          <button
            onClick={onClose}
            className="p-1.5 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 transition-colors"
            title="Tutup"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Content Body */}
        <div className="p-6 overflow-y-auto flex-1">
          <div className="grid grid-cols-1 md:grid-cols-2 gap-6 items-center">
            {/* Kolom Kiri: Cover Image View */}
            <div className="flex flex-col items-center justify-center bg-[#F5F0E6]/50 rounded-2xl border border-[#D9B76A]/20 p-4 min-h-[320px]">
              {loading ? (
                <div className="py-16 text-center text-[#594A3B] space-y-2">
                  <Loader2 className="w-8 h-8 animate-spin text-[#174B35] mx-auto" />
                  <p className="text-xs font-medium">Mengambil berkas sampul dari storage privat...</p>
                </div>
              ) : error ? (
                <div className="py-12 px-4 text-center text-stone-500 space-y-3">
                  <AlertCircle className="w-10 h-10 text-amber-600 mx-auto" />
                  <p className="text-xs text-amber-800 font-semibold">{error}</p>
                  <p className="text-[11px] text-gray-400">
                    Path berkas terdaftar: <span className="font-mono">{book.cover_path || 'Tidak ada'}</span>
                  </p>
                </div>
              ) : signedUrl ? (
                <div className="relative group max-w-[260px] w-full">
                  <img
                    src={signedUrl}
                    alt={book.title}
                    className="w-full h-auto max-h-[420px] object-contain rounded-xl shadow-lg border border-white"
                  />
                  <div className="absolute top-2 right-2 flex items-center space-x-1.5 bg-black/60 backdrop-blur-sm px-2 py-1 rounded-md text-[10px] text-white font-medium">
                    <CheckCircle2 className="w-3 h-3 text-emerald-400" />
                    <span>Aman &amp; Terverifikasi</span>
                  </div>
                </div>
              ) : null}
            </div>

            {/* Kolom Kanan: Informasi Bibliografi Buku */}
            <div className="space-y-4">
              <div>
                <span className={`px-2.5 py-0.5 rounded-full text-[10px] font-bold uppercase tracking-wider ${
                  book.status === 'published'
                    ? 'bg-emerald-50 text-emerald-700 border border-emerald-200'
                    : book.status === 'draft'
                    ? 'bg-amber-50 text-amber-700 border border-amber-200'
                    : 'bg-stone-100 text-stone-700 border border-stone-200'
                }`}>
                  Status: {book.status}
                </span>
                <h4 className="text-lg font-bold text-[#174B35] mt-1.5 leading-snug">
                  {book.title}
                </h4>
                <p className="text-xs text-[#594A3B] mt-0.5 font-medium">
                  Karya {book.author}
                </p>
              </div>

              <div className="p-3.5 rounded-xl bg-[#F5F0E6]/60 border border-[#D9B76A]/20 space-y-2 text-xs">
                {book.category?.name && (
                  <div className="flex items-center justify-between text-[#211E19]">
                    <span className="text-[#594A3B] flex items-center space-x-1">
                      <Bookmark className="w-3.5 h-3.5 text-[#D9B76A]" />
                      <span>Kategori:</span>
                    </span>
                    <span className="font-bold text-[#174B35]">{book.category.name}</span>
                  </div>
                )}

                {book.publisher && (
                  <div className="flex items-center justify-between text-[#211E19]">
                    <span className="text-[#594A3B] flex items-center space-x-1">
                      <Layers className="w-3.5 h-3.5 text-[#D9B76A]" />
                      <span>Penerbit:</span>
                    </span>
                    <span>{book.publisher} ({book.publication_year || '-'})</span>
                  </div>
                )}

                {book.isbn && (
                  <div className="flex items-center justify-between text-[#211E19]">
                    <span className="text-[#594A3B] flex items-center space-x-1">
                      <FileText className="w-3.5 h-3.5 text-[#D9B76A]" />
                      <span>ISBN:</span>
                    </span>
                    <span className="font-mono text-[11px]">{book.isbn}</span>
                  </div>
                )}

                {book.ddc_number && (
                  <div className="flex items-center justify-between text-[#211E19]">
                    <span className="text-[#594A3B] flex items-center space-x-1">
                      <span>Klasifikasi DDC:</span>
                    </span>
                    <span className="font-mono font-bold text-[#174B35]">
                      {book.ddc_number} ({book.ddc_status})
                    </span>
                  </div>
                )}
              </div>

              {/* Action Buttons */}
              <div className="pt-2 space-y-2.5">
                {signedUrl && (
                  <a
                    href={signedUrl}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="w-full py-2.5 px-4 rounded-xl bg-[#174B35] text-[#FAF7F2] font-semibold text-xs flex items-center justify-center space-x-2 hover:bg-[#123828] transition-colors shadow-sm"
                  >
                    <ExternalLink className="w-3.5 h-3.5" />
                    <span>Buka Sampul Ukuran Penuh di Tab Baru</span>
                  </a>
                )}

                {book.pdf_path && onOpenPdfReader && (
                  <button
                    onClick={() => {
                      onClose();
                      onOpenPdfReader(book);
                    }}
                    className="w-full py-2.5 px-4 rounded-xl bg-[#F5F0E6] text-[#174B35] border border-[#D9B76A]/40 font-semibold text-xs flex items-center justify-center space-x-2 hover:bg-[#EDE5D8] transition-colors cursor-pointer"
                  >
                    <BookOpen className="w-3.5 h-3.5 text-[#D9B76A]" />
                    <span>Buka Pembaca Flipbook Naskah PDF</span>
                  </button>
                )}

                <button
                  onClick={() => setShowCitationModal(true)}
                  data-testid="librarian-citation-btn"
                  className="w-full py-2.5 px-4 rounded-xl bg-white text-[#594A3B] border border-stone-300 font-semibold text-xs flex items-center justify-center space-x-2 hover:border-[#174B35] hover:text-[#174B35] transition-colors cursor-pointer"
                >
                  <Quote className="w-3.5 h-3.5 text-[#D9B76A]" />
                  <span>Kutip / Salin Sitasi Resmi Naskah</span>
                </button>
              </div>
            </div>
          </div>
        </div>

        {/* Footer Modal */}
        <div className="px-6 py-3 border-t border-gray-100 bg-[#FAF7F2] flex items-center justify-between text-xs text-[#594A3B]">
          <span className="text-[11px]">
            Akses privat terautentikasi (Signed URL berdurasi 60 menit)
          </span>
          <button
            onClick={onClose}
            className="px-4 py-1.5 rounded-xl border border-gray-300 font-semibold text-gray-700 hover:bg-gray-100 transition-colors cursor-pointer"
          >
            Tutup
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
