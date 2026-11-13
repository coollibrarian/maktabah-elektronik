import React, { useState, useEffect, useMemo } from 'react';
import { 
  BookMarked, 
  Users, 
  FolderTree, 
  Binary, 
  RefreshCw, 
  ArrowUpRight,
  ShieldCheck,
  Activity,
  Printer,
  Box
} from 'lucide-react';
import { Book, Category, BookActivity } from '../../types/database';
import { getSupabaseClient } from '../../lib/supabase';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LibraryReportModal, ReportTabType } from './LibraryReportModal';
import { DashboardGuide } from './DashboardGuide';
import { Librarian3DBook } from './Librarian3DBook';
import { featuredBooksService } from '../../services/featuredBooksService';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { CoverPreviewModal } from './CoverPreviewModal';

interface DashboardOverviewProps {
  onNavigateToTab: (tab: 'books' | 'categories' | 'members' | 'ddc' | 'activity') => void;
}

export function DashboardOverview({ onNavigateToTab }: DashboardOverviewProps) {
  const supabase = getSupabaseClient();
  const { profile } = useAuth();
  const { t, isIndonesian } = useLanguage();

  const [loading, setLoading] = useState(false);
  const [showReportModal, setShowReportModal] = useState(false);
  const [reportTab, setReportTab] = useState<ReportTabType>('executive');
  const [activeBooksCount, setActiveBooksCount] = useState(0);
  const [draftBooksCount, setDraftBooksCount] = useState(0);
  const [archivedBooksCount, setArchivedBooksCount] = useState(0);
  const [membersCount, setMembersCount] = useState(0);
  const [categories, setCategories] = useState<Category[]>([]);
  const [categoryDistribution, setCategoryDistribution] = useState<Record<string, number>>({});
  const [ddcStats, setDdcStats] = useState({ unverified: 0, verified: 0, rejected: 0 });
  const [recentActivities, setRecentActivities] = useState<BookActivity[]>([]);

  // State untuk Rak Katalog 3D Aktif (Top 10 Buku yang Ditampilkan)
  const [catalogBooks, setCatalogBooks] = useState<Book[]>([]);
  const [featuredBookIds, setFeaturedBookIds] = useState<string[]>([]);
  const [readerBook, setReaderBook] = useState<Book | null>(null);
  const [coverModalBook, setCoverModalBook] = useState<Book | null>(null);

  const loadDashboardData = async () => {
    if (!supabase) return;
    setLoading(true);
    try {
      const [pubRes, draftRes, archRes, memRes, catRes, allBooksRes, actRes, shelfBooksRes] = await Promise.all([
        supabase.from('books').select('*', { count: 'exact', head: true }).eq('status', 'published').is('deleted_at', null),
        supabase.from('books').select('*', { count: 'exact', head: true }).eq('status', 'draft').is('deleted_at', null),
        supabase.from('books').select('*', { count: 'exact', head: true }).or('status.eq.archived,deleted_at.not.is.null'),
        supabase.from('profiles').select('*', { count: 'exact', head: true }).eq('role', 'member'),
        supabase.from('categories').select('*'),
        supabase.from('books').select('category_id, ddc_status').is('deleted_at', null).neq('status', 'archived'),
        supabase.from('book_activity').select('*').order('created_at', { ascending: false }).limit(5),
        supabase
          .from('books')
          .select('*, category:categories(*)')
          .is('deleted_at', null)
          .order('created_at', { ascending: false })
      ]);

      setActiveBooksCount(pubRes.count || 0);
      setDraftBooksCount(draftRes.count || 0);
      setArchivedBooksCount(archRes.count || 0);
      setMembersCount(memRes.count || 0);

      if (catRes.data) {
        setCategories(catRes.data as Category[]);
      }

      if (allBooksRes.data) {
        const catMap: Record<string, number> = {};
        let unverified = 0;
        let verified = 0;
        let rejected = 0;

        for (const b of allBooksRes.data) {
          if (b.category_id) {
            catMap[b.category_id] = (catMap[b.category_id] || 0) + 1;
          }
          if (b.ddc_status === 'verified') verified++;
          else if (b.ddc_status === 'rejected') rejected++;
          else unverified++;
        }

        setCategoryDistribution(catMap);
        setDdcStats({ unverified, verified, rejected });
      }

      if (actRes.data) {
        setRecentActivities(actRes.data as BookActivity[]);
      }

      if (shelfBooksRes.data) {
        const loadedBooks = shelfBooksRes.data as Book[];
        setCatalogBooks(loadedBooks);
        setFeaturedBookIds(featuredBooksService.syncValidFeaturedBooks(loadedBooks));
      }
    } finally {
      setLoading(false);
    }
  };

  const [mobilePanelTab, setMobilePanelTab] = useState<'shelf3d' | 'categories' | 'activity' | 'guide'>('shelf3d');

  useEffect(() => {
    loadDashboardData();
  }, [supabase]);

  useEffect(() => {
    const handleSyncFeatured = () => {
      if (catalogBooks.length > 0) {
        setFeaturedBookIds(featuredBooksService.syncValidFeaturedBooks(catalogBooks));
      } else {
        setFeaturedBookIds(featuredBooksService.getFeaturedBookIds());
      }
    };
    window.addEventListener('maktabah:featured_books_updated', handleSyncFeatured);
    return () => window.removeEventListener('maktabah:featured_books_updated', handleSyncFeatured);
  }, [catalogBooks]);

  // Daftar Top 10 Buku yang Ditampilkan pada Rak Katalog 3D Aktif sesuai urutan pilihan Pustakawan
  const featuredBooks = useMemo(() => {
    if (catalogBooks.length === 0) return [];
    const bookMap = new Map(catalogBooks.map((b) => [b.id, b]));
    const picked: Book[] = [];
    for (const id of featuredBookIds) {
      const found = bookMap.get(id);
      if (found && picked.length < featuredBooksService.MAX_FEATURED_BOOKS) {
        picked.push(found);
      }
    }
    return picked;
  }, [catalogBooks, featuredBookIds]);

  const handleBookShelfClick = (book: Book) => {
    if (book.pdf_path) {
      setReaderBook(book);
    } else if (book.cover_path) {
      setCoverModalBook(book);
    } else {
      onNavigateToTab('books');
    }
  };

  return (
    <div className="w-full flex-1 flex flex-col justify-between gap-2.5 sm:gap-4 lg:gap-6 min-h-0">
      {/* Header Overview Ringkas */}
      <div className="flex flex-wrap items-center justify-between gap-2 bg-white p-2.5 sm:p-3.5 lg:p-4 rounded-2xl border border-[#2EAF90]/20 shadow-2xs shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl font-bold text-[#166554] font-serif tracking-tight truncate">{t('librarianDashboardTitle')}</h2>
          <p className="text-[10px] sm:text-xs text-[#2E5244] mt-0.5 line-clamp-1">
            {t('librarianDashboardSubtitle')}
          </p>
        </div>

        <div className="flex items-center gap-1.5 sm:gap-2 shrink-0">
          <button
            onClick={() => { setReportTab('executive'); setShowReportModal(true); }}
            className="inline-flex items-center space-x-1.5 py-1.5 px-2.5 sm:px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-[11px] sm:text-xs font-semibold shadow-2xs transition-all cursor-pointer"
            title={isIndonesian ? 'Buka pratinjau cetak dan ekspor berkas laporan resmi' : 'Open print preview and export official report files'}
          >
            <Printer className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{t('exportReport')}</span>
          </button>

          <button
            onClick={loadDashboardData}
            disabled={loading}
            className="inline-flex items-center space-x-1.5 py-1.5 px-2.5 sm:px-3 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/30 text-[11px] sm:text-xs font-semibold text-[#166554] hover:bg-gray-100 shadow-2xs cursor-pointer"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${loading ? 'animate-spin' : ''}`} />
            <span className="hidden xs:inline">{t('reset')}</span>
          </button>
        </div>
      </div>

      {/* Komponen Dashboard Guide Khusus Pustakawan (Desktop: langsung tampil, Mobile/Tablet: di dalam tab SOP) */}
      <div className="hidden lg:block">
        <DashboardGuide />
      </div>

      {/* 4 Kartu Utama Metrik Riil (Compact & High-Density) */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 sm:gap-3 shrink-0">
        <div 
          onClick={() => onNavigateToTab('books')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statTotalBooks')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#166554]/10 flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white transition-all shrink-0">
              <BookMarked className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#166554] mt-0.5 sm:mt-1.5">{activeBooksCount}</p>
          <div className="flex items-center space-x-1 text-[9px] sm:text-[11px] text-[#2E5244] mt-0.5 font-mono truncate">
            <span>{draftBooksCount} Draft</span>
            <span>&bull;</span>
            <span>{archivedBooksCount} Arch</span>
          </div>
        </div>

        <div 
          onClick={() => onNavigateToTab('members')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statTotalMembers')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#166554]/10 flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white transition-all shrink-0">
              <Users className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#166554] mt-0.5 sm:mt-1.5">{membersCount}</p>
          <p className="text-[9px] sm:text-[11px] text-[#2E5244] mt-0.5 flex items-center space-x-1 truncate">
            <ShieldCheck className="w-3 h-3 text-emerald-600 shrink-0" />
            <span>{t('memberRole')}: {t('activeStatus')}</span>
          </p>
        </div>

        <div 
          onClick={() => onNavigateToTab('categories')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statCategories')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#166554]/10 flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white transition-all shrink-0">
              <FolderTree className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#166554] mt-0.5 sm:mt-1.5">{categories.length}</p>
          <p className="text-[9px] sm:text-[11px] text-[#2E5244] mt-0.5 truncate">{t('fieldsOfStudyBadge')}</p>
        </div>

        <div 
          onClick={() => onNavigateToTab('ddc')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statDdcVerified')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#166554]/10 flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white transition-all shrink-0">
              <Binary className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#166554] mt-0.5 sm:mt-1.5">{ddcStats.verified}</p>
          <p className="text-[9px] sm:text-[11px] text-emerald-700 mt-0.5 font-medium truncate">
            {ddcStats.verified} {t('success')}
          </p>
        </div>
      </div>

      {/* Segmented Panel Switcher untuk Mobile & Tablet (< 1024px) */}
      <div className="lg:hidden grid grid-cols-4 gap-1 p-1 rounded-2xl bg-white border border-[#2EAF90]/30 shadow-2xs shrink-0">
        <button
          type="button"
          onClick={() => setMobilePanelTab('shelf3d')}
          className={`py-1.5 px-1.5 rounded-xl text-[10px] sm:text-xs font-bold flex items-center justify-center space-x-1 transition-all cursor-pointer ${
            mobilePanelTab === 'shelf3d'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <Box className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">
            {isIndonesian ? 'Rak 3D' : '3D Shelf'} ({featuredBooks.length})
          </span>
        </button>
        <button
          type="button"
          onClick={() => setMobilePanelTab('categories')}
          className={`py-1.5 px-1.5 rounded-xl text-[10px] sm:text-xs font-bold flex items-center justify-center space-x-1 transition-all cursor-pointer ${
            mobilePanelTab === 'categories'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <FolderTree className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Kategori' : 'Categories'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobilePanelTab('activity')}
          className={`py-1.5 px-1.5 rounded-xl text-[10px] sm:text-xs font-bold flex items-center justify-center space-x-1 transition-all cursor-pointer ${
            mobilePanelTab === 'activity'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <Activity className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Aktivitas' : 'Activity'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobilePanelTab('guide')}
          className={`py-1.5 px-1.5 rounded-xl text-[10px] sm:text-xs font-bold flex items-center justify-center space-x-1 transition-all cursor-pointer ${
            mobilePanelTab === 'guide'
              ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <ShieldCheck className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">SOP</span>
        </button>
      </div>

      {/* Tab SOP Guide Khusus Mobile & Tablet */}
      {mobilePanelTab === 'guide' && (
        <div className="lg:hidden flex flex-col justify-center">
          <DashboardGuide defaultOpen={true} />
        </div>
      )}

      {/* Grid Distribusi Kategori & Status DDC */}
      <div className={`${mobilePanelTab === 'guide' || mobilePanelTab === 'shelf3d' ? 'hidden lg:grid' : 'grid'} grid-cols-1 lg:grid-cols-2 gap-3 lg:gap-4`}>
        {/* Distribusi Koleksi Berdasarkan Kategori */}
        <div className={`${mobilePanelTab === 'categories' ? 'flex' : 'hidden lg:flex'} p-3.5 sm:p-4 lg:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-2xs flex-col justify-between`}>
          <div className="flex flex-col h-full">
            <div className="flex items-center justify-between pb-2 border-b border-gray-100 mb-2.5 shrink-0">
              <div className="flex items-center space-x-2">
                <FolderTree className="w-4 h-4 text-[#166554]" />
                <h3 className="font-bold text-xs sm:text-sm text-[#0D3222] font-serif">
                  {isIndonesian ? 'Distribusi Koleksi per Kategori' : 'Collection Distribution by Category'}
                </h3>
              </div>
              <button
                onClick={() => onNavigateToTab('categories')}
                className="text-xs font-semibold text-[#166554] hover:underline flex items-center space-x-0.5 cursor-pointer"
              >
                <span>{isIndonesian ? 'Kelola' : 'Manage'}</span>
                <ArrowUpRight className="w-3.5 h-3.5" />
              </button>
            </div>

            {categories.length === 0 ? (
              <p className="text-xs text-gray-400 py-6 text-center my-auto">
                {isIndonesian ? 'Belum ada kategori yang ditambahkan.' : 'No categories added yet.'}
              </p>
            ) : (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-1 gap-2 sm:gap-2.5 content-start flex-1">
                {(() => {
                  const totalCategorizedBooks = activeBooksCount + draftBooksCount;
                  const denominator = totalCategorizedBooks > 0 ? totalCategorizedBooks : activeBooksCount;
                  return categories.slice(0, 6).map((c) => {
                    const count = categoryDistribution[c.id] || 0;
                    const percentage = denominator > 0 ? Math.min(100, Math.round((count / denominator) * 100)) : 0;
                    return (
                      <div key={c.id} className="space-y-1 p-1.5 sm:p-2 lg:p-0 rounded-xl bg-[#FAF7F0] lg:bg-transparent border border-[#2EAF90]/15 lg:border-0">
                        <div className="flex items-center justify-between text-xs">
                          <span className="font-semibold text-[#0D3222] truncate pr-2">{c.name}</span>
                          <span className="text-[#2E5244] shrink-0 font-mono text-[10px] sm:text-[11px]">
                            {count} {isIndonesian ? 'buku' : 'books'} ({percentage}%)
                          </span>
                        </div>
                        <div className="w-full bg-[#FAF7F0] h-1.5 rounded-full overflow-hidden">
                          <div
                            className="bg-[#166554] h-full rounded-full transition-all duration-500"
                            style={{ width: `${Math.min(100, Math.max(denominator > 0 ? (count / denominator) * 100 : 0, 0))}%` }}
                          />
                        </div>
                      </div>
                    );
                  });
                })()}
              </div>
            )}
          </div>
        </div>

        {/* Status Verifikasi Klasifikasi DDC & Riwayat Audit Terkini */}
        <div className={`${mobilePanelTab === 'activity' ? 'flex' : 'hidden lg:flex'} p-3.5 sm:p-4 lg:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 shadow-2xs flex-col justify-between`}>
          <div className="flex flex-col h-full">
            <div className="flex items-center justify-between pb-2 border-b border-gray-100 mb-2.5 shrink-0">
              <div className="flex items-center space-x-2">
                <Activity className="w-4 h-4 text-[#166554]" />
                <h3 className="font-bold text-xs sm:text-sm text-[#0D3222] font-serif">
                  {isIndonesian ? 'Riwayat Aktivitas Terakhir' : 'Recent Activity History'}
                </h3>
              </div>
              <button
                onClick={() => onNavigateToTab('activity')}
                className="text-xs font-semibold text-[#166554] hover:underline flex items-center space-x-0.5 cursor-pointer"
              >
                <span>{isIndonesian ? 'Selengkapnya' : 'View All'}</span>
                <ArrowUpRight className="w-3.5 h-3.5" />
              </button>
            </div>

            {recentActivities.length === 0 ? (
              <p className="text-xs text-gray-400 py-6 text-center my-auto">
                {isIndonesian ? 'Belum ada aktivitas katalog tercatat.' : 'No catalog activity recorded yet.'}
              </p>
            ) : (
              <div className="space-y-1.5 sm:space-y-2 flex-1">
                {recentActivities.slice(0, 4).map((a) => (
                  <div key={a.id} className="p-2 sm:p-2.5 rounded-xl bg-[#FAF7F0]/50 border border-[#2EAF90]/20 flex items-center justify-between text-xs">
                    <div className="truncate mr-2">
                      <span className="font-bold text-[#166554] uppercase text-[9px] px-1.5 py-0.5 rounded bg-white mr-1.5 border border-[#2EAF90]/20 inline-block">
                        {a.action}
                      </span>
                      <span className="font-medium text-[#0D3222]">{a.summary}</span>
                    </div>
                    <span className="text-[10px] text-gray-400 shrink-0 font-mono">
                      {new Date(a.created_at).toLocaleDateString(isIndonesian ? 'id-ID' : 'en-US', { day: 'numeric', month: 'short' })}
                    </span>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </div>

      {/* ===================================================================== */}
      {/* CARD PRATINJAU RAK KATALOG 3D AKTIF (TOP 10 BUKU YANG DITAMPILKAN)    */}
      {/* Sesuai referensi Gambar 1: Buku 3D di atas rak kayu gelap             */}
      {/* ===================================================================== */}
      <div
        className={`${
          mobilePanelTab === 'shelf3d' ? 'flex flex-1' : 'hidden lg:flex'
        } flex-col justify-between p-3.5 sm:p-6 lg:p-7 rounded-2xl sm:rounded-3xl bg-[#FAF7F0] border border-[#2EAF90]/30 shadow-xs shrink-0`}
      >
        {/* Header Card Rak 3D */}
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 mb-5 sm:mb-6">
          <div>
            <div className="flex items-center gap-2.5 flex-wrap">
              <h3 className="font-serif font-bold text-base sm:text-xl text-[#0D3222] tracking-tight">
                {isIndonesian
                  ? 'Pratinjau Rak Katalog 3D Aktif'
                  : 'Active 3D Catalog Shelf Preview'}
              </h3>
              <span className="px-2.5 py-0.5 rounded-full bg-[#166554]/10 border border-[#166554]/20 text-[#166554] font-mono text-[10px] sm:text-xs font-bold">
                Top {featuredBooks.length}/{featuredBooksService.MAX_FEATURED_BOOKS}{' '}
                {isIndonesian ? 'Buku' : 'Books'}
              </span>
            </div>
            <p className="text-xs sm:text-sm text-[#2E5244] mt-0.5">
              {isIndonesian
                ? 'Klik pada buku untuk melihat detail bibliografi atau membuka 3D Book Reader.'
                : 'Click on a book to view bibliographic details or open the 3D Book Reader.'}
            </p>
          </div>

          <button
            type="button"
            onClick={() => onNavigateToTab('books')}
            className="inline-flex items-center space-x-1 text-xs sm:text-sm font-semibold text-[#166554] hover:text-[#0f3324] hover:underline self-start sm:self-center shrink-0 cursor-pointer"
          >
            <span>{isIndonesian ? 'Buka Katalog Penuh' : 'Open Full Catalog'}</span>
            <ArrowUpRight className="w-4 h-4" />
          </button>
        </div>

        {/* Area Rak Buku 3D (Menampilkan hingga Top 10 Buku Pilihan) */}
        {featuredBooks.length === 0 ? (
          <div className="py-10 text-center space-y-2 bg-white/70 rounded-2xl border border-dashed border-[#2EAF90]/40">
            <BookMarked className="w-8 h-8 text-[#2EAF90] mx-auto" />
            <p className="text-xs sm:text-sm font-semibold text-[#0D3222]">
              {isIndonesian
                ? 'Belum ada buku yang ditampilkan pada Rak Katalog 3D Aktif.'
                : 'No books are currently displayed on the Active 3D Catalog Shelf.'}
            </p>
            <p className="text-[11px] text-[#2E5244]">
              {isIndonesian ? (
                <>
                  Buka menu <strong>Books</strong> lalu klik tombol{' '}
                  <strong>&ldquo;Tampilkan di Dashboard&rdquo;</strong> pada kartu buku untuk memilih hingga 10 buku unggulan.
                </>
              ) : (
                <>
                  Open the <strong>Books</strong> menu and click the{' '}
                  <strong>&ldquo;Show on Dashboard&rdquo;</strong> button on any book card to select up to 10 featured books.
                </>
              )}
            </p>
          </div>
        ) : (
          <div className="w-full">
            {/* Baris Buku 3D di atas Papan Rak */}
            <div className="w-full overflow-x-auto pb-2 pt-2 px-2 sm:px-4 no-scrollbar">
              <div className="min-w-max flex items-end justify-around gap-5 sm:gap-7 lg:gap-8 mx-auto">
                {featuredBooks.map((book) => (
                  <Librarian3DBook
                    key={book.id}
                    book={book}
                    size="md"
                    onClick={() => handleBookShelfClick(book)}
                    titleHint={
                      isIndonesian
                        ? `Klik untuk membaca / melihat detail "${book.title}"`
                        : `Click to read / view details of "${book.title}"`
                    }
                  />
                ))}
              </div>
            </div>

            {/* Papan Rak Kayu Cokelat Tua (Sesuai Gambar 1) */}
            <div
              className="w-full h-3 sm:h-3.5 rounded-xs mt-1 shadow-md"
              style={{
                background: 'linear-gradient(180deg, #422F21 0%, #342317 55%, #26180E 100%)',
                boxShadow: '0 6px 14px rgba(38, 24, 14, 0.28), inset 0 1px 0 rgba(255, 255, 255, 0.12)'
              }}
            />
          </div>
        )}
      </div>





      {/* Modal 3D Book Reader (PDF Reader) saat buku di Rak 3D diklik */}
      {readerBook && (
        <PdfReaderModal
          book={readerBook}
          onClose={() => setReaderBook(null)}
        />
      )}

      {/* Modal Pratinjau Sampul & Detail Bibliografi */}
      <CoverPreviewModal
        book={coverModalBook}
        onClose={() => setCoverModalBook(null)}
      />

      {/* Modal Laporan Resmi Perpustakaan */}
      <LibraryReportModal
        isOpen={showReportModal}
        onClose={() => setShowReportModal(false)}
        defaultTab={reportTab}
        librarianProfile={profile}
      />
    </div>
  );
}
