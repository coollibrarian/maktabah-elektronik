import React, { useState, useEffect } from 'react';
import {
  X,
  Folder,
  CheckCircle2,
  ExternalLink,
  BookOpen,
  Eye,
  Loader2,
  Trash2,
  Palette
} from 'lucide-react';
import { Book, Category } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { FolderColorTheme } from '../../services/categoryColorService';
import { Librarian3DBook } from './Librarian3DBook';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { CoverPreviewModal } from './CoverPreviewModal';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo } from '../common/MaktabahLogo';

export interface CategoryOpenFolderModalProps {
  category: (Category & { book_count?: number }) | null;
  theme: FolderColorTheme;
  onClose: () => void;
  onNavigateToCatalog?: (categoryId: string) => void;
  onEditCategory?: (category: Category & { book_count?: number }) => void;
  onDeleteCategory?: (category: Category & { book_count?: number }) => void;
  onReadBookOverride?: (book: Book) => void;
  onSelectBookDetailOverride?: (book: Book) => void;
}

/**
 * Modal Halaman Penuh Buku/Folder Arsip Keilmuan Terbuka (Sesuai Referensi Gambar 3):
 * - Responsif penuh di Mobile, Tablet, dan Desktop tanpa memotong atau menghilangkan informasi
 * - Lembar Kiri: Lembar Indeks Kategori (Notasi DDC, Nama Kategori, Slug, Deskripsi Taksonomi,
 *   Dokumen Tersimpan, Status Otoritas OCLC, Tombol Buka di Katalog Utama & Tutup ESC)
 * - Lipatan Tengah: Bayangan Punggung Buku + Pita Pembatas Buku Merah Marun
 * - Lembar Kanan: Daftar Dokumen & Naskah Tersimpan dengan Elemen Buku 3D, judul/penulis/penerbit/tahun
 *   tampil utuh tanpa terpotong, tombol "Baca Naskah" dan "Detail 3D", serta footer selalu terlihat
 * - Tersinkronisasi penuh dengan Bahasa Indonesia dan Bahasa Inggris pada tampilan Member & Pustakawan
 */
export function CategoryOpenFolderModal({
  category,
  theme,
  onClose,
  onNavigateToCatalog,
  onEditCategory,
  onDeleteCategory,
  onReadBookOverride,
  onSelectBookDetailOverride
}: CategoryOpenFolderModalProps) {
  const { isIndonesian } = useLanguage();
  const [books, setBooks] = useState<Book[]>([]);
  const [loadingBooks, setLoadingBooks] = useState(false);
  const [readerBook, setReaderBook] = useState<Book | null>(null);
  const [detailBook, setDetailBook] = useState<Book | null>(null);

  useEffect(() => {
    if (!category) return;

    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape' && !readerBook && !detailBook) {
        onClose();
      }
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [category, readerBook, detailBook, onClose]);

  useEffect(() => {
    if (!category) {
      setBooks([]);
      return;
    }

    let isMounted = true;
    setLoadingBooks(true);
    catalogService
      .getBooks({
        categoryId: category.id,
        status: 'all',
        page: 1,
        pageSize: 50
      })
      .then((res) => {
        if (!isMounted) return;
        if (res.books) {
          setBooks(res.books);
        }
      })
      .finally(() => {
        if (isMounted) setLoadingBooks(false);
      });

    return () => {
      isMounted = false;
    };
  }, [category]);

  if (!category) return null;

  const ddcCode = category.ddc_class_code || '000';
  const totalCount = books.length > 0 ? books.length : category.book_count ?? 0;

  const manuscriptUnitLabel = isIndonesian
    ? 'Naskah'
    : totalCount === 1
    ? 'Manuscript'
    : 'Manuscripts';

  const documentUnitLabel = isIndonesian
    ? 'DOKUMEN'
    : totalCount === 1
    ? 'DOCUMENT'
    : 'DOCUMENTS';

  return (
    <div
      className="fixed inset-0 z-50 bg-black/75 backdrop-blur-xs flex items-center justify-center p-2 sm:p-4 lg:p-6 overflow-y-auto overscroll-contain"
      onClick={onClose}
    >
      {/* BINGKAI KULIT FOLDER BUKU TERBUKA */}
      <div
        onClick={(e) => e.stopPropagation()}
        className="w-full max-w-5xl rounded-2xl sm:rounded-3xl bg-[#261B13] border border-[#2EAF90]/35 shadow-2xl overflow-hidden flex flex-col max-h-[calc(100dvh-1rem)] sm:max-h-[92dvh] animate-in fade-in zoom-in-95 duration-300"
      >
        {/* ================================================================= */}
        {/* HEADER ATAS FOLDER TERBUKA                                        */}
        {/* ================================================================= */}
        <div className="px-3.5 sm:px-6 py-3 sm:py-3.5 bg-[#221710] border-b border-[#2EAF90]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-2.5 shrink-0">
          <div className="flex items-start sm:items-center space-x-2.5 sm:space-x-3.5 min-w-0 flex-1">
            <span className="px-2.5 sm:px-3 py-1 rounded-lg bg-[#166554] text-[#2EAF90] border border-[#2EAF90]/45 font-mono font-bold text-[11px] sm:text-xs shrink-0 whitespace-nowrap">
              DDC {ddcCode}
            </span>

            <div className="min-w-0 flex-1">
              <p className="font-mono text-[9px] sm:text-[10px] tracking-widest text-[#2EAF90] uppercase">
                {isIndonesian ? 'FOLDER ARSIP KEILMUAN TERBUKA' : 'OPEN ACADEMIC ARCHIVE FOLDER'}
              </p>
              <div className="flex flex-wrap items-center gap-x-2 gap-y-1 mt-0.5">
                <h3 className="font-sans font-bold text-xs sm:text-base text-white break-words leading-snug">
                  {category.name.toUpperCase()} (/{category.slug})
                </h3>
                <span
                  className="inline-flex items-center space-x-1.5 px-2 py-0.5 rounded-full text-[10px] font-mono text-white/95 border border-white/20 shrink-0"
                  style={{ backgroundColor: theme.swatchHex }}
                  title={
                    isIndonesian
                      ? `Warna Folder: ${theme.name}`
                      : `Folder Color: ${theme.name}`
                  }
                >
                  <span className="w-2 h-2 rounded-full bg-[#2EAF90] shrink-0" />
                  <span>{theme.name}</span>
                </span>
              </div>
            </div>
          </div>

          <div className="flex items-center justify-end space-x-1.5 sm:space-x-2 shrink-0 w-full sm:w-auto pt-2 sm:pt-0 border-t border-white/10 sm:border-t-0">
            {onEditCategory && (
              <button
                type="button"
                onClick={() => onEditCategory(category)}
                className="px-2.5 sm:px-3 py-1.5 rounded-xl bg-[#34261B] hover:bg-[#463325] text-[#2EAF90] border border-[#2EAF90]/35 text-[11px] sm:text-xs font-semibold flex items-center space-x-1.5 transition-colors cursor-pointer whitespace-nowrap"
                title={
                  isIndonesian
                    ? 'Edit Kategori & Pengaturan Warna Folder'
                    : 'Edit Category & Folder Color Settings'
                }
              >
                <Palette className="w-3.5 h-3.5 text-[#2EAF90]" />
                <span className="hidden md:inline">
                  {isIndonesian ? 'Warna & Edit' : 'Color & Edit'}
                </span>
              </button>
            )}

            {onDeleteCategory && (
              <button
                type="button"
                onClick={() => onDeleteCategory(category)}
                className="p-1.5 sm:px-2.5 sm:py-1.5 rounded-xl bg-[#34261B] hover:bg-red-950/80 text-red-300 border border-red-400/25 text-[11px] sm:text-xs font-semibold flex items-center space-x-1 transition-colors cursor-pointer whitespace-nowrap"
                title={isIndonesian ? 'Hapus Kategori' : 'Delete Category'}
              >
                <Trash2 className="w-3.5 h-3.5" />
              </button>
            )}

            <button
              type="button"
              onClick={onClose}
              className="px-3 sm:px-4 py-1.5 rounded-xl bg-[#3D1D1D] hover:bg-[#522626] text-[#F5B7B1] border border-[#E74C3C]/40 text-[11px] sm:text-xs font-bold flex items-center space-x-1.5 transition-colors cursor-pointer whitespace-nowrap"
            >
              <span>{isIndonesian ? 'Kembalikan ke Rak' : 'Return to Shelf'}</span>
              <X className="w-3.5 h-3.5 shrink-0" />
            </button>
          </div>
        </div>

        {/* ================================================================= */}
        {/* HAMPARAN DUA HALAMAN BUKU TERBUKA (KIRI: INDEKS | KANAN: NASKAH)  */}
        {/* ================================================================= */}
        <div className="relative flex-1 min-h-0 flex flex-col lg:grid lg:grid-cols-12 lg:grid-rows-[minmax(0,1fr)] bg-[#FAF7F0] overflow-y-auto overscroll-contain lg:overflow-hidden">
          {/* Pita Pembatas Buku Merah Marun & Lipatan Tengah (Tampil di Desktop) */}
          <div className="hidden lg:block absolute top-0 bottom-0 left-[41.666667%] -translate-x-1/2 w-8 pointer-events-none z-20">
            {/* Bayangan Lipatan Tengah Buku */}
            <div
              className="w-full h-full"
              style={{
                background:
                  'linear-gradient(90deg, transparent 0%, rgba(33,24,16,0.08) 35%, rgba(33,24,16,0.22) 50%, rgba(33,24,16,0.08) 65%, transparent 100%)'
              }}
            />
            {/* Pita Merah Marun Klasik */}
            <div
              className="absolute top-0 left-1/2 -translate-x-1/2 w-3.5 h-20 rounded-b-xs shadow-md"
              style={{
                background: 'linear-gradient(180deg, #8B1E18 0%, #6E1410 70%, #4E0C09 100%)'
              }}
            />
          </div>

          {/* --------------------------------------------------------------- */}
          {/* HALAMAN KIRI: LEMBAR INDEKS KATEGORI                            */}
          {/* --------------------------------------------------------------- */}
          <div className="shrink-0 lg:shrink lg:col-span-5 lg:min-h-0 lg:overflow-y-auto lg:overscroll-contain p-4 sm:p-5 lg:p-6 bg-[#FAF7F0] border-b lg:border-b-0 lg:border-r border-[#2EAF90]/30 flex flex-col justify-between gap-4">
            <div className="space-y-3.5">
              {/* Baris Atas Halaman Kiri: Logo 3D & Label Indeks */}
              <div className="flex flex-wrap items-center justify-between gap-2 pb-2.5 border-b border-[#2EAF90]/25">
                <MaktabahLogo
                  size="sm"
                  imageClassName="h-14 sm:h-16 w-auto"
                  interactive={false}
                />
                <span className="font-mono text-[10px] tracking-widest text-[#2E5244] uppercase">
                  {isIndonesian ? 'LEMBAR INDEKS KATEGORI' : 'CATEGORY INDEX SHEET'}
                </span>
              </div>

              {/* Badge Notasi DDC & Judul Besar Kategori */}
              <div>
                <div className="inline-flex items-center space-x-1.5 px-2.5 py-1 rounded-lg bg-[#E5E0D3] text-[#166554] font-mono text-[11px] sm:text-xs font-bold">
                  <Folder className="w-3.5 h-3.5 text-[#166554] shrink-0" />
                  <span>
                    {isIndonesian ? 'NOTASI DDC' : 'DDC NOTATION'}: {ddcCode}
                  </span>
                </div>

                <h2 className="font-serif font-bold text-lg sm:text-xl lg:text-2xl text-[#0D3222] mt-2.5 tracking-tight uppercase break-words leading-snug">
                  {category.name}
                </h2>
                <p className="font-mono text-[11px] sm:text-xs text-[#2E5244] mt-1 break-all">
                  Slug URL: /{category.slug}
                </p>
              </div>

              {/* Kotak Deskripsi Taksonomi & Cakupan Ilmu */}
              <div className="p-3.5 sm:p-4 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/25 space-y-1.5 shadow-2xs">
                <p className="font-mono text-[9.5px] sm:text-[10px] tracking-wider text-[#2E5244] uppercase">
                  {isIndonesian
                    ? 'DESKRIPSI TAKSONOMI & CAKUPAN ILMU'
                    : 'TAXONOMY DESCRIPTION & KNOWLEDGE SCOPE'}
                </p>
                <p className="font-serif text-xs sm:text-[13px] text-[#0D3222] leading-relaxed break-words">
                  {category.description ||
                    (isIndonesian
                      ? 'Koleksi naskah dan literatur keilmuan terkurasi dalam bidang klasifikasi ini.'
                      : 'Curated manuscripts and scholarly literature in this classification field.')}
                </p>
              </div>

              {/* 2 Kartu Metrik Indeks: Dokumen Tersimpan & Status Otoritas (Responsif Tanpa Memotong Teks) */}
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5 sm:gap-3">
                <div className="p-3 sm:p-3.5 rounded-2xl bg-[#EFECE2] border border-[#2EAF90]/25 flex flex-col justify-between">
                  <p className="font-mono text-[9px] sm:text-[10px] tracking-wider text-[#2E5244] uppercase leading-tight">
                    {isIndonesian ? 'DOKUMEN TERSIMPAN' : 'STORED DOCUMENTS'}
                  </p>
                  <p className="font-serif font-bold text-base sm:text-lg xl:text-xl text-[#0D3222] mt-1.5 leading-snug break-words">
                    {totalCount} {manuscriptUnitLabel}
                  </p>
                </div>

                <div className="p-3 sm:p-3.5 rounded-2xl bg-[#EFECE2] border border-[#2EAF90]/25 flex flex-col justify-between">
                  <p className="font-mono text-[9px] sm:text-[10px] tracking-wider text-[#2E5244] uppercase leading-tight">
                    {isIndonesian ? 'STATUS OTORITAS' : 'AUTHORITY STATUS'}
                  </p>
                  <div className="flex items-center space-x-1.5 text-[#166554] font-bold text-xs sm:text-[13px] mt-1.5 leading-snug">
                    <CheckCircle2 className="w-4 h-4 text-[#166554] shrink-0" />
                    <span className="break-words">
                      {isIndonesian ? 'Terverifikasi OCLC' : 'OCLC Verified'}
                    </span>
                  </div>
                </div>
              </div>
            </div>

            {/* Tombol Bawah Halaman Kiri: Buka di Katalog Utama & Tutup (ESC) */}
            <div className="flex flex-wrap items-center justify-between gap-2 pt-3.5 border-t border-[#2EAF90]/25 shrink-0">
              {onNavigateToCatalog ? (
                <button
                  type="button"
                  onClick={() => {
                    onClose();
                    onNavigateToCatalog(category.id);
                  }}
                  className="px-3.5 sm:px-4 py-2 sm:py-2.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-[#2EAF90] text-xs font-bold flex items-center space-x-2 shadow-sm transition-all cursor-pointer"
                >
                  <ExternalLink className="w-3.5 h-3.5 shrink-0" />
                  <span>
                    {isIndonesian ? 'Buka di Katalog Utama' : 'Open in Main Catalog'}
                  </span>
                </button>
              ) : (
                <div />
              )}

              <button
                type="button"
                onClick={onClose}
                className="px-3.5 sm:px-4 py-2 sm:py-2.5 rounded-xl bg-white hover:bg-stone-100 text-[#0D3222] border border-[#2EAF90]/35 text-xs font-bold transition-all cursor-pointer ml-auto"
              >
                {isIndonesian ? 'Tutup (ESC)' : 'Close (ESC)'}
              </button>
            </div>
          </div>

          {/* --------------------------------------------------------------- */}
          {/* HALAMAN KANAN: DAFTAR DOKUMEN & NASKAH TERSIMPAN                */}
          {/* --------------------------------------------------------------- */}
          <div className="shrink-0 lg:shrink lg:col-span-7 lg:min-h-0 p-4 sm:p-5 lg:p-6 bg-[#FAF8F3] flex flex-col justify-between lg:overflow-hidden">
            {/* Header Halaman Kanan */}
            <div className="flex flex-wrap items-center justify-between gap-2 pb-2.5 border-b border-[#2EAF90]/25 shrink-0">
              <span className="font-mono text-[10px] sm:text-xs tracking-wider text-[#2E5244] uppercase">
                {isIndonesian
                  ? 'DAFTAR DOKUMEN & NASKAH TERSIMPAN'
                  : 'STORED DOCUMENTS & MANUSCRIPTS'}
              </span>
              <span className="font-mono text-[10px] sm:text-xs font-bold tracking-wider text-[#2E5244] uppercase">
                TOTAL: {totalCount} {documentUnitLabel}
              </span>
            </div>

            {/* Daftar Naskah Buku di Dalam Folder */}
            <div className="lg:flex-1 lg:min-h-0 lg:overflow-y-auto lg:overscroll-contain space-y-3 my-3 lg:pr-1">
              {loadingBooks ? (
                <div className="py-16 text-center text-[#2E5244]">
                  <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
                  <p className="text-xs font-medium">
                    {isIndonesian
                      ? 'Memuat daftar dokumen dalam folder ini...'
                      : 'Loading documents inside this folder...'}
                  </p>
                </div>
              ) : books.length === 0 ? (
                <div className="py-12 px-4 text-center rounded-2xl bg-white border border-dashed border-[#2EAF90]/40 space-y-2">
                  <BookOpen className="w-8 h-8 text-[#2EAF90] mx-auto" />
                  <p className="font-serif font-bold text-sm text-[#0D3222]">
                    {isIndonesian
                      ? 'Belum Ada Dokumen Naskah di Folder Ini'
                      : 'No Manuscript Documents in This Folder Yet'}
                  </p>
                  <p className="text-xs text-[#2E5244]">
                    {isIndonesian ? (
                      <>
                        Tambahkan atau kaitkan buku ke kategori <strong>{category.name}</strong> melalui menu Books.
                      </>
                    ) : (
                      <>
                        Add or assign books to the <strong>{category.name}</strong> category via the Books menu.
                      </>
                    )}
                  </p>
                </div>
              ) : (
                books.map((b, index) => (
                  <div
                    key={b.id}
                    className="p-3.5 sm:p-4 rounded-2xl bg-white border border-[#2EAF90]/25 shadow-2xs hover:border-[#166554]/40 transition-all flex flex-col sm:flex-row items-start sm:items-center justify-between gap-3.5"
                  >
                    <div className="flex items-start sm:items-center space-x-3.5 min-w-0 flex-1 w-full">
                      <Librarian3DBook
                        book={b}
                        size="sm"
                        onClick={() => {
                          if (onSelectBookDetailOverride) {
                            onSelectBookDetailOverride(b);
                          } else {
                            setDetailBook(b);
                          }
                        }}
                        titleHint={
                          isIndonesian
                            ? `Klik untuk melihat pratinjau "${b.title}"`
                            : `Click to preview "${b.title}"`
                        }
                      />

                      {/* Informasi Bibliografi Buku Tampil Utuh Tanpa Terpotong */}
                      <div className="min-w-0 flex-1 space-y-1">
                        <div className="flex items-center gap-2 flex-wrap">
                          <span className="px-2 py-0.5 rounded bg-emerald-50 border border-emerald-200/80 text-[#166554] font-mono font-bold text-[10px]">
                            {isIndonesian ? 'Dokumen' : 'Document'} #{index + 1}
                          </span>
                          <span className="font-mono text-[11px] text-[#2E5244] font-semibold">
                            DDC {b.ddc_number || ddcCode}
                          </span>
                        </div>

                        <h4 className="font-serif font-bold text-sm sm:text-base text-[#0D3222] leading-snug break-words">
                          {b.title}
                        </h4>

                        <p className="text-xs text-[#2E5244] leading-relaxed break-words">
                          {b.author}
                          {b.publisher ? ` • ${b.publisher}` : ''}
                          {b.publication_year ? ` (${b.publication_year})` : ''}
                        </p>

                        <p className="font-mono text-[10px] sm:text-[11px] text-gray-500 leading-relaxed break-words">
                          ISBN: {b.isbn || '-'}
                          {b.page_count
                            ? ` • ${b.page_count} ${isIndonesian ? 'Halaman' : 'Pages'}`
                            : ''}
                        </p>
                      </div>
                    </div>

                    {/* Tombol Aksi Naskah: Baca Naskah & Detail 3D */}
                    <div className="flex sm:flex-col items-center gap-1.5 w-full sm:w-auto shrink-0">
                      <button
                        type="button"
                        onClick={() => {
                          if (onReadBookOverride) {
                            onReadBookOverride(b);
                          } else if (b.pdf_path) {
                            setReaderBook(b);
                          } else {
                            setDetailBook(b);
                          }
                        }}
                        className="flex-1 sm:w-32 px-3 py-1.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-[#2EAF90] text-xs font-bold flex items-center justify-center space-x-1.5 shadow-2xs transition-all cursor-pointer whitespace-nowrap"
                      >
                        <BookOpen className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
                        <span>{isIndonesian ? 'Baca Naskah' : 'Read Book'}</span>
                      </button>

                      <button
                        type="button"
                        onClick={() => {
                          if (onSelectBookDetailOverride) {
                            onSelectBookDetailOverride(b);
                          } else {
                            setDetailBook(b);
                          }
                        }}
                        className="flex-1 sm:w-32 px-3 py-1.5 rounded-xl bg-[#F4F1EA] hover:bg-[#E8E2D5] text-[#0D3222] border border-[#2EAF90]/30 text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer whitespace-nowrap"
                      >
                        <Eye className="w-3.5 h-3.5 text-[#2E5244] shrink-0" />
                        <span>{isIndonesian ? 'Detail 3D' : '3D Details'}</span>
                      </button>
                    </div>
                  </div>
                ))
              )}
            </div>

            {/* Footer Halaman Kanan (Selalu Tampil Utuh) */}
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 pt-3 border-t border-[#2EAF90]/25 text-[10px] sm:text-xs shrink-0">
              <span className="font-mono text-[#2E5244] uppercase tracking-wider">
                {isIndonesian
                  ? 'STANDAR KLASIFIKASI DDC 23 OCLC'
                  : 'OCLC DDC 23 CLASSIFICATION STANDARD'}
              </span>
              <button
                type="button"
                onClick={onClose}
                className="font-bold text-[#166554] hover:underline cursor-pointer self-end sm:self-auto whitespace-nowrap"
              >
                &times;{' '}
                {isIndonesian
                  ? 'Kembalikan Dokumen ke Rak Buku'
                  : 'Return Folder to Bookshelf'}
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Modal Pembaca PDF jika tombol "Baca Naskah" diklik */}
      {readerBook && (
        <PdfReaderModal
          book={readerBook}
          onClose={() => setReaderBook(null)}
        />
      )}

      {/* Modal Detail Sampul & Bibliografi jika tombol "Detail 3D" diklik */}
      <CoverPreviewModal
        book={detailBook}
        onClose={() => setDetailBook(null)}
        onOpenPdfReader={(b) => {
          setDetailBook(null);
          setReaderBook(b);
        }}
      />
    </div>
  );
}
