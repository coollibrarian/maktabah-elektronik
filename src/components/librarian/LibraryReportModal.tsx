import React, { useState, useEffect } from 'react';
import { 
  Printer, 
  Download, 
  X, 
  FileText, 
  CheckCircle2, 
  BookMarked, 
  Binary, 
  History, 
  Layers, 
  Building2, 
  Calendar, 
  UserCheck,
  Loader2,
  Code
} from 'lucide-react';
import { Book, Category, BookActivity, Profile } from '../../types/database';
import { 
  buildBooksCatalogCsv, 
  buildDdcAuditCsv, 
  buildActivitiesCsv, 
  buildExecutiveSummaryCsv, 
  triggerCsvDownload,
  printReportDocument,
  downloadReportWithJsPdf,
  downloadReportAsHtml,
  exportReportPdfOrHtml,
  formatIndonesianDate,
  ExecutiveReportStats 
} from '../../lib/export-helpers';
import { catalogService } from '../../services/catalogService';
import { getSupabaseClient } from '../../lib/supabase';
import { MaktabahLogo } from '../common/MaktabahLogo';
import { useLanguage } from '../../contexts/LanguageContext';

export type ReportTabType = 'executive' | 'books' | 'ddc' | 'activities';

interface LibraryReportModalProps {
  isOpen: boolean;
  onClose: () => void;
  defaultTab?: ReportTabType;
  librarianProfile?: Profile | null;
  initialBooks?: Book[];
  initialCategories?: Category[];
}

export function LibraryReportModal({
  isOpen,
  onClose,
  defaultTab = 'executive',
  librarianProfile,
  initialBooks = [],
  initialCategories = []
}: LibraryReportModalProps) {
  const { isIndonesian } = useLanguage();
  const [activeTab, setActiveTab] = useState<ReportTabType>(defaultTab);
  const [loading, setLoading] = useState(false);
  const [exportingPdf, setExportingPdf] = useState(false);

  const formatReportDate = (value?: string | Date): string => {
    if (!value) return '-';
    if (isIndonesian) return formatIndonesianDate(value);
    try {
      const d = typeof value === 'string' ? new Date(value) : value;
      return new Intl.DateTimeFormat('en-US', {
        day: 'numeric',
        month: 'long',
        year: 'numeric',
        hour: '2-digit',
        minute: '2-digit',
        timeZoneName: 'short'
      }).format(d);
    } catch {
      return String(value);
    }
  };
  
  // Data State
  const [allBooks, setAllBooks] = useState<Book[]>(initialBooks);
  const [categories, setCategories] = useState<Category[]>(initialCategories);
  const [activities, setActivities] = useState<BookActivity[]>([]);
  const [stats, setStats] = useState<ExecutiveReportStats>({
    activeBooksCount: 0,
    draftBooksCount: 0,
    archivedBooksCount: 0,
    membersCount: 0,
    categories: [],
    categoryDistribution: {},
    ddcStats: { unverified: 0, verified: 0, rejected: 0 },
    generatedAt: formatReportDate(new Date()),
    librarianName: librarianProfile?.display_name || (isIndonesian ? 'Pustakawan' : 'Librarian'),
    librarianEmail: librarianProfile?.email || ''
  });

  const supabase = getSupabaseClient();

  useEffect(() => {
    setActiveTab(defaultTab);
  }, [defaultTab]);

  useEffect(() => {
    if (!isOpen) return;

    const fetchFullReportData = async () => {
      setLoading(true);
      try {
        if (!supabase) return;

        // 1. Ambil seluruh buku dari katalog (tanpa limit halaman kecil)
        const [booksRes, catsRes, memCountRes, actsRes] = await Promise.all([
          supabase.from('books').select('*').order('created_at', { ascending: false }).limit(500),
          supabase.from('categories').select('*').order('name', { ascending: true }),
          supabase.from('profiles').select('*', { count: 'exact', head: true }).eq('role', 'member'),
          supabase.from('book_activity').select('*').order('created_at', { ascending: false }).limit(200)
        ]);

        const fetchedBooks: Book[] = (booksRes.data as Book[]) || [];
        const fetchedCats: Category[] = (catsRes.data as Category[]) || [];
        const fetchedActs: BookActivity[] = (actsRes.data as BookActivity[]) || [];

        setAllBooks(fetchedBooks);
        setCategories(fetchedCats);
        setActivities(fetchedActs);

        // Hitung metrik eksekutif
        let active = 0;
        let draft = 0;
        let archived = 0;
        let ddcVer = 0;
        let ddcUnver = 0;
        let ddcRej = 0;
        const catMap: Record<string, number> = {};

        for (const b of fetchedBooks) {
          if (b.status === 'published' && !b.deleted_at) active++;
          else if (b.status === 'draft') draft++;
          else archived++;

          if (b.category_id) {
            catMap[b.category_id] = (catMap[b.category_id] || 0) + 1;
          }

          if (b.ddc_status === 'verified') ddcVer++;
          else if (b.ddc_status === 'rejected') ddcRej++;
          else ddcUnver++;
        }

        setStats({
          activeBooksCount: active,
          draftBooksCount: draft,
          archivedBooksCount: archived,
          membersCount: memCountRes.count || 0,
          categories: fetchedCats,
          categoryDistribution: catMap,
          ddcStats: { verified: ddcVer, unverified: ddcUnver, rejected: ddcRej },
          generatedAt: formatReportDate(new Date()),
          librarianName: librarianProfile?.display_name || (isIndonesian ? 'Pustakawan' : 'Librarian'),
          librarianEmail: librarianProfile?.email || '-'
        });
      } catch (err) {
        console.error('Gagal mengambil data laporan lengkap:', err);
      } finally {
        setLoading(false);
      }
    };

    fetchFullReportData();
  }, [isOpen, supabase, librarianProfile, isIndonesian]);

  if (!isOpen) return null;

  // Nomor dokumen laporan resmi yang konsisten
  const reportCode = `ME/LAP-${activeTab.toUpperCase()}/${new Date().getFullYear()}${String(new Date().getMonth() + 1).padStart(2, '0')}${String(new Date().getDate()).padStart(2, '0')}`;

  // Handler Download CSV
  const handleExportCsv = () => {
    const timestamp = new Date().toISOString().slice(0, 10);
    if (activeTab === 'executive') {
      const csv = buildExecutiveSummaryCsv(stats);
      triggerCsvDownload(`Maktabah-Elektronik-Ringkasan-Eksekutif-${timestamp}.csv`, csv);
    } else if (activeTab === 'books') {
      const csv = buildBooksCatalogCsv(allBooks, categories);
      triggerCsvDownload(`Maktabah-Elektronik-Katalog-Buku-${timestamp}.csv`, csv);
    } else if (activeTab === 'ddc') {
      const csv = buildDdcAuditCsv(allBooks);
      triggerCsvDownload(`Maktabah-Elektronik-Audit-DDC-${timestamp}.csv`, csv);
    } else if (activeTab === 'activities') {
      const csv = buildActivitiesCsv(activities);
      triggerCsvDownload(`Maktabah-Elektronik-Log-Aktivitas-${timestamp}.csv`, csv);
    }
  };

  // Handler Print PDF Resmi
  const handlePrint = () => {
    const titleMap: Record<ReportTabType, string> = isIndonesian
      ? {
          executive: 'Maktabah Elektronik - Laporan Kinerja Eksekutif',
          books: 'Maktabah Elektronik - Inventaris Buku Katalog',
          ddc: 'Maktabah Elektronik - Audit Klasifikasi DDC',
          activities: 'Maktabah Elektronik - Jurnal Log Aktivitas'
        }
      : {
          executive: 'Maktabah Elektronik - Executive Performance Report',
          books: 'Maktabah Elektronik - Book Catalog Inventory',
          ddc: 'Maktabah Elektronik - DDC Classification Audit',
          activities: 'Maktabah Elektronik - Activity Log Journal'
        };
    printReportDocument(titleMap[activeTab]);
  };

  // Handler Simpan Berkas PDF (dengan fallback HTML otomatis jika PDF bermasalah)
  const handleSavePdf = async () => {
    setExportingPdf(true);
    try {
      const timestamp = new Date().toISOString().slice(0, 10);
      const titleMap: Record<ReportTabType, string> = isIndonesian
        ? {
            executive: 'Maktabah-Elektronik-Laporan-Eksekutif',
            books: 'Maktabah-Elektronik-Katalog-Buku',
            ddc: 'Maktabah-Elektronik-Audit-DDC',
            activities: 'Maktabah-Elektronik-Log-Aktivitas'
          }
        : {
            executive: 'Maktabah-Elektronik-Executive-Report',
            books: 'Maktabah-Elektronik-Book-Catalog',
            ddc: 'Maktabah-Elektronik-DDC-Audit',
            activities: 'Maktabah-Elektronik-Activity-Log'
          };
      await exportReportPdfOrHtml(
        `${titleMap[activeTab]}-${timestamp}.pdf`,
        `${isIndonesian ? 'Laporan Resmi' : 'Official Report'} - ${titleMap[activeTab]}`
      );
    } finally {
      setExportingPdf(false);
    }
  };

  // Handler Simpan Berkas HTML Mandiri
  const handleSaveHtml = () => {
    const timestamp = new Date().toISOString().slice(0, 10);
    const titleMap: Record<ReportTabType, string> = isIndonesian
      ? {
          executive: 'Maktabah-Elektronik-Laporan-Eksekutif',
          books: 'Maktabah-Elektronik-Katalog-Buku',
          ddc: 'Maktabah-Elektronik-Audit-DDC',
          activities: 'Maktabah-Elektronik-Log-Aktivitas'
        }
      : {
          executive: 'Maktabah-Elektronik-Executive-Report',
          books: 'Maktabah-Elektronik-Book-Catalog',
          ddc: 'Maktabah-Elektronik-DDC-Audit',
          activities: 'Maktabah-Elektronik-Activity-Log'
        };
    downloadReportAsHtml(
      `${titleMap[activeTab]}-${timestamp}.html`,
      `${isIndonesian ? 'Laporan Resmi' : 'Official Report'} - ${titleMap[activeTab]}`
    );
  };

  const catMap = new Map<string, string>();
  categories.forEach((c) => catMap.set(c.id, c.name));

  return (
    <div className="fixed inset-0 z-50 overflow-y-auto overscroll-contain bg-black/60 backdrop-blur-sm flex items-center justify-center p-2 sm:p-4 print:p-0 print:bg-white print:fixed print:inset-0 print:z-9999">
      {/* Container Laporan */}
      <div className="bg-white w-full max-w-5xl rounded-3xl shadow-2xl border border-[#2EAF90]/20 overflow-hidden flex flex-col max-h-[calc(100dvh-1rem)] sm:max-h-[95dvh] print:max-h-none print:shadow-none print:border-none print:rounded-none">
        
        {/* Header Modal (Disembunyikan saat dicetak) */}
        <div className="p-4 sm:p-6 border-b border-gray-100 flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-[#FAF7F0] print:hidden">
          <div className="flex items-center space-x-3">
            <div className="w-10 h-10 rounded-2xl bg-[#166554] flex items-center justify-center text-[#2EAF90] shadow-sm">
              <FileText className="w-5 h-5" />
            </div>
            <div>
              <h2 className="text-lg font-bold text-[#166554]">
                {isIndonesian ? 'Laporan Resmi Perpustakaan' : 'Official Library Report'}
              </h2>
              <p className="text-xs text-[#2E5244]">
                {isIndonesian
                  ? 'Ekspor naskah koleksi, audit DDC, atau ringkasan kinerja ke format PDF, Cetak, HTML, dan CSV'
                  : 'Export collection inventory, DDC audit, or performance summary to PDF, Print, HTML, and CSV'}
              </p>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <button
              onClick={handleSavePdf}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] active:bg-[#0d2a1e] text-white text-xs font-bold shadow-sm transition-all disabled:opacity-50"
              title={
                isIndonesian
                  ? 'Unduh berkas laporan dalam format PDF murni (.pdf)'
                  : 'Download report file as native PDF (.pdf)'
              }
            >
              {exportingPdf ? (
                <Loader2 className="w-4 h-4 animate-spin text-[#2EAF90]" />
              ) : (
                <FileText className="w-4 h-4 text-[#2EAF90]" />
              )}
              <span>
                {exportingPdf
                  ? isIndonesian
                    ? 'Memproses PDF...'
                    : 'Generating PDF...'
                  : isIndonesian
                  ? 'Unduh PDF'
                  : 'Download PDF'}
              </span>
            </button>

            <button
              onClick={handlePrint}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-[#2E5244] hover:bg-[#473b2f] active:bg-[#382e24] text-white text-xs font-bold shadow-sm transition-all disabled:opacity-50"
              title={isIndonesian ? 'Buka dialog cetak laporan resmi' : 'Open official print dialog'}
            >
              <Printer className="w-4 h-4 text-[#2EAF90]" />
              <span>{isIndonesian ? 'Cetak Laporan' : 'Print Report'}</span>
            </button>

            <button
              onClick={handleSaveHtml}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-amber-800 hover:bg-amber-900 active:bg-amber-950 text-white text-xs font-bold shadow-sm transition-all disabled:opacity-50"
              title={
                isIndonesian
                  ? 'Unduh dokumen laporan dalam format Tampilan HTML mandiri (.html)'
                  : 'Download report document as standalone HTML view (.html)'
              }
            >
              <Code className="w-4 h-4 text-[#2EAF90]" />
              <span>{isIndonesian ? 'Tampilan HTML' : 'HTML View'}</span>
            </button>

            <button
              onClick={handleExportCsv}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-white border border-[#2EAF90]/30 text-[#166554] hover:bg-gray-50 text-xs font-bold shadow-2xs transition-all disabled:opacity-50"
              title={
                isIndonesian
                  ? 'Unduh berkas data spreadsheet CSV UTF-8'
                  : 'Download UTF-8 CSV spreadsheet file'
              }
            >
              <Download className="w-4 h-4 text-[#2EAF90]" />
              <span>{isIndonesian ? 'Unduh CSV' : 'Download CSV'}</span>
            </button>

            <button
              onClick={onClose}
              aria-label={isIndonesian ? 'Tutup' : 'Close'}
              className="p-2 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 transition-colors"
            >
              <X className="w-5 h-5" />
            </button>
          </div>
        </div>

        {/* Tab Navigasi Dokumen (Disembunyikan saat dicetak) */}
        <div className="flex items-center space-x-1 px-6 pt-3 border-b border-gray-100 bg-[#FAF7F0] overflow-x-auto print:hidden">
          <button
            onClick={() => setActiveTab('executive')}
            className={`py-2 px-3.5 text-xs font-semibold rounded-t-xl transition-all border-b-2 flex items-center space-x-2 ${
              activeTab === 'executive'
                ? 'border-[#166554] text-[#166554] bg-white shadow-2xs'
                : 'border-transparent text-gray-500 hover:text-gray-800'
            }`}
          >
            <Building2 className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{isIndonesian ? '1. Ringkasan Eksekutif' : '1. Executive Summary'}</span>
          </button>

          <button
            onClick={() => setActiveTab('books')}
            className={`py-2 px-3.5 text-xs font-semibold rounded-t-xl transition-all border-b-2 flex items-center space-x-2 ${
              activeTab === 'books'
                ? 'border-[#166554] text-[#166554] bg-white shadow-2xs'
                : 'border-transparent text-gray-500 hover:text-gray-800'
            }`}
          >
            <BookMarked className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{isIndonesian ? '2. Inventaris Katalog Buku' : '2. Book Catalog Inventory'}</span>
          </button>

          <button
            onClick={() => setActiveTab('ddc')}
            className={`py-2 px-3.5 text-xs font-semibold rounded-t-xl transition-all border-b-2 flex items-center space-x-2 ${
              activeTab === 'ddc'
                ? 'border-[#166554] text-[#166554] bg-white shadow-2xs'
                : 'border-transparent text-gray-500 hover:text-gray-800'
            }`}
          >
            <Binary className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{isIndonesian ? '3. Audit Klasifikasi DDC' : '3. DDC Classification Audit'}</span>
          </button>

          <button
            onClick={() => setActiveTab('activities')}
            className={`py-2 px-3.5 text-xs font-semibold rounded-t-xl transition-all border-b-2 flex items-center space-x-2 ${
              activeTab === 'activities'
                ? 'border-[#166554] text-[#166554] bg-white shadow-2xs'
                : 'border-transparent text-gray-500 hover:text-gray-800'
            }`}
          >
            <History className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{isIndonesian ? '4. Jurnal Log Aktivitas' : '4. Activity Log Journal'}</span>
          </button>
        </div>

        {/* Area Dokumen Resmi (Format Standar A4 / Cetak) */}
        <div className="flex-1 min-h-0 overflow-y-auto overscroll-contain p-4 sm:p-10 space-y-8 bg-white print:overflow-visible print:p-8" id="printable-report">
          
          {loading ? (
            <div className="py-20 text-center text-gray-500 space-y-2">
              <Loader2 className="w-8 h-8 animate-spin mx-auto text-[#166554]" />
              <p className="text-sm font-medium">
                {isIndonesian
                  ? 'Mengagregasi data resmi dari PostgreSQL...'
                  : 'Aggregating official data from PostgreSQL...'}
              </p>
            </div>
          ) : (
            <>
              {/* KOP SURAT RESMI MAKTABAH ELEKTRONIK */}
              <div className="pb-6 border-b-2 border-[#166554] space-y-3">
                <div className="flex items-start justify-between">
                  <div className="flex items-center gap-4">
                    <MaktabahLogo
                      size="lg"
                      imageClassName="h-20 sm:h-24 w-auto"
                      interactive={false}
                    />
                    <div className="space-y-1">
                      <div className="text-base font-extrabold text-[#0D3222] tracking-tight">
                        MAKTABAH ELEKTRONIK INDONESIA
                      </div>
                      <p className="text-xs text-[#2E5244]">
                        {isIndonesian
                          ? 'Sistem Perpustakaan Digital Islam Terpadu Berbasis Standar Otoritatif Dewey Decimal Classification (DDC)'
                          : 'Integrated Islamic Digital Library System Based on Authoritative Dewey Decimal Classification (DDC) Standards'}
                      </p>
                    </div>
                  </div>

                  <div className="text-right text-xs text-[#2E5244] space-y-0.5">
                    <div className="font-mono font-bold text-[#166554]">{reportCode}</div>
                    <div>{isIndonesian ? 'Waktu:' : 'Generated:'} {stats.generatedAt}</div>
                    <div className="text-emerald-700 font-medium">
                      {isIndonesian ? 'Status: Dokumen Sah Resmi' : 'Status: Official Verified Document'}
                    </div>
                  </div>
                </div>

                {/* Garis Ganda Resmi */}
                <div className="h-0.5 bg-[#2EAF90]/60 w-full"></div>
              </div>

              {/* JUDUL DOKUMEN LAPORAN */}
              <div className="text-center space-y-1">
                <h3 className="text-base sm:text-lg font-bold text-[#166554] uppercase tracking-wider">
                  {activeTab === 'executive' &&
                    (isIndonesian
                      ? 'Laporan Kinerja Eksekutif & Statistik Koleksi'
                      : 'Executive Performance & Collection Statistics Report')}
                  {activeTab === 'books' &&
                    (isIndonesian
                      ? 'Buku Inventaris Koleksi Naskah Katalog'
                      : 'Catalog Manuscript Collection Inventory Ledger')}
                  {activeTab === 'ddc' &&
                    (isIndonesian
                      ? 'Laporan Audit Klasifikasi Dewey Decimal Classification (DDC)'
                      : 'Dewey Decimal Classification (DDC) Audit Report')}
                  {activeTab === 'activities' &&
                    (isIndonesian
                      ? 'Jurnal Jejak Aktivitas & Integritas Katalog (Audit Trail)'
                      : 'Catalog Activity Trail & Integrity Journal (Audit Trail)')}
                </h3>
                <p className="text-xs text-gray-500">
                  {isIndonesian
                    ? 'Data diekstraksi langsung dari basis data PostgreSQL Maktabah Elektronik'
                    : 'Data extracted directly from the Maktabah Elektronik PostgreSQL database'}
                </p>
              </div>

              {/* KONTEN TAB 1: RINGKASAN EKSEKUTIF */}
              {activeTab === 'executive' && (
                <div className="space-y-6">
                  {/* Kartu Ringkasan KPI */}
                  <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
                    <div className="p-4 rounded-xl border border-gray-200 bg-[#FAF7F0]">
                      <div className="text-xs text-[#2E5244] font-medium">
                        {isIndonesian ? 'Total Naskah Terdaftar' : 'Total Registered Books'}
                      </div>
                      <div className="text-2xl font-bold text-[#166554] mt-1">
                        {stats.activeBooksCount + stats.draftBooksCount + stats.archivedBooksCount}
                      </div>
                      <div className="text-[10px] text-gray-500 mt-0.5">
                        {isIndonesian ? 'Koleksi naskah buku' : 'Manuscript collection'}
                      </div>
                    </div>

                    <div className="p-4 rounded-xl border border-emerald-100 bg-emerald-50/50">
                      <div className="text-xs text-emerald-800 font-medium">
                        {isIndonesian ? 'Buku Terbit (Aktif)' : 'Published Books (Active)'}
                      </div>
                      <div className="text-2xl font-bold text-emerald-700 mt-1">
                        {stats.activeBooksCount}
                      </div>
                      <div className="text-[10px] text-emerald-600 mt-0.5">
                        {isIndonesian ? 'Dapat dibaca pemustaka' : 'Readable by members'}
                      </div>
                    </div>

                    <div className="p-4 rounded-xl border border-amber-100 bg-amber-50/50">
                      <div className="text-xs text-amber-800 font-medium">
                        {isIndonesian ? 'DDC Terverifikasi' : 'DDC Verified'}
                      </div>
                      <div className="text-2xl font-bold text-amber-700 mt-1">
                        {stats.ddcStats.verified}
                      </div>
                      <div className="text-[10px] text-amber-600 mt-0.5">
                        {isIndonesian ? 'Sumber otoritatif valid' : 'Valid authoritative source'}
                      </div>
                    </div>

                    <div className="p-4 rounded-xl border border-blue-100 bg-blue-50/50">
                      <div className="text-xs text-blue-800 font-medium">
                        {isIndonesian ? 'Pemustaka Terdaftar' : 'Registered Members'}
                      </div>
                      <div className="text-2xl font-bold text-blue-700 mt-1">
                        {stats.membersCount}
                      </div>
                      <div className="text-[10px] text-blue-600 mt-0.5">
                        {isIndonesian ? 'Akun member aktif' : 'Active member accounts'}
                      </div>
                    </div>
                  </div>

                  {/* Tabel Status Koleksi & DDC */}
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div className="border border-gray-200 rounded-xl overflow-hidden">
                      <div className="bg-[#FAF7F0] p-3 border-b border-gray-200 font-bold text-xs text-[#166554]">
                        {isIndonesian ? 'Status Sirkulasi Katalog' : 'Catalog Circulation Status'}
                      </div>
                      <table className="w-full text-xs">
                        <tbody className="divide-y divide-gray-100">
                          <tr>
                            <td className="p-3 text-gray-600">
                              {isIndonesian ? 'Naskah Terbit (Published)' : 'Published Manuscripts'}
                            </td>
                            <td className="p-3 font-bold text-right text-emerald-700">
                              {stats.activeBooksCount} {isIndonesian ? 'judul' : 'titles'}
                            </td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">
                              {isIndonesian ? 'Naskah Draf (Dalam Penyusunan)' : 'Draft Manuscripts (In Preparation)'}
                            </td>
                            <td className="p-3 font-bold text-right text-amber-700">
                              {stats.draftBooksCount} {isIndonesian ? 'judul' : 'titles'}
                            </td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">
                              {isIndonesian ? 'Naskah Diarsipkan (Archived)' : 'Archived Manuscripts'}
                            </td>
                            <td className="p-3 font-bold text-right text-gray-500">
                              {stats.archivedBooksCount} {isIndonesian ? 'judul' : 'titles'}
                            </td>
                          </tr>
                        </tbody>
                      </table>
                    </div>

                    <div className="border border-gray-200 rounded-xl overflow-hidden">
                      <div className="bg-[#FAF7F0] p-3 border-b border-gray-200 font-bold text-xs text-[#166554]">
                        {isIndonesian ? 'Status Audit Verifikasi DDC' : 'DDC Verification Audit Status'}
                      </div>
                      <table className="w-full text-xs">
                        <tbody className="divide-y divide-gray-100">
                          <tr>
                            <td className="p-3 text-gray-600">
                              {isIndonesian ? 'Terverifikasi (Verified)' : 'Verified'}
                            </td>
                            <td className="p-3 font-bold text-right text-emerald-700">
                              {stats.ddcStats.verified} {isIndonesian ? 'judul' : 'titles'}
                            </td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">
                              {isIndonesian ? 'Belum Diverifikasi (Unverified)' : 'Unverified'}
                            </td>
                            <td className="p-3 font-bold text-right text-amber-700">
                              {stats.ddcStats.unverified} {isIndonesian ? 'judul' : 'titles'}
                            </td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">
                              {isIndonesian ? 'Ditolak / Perlu Revisi (Rejected)' : 'Rejected / Needs Revision'}
                            </td>
                            <td className="p-3 font-bold text-right text-rose-700">
                              {stats.ddcStats.rejected} {isIndonesian ? 'judul' : 'titles'}
                            </td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  {/* Distribusi Kategori Koleksi */}
                  <div className="border border-gray-200 rounded-xl overflow-hidden">
                    <div className="bg-[#FAF7F0] p-3 border-b border-gray-200 font-bold text-xs text-[#166554]">
                      {isIndonesian
                        ? 'Distribusi Koleksi Menurut Kategori Klasifikasi'
                        : 'Collection Distribution by Classification Category'}
                    </div>
                    <table className="w-full text-xs">
                      <thead className="bg-gray-50 text-gray-600 border-b border-gray-200 text-left">
                        <tr>
                          <th className="p-3">{isIndonesian ? 'Nama Kategori Koleksi' : 'Category Name'}</th>
                          <th className="p-3">{isIndonesian ? 'Kode Kelas DDC' : 'DDC Class Code'}</th>
                          <th className="p-3 text-right">{isIndonesian ? 'Jumlah Judul' : 'Title Count'}</th>
                          <th className="p-3 text-right">{isIndonesian ? 'Persentase' : 'Share'}</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-gray-100">
                        {stats.categories.map((c) => {
                          const count = stats.categoryDistribution[c.id] || 0;
                          const total = allBooks.length || 1;
                          const pct = ((count / total) * 100).toFixed(1);
                          return (
                            <tr key={c.id}>
                              <td className="p-3 font-semibold text-[#0D3222]">{c.name}</td>
                              <td className="p-3 font-mono text-gray-500">{c.ddc_class_code || '-'}</td>
                              <td className="p-3 text-right font-bold text-[#166554]">
                                {count} {isIndonesian ? 'judul' : 'titles'}
                              </td>
                              <td className="p-3 text-right text-gray-500">{pct}%</td>
                            </tr>
                          );
                        })}
                      </tbody>
                    </table>
                  </div>
                </div>
              )}

              {/* KONTEN TAB 2: INVENTARIS KATALOG BUKU */}
              {activeTab === 'books' && (
                <div className="border border-gray-200 rounded-xl overflow-hidden">
                  <table className="w-full text-left text-[11px] leading-tight">
                    <thead className="bg-[#FAF7F0] text-[#166554] border-b border-gray-200 font-bold">
                      <tr>
                        <th className="p-2.5 text-center w-8">{isIndonesian ? 'No' : '#'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Judul & Penulis' : 'Title & Author'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Penerbit & Tahun' : 'Publisher & Year'}</th>
                        <th className="p-2.5">ISBN</th>
                        <th className="p-2.5">{isIndonesian ? 'Kategori' : 'Category'}</th>
                        <th className="p-2.5 text-center">{isIndonesian ? 'Kelas DDC' : 'DDC Class'}</th>
                        <th className="p-2.5 text-center">Status</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {allBooks.length === 0 ? (
                        <tr>
                          <td colSpan={7} className="p-6 text-center text-gray-500">
                            {isIndonesian
                              ? 'Belum ada naskah buku dalam database.'
                              : 'No books found in the database yet.'}
                          </td>
                        </tr>
                      ) : (
                        allBooks.map((b, idx) => (
                          <tr key={b.id} className="hover:bg-gray-50">
                            <td className="p-2.5 text-center font-mono text-gray-400">{idx + 1}</td>
                            <td className="p-2.5">
                              <div className="font-bold text-[#0D3222]">{b.title}</div>
                              <div className="text-[10px] text-gray-500">{b.author}</div>
                            </td>
                            <td className="p-2.5 text-gray-600">
                              <div>{b.publisher || '-'}</div>
                              <div className="text-[10px] text-gray-400">{b.publication_year || '-'}</div>
                            </td>
                            <td className="p-2.5 font-mono text-gray-600">{b.isbn || '-'}</td>
                            <td className="p-2.5 text-gray-700">
                              {(b.category_id && catMap.get(b.category_id)) || '-'}
                            </td>
                            <td className="p-2.5 text-center font-mono font-bold text-[#166554]">
                              {b.ddc_number || '-'}
                            </td>
                            <td className="p-2.5 text-center">
                              <span className={`px-2 py-0.5 rounded-full text-[10px] font-semibold ${
                                b.status === 'published' 
                                  ? 'bg-emerald-100 text-emerald-800' 
                                  : b.status === 'draft' 
                                  ? 'bg-amber-100 text-amber-800' 
                                  : 'bg-gray-100 text-gray-700'
                              }`}>
                                {b.status}
                              </span>
                            </td>
                          </tr>
                        ))
                      )}
                    </tbody>
                  </table>
                </div>
              )}

              {/* KONTEN TAB 3: AUDIT DDC */}
              {activeTab === 'ddc' && (
                <div className="border border-gray-200 rounded-xl overflow-hidden">
                  <table className="w-full text-left text-[11px] leading-tight">
                    <thead className="bg-[#FAF7F0] text-[#166554] border-b border-gray-200 font-bold">
                      <tr>
                        <th className="p-2.5 text-center w-8">{isIndonesian ? 'No' : '#'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Judul Buku' : 'Book Title'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Nomor DDC' : 'DDC Number'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Label Subjek DDC' : 'DDC Subject Label'}</th>
                        <th className="p-2.5 text-center">{isIndonesian ? 'Status Verifikasi' : 'Verification Status'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Sumber Otoritatif' : 'Authoritative Source'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Catatan Verifikasi' : 'Verifier Reference'}</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {allBooks.length === 0 ? (
                        <tr>
                          <td colSpan={7} className="p-6 text-center text-gray-500">
                            {isIndonesian ? 'Belum ada catatan audit DDC.' : 'No DDC audit records yet.'}
                          </td>
                        </tr>
                      ) : (
                        allBooks.map((b, idx) => (
                          <tr key={b.id} className="hover:bg-gray-50">
                            <td className="p-2.5 text-center font-mono text-gray-400">{idx + 1}</td>
                            <td className="p-2.5">
                              <div className="font-bold text-[#0D3222]">{b.title}</div>
                              <div className="text-[10px] text-gray-500">{b.author}</div>
                            </td>
                            <td className="p-2.5 font-mono font-bold text-[#166554]">
                              {b.ddc_number || '-'}
                            </td>
                            <td className="p-2.5 text-gray-700">{b.ddc_subject_label || '-'}</td>
                            <td className="p-2.5 text-center">
                              <span className={`px-2 py-0.5 rounded-full text-[10px] font-semibold ${
                                b.ddc_status === 'verified'
                                  ? 'bg-emerald-100 text-emerald-800'
                                  : b.ddc_status === 'rejected'
                                  ? 'bg-rose-100 text-rose-800'
                                  : 'bg-amber-100 text-amber-800'
                              }`}>
                                {b.ddc_status || 'unverified'}
                              </span>
                            </td>
                            <td className="p-2.5 font-medium text-gray-600">{b.ddc_source_name || '-'}</td>
                            <td className="p-2.5 text-gray-500 font-mono text-[10px]">{b.ddc_verified_by || '-'}</td>
                          </tr>
                        ))
                      )}
                    </tbody>
                  </table>
                </div>
              )}

              {/* KONTEN TAB 4: JURNAL LOG AKTIVITAS */}
              {activeTab === 'activities' && (
                <div className="border border-gray-200 rounded-xl overflow-hidden">
                  <table className="w-full text-left text-[11px] leading-tight">
                    <thead className="bg-[#FAF7F0] text-[#166554] border-b border-gray-200 font-bold">
                      <tr>
                        <th className="p-2.5 text-center w-8">{isIndonesian ? 'No' : '#'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Waktu Aktivitas' : 'Timestamp'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Jenis Tindakan' : 'Action Type'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Judul Naskah Terkait' : 'Related Book Title'}</th>
                        <th className="p-2.5">{isIndonesian ? 'Rincian Perubahan' : 'Change Summary'}</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {activities.length === 0 ? (
                        <tr>
                          <td colSpan={5} className="p-6 text-center text-gray-500">
                            {isIndonesian
                              ? 'Belum ada riwayat aktivitas tercatat.'
                              : 'No activity history recorded yet.'}
                          </td>
                        </tr>
                      ) : (
                        activities.map((act, idx) => (
                          <tr key={act.id} className="hover:bg-gray-50">
                            <td className="p-2.5 text-center font-mono text-gray-400">{idx + 1}</td>
                            <td className="p-2.5 whitespace-nowrap text-gray-500 font-mono text-[10px]">
                              {formatReportDate(act.created_at)}
                            </td>
                            <td className="p-2.5 font-semibold text-[#166554]">
                              <span className="px-2 py-0.5 rounded-md bg-gray-100 border border-gray-200">
                                {act.action}
                              </span>
                            </td>
                            <td className="p-2.5 font-bold text-[#0D3222]">
                              {act.book?.title || (isIndonesian ? '(Koleksi Naskah)' : '(Catalog Book)')}
                            </td>
                            <td className="p-2.5 text-gray-600">
                              {act.summary || '-'}
                            </td>
                          </tr>
                        ))
                      )}
                    </tbody>
                  </table>
                </div>
              )}

              {/* LEMBAR PENGESAHAN RESMI (TANDA TANGAN PUSTAKAWAN) */}
              <div className="pt-8 border-t border-gray-200 flex flex-col sm:flex-row justify-between items-start sm:items-end gap-6 text-xs text-[#2E5244]">
                <div className="space-y-1 max-w-sm">
                  <div className="font-bold text-[#166554]">
                    {isIndonesian ? 'Catatan Integritas Dokumen:' : 'Document Integrity Note:'}
                  </div>
                  <p className="text-[10px] leading-relaxed text-gray-500">
                    {isIndonesian
                      ? 'Dokumen ini digenerate secara otomatis melalui sistem Maktabah Elektronik berdasarkan data terotentikasi. Segala perubahan pada data katalog diaudit secara berkala untuk menjamin validitas koleksi digital.'
                      : 'This document is automatically generated through Maktabah Elektronik based on authenticated records. Catalog modifications are logged in append-only history tables for accountability.'}
                  </p>
                </div>

                <div className="text-right space-y-1 self-end min-w-[200px]">
                  <div>
                    {isIndonesian
                      ? `Ditetapkan di Jakarta, ${stats.generatedAt.split(',')[0]}`
                      : `Issued on ${stats.generatedAt.split(',')[0]}`}
                  </div>
                  <div className="font-bold text-[#166554]">
                    {isIndonesian ? 'Pustakawan Penanggung Jawab,' : 'Responsible Librarian,'}
                  </div>
                  
                  {/* Space tanda tangan */}
                  <div className="h-14 flex items-center justify-end">
                    <div className="text-[10px] text-gray-400 font-mono italic border-b border-dashed border-gray-300 pb-1">
                      {isIndonesian ? '[Tanda Tangan Elektronik Sah]' : '[Authorized Digital Sign-off]'}
                    </div>
                  </div>

                  <div className="font-bold text-[#0D3222] underline">
                    {stats.librarianName}
                  </div>
                  <div className="text-[10px] text-gray-500 font-mono">
                    {isIndonesian ? 'NIP/Akun:' : 'Account:'} {stats.librarianEmail}
                  </div>
                </div>
              </div>
            </>
          )}

        </div>

        {/* Footer Modal (Disembunyikan saat dicetak) */}
        <div className="p-4 border-t border-gray-100 bg-[#FAF7F0] flex items-center justify-between text-xs text-[#2E5244] print:hidden">
          <span>
            {isIndonesian
              ? 'Format cetak terstandarisasi A4 dengan kop resmi Maktabah Elektronik'
              : 'Standardized A4 print format with official Maktabah Elektronik header'}
          </span>
          <button
            onClick={onClose}
            className="px-4 py-2 rounded-xl bg-white border border-gray-200 font-semibold text-gray-700 hover:bg-gray-100 transition-colors shadow-2xs"
          >
            {isIndonesian ? 'Tutup' : 'Close'}
          </button>
        </div>

      </div>
    </div>
  );
}
