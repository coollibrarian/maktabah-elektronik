import React, { useState, useEffect, useMemo, useRef } from 'react';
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
  Box,
  AlertCircle
} from 'lucide-react';
import { Book, Category, BookActivity } from '../../types/database';
import { getSupabaseClient } from '../../lib/supabase';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LibraryReportModal, ReportTabType } from './LibraryReportModal';
import { DashboardGuide } from './DashboardGuide';
import { Librarian3DBook } from './Librarian3DBook';
import { SessionSecurityIndicator } from './SessionSecurityIndicator';
import { featuredBooksService } from '../../services/featuredBooksService';
import {
  RealtimeMonitorConnectionStatus,
  SessionSecurityAlertItem,
  acknowledgeSessionSecurityAlerts,
  fetchUnacknowledgedSessionAlerts,
  hydrateSessionSecurityAlert,
  subscribeToSessionSecurityAlerts
} from '../../services/sessionSecurityMonitorService';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { CoverPreviewModal } from './CoverPreviewModal';
import { CatalogHealthPanel } from './CatalogHealthPanel';
import { batchResolveBookCoverUrls } from '../../lib/mediaPreloadCache';
import {
  CatalogHealthBookRow,
  CatalogHealthFilter,
  CatalogHealthSummary,
  computeCatalogHealthSummary
} from '../../lib/catalog-helpers';

interface DashboardOverviewProps {
  onNavigateToTab: (tab: 'books' | 'categories' | 'members' | 'ddc' | 'activity') => void;
  onOpenBooksWithHealthFilter?: (filter: CatalogHealthFilter) => void;
}

interface Kpi3DCardProps {
  onClick: () => void;
  children: React.ReactNode;
}

function Kpi3DCard({ onClick, children }: Kpi3DCardProps) {
  const cardRef = useRef<HTMLDivElement | null>(null);
  const [tilt, setTilt] = useState({ rx: 0, ry: 0, sx: 50, sy: 25, hovered: false });

  const handleMouseMove = (e: React.MouseEvent<HTMLDivElement>) => {
    const el = cardRef.current;
    if (!el) return;
    if (
      typeof window !== 'undefined' &&
      (window.matchMedia?.('(prefers-reduced-motion: reduce)').matches ||
        window.matchMedia?.('(hover: none), (pointer: coarse)').matches)
    ) {
      return;
    }
    const rect = el.getBoundingClientRect();
    if (!rect.width || !rect.height) return;
    const px = (e.clientX - rect.left) / rect.width;
    const py = (e.clientY - rect.top) / rect.height;
    const ry = (px - 0.5) * 11;
    const rx = (0.5 - py) * 10;
    setTilt({
      rx: Number(rx.toFixed(2)),
      ry: Number(ry.toFixed(2)),
      sx: Math.round(px * 100),
      sy: Math.round(py * 100),
      hovered: true
    });
  };

  const handleMouseLeave = () => {
    setTilt((prev) => ({ ...prev, rx: 0, ry: 0, hovered: false }));
  };

  const handleKeyDown = (e: React.KeyboardEvent<HTMLDivElement>) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      onClick();
    }
  };

  return (
    <div className="perspective-1000">
      <div
        ref={cardRef}
        role="button"
        tabIndex={0}
        onClick={onClick}
        onKeyDown={handleKeyDown}
        onMouseMove={handleMouseMove}
        onMouseLeave={handleMouseLeave}
        style={{
          transform: tilt.hovered
            ? `rotateX(${tilt.rx}deg) rotateY(${tilt.ry}deg) translateY(-3px) scale(1.012)`
            : 'rotateX(0deg) rotateY(0deg) translateY(0px) scale(1)',
          transition: tilt.hovered
            ? 'transform 120ms cubic-bezier(0.22, 1, 0.36, 1), box-shadow 200ms ease, border-color 200ms ease'
            : 'transform 320ms cubic-bezier(0.22, 1, 0.36, 1), box-shadow 250ms ease, border-color 250ms ease'
        }}
        className="relative overflow-hidden transform-style-3d gpu-smooth p-3 sm:p-4 rounded-2xl bg-white border border-[#2EAF90]/25 hover:border-[#2EAF90]/55 shadow-[0_10px_22px_-12px_rgba(13,50,34,0.18),0_4px_0_0_rgba(22,101,84,0.12),inset_0_1px_0_0_rgba(255,255,255,0.18)] hover:shadow-[0_18px_32px_-12px_rgba(13,50,34,0.28),0_6px_0_0_rgba(22,101,84,0.22),inset_0_1px_0_0_rgba(255,255,255,0.26)] active:translate-y-0.5 active:shadow-[0_4px_10px_-6px_rgba(13,50,34,0.2),0_1px_0_0_rgba(22,101,84,0.2)] cursor-pointer group focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90] motion-reduce:transform-none motion-reduce:transition-none"
      >
        {/* Dynamic pointer-tracked 3D sheen */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute inset-0 rounded-2xl transition-opacity duration-200"
          style={{
            opacity: tilt.hovered ? 1 : 0,
            background: `radial-gradient(circle 160px at ${tilt.sx}% ${tilt.sy}%, rgba(46, 175, 144, 0.16), rgba(255, 255, 255, 0.18) 38%, transparent 72%)`
          }}
        />
        {/* Diagonal sweep sheen on hover */}
        <div
          aria-hidden="true"
          className="pointer-events-none absolute -inset-y-6 -left-1/2 w-1/2 rotate-12 bg-gradient-to-r from-transparent via-white/25 to-transparent opacity-0 group-hover:opacity-100 group-hover:translate-x-[340%] transition-all duration-700 ease-out motion-reduce:hidden"
        />
        <div className="relative z-10">{children}</div>
      </div>
    </div>
  );
}

export function DashboardOverview({
  onNavigateToTab,
  onOpenBooksWithHealthFilter
}: DashboardOverviewProps) {
  const supabase = getSupabaseClient();
  const { profile } = useAuth();
  const { t, isIndonesian } = useLanguage();

  const [loading, setLoading] = useState(false);
  const [dashboardError, setDashboardError] = useState<string | null>(null);
  const [showReportModal, setShowReportModal] = useState(false);
  const [reportTab, setReportTab] = useState<ReportTabType>('executive');
  const loadSeqRef = useRef(0);
  const [activeBooksCount, setActiveBooksCount] = useState(0);
  const [draftBooksCount, setDraftBooksCount] = useState(0);
  const [archivedBooksCount, setArchivedBooksCount] = useState(0);
  const [membersCount, setMembersCount] = useState(0);
  const [categories, setCategories] = useState<Category[]>([]);
  const [categoryDistribution, setCategoryDistribution] = useState<Record<string, number>>({});
  const [ddcStats, setDdcStats] = useState({ unverified: 0, verified: 0, rejected: 0 });
  const [catalogHealth, setCatalogHealth] = useState<CatalogHealthSummary>(() =>
    computeCatalogHealthSummary([])
  );
  const [recentActivities, setRecentActivities] = useState<BookActivity[]>([]);

  // State untuk Rak Katalog 3D Aktif (Top 10 Buku yang Ditampilkan)
  const [catalogBooks, setCatalogBooks] = useState<Book[]>([]);
  const [featuredBookIds, setFeaturedBookIds] = useState<string[]>([]);
  const [shelfCoverUrls, setShelfCoverUrls] = useState<Record<string, string>>({});
  const [readerBook, setReaderBook] = useState<Book | null>(null);
  const [coverModalBook, setCoverModalBook] = useState<Book | null>(null);

  // State Pemantau Keamanan Sesi Real-Time (Indikator Header Dashboard)
  const [securityAlerts, setSecurityAlerts] = useState<SessionSecurityAlertItem[]>([]);
  const [realtimeConnStatus, setRealtimeConnStatus] = useState<RealtimeMonitorConnectionStatus>('connecting');
  const [acknowledgingAlerts, setAcknowledgingAlerts] = useState(false);
  const securityProfileCacheRef = useRef<Map<string, { id: string; display_name: string | null; email: string | null; role: 'member' | 'librarian' }>>(new Map());

  const resolveFeaturedCoverUrls = async (booksToResolve: Book[]) => {
    const coverPaths = Array.from(
      new Set(
        booksToResolve
          .map((b) => b.cover_path)
          .filter((p): p is string => Boolean(p))
      )
    );
    if (coverPaths.length === 0) return;

    try {
      const blobByPath = await batchResolveBookCoverUrls(coverPaths, { waitForPixels: false });
      const blobMap: Record<string, string> = {};
      booksToResolve.forEach((b) => {
        if (b.cover_path && blobByPath[b.cover_path]) {
          blobMap[b.id] = blobByPath[b.cover_path];
        }
      });
      if (Object.keys(blobMap).length > 0) {
        setShelfCoverUrls((prev) => ({ ...prev, ...blobMap }));
      }
    } catch {
      // Abaikan kegagalan prefetch agar daftar buku tetap tampil
    }
  };

  const loadDashboardData = async () => {
    if (!supabase) return;
    const requestSeq = ++loadSeqRef.current;
    setLoading(true);
    setDashboardError(null);
    try {
      const storedFeaturedIds = featuredBooksService.getFeaturedBookIds();
      const shelfBooksSelect =
        'id, title, author, publisher, publication_year, isbn, language, page_count, category_id, cover_path, pdf_path, ddc_reference_id, ddc_number, ddc_subject_label, ddc_status, ddc_source_name, status, deleted_at, created_at, updated_at, category:categories(id, name, slug, ddc_class_code, parent_id)';
      const shelfBooksQuery =
        storedFeaturedIds.length > 0
          ? supabase
              .from('books')
              .select(shelfBooksSelect)
              .in('id', storedFeaturedIds)
              .is('deleted_at', null)
              .neq('status', 'archived')
          : supabase
              .from('books')
              .select(shelfBooksSelect)
              .is('deleted_at', null)
              .neq('status', 'archived')
              .order('created_at', { ascending: false })
              .limit(featuredBooksService.MAX_FEATURED_BOOKS);

      const [pubRes, draftRes, archRes, memRes, catRes, allBooksRes, actRes, shelfBooksRes] = await Promise.all([
        supabase.from('books').select('*', { count: 'exact', head: true }).eq('status', 'published').is('deleted_at', null),
        supabase.from('books').select('*', { count: 'exact', head: true }).eq('status', 'draft').is('deleted_at', null),
        supabase.from('books').select('*', { count: 'exact', head: true }).or('status.eq.archived,deleted_at.not.is.null'),
        supabase.from('profiles').select('*', { count: 'exact', head: true }).eq('role', 'member'),
        supabase.from('categories').select('*'),
        supabase
          .from('books')
          .select('id, title, author, isbn, status, category_id, cover_path, pdf_path, ddc_status, deleted_at')
          .is('deleted_at', null)
          .neq('status', 'archived'),
        supabase.from('book_activity').select('*').order('created_at', { ascending: false }).limit(5),
        shelfBooksQuery
      ]);

      if (requestSeq !== loadSeqRef.current) return;

      const firstError =
        pubRes.error ||
        draftRes.error ||
        archRes.error ||
        memRes.error ||
        catRes.error ||
        allBooksRes.error ||
        actRes.error ||
        shelfBooksRes.error;
      if (firstError) {
        setDashboardError(firstError.message);
      }

      if (!pubRes.error) setActiveBooksCount(pubRes.count || 0);
      if (!draftRes.error) setDraftBooksCount(draftRes.count || 0);
      if (!archRes.error) setArchivedBooksCount(archRes.count || 0);
      if (!memRes.error) setMembersCount(memRes.count || 0);

      if (catRes.data) {
        setCategories(catRes.data as Category[]);
      }

      if (allBooksRes.data) {
        const activeBookRows = allBooksRes.data as CatalogHealthBookRow[];
        const catMap: Record<string, number> = {};
        let unverified = 0;
        let verified = 0;
        let rejected = 0;

        for (const b of activeBookRows) {
          if (b.category_id) {
            catMap[b.category_id] = (catMap[b.category_id] || 0) + 1;
          }
          if (b.ddc_status === 'verified') verified++;
          else if (b.ddc_status === 'rejected') rejected++;
          else unverified++;
        }

        setCategoryDistribution(catMap);
        setDdcStats({ unverified, verified, rejected });
        setCatalogHealth(computeCatalogHealthSummary(activeBookRows));
      }

      if (actRes.data) {
        setRecentActivities(actRes.data as BookActivity[]);
      }

      let loadedBooks = (shelfBooksRes.data as unknown as Book[]) || [];

      // Fallback bila seluruh ID buku pilihan sebelumnya telah dihapus/diarsipkan namun masih ada buku aktif di katalog
      if (
        !shelfBooksRes.error &&
        storedFeaturedIds.length > 0 &&
        loadedBooks.length === 0 &&
        (pubRes.count || 0) + (draftRes.count || 0) > 0
      ) {
        const fallbackShelfRes = await supabase
          .from('books')
          .select(shelfBooksSelect)
          .is('deleted_at', null)
          .neq('status', 'archived')
          .order('created_at', { ascending: false })
          .limit(featuredBooksService.MAX_FEATURED_BOOKS);
        if (requestSeq !== loadSeqRef.current) return;
        if (!fallbackShelfRes.error && fallbackShelfRes.data) {
          loadedBooks = fallbackShelfRes.data as unknown as Book[];
        }
      }

      if (!shelfBooksRes.error) {
        const validFeaturedIds = featuredBooksService.syncValidFeaturedBooks(loadedBooks);
        const bookMap = new Map(loadedBooks.map((b) => [b.id, b]));
        const featuredList = validFeaturedIds
          .map((id) => bookMap.get(id))
          .filter((b): b is Book => Boolean(b))
          .slice(0, featuredBooksService.MAX_FEATURED_BOOKS);

        // Pastikan seluruh cover buku di Active 3D Catalog Shelf Preview sudah punya signed URL
        // sebelum buku dirender agar cover langsung muncul tanpa menunggu preload satu per satu.
        await resolveFeaturedCoverUrls(featuredList);
        if (requestSeq !== loadSeqRef.current) return;

        setCatalogBooks(loadedBooks);
        setFeaturedBookIds(validFeaturedIds);
      }
    } catch (err) {
      if (requestSeq !== loadSeqRef.current) return;
      setDashboardError(
        err instanceof Error
          ? err.message
          : isIndonesian
            ? 'Gagal memuat statistik dashboard. Periksa koneksi lalu coba lagi.'
            : 'Failed to load dashboard statistics. Check your connection and try again.'
      );
    } finally {
      if (requestSeq === loadSeqRef.current) {
        setLoading(false);
      }
    }
  };

  const [mobilePanelTab, setMobilePanelTab] = useState<'shelf3d' | 'categories' | 'activity' | 'guide'>('shelf3d');
  const [barsAnimated, setBarsAnimated] = useState(false);

  const refreshSecurityAlerts = async () => {
    if (!supabase || profile?.role !== 'librarian') return;
    const { alerts } = await fetchUnacknowledgedSessionAlerts(supabase, securityProfileCacheRef.current);
    setSecurityAlerts(alerts);
  };

  useEffect(() => {
    loadDashboardData();
  }, [supabase]);

  // Langganan Real-Time Kejadian Upaya Login dari Perangkat Lain (Member & Librarian)
  useEffect(() => {
    if (!supabase || profile?.role !== 'librarian') return;

    let cancelled = false;
    void fetchUnacknowledgedSessionAlerts(supabase, securityProfileCacheRef.current).then(({ alerts }) => {
      if (!cancelled) {
        setSecurityAlerts(alerts);
      }
    });

    const unsubscribe = subscribeToSessionSecurityAlerts(supabase, {
      onNewEvent: (row) => {
        if (row.acknowledged_at) return;
        void hydrateSessionSecurityAlert(supabase, row, securityProfileCacheRef.current).then((item) => {
          if (cancelled) return;
          setSecurityAlerts((prev) => {
            if (prev.some((existing) => existing.id === item.id)) {
              return prev;
            }
            return [item, ...prev].slice(0, 25);
          });
        });
      },
      onUpdatedEvent: (row) => {
        if (row.acknowledged_at) {
          setSecurityAlerts((prev) => prev.filter((item) => item.id !== row.id));
        }
      },
      onConnectionStatusChange: (status) => {
        if (!cancelled) {
          setRealtimeConnStatus(status);
        }
      }
    });

    return () => {
      cancelled = true;
      unsubscribe();
    };
  }, [supabase, profile?.role]);

  const handleAcknowledgeAllAlerts = async () => {
    if (!supabase || securityAlerts.length === 0) return;
    setAcknowledgingAlerts(true);
    try {
      const { ok } = await acknowledgeSessionSecurityAlerts(supabase);
      if (ok) {
        setSecurityAlerts([]);
      }
    } finally {
      setAcknowledgingAlerts(false);
    }
  };

  const handleAcknowledgeSingleAlert = async (eventId: number) => {
    if (!supabase) return;
    setAcknowledgingAlerts(true);
    try {
      const { ok } = await acknowledgeSessionSecurityAlerts(supabase, [eventId]);
      if (ok) {
        setSecurityAlerts((prev) => prev.filter((item) => item.id !== eventId));
      }
    } finally {
      setAcknowledgingAlerts(false);
    }
  };

  // Animasi pengisian bertahap pada statistik bar Collection Distribution by Category
  useEffect(() => {
    if (categories.length === 0) {
      setBarsAnimated(false);
      return;
    }
    setBarsAnimated(false);
    let raf2 = 0;
    const raf1 = requestAnimationFrame(() => {
      raf2 = requestAnimationFrame(() => {
        setBarsAnimated(true);
      });
    });
    return () => {
      cancelAnimationFrame(raf1);
      if (raf2) cancelAnimationFrame(raf2);
    };
  }, [categories, categoryDistribution, activeBooksCount, draftBooksCount, mobilePanelTab]);

  useEffect(() => {
    const handleSyncFeatured = () => {
      if (catalogBooks.length > 0) {
        const nextIds = featuredBooksService.syncValidFeaturedBooks(catalogBooks);
        setFeaturedBookIds(nextIds);
        const bookMap = new Map(catalogBooks.map((b) => [b.id, b]));
        const nextBooks = nextIds
          .map((id) => bookMap.get(id))
          .filter((b): b is Book => Boolean(b))
          .slice(0, featuredBooksService.MAX_FEATURED_BOOKS);
        void resolveFeaturedCoverUrls(nextBooks);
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
      <div className="flex flex-wrap items-center justify-between gap-2 bg-white p-3 sm:p-4 rounded-2xl border border-[#2EAF90]/25 shadow-[0_10px_22px_-12px_rgba(13,50,34,0.16),0_3px_0_0_rgba(22,101,84,0.08),inset_0_1px_0_0_rgba(255,255,255,0.18)] shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl font-bold text-[#0D3222] font-serif tracking-tight truncate">{t('librarianDashboardTitle')}</h2>
          <p className="text-[11px] sm:text-xs text-[#2E5244] mt-0.5 line-clamp-1">
            {t('librarianDashboardSubtitle')}
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-1.5 sm:gap-2 shrink-0">
          <SessionSecurityIndicator
            alerts={securityAlerts}
            connectionStatus={realtimeConnStatus}
            acknowledging={acknowledgingAlerts}
            onAcknowledgeAll={handleAcknowledgeAllAlerts}
            onAcknowledgeSingle={handleAcknowledgeSingleAlert}
          />

          <button
            onClick={() => { setReportTab('executive'); setShowReportModal(true); }}
            className="inline-flex items-center space-x-1.5 py-1.5 px-3 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] hover:from-[#166554] hover:to-[#0D3222] border border-[#2EAF90]/40 text-white text-[11px] sm:text-xs font-semibold shadow-[0_3px_0_0_#0A281B,0_6px_12px_-3px_rgba(13,50,34,0.28)] hover:-translate-y-0.5 hover:shadow-[0_4px_0_0_#0A281B,0_8px_16px_-3px_rgba(13,50,34,0.32)] active:translate-y-0.5 active:shadow-[0_1px_0_0_#0A281B] transition-all duration-150 cursor-pointer motion-reduce:transform-none"
            title={isIndonesian ? 'Buka pratinjau cetak dan ekspor berkas laporan resmi' : 'Open print preview and export official report files'}
          >
            <Printer className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{t('exportReport')}</span>
          </button>

          <button
            onClick={() => {
              void loadDashboardData();
              void refreshSecurityAlerts();
            }}
            disabled={loading}
            className="inline-flex items-center space-x-1.5 py-1.5 px-3 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/30 text-[11px] sm:text-xs font-semibold text-[#166554] hover:bg-gray-100 shadow-[0_2px_0_0_rgba(22,101,84,0.16)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transform-none"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${loading ? 'animate-spin' : ''}`} />
            <span className="hidden xs:inline">{t('reset')}</span>
          </button>
        </div>
      </div>

      {dashboardError && (
        <div
          role="alert"
          className="flex flex-wrap items-center justify-between gap-2 px-3.5 py-2.5 rounded-xl bg-red-50 border border-red-200 text-red-800 text-xs shrink-0"
        >
          <div className="flex items-center space-x-2 min-w-0">
            <AlertCircle className="w-4 h-4 text-red-600 shrink-0" />
            <span className="font-medium truncate">
              {isIndonesian ? 'Gagal memuat sebagian data dashboard:' : 'Failed to load dashboard data:'} {dashboardError}
            </span>
          </div>
          <button
            type="button"
            onClick={() => void loadDashboardData()}
            disabled={loading}
            className="px-2.5 py-1 rounded-lg bg-red-600 text-white font-semibold hover:bg-red-700 disabled:opacity-50 transition-colors cursor-pointer shrink-0"
          >
            {isIndonesian ? 'Muat Ulang' : 'Retry'}
          </button>
        </div>
      )}

      {/* Komponen Dashboard Guide Khusus Pustakawan (Desktop: langsung tampil, Mobile/Tablet: di dalam tab SOP) */}
      <div className="hidden lg:block">
        <DashboardGuide />
      </div>

      {/* 4 Kartu Utama Metrik Riil (3D Hover Tilt & Sheen) */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 sm:gap-3 shrink-0">
        <Kpi3DCard onClick={() => onNavigateToTab('books')}>
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statTotalBooks')}</span>
            <div className="w-6 h-6 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25 shadow-[0_2px_0_0_rgba(22,101,84,0.15),inset_0_1px_0_0_rgba(255,255,255,0.2)] flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white group-hover:-translate-y-0.5 transition-all duration-200 shrink-0">
              <BookMarked className="w-3.5 h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif tabular-nums text-[#0D3222] mt-1 sm:mt-1.5">{activeBooksCount}</p>
          <div className="flex items-center space-x-1 text-[10px] sm:text-[11px] text-[#2E5244] mt-0.5 font-mono tabular-nums truncate">
            <span>{draftBooksCount} Draft</span>
            <span>&bull;</span>
            <span>{archivedBooksCount} Arch</span>
          </div>
        </Kpi3DCard>

        <Kpi3DCard onClick={() => onNavigateToTab('members')}>
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statTotalMembers')}</span>
            <div className="w-6 h-6 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25 shadow-[0_2px_0_0_rgba(22,101,84,0.15),inset_0_1px_0_0_rgba(255,255,255,0.2)] flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white group-hover:-translate-y-0.5 transition-all duration-200 shrink-0">
              <Users className="w-3.5 h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif tabular-nums text-[#0D3222] mt-1 sm:mt-1.5">{membersCount}</p>
          <p className="text-[10px] sm:text-[11px] text-[#2E5244] mt-0.5 flex items-center space-x-1 truncate">
            <ShieldCheck className="w-3 h-3 text-emerald-600 shrink-0" />
            <span>{t('memberRole')}: {t('activeStatus')}</span>
          </p>
        </Kpi3DCard>

        <Kpi3DCard onClick={() => onNavigateToTab('categories')}>
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statCategories')}</span>
            <div className="w-6 h-6 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25 shadow-[0_2px_0_0_rgba(22,101,84,0.15),inset_0_1px_0_0_rgba(255,255,255,0.2)] flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white group-hover:-translate-y-0.5 transition-all duration-200 shrink-0">
              <FolderTree className="w-3.5 h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif tabular-nums text-[#0D3222] mt-1 sm:mt-1.5">{categories.length}</p>
          <p className="text-[10px] sm:text-[11px] text-[#2E5244] mt-0.5 truncate">{t('fieldsOfStudyBadge')}</p>
        </Kpi3DCard>

        <Kpi3DCard onClick={() => onNavigateToTab('ddc')}>
          <div className="flex items-center justify-between text-[#2E5244]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statDdcVerified')}</span>
            <div className="w-6 h-6 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25 shadow-[0_2px_0_0_rgba(22,101,84,0.15),inset_0_1px_0_0_rgba(255,255,255,0.2)] flex items-center justify-center text-[#166554] group-hover:bg-[#166554] group-hover:text-white group-hover:-translate-y-0.5 transition-all duration-200 shrink-0">
              <Binary className="w-3.5 h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif tabular-nums text-[#0D3222] mt-1 sm:mt-1.5">{ddcStats.verified}</p>
          <p className="text-[10px] sm:text-[11px] text-emerald-700 mt-0.5 font-medium tabular-nums truncate">
            {ddcStats.verified} {t('success')}
          </p>
        </Kpi3DCard>
      </div>

      {/* Panel Kesehatan Katalog (QA Pustakawan) — Data Riil dari Database */}
      <CatalogHealthPanel
        summary={catalogHealth}
        variant="dashboard"
        loading={loading}
        onSelectFilter={(filter) => {
          if (onOpenBooksWithHealthFilter) {
            onOpenBooksWithHealthFilter(filter);
          } else {
            onNavigateToTab('books');
          }
        }}
      />

      {/* Kartu Pintasan Cepat Mobile & Tablet (< 1024px) menuju DDC Management & Activity History */}
      <div className="lg:hidden grid grid-cols-2 gap-2 shrink-0" data-testid="librarian-mobile-shortcuts">
        <button
          type="button"
          onClick={() => onNavigateToTab('ddc')}
          className="p-3 rounded-2xl bg-[#0D3222] text-white border border-[#2EAF90]/35 flex items-center justify-between gap-2 text-left cursor-pointer"
        >
          <div className="min-w-0">
            <div className="flex items-center gap-1.5 text-[#2EAF90] text-[11px] font-bold">
              <Binary className="w-3.5 h-3.5 shrink-0" />
              <span className="truncate">{isIndonesian ? 'Kelola DDC' : 'DDC Management'}</span>
            </div>
            <p className="text-[10px] text-gray-300 mt-0.5 truncate">
              {isIndonesian
                ? `${ddcStats.verified} terverifikasi • ${ddcStats.unverified} menunggu`
                : `${ddcStats.verified} verified • ${ddcStats.unverified} pending`}
            </p>
          </div>
          <ArrowUpRight className="w-4 h-4 text-[#2EAF90] shrink-0" />
        </button>

        <button
          type="button"
          onClick={() => onNavigateToTab('activity')}
          className="p-3 rounded-2xl bg-white text-[#0D3222] border border-[#2EAF90]/30 flex items-center justify-between gap-2 text-left cursor-pointer"
        >
          <div className="min-w-0">
            <div className="flex items-center gap-1.5 text-[#166554] text-[11px] font-bold">
              <Activity className="w-3.5 h-3.5 shrink-0 text-[#2EAF90]" />
              <span className="truncate">{isIndonesian ? 'Riwayat Aktivitas' : 'Activity History'}</span>
            </div>
            <p className="text-[10px] text-[#2E5244] mt-0.5 truncate">
              {isIndonesian
                ? `${recentActivities.length} catatan terbaru`
                : `${recentActivities.length} recent records`}
            </p>
          </div>
          <ArrowUpRight className="w-4 h-4 text-[#166554] shrink-0" />
        </button>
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
        <div className={`${mobilePanelTab === 'categories' ? 'flex' : 'hidden lg:flex'} p-4 lg:p-5 rounded-2xl bg-white border border-[#2EAF90]/25 shadow-[0_12px_26px_-14px_rgba(13,50,34,0.18),0_4px_0_0_rgba(22,101,84,0.12),inset_0_1px_0_0_rgba(255,255,255,0.18)] flex-col justify-between transition-shadow duration-200 hover:shadow-[0_16px_30px_-14px_rgba(13,50,34,0.22),0_4px_0_0_rgba(22,101,84,0.16),inset_0_1px_0_0_rgba(255,255,255,0.22)]`}>
          <div className="flex flex-col h-full">
            <div className="flex items-center justify-between pb-2.5 border-b border-gray-100 mb-3 shrink-0">
              <div className="flex items-center space-x-2">
                <div className="w-7 h-7 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25 shadow-[0_2px_0_0_rgba(22,101,84,0.14)] flex items-center justify-center text-[#166554] shrink-0">
                  <FolderTree className="w-3.5 h-3.5" />
                </div>
                <h3 className="font-bold text-xs sm:text-sm text-[#0D3222] font-serif">
                  {isIndonesian ? 'Distribusi Koleksi per Kategori' : 'Collection Distribution by Category'}
                </h3>
              </div>
              <button
                onClick={() => onNavigateToTab('categories')}
                className="text-xs font-semibold text-[#166554] hover:underline flex items-center space-x-0.5 cursor-pointer px-2 py-1 rounded-lg hover:bg-[#FAF7F0] transition-colors"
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
                  return categories.slice(0, 6).map((c, idx) => {
                    const count = categoryDistribution[c.id] || 0;
                    const rawWidth = denominator > 0 ? (count / denominator) * 100 : 0;
                    const targetWidth = Math.min(100, Math.max(rawWidth, 0));
                    const percentage = Math.min(100, Math.round(targetWidth));
                    const displayWidth = barsAnimated ? targetWidth : 0;

                    return (
                      <div
                        key={c.id}
                        className="group/bar space-y-1.5 p-2 lg:px-2.5 lg:py-1.5 rounded-xl bg-[#FAF7F0] lg:bg-transparent border border-[#2EAF90]/15 lg:border-transparent lg:hover:bg-[#FAF7F0]/75 lg:hover:border-[#2EAF90]/20 transition-all duration-200"
                      >
                        <div className="flex items-center justify-between text-xs">
                          <span className="font-semibold text-[#0D3222] truncate pr-2">{c.name}</span>
                          <span className="text-[#2E5244] shrink-0 font-mono tabular-nums text-[10px] sm:text-[11px] font-semibold">
                            {count} {isIndonesian ? 'buku' : 'books'} ({percentage}%)
                          </span>
                        </div>
                        {/* Track 3D Cekung + Fill Bertahap + Shimmer Cahaya */}
                        <div
                          className="relative w-full bg-[#FAF7F0] h-2.5 rounded-full overflow-hidden border border-[#2EAF90]/20 shadow-[inset_0_2px_4px_rgba(13,50,34,0.14)]"
                          role="progressbar"
                          aria-valuenow={percentage}
                          aria-valuemin={0}
                          aria-valuemax={100}
                          aria-label={`${c.name}: ${percentage}%`}
                        >
                          <div
                            className="relative h-full rounded-full overflow-hidden bg-gradient-to-r from-[#0F4D3B] via-[#166554] to-[#2EAF90] shadow-[0_1px_6px_rgba(46,175,144,0.35),inset_0_1px_0_rgba(255,255,255,0.35)] transition-[width] duration-700 ease-out motion-reduce:transition-none"
                            style={{
                              width: `${displayWidth}%`,
                              transitionDelay: `${idx * 90}ms`
                            }}
                          >
                            {displayWidth > 0 && (
                              <span
                                aria-hidden="true"
                                className="animate-shimmer pointer-events-none absolute inset-y-0 left-0 w-2/3 bg-gradient-to-r from-transparent via-white/45 to-transparent motion-reduce:hidden"
                                style={{ animationDelay: `${idx * 200}ms` }}
                              />
                            )}
                          </div>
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
        <div className={`${mobilePanelTab === 'activity' ? 'flex' : 'hidden lg:flex'} p-4 lg:p-5 rounded-2xl bg-white border border-[#2EAF90]/25 shadow-[0_12px_26px_-14px_rgba(13,50,34,0.18),0_4px_0_0_rgba(22,101,84,0.12),inset_0_1px_0_0_rgba(255,255,255,0.18)] flex-col justify-between transition-shadow duration-200 hover:shadow-[0_16px_30px_-14px_rgba(13,50,34,0.22),0_4px_0_0_rgba(22,101,84,0.16),inset_0_1px_0_0_rgba(255,255,255,0.22)]`}>
          <div className="flex flex-col h-full">
            <div className="flex items-center justify-between pb-2.5 border-b border-gray-100 mb-3 shrink-0">
              <div className="flex items-center space-x-2">
                <div className="w-7 h-7 rounded-lg bg-[#166554]/10 border border-[#2EAF90]/25 shadow-[0_2px_0_0_rgba(22,101,84,0.14)] flex items-center justify-center text-[#166554] shrink-0">
                  <Activity className="w-3.5 h-3.5" />
                </div>
                <h3 className="font-bold text-xs sm:text-sm text-[#0D3222] font-serif">
                  {isIndonesian ? 'Riwayat Aktivitas Terakhir' : 'Recent Activity History'}
                </h3>
              </div>
              <button
                onClick={() => onNavigateToTab('activity')}
                className="text-xs font-semibold text-[#166554] hover:underline flex items-center space-x-0.5 cursor-pointer px-2 py-1 rounded-lg hover:bg-[#FAF7F0] transition-colors"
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
              <div className="space-y-2 flex-1">
                {recentActivities.slice(0, 4).map((a) => (
                  <div
                    key={a.id}
                    className="p-2.5 rounded-xl bg-[#FAF7F0]/75 border border-[#2EAF90]/20 shadow-[0_2px_0_0_rgba(22,101,84,0.08),inset_0_1px_0_0_rgba(255,255,255,0.25)] hover:-translate-y-0.5 hover:border-[#2EAF90]/45 hover:shadow-[0_8px_16px_-10px_rgba(13,50,34,0.22),0_3px_0_0_rgba(22,101,84,0.14)] transition-all duration-200 flex items-center justify-between text-xs motion-reduce:transform-none"
                  >
                    <div className="truncate mr-2">
                      <span className="font-bold text-[#166554] uppercase text-[9px] px-1.5 py-0.5 rounded-md bg-white mr-1.5 border border-[#2EAF90]/25 shadow-[0_1px_0_0_rgba(22,101,84,0.15)] inline-block">
                        {a.action}
                      </span>
                      <span className="font-medium text-[#0D3222]">{a.summary}</span>
                    </div>
                    <span className="text-[10px] text-gray-500 shrink-0 font-mono tabular-nums">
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
      {/* ===================================================================== */}
      <div
        className={`${
          mobilePanelTab === 'shelf3d' ? 'flex flex-1' : 'hidden lg:flex'
        } flex-col justify-between p-4 sm:p-6 lg:p-7 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/30 shadow-[0_14px_28px_-14px_rgba(13,50,34,0.18),0_4px_0_0_rgba(22,101,84,0.12),inset_0_1px_0_0_rgba(255,255,255,0.2)] shrink-0`}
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
              <span className="px-2 py-0.5 rounded-md bg-white border border-[#2EAF90]/25 text-[#166554] font-mono tabular-nums text-[10px] sm:text-xs font-bold">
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
                    coverUrl={shelfCoverUrls[book.id]}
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
