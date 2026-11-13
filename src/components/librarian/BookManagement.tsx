import React, { useState, useEffect } from 'react';
import { 
  BookMarked, 
  Plus, 
  Search, 
  Filter, 
  Edit, 
  Archive, 
  RotateCcw, 
  FileText, 
  Image, 
  AlertCircle, 
  CheckCircle2, 
  Loader2, 
  X,
  FileUp,
  Check,
  BookOpen,
  Eye,
  Trash2,
  Printer,
  Download,
  ChevronLeft,
  ChevronRight,
  LayoutDashboard
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { Book, Category, BookStatus, DdcStatus, DdcReference } from '../../types/database';
import { validateDdcNumber, validateBookPublishRequirements } from '../../lib/catalog-helpers';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { BookCoverImage } from '../common/BookCoverImage';
import { CoverPreviewModal } from './CoverPreviewModal';
import { LibraryReportModal } from './LibraryReportModal';
import { DdcReferenceSelectorModal } from './DdcReferenceSelectorModal';
import { Librarian3DBook } from './Librarian3DBook';
import { featuredBooksService } from '../../services/featuredBooksService';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';

export interface BookManagementProps {
  initialCategoryFilter?: string;
  onClearCategoryFilter?: () => void;
}

export function BookManagement({ initialCategoryFilter, onClearCategoryFilter }: BookManagementProps = {}) {
  const { profile } = useAuth();
  const { t, isIndonesian } = useLanguage();
  const [books, setBooks] = useState<Book[]>([]);
  const [categories, setCategories] = useState<Category[]>([]);
  const [featuredBookIds, setFeaturedBookIds] = useState<string[]>(() =>
    featuredBooksService.getFeaturedBookIds()
  );
  const [previewBook, setPreviewBook] = useState<Book | null>(null);
  const [selectedCoverBook, setSelectedCoverBook] = useState<Book | null>(null);
  const [coverFilePreview, setCoverFilePreview] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const [statusFilter, setStatusFilter] = useState<BookStatus | 'all'>('all');
  const [categoryFilter, setCategoryFilter] = useState<string>(initialCategoryFilter || 'all');
  const [page, setPage] = useState(1);
  const [totalCount, setTotalCount] = useState(0);
  const pageSize = 10;
  const totalPages = Math.ceil(totalCount / pageSize) || 1;

  useEffect(() => {
    if (initialCategoryFilter !== undefined && initialCategoryFilter !== categoryFilter) {
      setCategoryFilter(initialCategoryFilter);
      setPage(1);
    }
  }, [initialCategoryFilter]);

  // Report Modal State
  const [showReportModal, setShowReportModal] = useState(false);

  // Modal State
  const [showModal, setShowModal] = useState(false);
  const [showDdcSelectorModal, setShowDdcSelectorModal] = useState(false);
  const [editingBook, setEditingBook] = useState<Book | null>(null);
  const [formData, setFormData] = useState<{
    title: string;
    author: string;
    publisher: string;
    publication_year: string;
    isbn: string;
    description: string;
    language: string;
    page_count: string;
    category_id: string;
    ddc_reference_id: string;
    ddc_number: string;
    ddc_subject_label: string;
    ddc_status: DdcStatus;
    ddc_source_name: string;
    status: BookStatus;
  }>({
    title: '',
    author: '',
    publisher: '',
    publication_year: '',
    isbn: '',
    description: '',
    language: 'id',
    page_count: '',
    category_id: '',
    ddc_reference_id: '',
    ddc_number: '',
    ddc_subject_label: '',
    ddc_status: 'unverified',
    ddc_source_name: '',
    status: 'draft'
  });

  const [coverFile, setCoverFile] = useState<File | null>(null);
  const [pdfFile, setPdfFile] = useState<File | null>(null);
  const [modalSubmitting, setModalSubmitting] = useState(false);
  const [modalError, setModalError] = useState<string | null>(null);
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);

  const loadData = async () => {
    setLoading(true);
    try {
      const [bookRes, catRes] = await Promise.all([
        catalogService.getBooks({
          searchQuery,
          status: statusFilter,
          categoryId: categoryFilter,
          page,
          pageSize: 10
        }),
        catalogService.getCategories()
      ]);

      if (bookRes.error) {
        setNotification({ type: 'error', message: bookRes.error });
      } else {
        setBooks(bookRes.books);
        setTotalCount(bookRes.count);
        const reconciledIds = await featuredBooksService.reconcileWithDatabase();
        setFeaturedBookIds(
          reconciledIds.length > 0
            ? reconciledIds
            : featuredBooksService.getFeaturedBookIds(bookRes.books)
        );
      }

      if (catRes.categories) {
        setCategories(catRes.categories);
      }
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadData();
  }, [searchQuery, statusFilter, categoryFilter, page]);

  useEffect(() => {
    const syncFeatured = () => {
      setFeaturedBookIds(featuredBooksService.getFeaturedBookIds(books));
    };
    window.addEventListener('maktabah:featured_books_updated', syncFeatured);
    return () => window.removeEventListener('maktabah:featured_books_updated', syncFeatured);
  }, [books]);

  const handleToggleDashboardShelf = async (book: Book) => {
    // Pastikan ID buku yang sudah terhapus dicopot terlebih dahulu sebelum mengecek kuota Top 10
    await featuredBooksService.reconcileWithDatabase();
    const res = featuredBooksService.toggleBookFeaturedOnDashboard(book.id, books);
    if (res.limitReached) {
      setNotification({
        type: 'error',
        message: isIndonesian
          ? `Rak Katalog 3D Dashboard sudah mencapai batas maksimal Top ${featuredBooksService.MAX_FEATURED_BOOKS} buku. Nonaktifkan salah satu buku terlebih dahulu.`
          : `Dashboard 3D Catalog Shelf has reached the maximum limit of Top ${featuredBooksService.MAX_FEATURED_BOOKS} books. Please remove one book first.`
      });
      return;
    }

    setFeaturedBookIds(res.ids);
    if (res.featured) {
      setNotification({
        type: 'success',
        message: isIndonesian
          ? `Buku "${book.title}" ditambahkan ke Rak Katalog 3D Dashboard (${res.ids.length}/${featuredBooksService.MAX_FEATURED_BOOKS}).`
          : `Book "${book.title}" added to the Dashboard 3D Catalog Shelf (${res.ids.length}/${featuredBooksService.MAX_FEATURED_BOOKS}).`
      });
    } else {
      setNotification({
        type: 'success',
        message: isIndonesian
          ? `Buku "${book.title}" dihapus dari Rak Katalog 3D Dashboard (${res.ids.length}/${featuredBooksService.MAX_FEATURED_BOOKS}).`
          : `Book "${book.title}" removed from the Dashboard 3D Catalog Shelf (${res.ids.length}/${featuredBooksService.MAX_FEATURED_BOOKS}).`
      });
    }
  };

  useEffect(() => {
    if (!coverFile) {
      setCoverFilePreview(null);
      return;
    }
    const url = URL.createObjectURL(coverFile);
    setCoverFilePreview(url);
    return () => URL.revokeObjectURL(url);
  }, [coverFile]);

  const handleOpenAdd = () => {
    setEditingBook(null);
    setFormData({
      title: '',
      author: '',
      publisher: '',
      publication_year: new Date().getFullYear().toString(),
      isbn: '',
      description: '',
      language: 'id',
      page_count: '',
      category_id: categories[0]?.id || '',
      ddc_reference_id: '',
      ddc_number: '',
      ddc_subject_label: '',
      ddc_status: 'unverified',
      ddc_source_name: '',
      status: 'draft'
    });
    setCoverFile(null);
    setPdfFile(null);
    setModalError(null);
    setShowModal(true);
  };

  const handleOpenEdit = (b: Book) => {
    setEditingBook(b);
    setFormData({
      title: b.title,
      author: b.author,
      publisher: b.publisher || '',
      publication_year: b.publication_year ? b.publication_year.toString() : '',
      isbn: b.isbn || '',
      description: b.description || '',
      language: b.language || 'id',
      page_count: b.page_count ? b.page_count.toString() : '',
      category_id: b.category_id || '',
      ddc_reference_id: b.ddc_reference_id || '',
      ddc_number: b.ddc_number || '',
      ddc_subject_label: b.ddc_subject_label || '',
      ddc_status: b.ddc_status,
      ddc_source_name: b.ddc_source_name || '',
      status: b.status
    });
    setCoverFile(null);
    setPdfFile(null);
    setModalError(null);
    setShowModal(true);
  };

  const handleSelectDdcRef = (ref: DdcReference) => {
    const updatedLabel = formData.ddc_subject_label.trim()
      ? formData.ddc_subject_label
      : ref.canonical_heading_id;

    const sourceTitle = ref.source?.source_name || (
      ref.authority_scope === 'international_standard'
        ? 'OCLC Online Computer Library Center (WebDewey Ed. 23)'
        : 'Perpustakaan Nasional RI (Perpusnas 2024)'
    );

    setFormData(prev => ({
      ...prev,
      ddc_reference_id: ref.id,
      ddc_number: ref.ddc_code,
      ddc_subject_label: updatedLabel,
      ddc_source_name: sourceTitle
    }));

    setShowDdcSelectorModal(false);
  };

  const handleFormSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setModalError(null);

    if (!formData.title.trim()) {
      setModalError('Judul buku wajib diisi.');
      return;
    }
    if (!formData.author.trim()) {
      setModalError('Penulis buku wajib diisi.');
      return;
    }

    // Validasi DDC jika nomor diisi
    if (formData.ddc_number.trim() && !validateDdcNumber(formData.ddc_number)) {
      setModalError('Format nomor DDC tidak valid (contoh format: 297, 297.1, 005.133).');
      return;
    }

    // Validasi aturan PRD: status published hanya boleh jika metadata lengkap dan file tersedia
    if (formData.status === 'published') {
      const publishCheck = validateBookPublishRequirements({
        title: formData.title,
        author: formData.author,
        category_id: formData.category_id,
        cover_path: editingBook?.cover_path || (coverFile ? 'ready' : null),
        pdf_path: editingBook?.pdf_path || (pdfFile ? 'ready' : null)
      });

      if (!publishCheck.canPublish) {
        setModalError(`Buku tidak dapat diterbitkan (Published): Masih memerlukan ${publishCheck.missingFields.join(', ')}.`);
        return;
      }
    }

    setModalSubmitting(true);
    try {
      if (editingBook) {
        const res = await catalogService.updateBook(
          editingBook.id,
          {
            title: formData.title,
            author: formData.author,
            publisher: formData.publisher,
            publication_year: formData.publication_year ? parseInt(formData.publication_year) : null,
            isbn: formData.isbn,
            description: formData.description,
            language: formData.language,
            page_count: formData.page_count ? parseInt(formData.page_count) : null,
            category_id: formData.category_id || null,
            ddc_reference_id: formData.ddc_reference_id || null,
            ddc_number: formData.ddc_number,
            ddc_subject_label: formData.ddc_subject_label,
            ddc_status: formData.ddc_status,
            ddc_source_name: formData.ddc_source_name,
            status: formData.status
          },
          coverFile,
          pdfFile
        );

        if (!res.success) {
          setModalError(res.error || 'Gagal memperbarui buku.');
        } else {
          if (formData.status === 'archived') {
            setFeaturedBookIds(featuredBooksService.removeBookFromFeatured(editingBook.id));
          }
          setNotification({ type: 'success', message: 'Buku berhasil diperbarui!' });
          setShowModal(false);
          loadData();
        }
      } else {
        const res = await catalogService.createBook(
          {
            title: formData.title,
            author: formData.author,
            publisher: formData.publisher,
            publication_year: formData.publication_year ? parseInt(formData.publication_year) : null,
            isbn: formData.isbn,
            description: formData.description,
            language: formData.language,
            page_count: formData.page_count ? parseInt(formData.page_count) : null,
            category_id: formData.category_id || null,
            ddc_reference_id: formData.ddc_reference_id || null,
            ddc_number: formData.ddc_number,
            ddc_subject_label: formData.ddc_subject_label,
            ddc_status: formData.ddc_status,
            ddc_source_name: formData.ddc_source_name,
            status: formData.status
          },
          coverFile,
          pdfFile
        );

        if (!res.success) {
          setModalError(res.error || 'Gagal menambahkan buku baru.');
        } else {
          setNotification({ type: 'success', message: 'Buku baru berhasil ditambahkan!' });
          setShowModal(false);
          loadData();
        }
      }
    } finally {
      setModalSubmitting(false);
    }
  };

  // Archive Confirmation Modal State
  const [archiveTargetBook, setArchiveTargetBook] = useState<Book | null>(null);
  const [archivingSubmitting, setArchivingSubmitting] = useState(false);

  const openArchiveConfirmation = (book: Book) => {
    setArchiveTargetBook(book);
  };

  const confirmArchive = async () => {
    if (!archiveTargetBook) return;
    setArchivingSubmitting(true);
    try {
      const res = await catalogService.archiveBook(archiveTargetBook.id);
      if (res.success) {
        const nextIds = featuredBooksService.removeBookFromFeatured(archiveTargetBook.id);
        setFeaturedBookIds(nextIds);
        setNotification({
          type: 'success',
          message: `Buku "${archiveTargetBook.title}" berhasil diarsipkan dari katalog aktif.`
        });
        setArchiveTargetBook(null);
        loadData();
      } else {
        setNotification({
          type: 'error',
          message: res.error || 'Gagal mengarsipkan buku.'
        });
      }
    } finally {
      setArchivingSubmitting(false);
    }
  };

  const handleRestore = async (id: string, title: string) => {
    const res = await catalogService.restoreBook(id);
    if (res.success) {
      setNotification({ type: 'success', message: `Buku "${title}" berhasil dipulihkan.` });
      loadData();
    } else {
      setNotification({ type: 'error', message: res.error || 'Gagal memulihkan buku.' });
    }
  };

  // Delete Permanently Confirmation Modal State
  const [deleteTargetBook, setDeleteTargetBook] = useState<Book | null>(null);
  const [deletingSubmitting, setDeletingSubmitting] = useState(false);

  const openDeleteConfirmation = (book: Book) => {
    setDeleteTargetBook(book);
  };

  const confirmDelete = async () => {
    if (!deleteTargetBook) return;
    setDeletingSubmitting(true);
    try {
      const res = await catalogService.deleteBookPermanently(deleteTargetBook.id, {
        title: deleteTargetBook.title,
        isbn: deleteTargetBook.isbn,
        cover_path: deleteTargetBook.cover_path,
        pdf_path: deleteTargetBook.pdf_path,
      });
      if (res.success) {
        const nextIds = featuredBooksService.removeBookFromFeatured(deleteTargetBook.id);
        setFeaturedBookIds(nextIds);
        setNotification({
          type: 'success',
          message: `Buku "${deleteTargetBook.title}" berhasil dihapus permanen dan status tampil di Rak 3D Dashboard telah dilepas.`
        });
        setDeleteTargetBook(null);
        loadData();
      } else {
        setNotification({
          type: 'error',
          message: res.error || 'Gagal menghapus buku secara permanen.'
        });
      }
    } finally {
      setDeletingSubmitting(false);
    }
  };

  return (
    <div className="w-full space-y-4 lg:space-y-6">
      {/* Header Halaman */}
      <div className="flex items-center justify-between gap-2 shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight truncate">{t('librarianBooksTitle')}</h2>
          <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5 truncate">
            {t('librarianBooksSubtitle')}
          </p>
        </div>

        <div className="flex items-center gap-1.5 sm:gap-2 shrink-0">
          <button
            onClick={() => setShowReportModal(true)}
            className="inline-flex items-center justify-center space-x-1.5 py-1.5 sm:py-2.5 px-2.5 sm:px-3.5 rounded-xl bg-white border border-[#2EAF90]/30 text-[11px] sm:text-xs font-semibold text-[#166554] hover:bg-gray-50 shadow-2xs transition-all cursor-pointer"
            title="Cetak atau unduh laporan inventaris katalog buku"
          >
            <Printer className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span className="hidden sm:inline">{t('exportPrintBtn')}</span>
          </button>

          <button
            onClick={handleOpenAdd}
            className="py-1.5 sm:py-2.5 px-3 sm:px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] active:bg-[#0e271c] text-white text-[11px] sm:text-xs font-semibold flex items-center justify-center space-x-1.5 sm:space-x-2 transition-all shadow-sm cursor-pointer"
          >
            <Plus className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#2EAF90]" />
            <span>{t('addNewBook')}</span>
          </button>
        </div>
      </div>

      {notification && (
        <div className={`p-2.5 sm:p-3 rounded-2xl text-xs flex items-center justify-between border shrink-0 ${
          notification.type === 'success' 
            ? 'bg-emerald-50 border-emerald-200 text-emerald-800' 
            : 'bg-red-50 border-red-200 text-red-800'
        }`}>
          <div className="flex items-center space-x-2 min-w-0">
            {notification.type === 'success' ? (
              <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
            ) : (
              <AlertCircle className="w-4 h-4 text-red-600 shrink-0" />
            )}
            <span className="truncate">{notification.message}</span>
          </div>
          <button onClick={() => setNotification(null)} className="text-xs underline font-semibold ml-2 shrink-0">Tutup</button>
        </div>
      )}

      {/* Filter & Pencarian Ringkas */}
      <div className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-xs space-y-2 lg:space-y-3 shrink-0">
        <div className="flex flex-wrap items-center gap-1.5 pb-1.5 border-b border-gray-100">
          <span className="hidden sm:inline text-xs font-bold text-[#166554] mr-1">{t('statusCatalogLabel')}</span>
          <button
            onClick={() => { setStatusFilter('all'); setPage(1); }}
            className={`px-2.5 py-1 rounded-xl text-[11px] sm:text-xs font-semibold transition-all cursor-pointer ${
              statusFilter === 'all'
                ? 'bg-[#166554] text-white shadow-xs'
                : 'bg-gray-100 text-[#2E5244] hover:bg-gray-200'
            }`}
          >
            {t('allStatus')}
          </button>
          <button
            onClick={() => { setStatusFilter('published'); setPage(1); }}
            className={`px-2.5 py-1 rounded-xl text-[11px] sm:text-xs font-semibold transition-all cursor-pointer ${
              statusFilter === 'published'
                ? 'bg-emerald-700 text-white shadow-xs'
                : 'bg-emerald-50 text-emerald-800 hover:bg-emerald-100'
            }`}
          >
            {t('publishedStatus')}
          </button>
          <button
            onClick={() => { setStatusFilter('draft'); setPage(1); }}
            className={`px-2.5 py-1 rounded-xl text-[11px] sm:text-xs font-semibold transition-all cursor-pointer ${
              statusFilter === 'draft'
                ? 'bg-amber-600 text-white shadow-xs'
                : 'bg-amber-50 text-amber-800 hover:bg-amber-100'
            }`}
          >
            {t('draftStatus')}
          </button>
          <button
            onClick={() => { setStatusFilter('archived'); setPage(1); }}
            className={`px-2.5 py-1 rounded-xl text-[11px] sm:text-xs font-semibold transition-all flex items-center space-x-1 cursor-pointer ${
              statusFilter === 'archived'
                ? 'bg-gray-700 text-white shadow-xs'
                : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
            }`}
          >
            <Archive className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            <span>{t('archivedStatus')}</span>
          </button>
        </div>

        <div className="flex flex-row gap-2 items-center justify-between">
          <div className="relative flex-1 md:w-96">
            <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => { setSearchQuery(e.target.value); setPage(1); }}
              placeholder="Cari judul, penulis, ISBN..."
              className="w-full pl-8 pr-3 py-1.5 sm:py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554]"
            />
          </div>

          <div className="flex items-center gap-1.5 shrink-0">
            <select
              value={categoryFilter}
              onChange={(e) => { setCategoryFilter(e.target.value); setPage(1); }}
              className="py-1.5 sm:py-2 px-2.5 rounded-xl border border-gray-200 text-[11px] sm:text-xs text-[#0D3222] bg-white focus:outline-none max-w-[140px] sm:max-w-none"
            >
              <option value="all">Semua Kategori</option>
              {categories.map((c) => (
                <option key={c.id} value={c.id}>{c.name}</option>
              ))}
            </select>
          </div>
        </div>
      </div>

      {/* Banner Indikator Filter Kategori Aktif */}
      {categoryFilter !== 'all' && (
        <div className="p-2 sm:p-3 px-3 rounded-xl bg-[#166554]/10 border border-[#166554]/20 flex items-center justify-between gap-2 text-[11px] sm:text-xs text-[#166554] shadow-2xs shrink-0">
          <div className="flex items-center space-x-1.5 min-w-0">
            <Filter className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
            <span className="truncate">
              Kategori: <strong>{categories.find(c => c.id === categoryFilter)?.name || 'Terpilih'}</strong> ({totalCount})
            </span>
          </div>
          <button
            onClick={() => {
              setCategoryFilter('all');
              setPage(1);
              onClearCategoryFilter?.();
            }}
            className="py-1 px-2.5 rounded-lg bg-white border border-[#166554]/30 hover:bg-[#166554] hover:text-white transition-all font-semibold text-[10px] flex items-center space-x-1 shrink-0 shadow-2xs"
          >
            <RotateCcw className="w-3 h-3 text-[#2EAF90]" />
            <span>Reset</span>
          </button>
        </div>
      )}

      {/* Tampilan Koleksi Buku: Mobile & Tablet Cards (xl:hidden) & Desktop Table (hidden xl:block) */}
      <div className="bg-white rounded-2xl lg:rounded-3xl border border-[#2EAF90]/20 shadow-sm overflow-hidden">
        {/* ======================================================== */}
        {/* 1. MOBILE & TABLET CARDS VIEW (xl:hidden)                */}
        {/* ======================================================== */}
        <div className="xl:hidden p-2.5 sm:p-3.5">
          {loading ? (
            <div className="py-12 px-4 text-center text-gray-500">
              <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
              <span>Memuat data buku dari PostgreSQL...</span>
            </div>
          ) : books.length === 0 ? (
            <div className="py-12 px-4 text-center text-[#2E5244]">
              <BookMarked className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
              <p className="font-bold text-sm text-[#0D3222]">Belum ada buku yang sesuai dengan filter.</p>
              <p className="text-xs text-gray-400 mt-1">Klik tombol "Tambah Buku Baru" untuk memulai mengisi koleksi perpustakaan.</p>
            </div>
          ) : (
            <div className="grid grid-cols-1 md:grid-cols-2 gap-2.5 sm:gap-3">
              {books.map((b) => {
                const isFeatured = featuredBookIds.includes(b.id);
                const rankIndex = featuredBookIds.indexOf(b.id);
                return (
                  <div key={b.id} className="p-4 rounded-2xl bg-[#FAF7F0]/60 border border-[#2EAF90]/25 space-y-3 hover:bg-white hover:border-[#166554]/30 hover:shadow-sm transition-all flex flex-col justify-between">
                    {/* Header Card: Elemen 3D Book & Identitas Buku */}
                    <div className="flex items-center space-x-3.5">
                      <Librarian3DBook
                        book={b}
                        size="sm"
                        rankBadge={isFeatured ? rankIndex + 1 : undefined}
                        onClick={() => b.cover_path && setSelectedCoverBook(b)}
                        titleHint={b.cover_path ? 'Klik untuk melihat sampul buku' : b.title}
                      />

                      <div className="min-w-0 flex-1 space-y-1">
                        <div className="flex items-center justify-between gap-1.5 flex-wrap">
                          <span className={`px-2 py-0.5 rounded-full text-[10px] font-semibold capitalize ${
                            b.status === 'published'
                              ? 'bg-emerald-50 text-emerald-800 border border-emerald-200'
                              : b.status === 'draft'
                              ? 'bg-amber-50 text-amber-800 border border-amber-200'
                              : 'bg-gray-100 text-gray-700 border border-gray-200'
                          }`}>
                            {b.status}
                          </span>
                          <span className="px-2 py-0.5 rounded-md bg-[#EFECE4] text-[#0D3222] font-mono font-bold text-[10px] uppercase truncate max-w-[140px]">
                            {b.category?.name || 'Tanpa Kategori'}
                          </span>
                        </div>

                        <h4 
                          onClick={() => b.cover_path && setSelectedCoverBook(b)}
                          className={`font-bold text-[#0D3222] text-sm leading-snug line-clamp-2 ${
                            b.cover_path ? 'cursor-pointer active:text-[#166554]' : ''
                          }`}
                        >
                          {b.title}
                        </h4>

                        <p className="text-xs text-[#2E5244] font-medium truncate">
                          Penulis: {b.author}
                        </p>

                        <div className="flex flex-wrap items-center gap-x-2 gap-y-0.5 text-[10px] text-gray-400 font-mono">
                          {b.publisher && (
                            <span className="truncate max-w-[150px]">
                              {b.publisher} {b.publication_year ? `(${b.publication_year})` : ''}
                            </span>
                          )}
                          {b.isbn && <span>ISBN: {b.isbn}</span>}
                        </div>
                      </div>
                    </div>

                    {/* Baris Klasifikasi DDC & Tombol Tampilkan di Dashboard (Rak 3D Top 10) */}
                    <div className="flex items-center justify-between gap-2 py-1.5 px-3 rounded-xl bg-white border border-[#2EAF90]/20 text-xs">
                      <div className="flex items-center space-x-1.5 min-w-0">
                        <span className="text-[11px] text-[#2E5244]">DDC:</span>
                        {b.ddc_number ? (
                          <span className="font-mono font-bold text-[#0D3222]">{b.ddc_number}</span>
                        ) : (
                          <span className="text-gray-400 italic text-[11px]">Belum diisi</span>
                        )}
                        {b.ddc_number && (
                          <span className={`text-[10px] px-1.5 py-0.5 rounded font-mono font-medium ${
                            b.ddc_status === 'verified' 
                              ? 'bg-emerald-100 text-emerald-800' 
                              : b.ddc_status === 'rejected' 
                              ? 'bg-red-100 text-red-800' 
                              : 'bg-amber-100 text-amber-800'
                          }`}>
                            {b.ddc_status}
                          </span>
                        )}
                      </div>

                      {/* Tombol Toggle Tampilkan Buku di Rak Katalog 3D Dashboard */}
                      <button
                        type="button"
                        onClick={() => handleToggleDashboardShelf(b)}
                        className={`inline-flex items-center space-x-1 px-2.5 py-1 rounded-lg text-[10px] font-bold transition-all shrink-0 cursor-pointer border ${
                          isFeatured
                            ? 'bg-[#166554] text-[#2EAF90] border-[#166554] shadow-2xs'
                            : 'bg-[#FAF7F0] text-[#2E5244] border-[#2EAF90]/40 hover:border-[#166554]/50 hover:text-[#166554]'
                        }`}
                        title={
                          isFeatured
                            ? isIndonesian
                              ? 'Buku sedang ditampilkan di Rak Katalog 3D Dashboard (Klik untuk melepas)'
                              : 'Book is currently shown on the Dashboard 3D Shelf (Click to remove)'
                            : isIndonesian
                            ? 'Tampilkan buku ini di Rak Katalog 3D Dashboard (Top 10)'
                            : 'Display this book on the Dashboard 3D Catalog Shelf (Top 10)'
                        }
                      >
                        <LayoutDashboard className="w-3 h-3 shrink-0" />
                        <span>
                          {isFeatured
                            ? isIndonesian
                              ? `Di Dashboard (#${rankIndex + 1})`
                              : `On Dashboard (#${rankIndex + 1})`
                            : isIndonesian
                            ? '+ Tampilkan di Dashboard'
                            : '+ Show on Dashboard'}
                        </span>
                      </button>
                    </div>

                    {/* Tombol Aksi Touch-Friendly untuk Mobile & Tablet */}
                    <div className="flex items-center justify-between gap-1.5 pt-1">
                      <div className="flex items-center space-x-1.5">
                        {b.cover_path && (
                          <button
                            onClick={() => setSelectedCoverBook(b)}
                            className="inline-flex items-center space-x-1 px-2.5 py-1.5 rounded-xl bg-emerald-50 text-emerald-800 border border-emerald-200 text-xs font-semibold active:bg-emerald-100 transition-colors cursor-pointer"
                            title="Buka Sampul Penuh"
                          >
                            <Image className="w-3.5 h-3.5 text-emerald-700" />
                            <span>Sampul</span>
                          </button>
                        )}

                        {b.pdf_path && (
                          <button
                            onClick={() => setPreviewBook(b)}
                            className="inline-flex items-center space-x-1 px-2.5 py-1.5 rounded-xl bg-[#166554] text-[#2EAF90] text-xs font-semibold active:bg-[#0D3222] transition-colors shadow-2xs cursor-pointer"
                            title="Buka Pembaca Flipbook HTML5"
                          >
                            <BookOpen className="w-3.5 h-3.5 text-[#2EAF90]" />
                            <span>Baca PDF</span>
                          </button>
                        )}
                      </div>

                      <div className="flex items-center space-x-1">
                        <button
                          onClick={() => handleOpenEdit(b)}
                          className="p-2 rounded-xl text-blue-700 bg-blue-50 active:bg-blue-100 transition-colors cursor-pointer"
                          title="Edit Metadata Buku"
                          aria-label="Edit Buku"
                        >
                          <Edit className="w-4 h-4" />
                        </button>

                        {b.status === 'archived' ? (
                          <>
                            <button
                              onClick={() => handleRestore(b.id, b.title)}
                              className="p-2 rounded-xl text-emerald-700 bg-emerald-50 active:bg-emerald-100 transition-colors cursor-pointer"
                              title="Pulihkan Buku ke Published"
                              aria-label="Pulihkan Buku"
                            >
                              <RotateCcw className="w-4 h-4" />
                            </button>
                            <button
                              onClick={() => openDeleteConfirmation(b)}
                              className="p-2 rounded-xl text-red-700 bg-red-50 active:bg-red-100 transition-colors cursor-pointer"
                              title="Hapus Permanen Buku & Berkas dari Basis Data"
                              aria-label="Hapus Permanen Buku"
                            >
                              <Trash2 className="w-4 h-4" />
                            </button>
                          </>
                        ) : (
                          <button
                            onClick={() => openArchiveConfirmation(b)}
                            className="p-2 rounded-xl text-amber-700 bg-amber-50 active:bg-amber-100 transition-colors cursor-pointer"
                            title="Arsipkan Buku"
                            aria-label="Arsipkan Buku"
                          >
                            <Archive className="w-4 h-4" />
                          </button>
                        )}
                      </div>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>

        {/* ======================================================== */}
        {/* 2. DESKTOP TABLE VIEW (hidden xl:block)                  */}
        {/* Sesuai referensi Gambar 2: Buku (Pratinjau 3D)           */}
        {/* ======================================================== */}
        <div className="hidden xl:block overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-[#FAF7F0] text-[#166554] font-bold border-b border-[#2EAF90]/25">
              <tr>
                <th className="py-3.5 px-5">
                  {isIndonesian ? 'Buku (Pratinjau 3D)' : 'Book (3D Preview)'}
                </th>
                <th className="py-3.5 px-4">{t('categoryColTitle')}</th>
                <th className="py-3.5 px-4">{t('ddcColTitle')}</th>
                <th className="py-3.5 px-4">{t('statusColTitle')}</th>
                <th className="py-3.5 px-4">{t('filesColTitle')}</th>
                <th className="py-3.5 px-5 text-right">{t('actionsColTitle')}</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[#2EAF90]/15">
              {loading ? (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-gray-500">
                    <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
                    <span>{t('loadingBooks')}</span>
                  </td>
                </tr>
              ) : books.length === 0 ? (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-[#2E5244]">
                    <BookMarked className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
                    <p className="font-bold text-sm text-[#0D3222]">{t('noMatchingBooksFilter')}</p>
                    <p className="text-xs text-gray-400 mt-1">{t('clickAddBookHint')}</p>
                  </td>
                </tr>
              ) : (
                books.map((b) => {
                  const isFeatured = featuredBookIds.includes(b.id);
                  const rankIndex = featuredBookIds.indexOf(b.id);
                  return (
                    <tr key={b.id} className="hover:bg-[#FAF7F0]/70 transition-colors">
                      <td className="py-4 px-5">
                        <div className="flex items-center space-x-4">
                          {/* Elemen 3D Book sesuai Gambar 2 */}
                          <Librarian3DBook
                            book={b}
                            size="sm"
                            rankBadge={isFeatured ? rankIndex + 1 : undefined}
                            onClick={() => b.cover_path && setSelectedCoverBook(b)}
                            titleHint={b.cover_path ? 'Klik untuk melihat sampul buku penuh' : b.title}
                          />

                          {/* Metadata Bibliografi Buku */}
                          <div className="min-w-0 max-w-[230px]">
                            <div 
                              onClick={() => b.cover_path && setSelectedCoverBook(b)}
                              className={`font-bold text-[#0D3222] text-sm leading-snug line-clamp-2 ${b.cover_path ? 'hover:text-[#166554] cursor-pointer' : ''}`}
                              title={b.title}
                            >
                              {b.title}
                            </div>
                            <div className="text-[11px] text-[#2E5244] mt-0.5 font-medium">
                              Penulis: {b.author}
                            </div>
                            {b.publisher && (
                              <div className="text-[11px] text-gray-400 mt-0.5 leading-tight">
                                {b.publisher} ({b.publication_year || '-'})
                              </div>
                            )}
                            {b.isbn && (
                              <div className="text-[11px] text-gray-400 font-mono mt-0.5">
                                ISBN: {b.isbn}
                              </div>
                            )}
                          </div>
                        </div>
                      </td>
                      <td className="py-4 px-4">
                        <span className="inline-block px-3 py-1.5 rounded-xl bg-[#EFECE4] text-[#0D3222] font-mono font-bold text-[11px] uppercase tracking-wide max-w-[150px] leading-snug">
                          {b.category?.name || 'Tanpa Kategori'}
                        </span>
                      </td>
                      <td className="py-4 px-4">
                        {b.ddc_number ? (
                          <div className="flex items-center space-x-2">
                            <span className="font-mono font-bold text-[#0D3222] text-xs">{b.ddc_number}</span>
                            <span className={`text-[10px] font-mono font-semibold px-2 py-0.5 rounded-md ${
                              b.ddc_status === 'verified' 
                                ? 'bg-emerald-100/80 text-emerald-800' 
                                : b.ddc_status === 'rejected' 
                                ? 'bg-red-100 text-red-800' 
                                : 'bg-amber-100 text-amber-800'
                            }`}>
                              {b.ddc_status}
                            </span>
                          </div>
                        ) : (
                          <span className="text-gray-400 italic text-[11px]">Belum diisi</span>
                        )}
                      </td>
                      <td className="py-4 px-4">
                        <span className={`px-3 py-1 rounded-full text-[11px] font-semibold capitalize ${
                          b.status === 'published'
                            ? 'bg-emerald-50 text-emerald-800 border border-emerald-200/80'
                            : b.status === 'draft'
                            ? 'bg-amber-50 text-amber-800 border border-amber-200'
                            : 'bg-gray-100 text-gray-700 border border-gray-200'
                        }`}>
                          {b.status}
                        </span>
                      </td>
                      <td className="py-4 px-4">
                        <div className="flex flex-col space-y-1.5 text-[11px]">
                          {b.cover_path ? (
                            <button
                              onClick={() => setSelectedCoverBook(b)}
                              className="inline-flex items-center space-x-1.5 text-emerald-900 hover:text-emerald-950 font-semibold bg-emerald-50/80 hover:bg-emerald-100 px-3 py-1.5 rounded-xl border border-emerald-200 transition-colors w-fit cursor-pointer"
                              title="Klik untuk membuka sampul buku"
                            >
                              <Image className="w-3.5 h-3.5 text-emerald-700" />
                              <span>Lihat Sampul</span>
                            </button>
                          ) : (
                            <span className="inline-flex items-center space-x-1 text-gray-400 text-[10px] px-1">
                              <Image className="w-3.5 h-3.5" />
                              <span>Tanpa Sampul</span>
                            </span>
                          )}

                          {b.pdf_path ? (
                            <button
                              onClick={() => setPreviewBook(b)}
                              className="inline-flex items-center space-x-1.5 text-teal-900 hover:text-teal-950 font-semibold bg-teal-50/80 hover:bg-teal-100 px-3 py-1.5 rounded-xl border border-teal-200 transition-colors w-fit cursor-pointer"
                              title="Buka Pembaca Flipbook Naskah PDF"
                            >
                              <FileText className="w-3.5 h-3.5 text-teal-700" />
                              <span>Naskah PDF</span>
                            </button>
                          ) : (
                            <span className="inline-flex items-center space-x-1 text-gray-400 text-[10px] px-1">
                              <FileText className="w-3.5 h-3.5" />
                              <span>Tanpa PDF</span>
                            </span>
                          )}
                        </div>
                      </td>
                      <td className="py-4 px-5 text-right">
                        <div className="flex items-center justify-end space-x-1.5">
                          {/* Tombol Toggle Tampilkan di Rak Katalog 3D Dashboard (Top 10) */}
                          <button
                            type="button"
                            onClick={() => handleToggleDashboardShelf(b)}
                            className={`inline-flex items-center space-x-1 px-2.5 py-1.5 rounded-xl text-[10px] font-bold transition-all cursor-pointer border ${
                              isFeatured
                                ? 'bg-[#166554] text-[#2EAF90] border-[#166554] shadow-2xs'
                                : 'bg-[#FAF7F0] text-[#2E5244] border-[#2EAF90]/40 hover:border-[#166554]/50 hover:text-[#166554]'
                            }`}
                            title={
                              isFeatured
                                ? isIndonesian
                                  ? `Sedang tampil di Rak 3D Dashboard (#${rankIndex + 1}) — Klik untuk melepas`
                                  : `Shown on Dashboard 3D Shelf (#${rankIndex + 1}) — Click to remove`
                                : isIndonesian
                                ? 'Tampilkan buku ini di Rak Katalog 3D Dashboard (Top 10)'
                                : 'Show this book on Dashboard 3D Catalog Shelf (Top 10)'
                            }
                          >
                            <LayoutDashboard className="w-3.5 h-3.5 shrink-0" />
                            <span>
                              {isFeatured
                                ? isIndonesian
                                  ? `Rak 3D #${rankIndex + 1}`
                                  : `3D Shelf #${rankIndex + 1}`
                                : isIndonesian
                                ? '+ Rak 3D'
                                : '+ 3D Shelf'}
                            </span>
                          </button>

                          {b.cover_path && (
                            <button
                              onClick={() => setSelectedCoverBook(b)}
                              className="p-1.5 rounded-lg text-amber-700 hover:bg-amber-50 transition-colors cursor-pointer"
                              title="Lihat Sampul Buku (Cover)"
                            >
                              <Eye className="w-4 h-4" />
                            </button>
                          )}
                          {b.pdf_path && (
                            <button
                              onClick={() => setPreviewBook(b)}
                              className="p-1.5 rounded-lg text-emerald-700 hover:bg-emerald-50 transition-colors cursor-pointer"
                              title="Buka Pembaca Flipbook HTML5"
                            >
                              <BookOpen className="w-4 h-4" />
                            </button>
                          )}
                          <button
                            onClick={() => handleOpenEdit(b)}
                            className="p-1.5 rounded-lg text-blue-600 hover:bg-blue-50 transition-colors cursor-pointer"
                            title="Edit Metadata Buku"
                          >
                            <Edit className="w-4 h-4" />
                          </button>
                          {b.status === 'archived' ? (
                            <>
                              <button
                                onClick={() => handleRestore(b.id, b.title)}
                                className="p-1.5 rounded-lg text-emerald-600 hover:bg-emerald-50 transition-colors cursor-pointer"
                                title="Pulihkan Buku ke Published"
                              >
                                <RotateCcw className="w-4 h-4" />
                              </button>
                              <button
                                onClick={() => openDeleteConfirmation(b)}
                                className="p-1.5 rounded-lg text-red-600 hover:bg-red-50 transition-colors cursor-pointer"
                                title="Hapus Permanen Buku & Berkas dari Basis Data"
                              >
                                <Trash2 className="w-4 h-4" />
                              </button>
                            </>
                          ) : (
                            <button
                              onClick={() => openArchiveConfirmation(b)}
                              className="p-1.5 rounded-lg text-red-600 hover:bg-red-50 transition-colors cursor-pointer"
                              title="Arsipkan Buku (Soft Delete)"
                            >
                              <Archive className="w-4 h-4" />
                            </button>
                          )}
                        </div>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination Footer Responsif */}
        <div className="p-4 border-t border-gray-100 flex flex-col sm:flex-row items-center justify-between gap-3 text-xs text-[#2E5244]">
          <span className="text-center sm:text-left">
            {t('showingRecords')} {books.length} {t('ofRecords')} {totalCount} {t('bookCollections')}
          </span>
          <div className="flex items-center space-x-2">
            <button
              disabled={page <= 1 || loading}
              onClick={() => setPage(prev => Math.max(1, prev - 1))}
              className="px-3 py-1.5 rounded-lg border border-gray-200 text-[#2E5244] hover:bg-gray-50 disabled:opacity-40 flex items-center space-x-1 cursor-pointer"
            >
              <ChevronLeft className="w-4 h-4" />
              <span>{t('previousPage')}</span>
            </button>
            <span className="px-2 font-semibold font-mono">{t('pageOf')} {page} {t('ofPage')} {totalPages}</span>
            <button
              disabled={page >= totalPages || loading}
              onClick={() => setPage(prev => Math.min(totalPages, prev + 1))}
              className="px-3 py-1.5 rounded-lg border border-gray-200 text-[#2E5244] hover:bg-gray-50 disabled:opacity-40 flex items-center space-x-1 cursor-pointer"
            >
              <span>{t('nextPage')}</span>
              <ChevronRight className="w-4 h-4" />
            </button>
          </div>
        </div>
      </div>

      {/* Modal Tambah / Edit Buku */}
      {showModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-3xl w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 md:p-8 shadow-2xl border border-[#2EAF90]/20 space-y-6">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2.5">
                <div className="w-9 h-9 rounded-xl bg-[#166554] flex items-center justify-center text-[#2EAF90]">
                  <BookMarked className="w-5 h-5" />
                </div>
                <h3 className="font-bold text-base text-[#166554]">
                  {editingBook ? 'Edit Metadata Buku' : 'Tambah Buku Baru ke Katalog'}
                </h3>
              </div>
              <button
                onClick={() => setShowModal(false)}
                className="p-1.5 rounded-xl text-gray-400 hover:text-gray-700"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {modalError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
                <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
                <span>{modalError}</span>
              </div>
            )}

            <form onSubmit={handleFormSubmit} className="space-y-4">
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    Judul Buku <span className="text-red-500">*</span>
                  </label>
                  <input
                    type="text"
                    required
                    value={formData.title}
                    onChange={(e) => setFormData({ ...formData, title: e.target.value })}
                    placeholder="Contoh: Riyadhus Shalihin"
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    Penulis / Pengarang <span className="text-red-500">*</span>
                  </label>
                  <input
                    type="text"
                    required
                    value={formData.author}
                    onChange={(e) => setFormData({ ...formData, author: e.target.value })}
                    placeholder="Contoh: Imam An-Nawawi"
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">Penerbit</label>
                  <input
                    type="text"
                    value={formData.publisher}
                    onChange={(e) => setFormData({ ...formData, publisher: e.target.value })}
                    placeholder="Contoh: Darul Haq"
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>

                <div className="grid grid-cols-2 gap-2">
                  <div>
                    <label className="block text-xs font-semibold text-[#0D3222] mb-1">Tahun Terbit</label>
                    <input
                      type="number"
                      value={formData.publication_year}
                      onChange={(e) => setFormData({ ...formData, publication_year: e.target.value })}
                      placeholder="2024"
                      className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                    />
                  </div>
                  <div>
                    <label className="block text-xs font-semibold text-[#0D3222] mb-1">Jumlah Hal.</label>
                    <input
                      type="number"
                      value={formData.page_count}
                      onChange={(e) => setFormData({ ...formData, page_count: e.target.value })}
                      placeholder="450"
                      className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                    />
                  </div>
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">ISBN</label>
                  <input
                    type="text"
                    value={formData.isbn}
                    onChange={(e) => setFormData({ ...formData, isbn: e.target.value })}
                    placeholder="978-602-..."
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    Kategori Koleksi <span className="text-red-500">*</span>
                  </label>
                  <select
                    value={formData.category_id}
                    onChange={(e) => setFormData({ ...formData, category_id: e.target.value })}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none focus:border-[#166554]"
                  >
                    <option value="">Pilih Kategori...</option>
                    {categories.map((c) => (
                      <option key={c.id} value={c.id}>{c.name}</option>
                    ))}
                  </select>
                </div>
              </div>

              {/* Seksi DDC */}
              <div className="p-4 rounded-2xl bg-[#FAF7F0]/50 border border-[#2EAF90]/20 space-y-3">
                <div className="flex items-center justify-between text-[#166554] font-bold text-xs">
                  <div className="flex items-center space-x-1.5">
                    <BookMarked className="w-4 h-4 text-[#2EAF90]" />
                    <span>Klasifikasi DDC (Dewey Decimal Classification)</span>
                  </div>
                  <button
                    type="button"
                    onClick={() => setShowDdcSelectorModal(true)}
                    className="py-1 px-2.5 rounded-lg bg-[#166554] hover:bg-[#0D3222] text-white text-[11px] font-semibold flex items-center space-x-1 transition-colors shadow-2xs"
                  >
                    <Search className="w-3 h-3 text-[#2EAF90]" />
                    <span>Cari Referensi DDC</span>
                  </button>
                </div>

                {formData.ddc_reference_id && (
                  <div className="p-2 rounded-xl bg-emerald-50/80 border border-emerald-200 text-[11px] text-emerald-900 flex items-center justify-between">
                    <div className="flex items-center space-x-1.5 truncate">
                      <CheckCircle2 className="w-3.5 h-3.5 text-emerald-600 shrink-0" />
                      <span>Tertaut Master DDC ID: <strong className="font-mono">{formData.ddc_reference_id}</strong></span>
                    </div>
                    <button
                      type="button"
                      onClick={() => setFormData({ ...formData, ddc_reference_id: '' })}
                      className="text-[10px] text-emerald-700 underline hover:text-emerald-900 shrink-0"
                    >
                      Lepas Tautan
                    </button>
                  </div>
                )}

                <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
                  <div>
                    <label className="block text-[11px] font-semibold text-[#0D3222] mb-1">Nomor DDC</label>
                    <div className="flex items-center space-x-1">
                      <input
                        type="text"
                        value={formData.ddc_number}
                        onChange={(e) => setFormData({ ...formData, ddc_number: e.target.value })}
                        placeholder="297.122"
                        className="w-full px-3 py-1.5 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none font-mono"
                      />
                      <button
                        type="button"
                        onClick={() => setShowDdcSelectorModal(true)}
                        className="p-1.5 rounded-xl border border-stone-300 bg-white hover:bg-stone-100 text-[#166554] shrink-0"
                        title="Buka Pencarian Master DDC"
                      >
                        <Search className="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>

                  <div>
                    <label className="block text-[11px] font-semibold text-[#0D3222] mb-1">Label Subjek DDC</label>
                    <input
                      type="text"
                      value={formData.ddc_subject_label}
                      onChange={(e) => setFormData({ ...formData, ddc_subject_label: e.target.value })}
                      placeholder="Al-Qur'an dan Hadits"
                      className="w-full px-3 py-1.5 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none"
                    />
                  </div>

                  <div>
                    <label className="block text-[11px] font-semibold text-[#0D3222] mb-1">Status Verifikasi DDC</label>
                    <select
                      value={formData.ddc_status}
                      onChange={(e) => setFormData({ ...formData, ddc_status: e.target.value as DdcStatus })}
                      className="w-full px-3 py-1.5 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none capitalize font-semibold"
                    >
                      <option value="unverified">Unverified</option>
                      <option value="verified">Verified</option>
                      <option value="rejected">Rejected</option>
                    </select>
                  </div>
                </div>

                <div>
                  <label className="block text-[11px] font-semibold text-[#0D3222] mb-1">Sumber Otoritatif DDC</label>
                  <input
                    type="text"
                    value={formData.ddc_source_name}
                    onChange={(e) => setFormData({ ...formData, ddc_source_name: e.target.value })}
                    placeholder="Contoh: Perpustakaan Nasional RI (Perpusnas) / WebDewey"
                    className="w-full px-3 py-1.5 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none"
                  />
                </div>
              </div>

              {/* Unggah Berkas Cover & PDF ke Private Storage */}
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div className="p-3.5 rounded-2xl border border-dashed border-gray-300 bg-gray-50/50 space-y-2.5">
                  <div className="flex items-center justify-between text-xs font-semibold text-[#166554]">
                    <div className="flex items-center space-x-2">
                      <Image className="w-4 h-4 text-[#2EAF90]" />
                      <span>Berkas Sampul / Cover (Private Bucket)</span>
                    </div>
                    {coverFile && (
                      <button
                        type="button"
                        onClick={() => setCoverFile(null)}
                        className="text-[10px] text-red-600 hover:text-red-700 font-normal flex items-center space-x-1"
                      >
                        <Trash2 className="w-3 h-3" />
                        <span>Batalkan</span>
                      </button>
                    )}
                  </div>

                  {/* Pratinjau Gambar Cover yang Dipilih atau Tersimpan */}
                  {coverFilePreview ? (
                    <div className="flex items-center space-x-3 p-2 bg-emerald-50/70 border border-emerald-200 rounded-xl">
                      <img
                        src={coverFilePreview}
                        alt="Pratinjau Cover Baru"
                        className="w-12 h-16 object-cover rounded-lg shadow-sm border border-emerald-300"
                      />
                      <div className="text-[11px] text-emerald-900 leading-tight">
                        <p className="font-bold">Sampul Baru Dipilih:</p>
                        <p className="text-[10px] text-emerald-700 truncate max-w-[180px]">{coverFile?.name}</p>
                        <p className="text-[10px] text-gray-500">{((coverFile?.size || 0) / 1024).toFixed(1)} KB</p>
                      </div>
                    </div>
                  ) : editingBook?.cover_path ? (
                    <div className="flex items-center space-x-3 p-2 bg-[#FAF7F0]/60 border border-[#2EAF90]/30 rounded-xl">
                      <div className="w-12 h-16 shrink-0 rounded-lg overflow-hidden shadow-sm">
                        <BookCoverImage
                          coverPath={editingBook.cover_path}
                          alt={editingBook.title}
                          containerClassName="w-full h-full bg-white flex items-center justify-center"
                          fallbackIconClassName="w-4 h-4 text-[#2EAF90]"
                        />
                      </div>
                      <div className="text-[11px] text-[#0D3222] leading-tight">
                        <p className="font-bold text-[#166554]">Sampul Tersimpan Saat Ini</p>
                        <p className="text-[10px] text-gray-500 font-mono truncate max-w-[180px]">{editingBook.cover_path}</p>
                        <p className="text-[10px] text-emerald-700 mt-0.5">Pilih berkas baru di bawah jika ingin mengganti.</p>
                      </div>
                    </div>
                  ) : null}

                  <input
                    type="file"
                    accept="image/png, image/jpeg, image/webp"
                    onChange={(e) => setCoverFile(e.target.files?.[0] || null)}
                    className="text-xs text-gray-500 w-full file:mr-2 file:py-1 file:px-2.5 file:rounded-lg file:border-0 file:text-[11px] file:font-semibold file:bg-[#166554] file:text-white hover:file:bg-[#0D3222] cursor-pointer"
                  />
                </div>

                <div className="p-3.5 rounded-2xl border border-dashed border-gray-300 bg-gray-50/50 space-y-2">
                  <div className="flex items-center space-x-2 text-xs font-semibold text-[#166554]">
                    <FileUp className="w-4 h-4 text-[#2EAF90]" />
                    <span>File Naskah PDF (Private Bucket, Maks 50MB)</span>
                  </div>
                  <input
                    type="file"
                    accept="application/pdf"
                    onChange={(e) => setPdfFile(e.target.files?.[0] || null)}
                    className="text-xs text-gray-500 w-full file:mr-2 file:py-1 file:px-2.5 file:rounded-lg file:border-0 file:text-[11px] file:font-semibold file:bg-[#166554] file:text-white hover:file:bg-[#0D3222] cursor-pointer"
                  />
                  {editingBook?.pdf_path && !pdfFile && (
                    <p className="text-[10px] text-emerald-700">PDF tersimpan saat ini: {editingBook.pdf_path}</p>
                  )}
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">Sinopsis / Deskripsi Buku</label>
                <textarea
                  rows={3}
                  value={formData.description}
                  onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                  placeholder="Ringkasan isi buku..."
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">Status Publikasi</label>
                <select
                  value={formData.status}
                  onChange={(e) => setFormData({ ...formData, status: e.target.value as BookStatus })}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none capitalize font-semibold"
                >
                  <option value="draft">Draft (Hanya Pustakawan yang bisa melihat)</option>
                  <option value="published">Published (Tampil di Katalog Pemustaka)</option>
                  <option value="archived">Archived (Diarsipkan / Soft-Deleted)</option>
                </select>
              </div>

              <div className="flex items-center justify-end space-x-3 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowModal(false)}
                  className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244] hover:bg-gray-50"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  disabled={modalSubmitting}
                  className="py-2.5 px-5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-2 transition-all shadow-sm disabled:opacity-50"
                >
                  {modalSubmitting ? <Loader2 className="w-4 h-4 animate-spin" /> : <Check className="w-4 h-4" />}
                  <span>{editingBook ? 'Simpan Perubahan' : 'Terbitkan Buku'}</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal Pratinjau Sampul Buku (Cover) */}
      {selectedCoverBook && (
        <CoverPreviewModal
          book={selectedCoverBook}
          onClose={() => setSelectedCoverBook(null)}
          onOpenPdfReader={(b) => setPreviewBook(b)}
        />
      )}

      {/* Modal Pratinjau Pembaca PDF */}
      {previewBook && (
        <PdfReaderModal
          book={previewBook}
          onClose={() => setPreviewBook(null)}
        />
      )}

      {/* Modal Laporan Resmi & Ekspor Katalog */}
      <LibraryReportModal
        isOpen={showReportModal}
        onClose={() => setShowReportModal(false)}
        defaultTab="books"
        librarianProfile={profile}
        initialBooks={books}
        initialCategories={categories}
      />

      {/* Modal Konfirmasi Arsip Buku (Bypasses Browser Native window.confirm) */}
      {archiveTargetBook && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-md w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-2xl border border-[#2EAF90]/20 space-y-5">
            <div className="flex items-center space-x-3 text-amber-600">
              <div className="w-10 h-10 rounded-2xl bg-amber-50 border border-amber-200 flex items-center justify-center shrink-0">
                <Archive className="w-5 h-5 text-amber-600" />
              </div>
              <div>
                <h3 className="font-bold text-base text-[#0D3222]">Konfirmasi Arsipkan Buku</h3>
                <p className="text-xs text-[#2E5244]">Simpan status buku sebagai arsip (Soft Delete)</p>
              </div>
            </div>

            <div className="p-3.5 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20 text-xs text-[#2E5244] space-y-1">
              <p className="font-bold text-[#0D3222]">"{archiveTargetBook.title}"</p>
              <p>Penulis: {archiveTargetBook.author}</p>
              <p className="text-[11px] text-gray-500 mt-2">
                Buku ini akan disembunyikan dari katalog publik Pemustaka, namun data dan riwayat aktivitasnya tetap tersimpan di basis data dan dapat dipulihkan sewaktu-waktu oleh Pustakawan.
              </p>
            </div>

            <div className="flex items-center justify-end space-x-3 pt-2">
              <button
                type="button"
                onClick={() => setArchiveTargetBook(null)}
                disabled={archivingSubmitting}
                className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244] hover:bg-gray-50 disabled:opacity-50"
              >
                Batal
              </button>
              <button
                type="button"
                onClick={confirmArchive}
                disabled={archivingSubmitting}
                className="py-2.5 px-5 rounded-xl bg-amber-600 hover:bg-amber-700 text-white text-xs font-semibold flex items-center space-x-2 transition-all shadow-sm disabled:opacity-50"
              >
                {archivingSubmitting ? (
                  <Loader2 className="w-4 h-4 animate-spin" />
                ) : (
                  <Archive className="w-4 h-4" />
                )}
                <span>Ya, Arsipkan Buku</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Konfirmasi Hapus Permanen Buku Beserta Berkas dari Database */}
      {deleteTargetBook && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-md w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-2xl border border-red-200 space-y-5">
            <div className="flex items-center space-x-3 text-red-600">
              <div className="w-10 h-10 rounded-2xl bg-red-50 border border-red-200 flex items-center justify-center shrink-0">
                <Trash2 className="w-5 h-5 text-red-600" />
              </div>
              <div>
                <h3 className="font-bold text-base text-red-950">Hapus Permanen Buku</h3>
                <p className="text-xs text-red-700/80">Tindakan destruktif ini tidak dapat dibatalkan</p>
              </div>
            </div>

            <div className="p-4 rounded-2xl bg-red-50/60 border border-red-200 text-xs text-[#2E5244] space-y-2.5">
              <p className="font-bold text-red-950 text-sm">"{deleteTargetBook.title}"</p>
              <p className="text-xs text-stone-600">
                Penulis: {deleteTargetBook.author} {deleteTargetBook.isbn ? `• ISBN: ${deleteTargetBook.isbn}` : ''}
              </p>
              
              <div className="pt-2 border-t border-red-200/80 text-[11px] text-red-900 space-y-1.5">
                <p className="font-semibold text-red-950">Aksi ini akan menghapus permanen:</p>
                <ul className="list-disc list-inside space-y-1 text-red-800">
                  <li>Metadata buku dari basis data (<code className="font-mono bg-red-100/80 px-1 py-0.5 rounded">public.books</code>)</li>
                  {deleteTargetBook.pdf_path && (
                    <li>Naskah berkas PDF dari storage privat (<code className="font-mono bg-red-100/80 px-1 py-0.5 rounded">ebooks-private</code>)</li>
                  )}
                  {deleteTargetBook.cover_path && (
                    <li>Gambar sampul dari repositori (<code className="font-mono bg-red-100/80 px-1 py-0.5 rounded">book-covers</code>)</li>
                  )}
                  <li>Koleksi pemustaka yang menyimpan buku ini (<code className="font-mono bg-red-100/80 px-1 py-0.5 rounded">my_library</code> &amp; <code className="font-mono bg-red-100/80 px-1 py-0.5 rounded">favourites</code>)</li>
                </ul>
              </div>
            </div>

            <div className="flex items-center justify-end space-x-3 pt-2">
              <button
                type="button"
                onClick={() => setDeleteTargetBook(null)}
                disabled={deletingSubmitting}
                className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244] hover:bg-gray-50 disabled:opacity-50"
              >
                Batal
              </button>
              <button
                type="button"
                onClick={confirmDelete}
                disabled={deletingSubmitting}
                className="py-2.5 px-5 rounded-xl bg-red-600 hover:bg-red-700 active:bg-red-800 text-white text-xs font-semibold flex items-center space-x-2 transition-all shadow-sm disabled:opacity-50"
              >
                {deletingSubmitting ? (
                  <Loader2 className="w-4 h-4 animate-spin" />
                ) : (
                  <Trash2 className="w-4 h-4" />
                )}
                <span>Ya, Hapus Permanen &amp; Berkas</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Pencarian & Pemilihan Master DDC Reference */}
      <DdcReferenceSelectorModal
        isOpen={showDdcSelectorModal}
        onClose={() => setShowDdcSelectorModal(false)}
        onSelectReference={handleSelectDdcRef}
        initialSearchQuery={formData.ddc_number || formData.title}
      />
    </div>
  );
}
