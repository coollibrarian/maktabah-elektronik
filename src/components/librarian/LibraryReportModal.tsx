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
  const [activeTab, setActiveTab] = useState<ReportTabType>(defaultTab);
  const [loading, setLoading] = useState(false);
  const [exportingPdf, setExportingPdf] = useState(false);
  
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
    generatedAt: formatIndonesianDate(new Date()),
    librarianName: librarianProfile?.display_name || 'Pustakawan',
    librarianEmail: librarianProfile?.id || ''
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
          generatedAt: formatIndonesianDate(new Date()),
          librarianName: librarianProfile?.display_name || 'Muhammad Dimas Alfathir',
          librarianEmail: 'pustakawanganteng.workspace@gmail.com'
        });
      } catch (err) {
        console.error('Gagal mengambil data laporan lengkap:', err);
      } finally {
        setLoading(false);
      }
    };

    fetchFullReportData();
  }, [isOpen, supabase, librarianProfile]);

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
    const titleMap: Record<ReportTabType, string> = {
      executive: 'Maktabah Elektronik - Laporan Kinerja Eksekutif',
      books: 'Maktabah Elektronik - Inventaris Buku Katalog',
      ddc: 'Maktabah Elektronik - Audit Klasifikasi DDC',
      activities: 'Maktabah Elektronik - Jurnal Log Aktivitas'
    };
    printReportDocument(titleMap[activeTab]);
  };

  // Handler Simpan Berkas PDF (dengan fallback HTML otomatis jika PDF bermasalah)
  const handleSavePdf = async () => {
    setExportingPdf(true);
    try {
      const timestamp = new Date().toISOString().slice(0, 10);
      const titleMap: Record<ReportTabType, string> = {
        executive: 'Maktabah-Elektronik-Laporan-Eksekutif',
        books: 'Maktabah-Elektronik-Katalog-Buku',
        ddc: 'Maktabah-Elektronik-Audit-DDC',
        activities: 'Maktabah-Elektronik-Log-Aktivitas'
      };
      await exportReportPdfOrHtml(
        `${titleMap[activeTab]}-${timestamp}.pdf`,
        `Laporan Resmi - ${titleMap[activeTab]}`
      );
    } finally {
      setExportingPdf(false);
    }
  };

  // Handler Simpan Berkas HTML Mandiri
  const handleSaveHtml = () => {
    const timestamp = new Date().toISOString().slice(0, 10);
    const titleMap: Record<ReportTabType, string> = {
      executive: 'Maktabah-Elektronik-Laporan-Eksekutif',
      books: 'Maktabah-Elektronik-Katalog-Buku',
      ddc: 'Maktabah-Elektronik-Audit-DDC',
      activities: 'Maktabah-Elektronik-Log-Aktivitas'
    };
    downloadReportAsHtml(
      `${titleMap[activeTab]}-${timestamp}.html`,
      `Laporan Resmi - ${titleMap[activeTab]}`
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
              <h2 className="text-lg font-bold text-[#166554]">Laporan Resmi Perpustakaan</h2>
              <p className="text-xs text-[#2E5244]">
                Ekspor naskah koleksi, audit DDC, atau ringkasan kinerja ke format PDF, Cetak, HTML, dan CSV
              </p>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            <button
              onClick={handleSavePdf}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] active:bg-[#0d2a1e] text-white text-xs font-bold shadow-sm transition-all disabled:opacity-50"
              title="Unduh berkas laporan dalam format PDF murni (.pdf)"
            >
              {exportingPdf ? (
                <Loader2 className="w-4 h-4 animate-spin text-[#2EAF90]" />
              ) : (
                <FileText className="w-4 h-4 text-[#2EAF90]" />
              )}
              <span>{exportingPdf ? 'Memproses PDF...' : 'Unduh PDF'}</span>
            </button>

            <button
              onClick={handlePrint}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-[#2E5244] hover:bg-[#473b2f] active:bg-[#382e24] text-white text-xs font-bold shadow-sm transition-all disabled:opacity-50"
              title="Buka dialog cetak laporan resmi"
            >
              <Printer className="w-4 h-4 text-[#2EAF90]" />
              <span>Cetak Laporan</span>
            </button>

            <button
              onClick={handleSaveHtml}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-amber-800 hover:bg-amber-900 active:bg-amber-950 text-white text-xs font-bold shadow-sm transition-all disabled:opacity-50"
              title="Unduh dokumen laporan dalam format Tampilan HTML mandiri (.html)"
            >
              <Code className="w-4 h-4 text-[#2EAF90]" />
              <span>Tampilan HTML</span>
            </button>

            <button
              onClick={handleExportCsv}
              disabled={loading || exportingPdf}
              className="inline-flex items-center space-x-1.5 py-2 px-3 rounded-xl bg-white border border-[#2EAF90]/30 text-[#166554] hover:bg-gray-50 text-xs font-bold shadow-2xs transition-all disabled:opacity-50"
              title="Unduh berkas data spreadsheet CSV UTF-8"
            >
              <Download className="w-4 h-4 text-[#2EAF90]" />
              <span>Unduh CSV</span>
            </button>

            <button
              onClick={onClose}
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
            <span>1. Ringkasan Eksekutif</span>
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
            <span>2. Inventaris Katalog Buku</span>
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
            <span>3. Audit Klasifikasi DDC</span>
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
            <span>4. Jurnal Log Aktivitas</span>
          </button>
        </div>

        {/* Area Dokumen Resmi (Format Standar A4 / Cetak) */}
        <div className="flex-1 min-h-0 overflow-y-auto overscroll-contain p-4 sm:p-10 space-y-8 bg-white print:overflow-visible print:p-8" id="printable-report">
          
          {loading ? (
            <div className="py-20 text-center text-gray-500 space-y-2">
              <Loader2 className="w-8 h-8 animate-spin mx-auto text-[#166554]" />
              <p className="text-sm font-medium">Mengagregasi data resmi dari PostgreSQL...</p>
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
                        Sistem Perpustakaan Digital Islam Terpadu Berbasis Standar Otoritatif Dewey Decimal Classification (DDC)
                      </p>
                    </div>
                  </div>

                  <div className="text-right text-xs text-[#2E5244] space-y-0.5">
                    <div className="font-mono font-bold text-[#166554]">{reportCode}</div>
                    <div>Waktu: {stats.generatedAt}</div>
                    <div className="text-emerald-700 font-medium">Status: Dokumen Sah Resmi</div>
                  </div>
                </div>

                {/* Garis Ganda Resmi */}
                <div className="h-0.5 bg-[#2EAF90]/60 w-full"></div>
              </div>

              {/* JUDUL DOKUMEN LAPORAN */}
              <div className="text-center space-y-1">
                <h3 className="text-base sm:text-lg font-bold text-[#166554] uppercase tracking-wider">
                  {activeTab === 'executive' && 'Laporan Kinerja Eksekutif & Statistik Koleksi'}
                  {activeTab === 'books' && 'Buku Inventaris Koleksi Naskah Katalog'}
                  {activeTab === 'ddc' && 'Laporan Audit Klasifikasi Dewey Decimal Classification (DDC)'}
                  {activeTab === 'activities' && 'Jurnal Jejak Aktivitas & Integritas Katalog (Audit Trail)'}
                </h3>
                <p className="text-xs text-gray-500">
                  Data diekstraksi langsung dari basis data PostgreSQL Maktabah Elektronik
                </p>
              </div>

              {/* KONTEN TAB 1: RINGKASAN EKSEKUTIF */}
              {activeTab === 'executive' && (
                <div className="space-y-6">
                  {/* Kartu Ringkasan KPI */}
                  <div className="grid grid-cols-2 sm:grid-cols-4 gap-4">
                    <div className="p-4 rounded-xl border border-gray-200 bg-[#FAF7F0]">
                      <div className="text-xs text-[#2E5244] font-medium">Total Naskah Terdaftar</div>
                      <div className="text-2xl font-bold text-[#166554] mt-1">
                        {stats.activeBooksCount + stats.draftBooksCount + stats.archivedBooksCount}
                      </div>
                      <div className="text-[10px] text-gray-500 mt-0.5">Koleksi naskah buku</div>
                    </div>

                    <div className="p-4 rounded-xl border border-emerald-100 bg-emerald-50/50">
                      <div className="text-xs text-emerald-800 font-medium">Buku Terbit (Aktif)</div>
                      <div className="text-2xl font-bold text-emerald-700 mt-1">
                        {stats.activeBooksCount}
                      </div>
                      <div className="text-[10px] text-emerald-600 mt-0.5">Dapat dibaca pemustaka</div>
                    </div>

                    <div className="p-4 rounded-xl border border-amber-100 bg-amber-50/50">
                      <div className="text-xs text-amber-800 font-medium">DDC Terverifikasi</div>
                      <div className="text-2xl font-bold text-amber-700 mt-1">
                        {stats.ddcStats.verified}
                      </div>
                      <div className="text-[10px] text-amber-600 mt-0.5">Sumber otoritatif valid</div>
                    </div>

                    <div className="p-4 rounded-xl border border-blue-100 bg-blue-50/50">
                      <div className="text-xs text-blue-800 font-medium">Pemustaka Terdaftar</div>
                      <div className="text-2xl font-bold text-blue-700 mt-1">
                        {stats.membersCount}
                      </div>
                      <div className="text-[10px] text-blue-600 mt-0.5">Akun member aktif</div>
                    </div>
                  </div>

                  {/* Tabel Status Koleksi & DDC */}
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div className="border border-gray-200 rounded-xl overflow-hidden">
                      <div className="bg-[#FAF7F0] p-3 border-b border-gray-200 font-bold text-xs text-[#166554]">
                        Status Sirkulasi Katalog
                      </div>
                      <table className="w-full text-xs">
                        <tbody className="divide-y divide-gray-100">
                          <tr>
                            <td className="p-3 text-gray-600">Naskah Terbit (Published)</td>
                            <td className="p-3 font-bold text-right text-emerald-700">{stats.activeBooksCount} judul</td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">Naskah Draf (Dalam Penyusunan)</td>
                            <td className="p-3 font-bold text-right text-amber-700">{stats.draftBooksCount} judul</td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">Naskah Diarsipkan (Archived)</td>
                            <td className="p-3 font-bold text-right text-gray-500">{stats.archivedBooksCount} judul</td>
                          </tr>
                        </tbody>
                      </table>
                    </div>

                    <div className="border border-gray-200 rounded-xl overflow-hidden">
                      <div className="bg-[#FAF7F0] p-3 border-b border-gray-200 font-bold text-xs text-[#166554]">
                        Status Audit Verifikasi DDC
                      </div>
                      <table className="w-full text-xs">
                        <tbody className="divide-y divide-gray-100">
                          <tr>
                            <td className="p-3 text-gray-600">Terverifikasi (Verified)</td>
                            <td className="p-3 font-bold text-right text-emerald-700">{stats.ddcStats.verified} judul</td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">Belum Diverifikasi (Unverified)</td>
                            <td className="p-3 font-bold text-right text-amber-700">{stats.ddcStats.unverified} judul</td>
                          </tr>
                          <tr>
                            <td className="p-3 text-gray-600">Ditolak / Perlu Revisi (Rejected)</td>
                            <td className="p-3 font-bold text-right text-rose-700">{stats.ddcStats.rejected} judul</td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>

                  {/* Distribusi Kategori Koleksi */}
                  <div className="border border-gray-200 rounded-xl overflow-hidden">
                    <div className="bg-[#FAF7F0] p-3 border-b border-gray-200 font-bold text-xs text-[#166554]">
                      Distribusi Koleksi Menurut Kategori Klasifikasi
                    </div>
                    <table className="w-full text-xs">
                      <thead className="bg-gray-50 text-gray-600 border-b border-gray-200 text-left">
                        <tr>
                          <th className="p-3">Nama Kategori Koleksi</th>
                          <th className="p-3">Kode Kelas DDC</th>
                          <th className="p-3 text-right">Jumlah Judul</th>
                          <th className="p-3 text-right">Persentase</th>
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
                              <td className="p-3 text-right font-bold text-[#166554]">{count} judul</td>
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
                        <th className="p-2.5 text-center w-8">No</th>
                        <th className="p-2.5">Judul & Penulis</th>
                        <th className="p-2.5">Penerbit & Tahun</th>
                        <th className="p-2.5">ISBN</th>
                        <th className="p-2.5">Kategori</th>
                        <th className="p-2.5 text-center">Kelas DDC</th>
                        <th className="p-2.5 text-center">Status</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {allBooks.length === 0 ? (
                        <tr>
                          <td colSpan={7} className="p-6 text-center text-gray-500">
                            Belum ada naskah buku dalam database.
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
                        <th className="p-2.5 text-center w-8">No</th>
                        <th className="p-2.5">Judul Buku</th>
                        <th className="p-2.5">Nomor DDC</th>
                        <th className="p-2.5">Label Subjek DDC</th>
                        <th className="p-2.5 text-center">Status Verifikasi</th>
                        <th className="p-2.5">Sumber Otoritatif</th>
                        <th className="p-2.5">Catatan Verifikasi</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {allBooks.length === 0 ? (
                        <tr>
                          <td colSpan={7} className="p-6 text-center text-gray-500">
                            Belum ada catatan audit DDC.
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
                        <th className="p-2.5 text-center w-8">No</th>
                        <th className="p-2.5">Waktu Aktivitas</th>
                        <th className="p-2.5">Jenis Tindakan</th>
                        <th className="p-2.5">Judul Naskah Terkait</th>
                        <th className="p-2.5">Rincian Perubahan</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-gray-100">
                      {activities.length === 0 ? (
                        <tr>
                          <td colSpan={5} className="p-6 text-center text-gray-500">
                            Belum ada riwayat aktivitas tercatat.
                          </td>
                        </tr>
                      ) : (
                        activities.map((act, idx) => (
                          <tr key={act.id} className="hover:bg-gray-50">
                            <td className="p-2.5 text-center font-mono text-gray-400">{idx + 1}</td>
                            <td className="p-2.5 whitespace-nowrap text-gray-500 font-mono text-[10px]">
                              {formatIndonesianDate(act.created_at)}
                            </td>
                            <td className="p-2.5 font-semibold text-[#166554]">
                              <span className="px-2 py-0.5 rounded-md bg-gray-100 border border-gray-200">
                                {act.action}
                              </span>
                            </td>
                            <td className="p-2.5 font-bold text-[#0D3222]">
                              {act.book?.title || '(Koleksi Naskah)'}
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
                  <div className="font-bold text-[#166554]">Catatan Integritas Dokumen:</div>
                  <p className="text-[10px] leading-relaxed text-gray-500">
                    Dokumen ini digenerate secara otomatis melalui sistem Maktabah Elektronik berdasarkan data terotentikasi. 
                    Segala perubahan pada data katalog diaudit secara berkala untuk menjamin validitas koleksi digital.
                  </p>
                </div>

                <div className="text-right space-y-1 self-end min-w-[200px]">
                  <div>Ditetapkan di Jakarta, {stats.generatedAt.split(',')[0]}</div>
                  <div className="font-bold text-[#166554]">Pustakawan Penanggung Jawab,</div>
                  
                  {/* Space tanda tangan */}
                  <div className="h-14 flex items-center justify-end">
                    <div className="text-[10px] text-gray-400 font-mono italic border-b border-dashed border-gray-300 pb-1">
                      [Tanda Tangan Elektronik Sah]
                    </div>
                  </div>

                  <div className="font-bold text-[#0D3222] underline">
                    {stats.librarianName}
                  </div>
                  <div className="text-[10px] text-gray-500 font-mono">
                    NIP/Akun: {stats.librarianEmail}
                  </div>
                </div>
              </div>
            </>
          )}

        </div>

        {/* Footer Modal (Disembunyikan saat dicetak) */}
        <div className="p-4 border-t border-gray-100 bg-[#FAF7F0] flex items-center justify-between text-xs text-[#2E5244] print:hidden">
          <span>Format cetak terstandarisasi A4 dengan kop resmi Maktabah Elektronik</span>
          <button
            onClick={onClose}
            className="px-4 py-2 rounded-xl bg-white border border-gray-200 font-semibold text-gray-700 hover:bg-gray-100 transition-colors shadow-2xs"
          >
            Tutup
          </button>
        </div>

      </div>
    </div>
  );
}
