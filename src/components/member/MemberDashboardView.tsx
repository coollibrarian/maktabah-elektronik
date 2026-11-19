import React, { useState, useEffect, useMemo, useRef } from 'react';
import { 
  Flame, 
  Sparkles, 
  Award, 
  CheckCircle2, 
  BookOpen, 
  FileText, 
  Clock, 
  Calendar as CalendarIcon, 
  ChevronRight, 
  ChevronLeft,
  ShieldCheck, 
  Moon, 
  Crown, 
  Binary, 
  RotateCcw,
  Zap,
  BookmarkCheck,
  TrendingUp,
  Info,
  CreditCard,
  Lock,
  Compass,
  Layers
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { 
  readingStreakService, 
  UserStreakProfile, 
  MAKTABAH_MASTERY_TIERS, 
  MasteryTier,
  MaktabahHonorBadge,
  MARATIB_AL_QURRA_SYSTEM,
  DailyBookDetail
} from '../../services/readingStreakService';
import { catalogService } from '../../services/catalogService';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { Book } from '../../types/database';
import { dashboardService } from '../../services/dashboardService';
import { MemberCardModal } from '../common/MemberCardModal';
import { ReadingTimeReminder } from '../common/ReadingTimeReminder';
import { getSyncCachedCoverUrl } from '../common/BookCoverImage';
import {
  batchResolveBookCoverUrls,
  ensurePreloadedCoverUrl,
  getPreferBlobUrl,
  isImagePreloaded
} from '../../lib/mediaPreloadCache';
import { getMemberWarmupSnapshot, waitForActiveWarmup } from '../../services/sessionWarmupService';
import { useViewportVisibility } from '../../hooks/useViewportVisibility';

const DASHBOARD_CLOUD_SYNC_COOLDOWN_MS = 120_000;

// Components 3D Interaktif
import { Bookshelf3DCanvas } from '../3d/Bookshelf3DCanvas';
import { Interactive3DBook } from '../3d/Interactive3DBook';
import { Flame3DCanvas, StreakFlameMiniIcon } from '../3d/Flame3DCanvas';
import { Medallion3DCanvas } from '../3d/Medallion3DCanvas';
import { Stats3DCard } from '../3d/Stats3DCard';

interface ManuscriptBookCoverThumbProps {
  title: string;
  author?: string | null;
  ddcCode?: string | null;
  coverPath?: string | null;
  initialCoverUrl?: string | null;
  isCompleted?: boolean;
}

/**
 * Miniature 3D Hardcover Book Cover untuk daftar "Manuscripts Read"
 * Menampilkan sampul asli buku (jika ada cover_path) atau sampul hardcover klasik Maktabah
 * lengkap dengan lipatan punggung buku (spine crease) di kiri dan ketebalan lembaran halaman di kanan.
 */
function ManuscriptBookCoverThumb({
  title,
  author,
  ddcCode,
  coverPath,
  initialCoverUrl,
  isCompleted
}: ManuscriptBookCoverThumbProps) {
  const initialSync = getSyncCachedCoverUrl(coverPath);
  const initialPref = getPreferBlobUrl(initialCoverUrl);
  const initialReady =
    (initialSync && isImagePreloaded(initialSync) ? initialSync : null) ||
    (initialPref && isImagePreloaded(initialPref) ? initialPref : null);
  const [coverUrl, setCoverUrl] = useState<string | null>(initialReady);
  const [imgError, setImgError] = useState(false);
  const { ref: visibilityRef, isVisible } = useViewportVisibility<HTMLDivElement>({
    rootMargin: '160px',
    initiallyVisible: Boolean(initialReady)
  });

  useEffect(() => {
    setImgError(false);
    const cached = getSyncCachedCoverUrl(coverPath);
    if (cached && isImagePreloaded(cached)) {
      setCoverUrl(cached);
      return;
    }
    const pref = getPreferBlobUrl(initialCoverUrl);
    if (pref && isImagePreloaded(pref)) {
      setCoverUrl(pref);
      return;
    }
    if (!coverPath) {
      setCoverUrl(pref || null);
      return;
    }
    if (!isVisible) {
      return;
    }
    let mounted = true;
    ensurePreloadedCoverUrl(coverPath).then((url) => {
      if (mounted) setCoverUrl(url || pref || null);
    });
    return () => {
      mounted = false;
    };
  }, [coverPath, initialCoverUrl, isVisible]);

  return (
    <div
      ref={visibilityRef}
      className="relative w-12 h-[68px] sm:w-[52px] sm:h-[74px] shrink-0 select-none group-hover:-translate-y-0.5 transition-transform duration-300"
    >
      {/* Efek Ketebalan Kertas Kanan & Bawah (3D Book Page Block) */}
      <div
        className="absolute top-[2px] -right-[3.5px] bottom-[2px] w-[4px] rounded-r-[2px] pointer-events-none"
        style={{
          background:
            'repeating-linear-gradient(90deg, #FAF7F0 0px, #E6DFD1 1px, #FFFFFF 2px, #D6CFC0 3px)',
          boxShadow: '2px 2px 5px rgba(13, 50, 34, 0.25)'
        }}
      />
      <div
        className="absolute -bottom-[2.5px] left-[2px] right-0 h-[3px] rounded-b-[2px] pointer-events-none"
        style={{
          background: 'linear-gradient(180deg, #E6DFD1 0%, #CFC6B4 100%)',
          boxShadow: '0 3px 6px rgba(13, 50, 34, 0.22)'
        }}
      />

      {/* Muka Sampul Buku (Front Cover) */}
      <div
        className="relative w-full h-full overflow-hidden bg-[#0D3222] border border-[#0D3222]/40 shadow-md"
        style={{
          borderRadius: '2px 5px 5px 2px'
        }}
      >
        {coverUrl && !imgError ? (
          <img
            src={coverUrl}
            alt={title}
            onError={() => setImgError(true)}
            loading={isImagePreloaded(coverUrl) ? 'eager' : 'lazy'}
            decoding={isImagePreloaded(coverUrl) ? 'sync' : 'async'}
            className="w-full h-full object-cover select-none"
          />
        ) : (
          /* Sampul Hardcover Klasik Maktabah (Fallback Bentuk Buku) */
          <div
            className="w-full h-full p-1.5 flex flex-col justify-between text-white relative"
            style={{
              background:
                'linear-gradient(135deg, #2B2118 0%, #166554 54%, #0D3222 100%)'
            }}
          >
            <div className="absolute inset-[3px] border border-[#2EAF90]/40 rounded-[2px] pointer-events-none" />
            <div className="flex items-center justify-between z-10 px-0.5 pt-0.5">
              <span className="text-[5px] font-mono font-bold text-[#2EAF90] uppercase tracking-wider truncate max-w-[26px]">
                {author?.split(' ')[0] || 'KITAB'}
              </span>
              {ddcCode && (
                <span className="text-[5px] font-mono font-bold bg-black/35 text-amber-300 px-1 rounded-[2px]">
                  {ddcCode}
                </span>
              )}
            </div>
            <div className="my-auto text-center z-10 px-0.5">
              <div className="w-4 h-[1px] bg-[#2EAF90]/80 mx-auto mb-0.5" />
              <p className="text-[6.5px] font-bold font-serif text-[#FAF7F0] leading-[1.15] line-clamp-3 drop-shadow-2xs">
                {title}
              </p>
            </div>
            <div className="text-[4.5px] font-mono text-[#2EAF90]/80 text-center z-10 border-t border-[#2EAF90]/25 pt-0.5">
              MAKTABAH
            </div>
          </div>
        )}

        {/* Efek Engsel Punggung Buku Kiri (Book Spine Crease & Highlight) */}
        <div
          className="absolute inset-0 pointer-events-none"
          style={{
            background:
              'linear-gradient(90deg, rgba(0,0,0,0.42) 0%, rgba(255,255,255,0.22) 5%, rgba(0,0,0,0.15) 9%, transparent 16%)'
          }}
        />

        {/* Indikator Selesai 100% di Sudut Sampul */}
        {isCompleted && (
          <div className="absolute top-1 right-1 w-3.5 h-3.5 rounded-full bg-emerald-500 text-white flex items-center justify-center shadow-sm border border-white/80 z-20">
            <CheckCircle2 className="w-2.5 h-2.5" />
          </div>
        )}
      </div>
    </div>
  );
}

interface MemberDashboardViewProps {
  onReadBook: (book: Book, startPage?: number) => void;
  onNavigateDiscover: () => void;
}

export function MemberDashboardView({
  onReadBook,
  onNavigateDiscover
}: MemberDashboardViewProps) {
  const { user, profile: authProfile } = useAuth();
  const { t, isIndonesian } = useLanguage();

  const [streakProfile, setStreakProfile] = useState<UserStreakProfile>(() =>
    readingStreakService.getStreakProfile(user?.id)
  );
  const [userStats, setUserStats] = useState(() =>
    readingStreakService.getCalculatedUserStats(user?.id, readingProgressService.getAllProgress(user?.id))
  );
  const [libraryCount, setLibraryCount] = useState<number>(0);

  const initialWarm = getMemberWarmupSnapshot(user?.id);
  const [recentBooks, setRecentBooks] = useState<{ book: Book; progress: BookReadingProgress; coverUrl?: string | null }[]>([]);
  const [catalogBooks, setCatalogBooks] = useState<Book[]>(() => initialWarm?.allPublishedBooks || []);
  const [verifiedValidBookIds, setVerifiedValidBookIds] = useState<Set<string> | undefined>(() =>
    initialWarm?.publishedBookIds ? new Set(initialWarm.publishedBookIds) : undefined
  );
  const verifiedValidBookIdsRef = useRef<Set<string> | undefined>(verifiedValidBookIds);
  const lastCloudSyncAtRef = useRef<number>(0);
  const [loadingRecent, setLoadingRecent] = useState(!initialWarm);
  const [toastMessage, setToastMessage] = useState<string | null>(null);

  // State Lencana Kehormatan yang Dipilih untuk Fullscreen Showcase
  const [selectedHonorBadge, setSelectedHonorBadge] = useState<MaktabahHonorBadge | null>(null);

  // State Filter Durasi Statistik (1 hari, 1 minggu, 1 bulan, semua waktu)
  const [statsFilter, setStatsFilter] = useState<'1d' | '1w' | '1m' | 'all'>('all');

  // State & Variabel Kalender Bulanan Asli
  const [calendarMode, setCalendarMode] = useState<'monthly' | 'heatmap'>('monthly');
  const [selectedYear, setSelectedYear] = useState<number>(() => new Date().getFullYear());
  const [selectedMonth, setSelectedMonth] = useState<number>(() => new Date().getMonth());

  const monthNames = isIndonesian
    ? ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember']
    : ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];

  const [selectedCalendarDay, setSelectedCalendarDay] = useState<{
    dayName: string;
    dayNameEn: string;
    dateStr: string;
    dayNumber: number;
    minutes: number;
    pages: number;
    booksReadCount: number;
    isQualified: boolean;
    isTargetMet: boolean;
    isToday: boolean;
    isFuture: boolean;
    status: 'future' | 'qualified' | 'in_progress' | 'inactive';
    bookDetails?: DailyBookDetail[];
  } | null>(null);

  // State navigasi minggu (0 = minggu ini, -1 = minggu lalu, +1 = minggu depan)
  const [weekOffset, setWeekOffset] = useState<number>(0);

  const displayName = authProfile?.display_name || user?.email?.split('@')[0] || (isIndonesian ? 'Pemustaka' : 'Member');

  const weeklyCalendar = readingStreakService.getWeeklyCalendar(user?.id, weekOffset);
  const monthlyCalendar = readingStreakService.getMonthlyCalendarGrid(user?.id, selectedYear, selectedMonth);
  
  // 3 Lencana Kehormatan Maktabah (Maktabah Honors) — dikurasi dengan daftar buku aktif jika sudah terverifikasi
  const allUserProgress = readingProgressService.getAllProgress(user?.id);
  const maktabahHonors = readingStreakService.getMaktabahHonors(user?.id, allUserProgress, verifiedValidBookIds);
  const unlockedHonorsCount = maktabahHonors.filter(h => h.unlocked).length;

  // Kunci scroll body saat Modal Showcase Lencana terbuka
  useEffect(() => {
    if (selectedHonorBadge) {
      document.body.style.overflow = 'hidden';
      const handleKeyDown = (e: KeyboardEvent) => {
        if (e.key === 'Escape') {
          setSelectedHonorBadge(null);
        }
      };
      window.addEventListener('keydown', handleKeyDown);
      return () => {
        document.body.style.overflow = '';
        window.removeEventListener('keydown', handleKeyDown);
      };
    } else {
      document.body.style.overflow = '';
    }
  }, [selectedHonorBadge]);

  // Sinkronisasi otomatis status lencana ke Supabase jika login
  useEffect(() => {
    if (user?.id && user.id !== 'demo_user' && user.id !== 'default_user') {
      readingStreakService.syncAchievementsToSupabase(user.id, maktabahHonors).catch(() => {});
    }
  }, [user?.id, unlockedHonorsCount]);

  // Sinkronkan ref daftar ID buku aktif agar listener selalu memakai himpunan terbaru
  useEffect(() => {
    verifiedValidBookIdsRef.current = verifiedValidBookIds;
    if (verifiedValidBookIds) {
      const allProg = readingProgressService.getAllProgress(user?.id);
      setUserStats(readingStreakService.getCalculatedUserStats(user?.id, allProg, verifiedValidBookIds));
    }
  }, [verifiedValidBookIds, user?.id]);

  // Efek untuk memperbarui statistik membaca pengguna secara reaktif lintas perangkat (Mobile, Tablet, Laptop)
  useEffect(() => {
    readingStreakService.trackDailyLogin(user?.id);

    function refreshStats(validSetOverride?: Set<string>) {
      const effectiveValid =
        validSetOverride instanceof Set ? validSetOverride : verifiedValidBookIdsRef.current;
      const allProg = readingProgressService.getAllProgress(user?.id);
      const calculated = readingStreakService.getCalculatedUserStats(user?.id, allProg, effectiveValid);
      setUserStats(calculated);
      setStreakProfile(readingStreakService.recalculateStreak(user?.id));
    }

    function handleStatsEvent() {
      refreshStats();
    }

    function syncFromCloud(force = false) {
      if (!user?.id) return;
      const now = Date.now();
      if (!force && now - lastCloudSyncAtRef.current < DASHBOARD_CLOUD_SYNC_COOLDOWN_MS) {
        return;
      }
      lastCloudSyncAtRef.current = now;
      dashboardService.fetchDashboardUserStats(user.id).then(dashStats => {
        if (dashStats) {
          if (Array.isArray(dashStats.validBookIds)) {
            const validSet = new Set(dashStats.validBookIds);
            verifiedValidBookIdsRef.current = validSet;
            setVerifiedValidBookIds(validSet);
          }
          setUserStats(dashStats);
          setLibraryCount(dashStats.userLibraryCount);
          setStreakProfile(readingStreakService.recalculateStreak(user.id));
        }
      }).catch(() => {});
    }

    function handleFocus() {
      syncFromCloud(false);
    }

    function handleVisibilityChange() {
      if (typeof document !== 'undefined' && document.visibilityState === 'visible') {
        syncFromCloud(false);
      }
    }

    lastCloudSyncAtRef.current = 0;
    refreshStats();
    syncFromCloud(true);

    if (typeof window !== 'undefined') {
      window.addEventListener('maktabah:reading_progress_updated', handleStatsEvent);
      window.addEventListener('maktabah:streak_updated', handleStatsEvent);
      window.addEventListener('focus', handleFocus);
    }
    if (typeof document !== 'undefined') {
      document.addEventListener('visibilitychange', handleVisibilityChange);
    }

    return () => {
      if (typeof window !== 'undefined') {
        window.removeEventListener('maktabah:reading_progress_updated', handleStatsEvent);
        window.removeEventListener('maktabah:streak_updated', handleStatsEvent);
        window.removeEventListener('focus', handleFocus);
      }
      if (typeof document !== 'undefined') {
        document.removeEventListener('visibilitychange', handleVisibilityChange);
      }
    };
  }, [user?.id]);

  // Muat naskah yang sedang dibaca (Continue Reading) & perbarui saat progres lintas perangkat terhidrasi
  useEffect(() => {
    let isMounted = true;
    async function loadInprogressBooks() {
      const existingWarm = getMemberWarmupSnapshot(user?.id);
      if (!existingWarm) {
        setLoadingRecent(true);
      }
      try {
        if (user?.id) {
          await waitForActiveWarmup(user.id, 'member');
        }
        const warmAfter = getMemberWarmupSnapshot(user?.id);

        const allProgress = readingProgressService.getAllProgress(user?.id);
        const progressBookIds = Object.keys(allProgress).filter((id) => Boolean(allProgress[id]?.page > 1));

        let books: Book[] = [];
        let publishedIds: string[] = [];
        let idsErr: string | undefined;

        if (warmAfter && warmAfter.allPublishedBooks.length > 0) {
          books = [...warmAfter.allPublishedBooks];
          publishedIds = warmAfter.publishedBookIds;
          const warmIdSet = new Set(books.map((b) => b.id));
          const missingIds = progressBookIds.filter((id) => !warmIdSet.has(id));
          if (missingIds.length > 0) {
            const extraBooks = await catalogService.getBooksByIds(missingIds, { slim: true });
            books = books.concat(extraBooks);
          }
        } else {
          const [targetedBooks, idsRes] = await Promise.all([
            progressBookIds.length > 0
              ? catalogService.getBooksByIds(progressBookIds, { slim: true })
              : Promise.resolve([] as Book[]),
            catalogService.getPublishedBookIds()
          ]);
          books = targetedBooks;
          publishedIds = idsRes.ids;
          idsErr = idsRes.error;
        }

        if (isMounted) {
          setCatalogBooks(books);
          if (!idsErr && publishedIds.length > 0) {
            const nextValidSet = new Set(publishedIds);
            verifiedValidBookIdsRef.current = nextValidSet;
            setVerifiedValidBookIds(nextValidSet);
            if (user?.id) {
              const { updated } = readingStreakService.purgeDeletedBooks(user.id, nextValidSet);
              if (updated) {
                readingStreakService.syncCloudLiteracySnapshot(user.id).catch(() => {});
              }
            }
          }
        }
        const matchedBooks = books.filter((b) => {
          const prog = allProgress[b.id];
          return Boolean(prog && prog.page > 1);
        });

        // Batch resolve cover URLs untuk seluruh buku sedang dibaca sekaligus
        const missingCoverPaths = matchedBooks
          .map((b) => b.cover_path)
          .filter((p): p is string => Boolean(p && !getSyncCachedCoverUrl(p)));
        const resolvedMap = missingCoverPaths.length > 0
          ? await batchResolveBookCoverUrls(missingCoverPaths, { waitForPixels: false })
          : {};

        const inProgressItems: { book: Book; progress: BookReadingProgress; coverUrl?: string | null }[] = matchedBooks.map((b) => {
          const prog = allProgress[b.id];
          const signedCover = b.cover_path
            ? (getSyncCachedCoverUrl(b.cover_path) || resolvedMap[b.cover_path] || null)
            : null;
          return { book: b, progress: prog, coverUrl: signedCover };
        });

        inProgressItems.sort((a, b) => new Date(b.progress.updatedAt).getTime() - new Date(a.progress.updatedAt).getTime());
        if (isMounted) {
          setRecentBooks(inProgressItems.slice(0, 4));
        }
      } catch (err) {
        console.warn('Gagal memuat buku sedang dibaca:', err);
      } finally {
        if (isMounted) {
          setLoadingRecent(false);
        }
      }
    }

    loadInprogressBooks();

    if (typeof window !== 'undefined') {
      window.addEventListener('maktabah:reading_progress_updated', loadInprogressBooks);
    }
    return () => {
      isMounted = false;
      if (typeof window !== 'undefined') {
        window.removeEventListener('maktabah:reading_progress_updated', loadInprogressBooks);
      }
    };
  }, [user?.id]);

  const [isCardModalOpen, setIsCardModalOpen] = useState(false);
  const [showAllTiersModal, setShowAllTiersModal] = useState(false);
  const [selectedStatsCard, setSelectedStatsCard] = useState<'completed' | 'pages' | 'hours' | null>(null);
  const [mobileDashTab, setMobileDashTab] = useState<'streak' | 'honors' | 'bookshelf'>('streak');

  // Perhitungan Detik & Menit Membaca Hari Ini secara Presisi
  const todayDateStr = readingStreakService.getTodayDateStr();
  const allSummaries = readingStreakService.getDailySummaries(user?.id);
  const todaySummary = allSummaries[todayDateStr];
  const todaySeconds = todaySummary?.totalSeconds || ((todaySummary?.totalMinutes || 0) * 60) || ((userStats.todayMinutes || 0) * 60);
  const todayMinutes = Math.floor(todaySeconds / 60);
  const targetSeconds = 900; // Syarat minimal 15 menit = 900 detik untuk hari ini dan ke depannya
  const remainingSeconds = Math.max(0, targetSeconds - todaySeconds);
  const remMins = Math.floor(remainingSeconds / 60);
  const remSecs = remainingSeconds % 60;
  const timeStr = isIndonesian
    ? (remMins > 0 ? `${remMins} menit ${remSecs > 0 ? `${remSecs} detik` : ''}` : `${remSecs} detik`)
    : (remMins > 0 ? `${remMins} min${remMins !== 1 ? 's' : ''} ${remSecs > 0 ? `${remSecs} sec${remSecs !== 1 ? 's' : ''}` : ''}` : `${remSecs} seconds`);

  type FlameVisualState = 'inactive' | 'in_progress' | 'active';
  const flameState: FlameVisualState = (todaySeconds >= 900 || readingStreakService.isDayStreakIgnited(todaySummary, todayDateStr))
    ? 'active' 
    : todaySeconds > 0 
    ? 'in_progress' 
    : 'inactive';

  const deterministicStreak = readingStreakService.calculateDeterministicStreak(user?.id, allSummaries);
  const yesterdayStreak = deterministicStreak.yesterdayStreak;
  const currentStreak = deterministicStreak.currentStreak;
  const freezeRemaining = deterministicStreak.freezeRemaining;
  const compensationDaysUsed = deterministicStreak.compensationDaysUsed;
  const wasResetAfterGracePeriod = deterministicStreak.wasResetAfterGracePeriod;
  const currentTier = readingStreakService.getMasteryTier(currentStreak);
  const nextTier = readingStreakService.getNextMasteryTier(currentTier);
  const daysToNext = nextTier ? nextTier.minStreak - currentStreak : 0;
  const daysRemaining = daysToNext;
  const isMaxRank = currentTier.level === 6;
  const progressToNextTier = isMaxRank
    ? 100
    : Math.min(100, Math.round(((currentStreak - currentTier.minStreak) / Math.max(1, (nextTier ? nextTier.minStreak : currentTier.minStreak) - currentTier.minStreak)) * 100));
  const totalLoginDays = Math.max(streakProfile.totalLoginDays || 1, currentStreak, 1);

  // Rincian naskah per kartu Statistik Literasi (hanya mengakumulasi buku aktif/non-deleted)
  const statsBreakdown = useMemo(() => {
    return readingStreakService.getLiteracyStatsBreakdown(user?.id, statsFilter, allUserProgress, verifiedValidBookIds);
  }, [user?.id, statsFilter, allUserProgress, allSummaries, verifiedValidBookIds]);

  // Perhitungan Statistik Literasi Dinamis terkurasi langsung dari akumulasi aktivitas naskah aktif
  const filteredStats = useMemo(() => {
    const labelMap: Record<'1d' | '1w' | '1m' | 'all', string> = {
      '1d': isIndonesian ? 'Halaman baru & durasi hari ini (buku aktif)' : 'New pages & reading time today (active books)',
      '1w': isIndonesian ? 'Halaman baru & durasi 7 hari terakhir (buku aktif)' : 'New pages & reading time past 7 days (active books)',
      '1m': isIndonesian ? 'Halaman baru & durasi 30 hari terakhir (buku aktif)' : 'New pages & reading time past 30 days (active books)',
      all: isIndonesian ? 'Akumulasi seluruh aktivitas tersimpan (buku aktif)' : 'All saved reading history (active books)'
    };

    const completedBooks = statsBreakdown.completedBooks.length;
    const pageCount = statsBreakdown.pageProgressBooks.reduce(
      (acc, item) =>
        acc + (statsFilter !== 'all' ? (item.pagesReadInRange ?? item.currentPage ?? 0) : (item.currentPage || 0)),
      0
    );
    const totalSeconds = statsBreakdown.readingDurationBooks.reduce(
      (acc, item) => acc + (item.durationSeconds || 0),
      0
    );
    const hoursRead = Number((totalSeconds / 3600).toFixed(1));

    return {
      completedBooks,
      pageCount,
      hoursRead,
      label: labelMap[statsFilter] || ''
    };
  }, [statsBreakdown, statsFilter, isIndonesian]);

  return (
    <div className="w-full flex-1 flex flex-col justify-between gap-2 sm:gap-3.5 lg:gap-5 min-h-0 select-none">
      {/* Toast Notification */}
      {toastMessage && (
        <div className="fixed top-5 right-5 z-50 bg-[#0D3222] text-white border border-[#2EAF90]/40 px-4 py-3 rounded-xl shadow-lg font-semibold text-xs flex items-center space-x-2">
          <Sparkles className="w-4 h-4 text-[#2EAF90]" />
          <span>{toastMessage}</span>
        </div>
      )}

      {/* Automatic Reading Time Notification System */}
      <ReadingTimeReminder
        userId={user?.id}
        todaySeconds={todaySeconds}
        targetSeconds={900}
        onNavigateDiscover={onNavigateDiscover}
        isIndonesian={isIndonesian}
      />

      {/* 1. TOP BAR: COMPACT UNIFIED HEADER */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 bg-white p-3 sm:p-4 rounded-2xl border border-[#2EAF90]/20 shrink-0">
        <div className="flex items-center justify-between sm:justify-start gap-2 min-w-0">
          <div className="min-w-0">
            <h1 className="text-sm sm:text-base lg:text-lg font-bold text-[#0D3222] font-serif tracking-tight leading-snug truncate">
              {t('dashboardWelcomeBack')}, <span className="text-[#166554]">{displayName}</span>
            </h1>
            <p className="hidden sm:block text-[11px] text-[#2E5244] leading-tight mt-0.5 truncate">
              {t('dashboardWelcomeSubtitle')}
            </p>
          </div>
        </div>

        {/* Action Bar Right */}
        <div className="w-full sm:w-auto flex items-center justify-between sm:justify-end gap-2 shrink-0">
          {remainingSeconds > 0 ? (
            <button
              type="button"
              onClick={onNavigateDiscover}
              className="flex-1 sm:flex-initial justify-center py-1.5 px-3 rounded-xl bg-amber-50 hover:bg-amber-100 border border-amber-300 text-amber-950 font-semibold text-[11px] sm:text-xs transition-colors flex items-center space-x-1.5 cursor-pointer tabular-nums"
              title={isIndonesian ? `Kurang ${timeStr} untuk mengunci streak hari ini` : `Need ${timeStr} more for daily streak`}
            >
              <Clock className="w-3.5 h-3.5 text-amber-700 shrink-0" />
              <span className="hidden sm:inline">{isIndonesian ? `Target: Kurang ${timeStr}` : `Target: ${timeStr} left`}</span>
              <span className="sm:hidden">{isIndonesian ? `Target: ${remMins > 0 ? `${remMins}m` : `${remSecs}s`}` : `${remMins > 0 ? `${remMins}m` : `${remSecs}s`} left`}</span>
            </button>
          ) : (
            <span className="flex-1 sm:flex-initial justify-center py-1.5 px-2.5 rounded-xl bg-emerald-50 text-emerald-800 border border-emerald-200 font-semibold text-[11px] font-mono flex items-center space-x-1">
              <CheckCircle2 className="w-3.5 h-3.5 text-emerald-600 shrink-0" />
              <span className="hidden sm:inline">{isIndonesian ? 'Streak Hari Ini Terkunci' : 'Daily Streak Locked'}</span>
              <span className="sm:hidden">Streak OK</span>
            </span>
          )}

          <button
            type="button"
            onClick={() => setIsCardModalOpen(true)}
            className="flex-1 sm:flex-initial justify-center py-1.5 px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white font-semibold text-[11px] sm:text-xs transition-colors flex items-center space-x-1.5 cursor-pointer"
          >
            <CreditCard className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
            <span>{t('dashboardPrintCard')}</span>
          </button>
        </div>
      </div>

      {/* 2. MOBILE & TABLET SEGMENTED TAB BAR (< 1024px) */}
      <div className="lg:hidden grid grid-cols-3 gap-1.5 p-1 bg-white rounded-xl border border-[#2EAF90]/20 shrink-0">
        <button
          type="button"
          onClick={() => setMobileDashTab('streak')}
          className={`py-1.5 px-2 rounded-lg text-[11px] font-semibold flex items-center justify-center space-x-1.5 transition-colors cursor-pointer ${
            mobileDashTab === 'streak'
              ? 'bg-[#166554] text-white'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <StreakFlameMiniIcon state={flameState} size={18} />
          <span className="truncate">{isIndonesian ? 'Streak & Stat' : 'Streak & Stats'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileDashTab('honors')}
          className={`py-1.5 px-2 rounded-lg text-[11px] font-semibold flex items-center justify-center space-x-1.5 transition-colors cursor-pointer ${
            mobileDashTab === 'honors'
              ? 'bg-[#166554] text-white'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <Sparkles className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Pangkat & Lencana' : 'Rank & Honors'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileDashTab('bookshelf')}
          className={`py-1.5 px-2 rounded-lg text-[11px] font-semibold flex items-center justify-center space-x-1.5 transition-colors cursor-pointer ${
            mobileDashTab === 'bookshelf'
              ? 'bg-[#166554] text-white'
              : 'text-[#2E5244] hover:bg-[#FAF7F0]'
          }`}
        >
          <BookOpen className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Rak Buku 3D' : '3D Bookshelf'}</span>
        </button>
      </div>

      {/* 3. SECTION GRID: READING STREAK (3D FLAME) & MARATIB AL-QURRA' (3D RANK) */}
      <div className={`${mobileDashTab === 'bookshelf' ? 'hidden lg:grid' : 'flex-1 min-h-0 flex flex-col lg:grid'} lg:grid-cols-12 gap-3 lg:gap-4 items-stretch`}>
        {/* KOLOM KIRI (6 COLS): 3D READING STREAK & ETERNAL FLAME */}
        <div className={`${mobileDashTab === 'streak' ? 'flex-1 min-h-0 flex' : 'hidden lg:flex'} lg:col-span-6 bg-[#0D3222] rounded-2xl p-4 sm:p-5 text-white border border-[#2EAF90]/25 relative overflow-hidden space-y-3 flex-col justify-between`}>
          {/* Header Badge Atas Card */}
          <div className="flex items-center justify-between gap-2 relative z-10 text-[11px]">
            <div className="flex items-center space-x-1.5">
              {flameState === 'active' ? (
                <span className="px-2 py-0.5 rounded-md font-semibold bg-[#2EAF90]/15 text-[#2EAF90] border border-[#2EAF90]/35 flex items-center space-x-1.5">
                  <span className="w-1.5 h-1.5 rounded-full bg-amber-400" />
                  <span>{t('dashboardFlameActiveBadge')}</span>
                </span>
              ) : flameState === 'in_progress' ? (
                <span className="px-2 py-0.5 rounded-md font-semibold bg-amber-500/15 text-amber-300 border border-amber-500/35 flex items-center space-x-1.5">
                  <span className="w-1.5 h-1.5 rounded-full bg-amber-400" />
                  <span>{t('dashboardFlameWarmingBadge')}</span>
                </span>
              ) : (
                <span className="px-2 py-0.5 rounded-md font-semibold bg-white/5 text-stone-300 border border-white/15 flex items-center space-x-1.5">
                  <span className="w-1.5 h-1.5 rounded-full bg-stone-400" />
                  <span>{t('dashboardFlameInactiveBadge')}</span>
                </span>
              )}

              <span
                className={`px-2 py-0.5 rounded-md font-semibold border flex items-center space-x-1 font-mono tabular-nums text-[10px] ${
                  compensationDaysUsed > 0 && currentStreak > 0 && flameState !== 'active'
                    ? 'bg-amber-500/15 text-amber-300 border-amber-400/40'
                    : 'bg-emerald-500/15 text-emerald-300 border-emerald-500/35'
                }`}
                title={
                  isIndonesian
                    ? `Perlindungan kompensasi maksimal 2 hari (tersisa ${freezeRemaining} Freeze)`
                    : `Up to 2 days streak compensation protection (${freezeRemaining} Freeze left)`
                }
              >
                <ShieldCheck
                  className={`w-3 h-3 ${
                    compensationDaysUsed > 0 && currentStreak > 0 && flameState !== 'active'
                      ? 'text-amber-300'
                      : 'text-emerald-400'
                  }`}
                />
                <span>{freezeRemaining} Freeze</span>
              </span>
            </div>

            <span className="text-[10px] font-mono text-[#2EAF90]/90">
              WIB (Asia/Jakarta)
            </span>
          </div>

          {/* Streak Counter & 3D Eternal Flame */}
          <div className="flex items-center justify-between gap-4 relative z-10 pt-0.5 pb-0.5">
            <div className="space-y-1">
              <div className="flex items-baseline space-x-2">
                <span className="text-4xl sm:text-5xl font-extrabold font-mono text-amber-400 tracking-tight drop-shadow-md">
                  {currentStreak}
                </span>
                <span className="text-xl sm:text-2xl font-bold text-amber-200 font-serif">{t('dashboardDaysStreakUnit')}</span>
              </div>

              <div className="flex items-center space-x-1.5 text-xs text-stone-300">
                <img
                  src={currentTier.logoUrl}
                  alt={currentTier.title}
                  className="w-5 h-5 object-contain shrink-0 drop-shadow-xs"
                />
                <span className="font-bold text-white">{currentTier.title}</span>
                <span className="text-stone-400">&bull;</span>
                <span className="text-amber-200/90 font-mono text-[11px]">
                  {t('dashboardAttendanceDay').replace('{day}', String(totalLoginDays))}
                </span>
              </div>

              {flameState === 'active' ? (
                <span className="text-[10px] font-bold text-emerald-300 flex items-center gap-1">
                  🔥 {t('dashboardTorchIgnitedBonus')}
                </span>
              ) : compensationDaysUsed > 0 && currentStreak > 0 ? (
                <span className="text-[10px] text-amber-300 flex items-center gap-1">
                  🛡️{' '}
                  {freezeRemaining > 0
                    ? t('dashboardStreakCompensationActive')
                        .replace('{remaining}', String(freezeRemaining))
                        .replace('{streak}', String(yesterdayStreak + 1))
                    : t('dashboardStreakCompensationLastDay')}
                </span>
              ) : wasResetAfterGracePeriod ? (
                <span className="text-[10px] text-stone-300 flex items-center gap-1">
                  ↺ {t('dashboardStreakResetNotice')}
                </span>
              ) : (
                <span className="text-[10px] text-amber-200/90 flex items-center gap-1">
                  ✨ {t('dashboardTorchCountdownNote').replace('{streak}', String(yesterdayStreak + 1))}
                </span>
              )}
            </div>

            {/* 3D Flame Object (Tanpa Bungkus Kotak, Efek Terbakar Hidup / Padam) */}
            <div className="flex flex-col items-center justify-center shrink-0 -my-2">
              <Flame3DCanvas
                isActive={flameState === 'active'}
                intensity={flameState}
                size={132}
              />
            </div>
          </div>

          {/* Target 15 Menit Membaca Progress Bar */}
          <div className="p-3 rounded-2xl bg-black/35 border border-[#2EAF90]/25 space-y-1.5 shadow-inner relative z-10">
            <div className="flex items-center justify-between text-xs">
              <span className="font-semibold text-stone-200 text-[11px]">{t('dashboardDailyStreakRequirement')}</span>
              <span className="font-mono font-bold text-amber-300 text-[11px]">
                {todayMinutes} / 15 {isIndonesian ? 'mnt' : 'min'} ({Math.min(100, Math.round((todaySeconds / 900) * 100))}%)
              </span>
            </div>

            <div className="w-full bg-stone-900 h-2 rounded-full overflow-hidden border border-amber-900/40">
              <div 
                className={`h-full rounded-full transition-all duration-500 shadow-sm ${
                  flameState === 'active' 
                    ? 'bg-gradient-to-r from-amber-400 to-emerald-400' 
                    : flameState === 'in_progress'
                    ? 'bg-gradient-to-r from-amber-600 to-amber-400'
                    : 'bg-stone-700'
                }`}
                style={{ width: `${Math.min(100, Math.round((todaySeconds / 900) * 100))}%` }}
              />
            </div>
          </div>

          {/* Kalender Api Mingguan */}
          <div className="relative z-10 pt-0.5">
            <div className="flex items-center justify-between mb-1.5">
              <span className="text-[9px] font-mono font-bold tracking-wider text-amber-200/90 uppercase">
                {t('dashboardWeeklyFlameCalendar')}
              </span>
              <div className="flex items-center space-x-1 text-xs">
                <button
                  onClick={() => setWeekOffset(prev => prev - 1)}
                  className="p-1 rounded-lg bg-black/40 hover:bg-black/70 border border-white/10 text-stone-300 hover:text-white transition-all cursor-pointer"
                >
                  <ChevronLeft className="w-3 h-3" />
                </button>
                {weekOffset !== 0 && (
                  <button
                    onClick={() => setWeekOffset(0)}
                    className="px-2 py-0.5 rounded-lg bg-amber-500/20 hover:bg-amber-500/30 border border-amber-400/40 text-[9px] font-bold text-amber-300 transition-all cursor-pointer"
                  >
                    {isIndonesian ? 'Minggu Ini' : 'This Week'}
                  </button>
                )}
                <button
                  onClick={() => setWeekOffset(prev => prev + 1)}
                  className="p-1 rounded-lg bg-black/40 hover:bg-black/70 border border-white/10 text-stone-300 hover:text-white transition-all cursor-pointer"
                >
                  <ChevronRight className="w-3 h-3" />
                </button>
              </div>
            </div>

            <div className="grid grid-cols-7 gap-1.5">
              {weeklyCalendar.map((item, idx) => {
                const isClickable = item.status !== 'future';
                return (
                  <button
                    key={idx}
                    type="button"
                    onClick={() => {
                      if (isClickable) {
                        const details = readingStreakService.getBookDetailsForDate(user?.id, item.dateStr, verifiedValidBookIds);
                        setSelectedCalendarDay({
                          ...item,
                          booksReadCount: details.length,
                          bookDetails: details
                        });
                      }
                    }}
                    disabled={!isClickable}
                    className={`p-1 rounded-xl border text-center transition-colors flex flex-col items-center justify-between min-h-[58px] ${
                      item.isToday ? 'ring-1 ring-amber-400' : ''
                    } ${
                      item.status === 'future'
                        ? 'bg-black/10 border-white/5 text-stone-600 cursor-default opacity-50'
                        : item.status === 'qualified'
                        ? 'bg-emerald-950/60 border-emerald-500/50 text-emerald-200 hover:border-emerald-400 cursor-pointer'
                        : item.status === 'in_progress'
                        ? 'bg-amber-950/40 border-amber-500/50 text-amber-200 hover:border-amber-400 cursor-pointer'
                        : 'bg-black/30 border-white/10 text-stone-400 hover:bg-black/50 cursor-pointer'
                    }`}
                  >
                    <span className="text-[8px] font-mono font-bold uppercase">{isIndonesian ? item.dayName : item.dayNameEn}</span>
                    <span className="text-[8px] text-stone-400 font-mono tabular-nums -mt-1">{item.dayNumber}</span>
                    <div className="my-0.5 flex items-center justify-center">
                      {item.status === 'qualified' ? (
                        <StreakFlameMiniIcon state="active" size={22} />
                      ) : item.status === 'in_progress' ? (
                        <StreakFlameMiniIcon state="in_progress" size={20} />
                      ) : item.status === 'future' ? (
                        <Sparkles className="w-3 h-3 text-stone-600" />
                      ) : (
                        <StreakFlameMiniIcon state="inactive" size={18} />
                      )}
                    </div>
                    <span className="text-[8px] font-mono tabular-nums font-semibold">
                      {item.status === 'future' ? '-' : `${item.minutes}m`}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>
        </div>

        {/* KOLOM KANAN (6 COLS): 3D MARATIB AL-QURRA' RANK & MAKTABAH HONORS */}
        <div className={`${mobileDashTab === 'honors' ? 'flex-1 min-h-0 flex' : 'hidden lg:flex'} lg:col-span-6 bg-[#133D2B] rounded-2xl p-4 sm:p-5 border border-[#2EAF90]/25 text-white relative overflow-hidden flex-col justify-between gap-3`}>
          {/* 1. Header Maqam & Emblem Gelar Literasi */}
          <div className="relative z-10 space-y-2.5">
            <div className="flex items-start justify-between gap-2.5">
              <div className="flex items-center gap-3 min-w-0">
                {/* Emblem Logo Pangkat Maratib Al-Qurra' */}
                <div className="relative w-14 h-14 sm:w-16 sm:h-16 flex items-center justify-center shrink-0">
                  <img
                    src={currentTier.logoUrl}
                    alt={`Level ${currentTier.level} - ${currentTier.title}`}
                    className="w-full h-full object-contain relative z-10"
                  />
                  <span className="absolute -bottom-1 px-1.5 py-0.2 rounded-full bg-[#0D3222] border border-[#2EAF90]/50 text-[8px] font-mono font-bold text-[#2EAF90] z-20 tabular-nums">
                    LV.{currentTier.level}
                  </span>
                </div>

                <div className="min-w-0">
                  <div className="flex items-center gap-1.5 flex-wrap">
                    <span className="text-[10px] font-mono font-bold tracking-wider text-[#2EAF90] uppercase">
                      MARATIB AL-QURRA' (LEVEL {currentTier.level}/6)
                    </span>
                    <span className="text-[10px] font-mono text-amber-200/90 px-1.5 py-0.2 rounded bg-black/25 border border-[#2EAF90]/25">
                      {currentTier.titleEn}
                    </span>
                  </div>
                  <h3 className="text-sm sm:text-base font-bold font-serif leading-tight text-white truncate mt-0.5">
                    {currentTier.title}
                  </h3>
                  <span className="text-[11px] sm:text-xs text-amber-200/90 font-serif italic block truncate">
                    {currentTier.meaning}
                  </span>
                </div>
              </div>

              <button
                type="button"
                onClick={() => setShowAllTiersModal(true)}
                className="px-2.5 py-1.5 rounded-xl bg-[#2EAF90]/20 hover:bg-[#2EAF90]/30 text-[#2EAF90] border border-[#2EAF90]/45 text-[11px] font-bold transition-all cursor-pointer flex items-center space-x-1 shadow-2xs shrink-0 whitespace-nowrap"
              >
                <span>{isIndonesian ? '6 Tingkatan' : '6 Tiers'}</span>
                <ChevronRight className="w-3.5 h-3.5" />
              </button>
            </div>

            {/* 2. Progress Bar Menuju Maqam Berikutnya + Ringkasan 3 Metrik Maqam */}
            <div className="p-2.5 sm:p-3 rounded-2xl bg-[#0A2318]/85 border border-[#2EAF90]/30 space-y-2 shadow-inner">
              <div className="flex items-center justify-between gap-2 text-[10px] sm:text-[11px] text-stone-200 font-mono">
                <span className="truncate">{isIndonesian ? currentTier.description : currentTier.descriptionEn}</span>
                <span className="font-bold text-[#2EAF90] shrink-0">
                  {isMaxRank ? 'PUNCAK MAQAM' : `${daysRemaining} ${isIndonesian ? 'hari lagi' : 'days left'}`}
                </span>
              </div>

              <div className="w-full bg-[#071911] h-2 rounded-full overflow-hidden border border-[#2EAF90]/30 p-0.5">
                <div
                  className="bg-gradient-to-r from-amber-500 via-[#2EAF90] to-emerald-400 h-full rounded-full transition-all duration-500"
                  style={{ width: `${Math.max(6, progressToNextTier)}%` }}
                />
              </div>

              {/* 3 Pilar Metrik Maqam Pemustaka */}
              <div className="grid grid-cols-3 gap-1.5 pt-1 border-t border-white/10 text-center">
                <div className="px-2 py-1 rounded-xl bg-black/25 border border-white/5">
                  <span className="text-[8px] sm:text-[9px] font-mono text-stone-400 uppercase block">
                    {isIndonesian ? 'Poin Literasi' : 'Literacy XP'}
                  </span>
                  <span className="text-[11px] sm:text-xs font-mono font-bold text-amber-300 tabular-nums">
                    {streakProfile.xpPoints || 0} XP
                  </span>
                </div>
                <div className="px-2 py-1 rounded-xl bg-black/25 border border-white/5">
                  <span className="text-[8px] sm:text-[9px] font-mono text-stone-400 uppercase block">
                    {isIndonesian ? 'Rekor Streak' : 'Best Streak'}
                  </span>
                  <span className="text-[11px] sm:text-xs font-mono font-bold text-emerald-300 tabular-nums">
                    {Math.max(streakProfile.longestStreak || 0, currentStreak)} {isIndonesian ? 'Hari' : 'Days'}
                  </span>
                </div>
                <div className="px-2 py-1 rounded-xl bg-black/25 border border-white/5">
                  <span className="text-[8px] sm:text-[9px] font-mono text-stone-400 uppercase block">
                    {isIndonesian ? 'Target Maqam' : 'Next Rank'}
                  </span>
                  <span className="text-[11px] sm:text-xs font-mono font-bold text-[#2EAF90] truncate block tabular-nums">
                    {nextTier ? `${currentStreak}/${nextTier.minStreak} ${isIndonesian ? 'Hr' : 'D'}` : 'MAX'}
                  </span>
                </div>
              </div>
            </div>

            {/* 3. Peta Jalur 6 Maqam Maratib Al-Qurra' (Mengisi Ruang Tengah Secara Fungsional & Proporsional) */}
            <div className="space-y-1.5">
              <div className="flex items-center justify-between">
                <span className="text-[9px] sm:text-[10px] font-mono font-bold text-amber-200/90 tracking-wider uppercase">
                  {isIndonesian ? 'PETA PERJALANAN 6 MAQAM' : '6-TIER MASTERY ROADMAP'}
                </span>
                <span className="text-[9px] font-mono text-stone-300">
                  {isIndonesian ? 'Klik untuk detail' : 'Tap for details'}
                </span>
              </div>

              <div className="grid grid-cols-6 gap-1 sm:gap-1.5">
                {MAKTABAH_MASTERY_TIERS.map((tier) => {
                  const isCurrent = tier.level === currentTier.level;
                  const isPassed = currentStreak >= tier.minStreak;
                  return (
                    <button
                      key={tier.level}
                      type="button"
                      onClick={() => setShowAllTiersModal(true)}
                      className={`p-1 sm:p-1.5 rounded-xl border text-center transition-all cursor-pointer flex flex-col items-center justify-between min-h-[64px] sm:min-h-[68px] ${
                        isCurrent
                          ? 'bg-[#2EAF90]/25 border-[#2EAF90] text-white ring-1 ring-[#2EAF90]/60 shadow-sm'
                          : isPassed
                          ? 'bg-emerald-950/70 border-emerald-400/40 text-emerald-200 hover:border-emerald-300'
                          : 'bg-black/25 border-white/10 text-stone-400 hover:bg-black/40 hover:text-stone-200'
                      }`}
                      title={`${tier.title} (${tier.meaning}) — Minimal ${tier.minStreak} Hari Streak`}
                    >
                      <span className="text-[8px] font-mono font-bold uppercase text-[#2EAF90]">
                        Lv.{tier.level}
                      </span>
                      <img
                        src={tier.logoUrl}
                        alt={`Level ${tier.level} - ${tier.title}`}
                        className={`w-8 h-8 sm:w-9 sm:h-9 object-contain my-0.5 transition-transform duration-300 ${
                          isCurrent
                            ? 'scale-110 drop-shadow-[0_2px_6px_rgba(46,175,144,0.5)]'
                            : isPassed
                            ? 'drop-shadow-xs'
                            : 'opacity-60 grayscale-[35%]'
                        }`}
                      />
                      <span className="text-[8px] font-mono font-semibold tabular-nums">
                        {tier.minStreak}h
                      </span>
                    </button>
                  );
                })}
              </div>
            </div>
          </div>

          {/* 4. Maktabah Honors 3 Badges (3D Medallions) */}
          <div className="relative z-10 pt-2 border-t border-white/10 space-y-1.5 sm:space-y-2">
            <div className="flex items-center justify-between">
              <span className="text-[10px] sm:text-[11px] font-mono font-bold text-[#2EAF90] tracking-wider uppercase">
                {isIndonesian ? 'MAKTABAH HONORS (3 LENCANA)' : 'MAKTABAH HONORS (3 BADGES)'}
              </span>
              <span className="text-[10px] text-stone-300 font-mono tabular-nums">
                {unlockedHonorsCount} / 3 {isIndonesian ? 'Terbuka' : 'Unlocked'}
              </span>
            </div>

            <div className="grid grid-cols-3 gap-2">
              {maktabahHonors.map((badge) => (
                <div
                  key={badge.id}
                  onClick={() => setSelectedHonorBadge(badge)}
                  className={`p-2 rounded-xl border transition-colors duration-150 cursor-pointer flex flex-col items-center text-center space-y-1 ${
                    badge.unlocked
                      ? 'bg-[#0D3222] border-[#2EAF90]/50 hover:border-[#2EAF90]'
                      : 'bg-black/25 border-white/10 opacity-70 hover:opacity-90'
                  }`}
                >
                  <Medallion3DCanvas 
                    unlocked={badge.unlocked} 
                    color={badge.badgeColor} 
                    size={46} 
                    iconSymbol={badge.icon} 
                    badgeId={badge.id}
                    title={badge.title}
                  />
                  <span className="text-[10px] sm:text-[11px] font-bold font-serif leading-tight text-white block line-clamp-1">
                    {badge.title}
                  </span>
                  <span className="text-[9px] font-mono text-[#2EAF90]">
                    {badge.unlocked ? (isIndonesian ? 'Terbuka' : 'Unlocked') : (isIndonesian ? 'Terkunci' : 'Locked')}
                  </span>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>

      {/* 4. SECTION: LITERACY STATISTICS WITH 3D DATA OBJECTS */}
      <div className={`${mobileDashTab === 'streak' ? 'block' : 'hidden lg:block'} bg-white rounded-2xl p-3.5 sm:p-4 lg:p-5 border border-[#2EAF90]/20 space-y-3 shrink-0`}>
        <div className="flex items-center justify-between gap-2">
          <div className="flex items-center space-x-2.5">
            <div className="p-2 rounded-xl bg-[#166554] text-[#2EAF90]">
              <TrendingUp className="w-4 h-4" />
            </div>
            <div>
              <h3 className="text-xs sm:text-sm font-bold font-serif text-[#0D3222] uppercase tracking-wider">
                {isIndonesian ? 'Statistik Literasi' : 'Literacy Statistics'}
              </h3>
              <p className="hidden sm:block text-[10px] lg:text-[11px] text-[#2E5244]">
                {filteredStats.label}
              </p>
            </div>
          </div>

          <select
            value={statsFilter}
            onChange={(e) => setStatsFilter(e.target.value as '1d' | '1w' | '1m' | 'all')}
            className="py-1.5 px-3 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25 text-[11px] sm:text-xs font-semibold text-[#0D3222] focus:outline-none focus:border-[#166554] cursor-pointer"
          >
            <option value="1d">{t('dashboardFilterToday')}</option>
            <option value="1w">{t('dashboardFilterThisWeek')}</option>
            <option value="1m">{t('dashboardFilterThisMonth')}</option>
            <option value="all">{t('dashboardFilterAllTime')}</option>
          </select>
        </div>

        <div className="grid grid-cols-3 gap-2 sm:gap-3">
          <Stats3DCard 
            title={t('dashboardStatCompletedBooks')}
            value={filteredStats.completedBooks}
            iconType="completed"
            colorGradient="from-[#166554] to-[#0D3222]"
            accentBorder="border-[#166554]/30"
            sublabel={t('statsCompletedSub')}
            onClick={() => setSelectedStatsCard('completed')}
            isActive={selectedStatsCard === 'completed'}
            actionHint={isIndonesian ? 'Lihat buku selesai' : 'View finished'}
          />

          <Stats3DCard 
            title={t('dashboardStatTotalPages')}
            value={filteredStats.pageCount}
            iconType="pages"
            colorGradient="from-amber-700 to-amber-900"
            accentBorder="border-amber-700/30"
            sublabel={t('statsPagesSub')}
            onClick={() => setSelectedStatsCard('pages')}
            isActive={selectedStatsCard === 'pages'}
            actionHint={isIndonesian ? 'Cek halaman buku' : 'Inspect pages'}
          />

          <Stats3DCard 
            title={t('dashboardStatHoursRead')}
            value={`${filteredStats.hoursRead} ${isIndonesian ? 'jam' : 'hrs'}`}
            iconType="hours"
            colorGradient="from-sky-700 to-sky-900"
            accentBorder="border-sky-700/30"
            sublabel={t('statsHoursSub')}
            onClick={() => setSelectedStatsCard('hours')}
            isActive={selectedStatsCard === 'hours'}
            actionHint={isIndonesian ? 'Inspek durasi buku' : 'Inspect duration'}
          />
        </div>
      </div>

      {/* 5. SECTION: RAK BUKU 3D INTERAKTIF */}
      <div className={`${mobileDashTab === 'bookshelf' ? 'flex-1 min-h-0 flex flex-col' : 'hidden lg:block'}`}>
        <Bookshelf3DCanvas
          recentBooks={recentBooks}
          onReadBook={(b, page) => onReadBook(b, page)}
          onNavigateDiscover={onNavigateDiscover}
          loading={loadingRecent}
        />
      </div>

      {/* 6. MODALS */}

      {/* Modal Inspeksi Mendalam Statistik Literasi (Buku Selesai, Halaman Saat Ini, & Durasi Membaca) */}
      {selectedStatsCard && (() => {
        const activeItems =
          selectedStatsCard === 'completed'
            ? statsBreakdown.completedBooks
            : selectedStatsCard === 'pages'
            ? statsBreakdown.pageProgressBooks
            : statsBreakdown.readingDurationBooks;

        const maxDurationSecs = Math.max(
          60,
          ...statsBreakdown.readingDurationBooks.map((item) => item.durationSeconds || 0)
        );

        const periodTitleId =
          statsFilter === '1d'
            ? 'Hari Ini'
            : statsFilter === '1w'
            ? '7 Hari Terakhir'
            : '30 Hari Terakhir';
        const periodTitleEn =
          statsFilter === '1d'
            ? 'Today'
            : statsFilter === '1w'
            ? 'Past 7 Days'
            : 'Past 30 Days';

        const headerTitle =
          selectedStatsCard === 'completed'
            ? (isIndonesian ? 'Inspeksi Naskah Selesai (100%)' : 'Completed Manuscripts Inspection')
            : selectedStatsCard === 'pages'
            ? statsFilter !== 'all'
              ? (isIndonesian ? `Inspeksi Halaman Baru ${periodTitleId} per Buku` : `New Pages Read (${periodTitleEn}) per Book`)
              : (isIndonesian ? 'Inspeksi Halaman Saat Ini per Buku' : 'Current Page Progress per Book')
            : (isIndonesian ? 'Inspeksi Durasi Membaca per Buku' : 'Reading Duration per Manuscript');

        const headerDesc =
          selectedStatsCard === 'completed'
            ? (isIndonesian
                ? 'Daftar buku yang telah Anda tuntaskan hingga halaman terakhir (100%). Klik buku untuk membuka kembali.'
                : 'Books you have completed to the final page (100%). Click any book to open.')
            : selectedStatsCard === 'pages'
            ? statsFilter !== 'all'
              ? (isIndonesian
                  ? `Menghitung selisih halaman baru yang dibuka pada ${periodTitleId.toLowerCase()} dibanding halaman tertinggi sebelumnya (mundur atau baca ulang dari awal tidak dihitung).`
                  : `Counts net new pages opened in the ${periodTitleEn.toLowerCase()} beyond your prior highest page (backtracking or re-reading from the start is excluded).`)
              : (isIndonesian
                  ? 'Menampilkan sampul buku beserta posisi halaman terakhir yang sedang Anda baca saat ini.'
                  : 'Displays book covers and your current active page position for each manuscript.')
            : (isIndonesian
                ? 'Menampilkan sampul buku beserta akumulasi waktu baca (jam & menit) pada setiap naskah.'
                : 'Displays book covers and accumulated reading duration (hours & minutes) per manuscript.');

        return (
          <div
            className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/60 overscroll-contain"
            onClick={() => setSelectedStatsCard(null)}
            role="dialog"
            aria-modal="true"
            aria-label={headerTitle}
          >
            <div
              className="bg-white rounded-2xl sm:rounded-3xl max-w-xl w-full p-4 sm:p-6 shadow-xl border border-[#2EAF90]/25 space-y-4 relative max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain flex flex-col"
              onClick={(e) => e.stopPropagation()}
            >
              {/* Header Modal + Filter Rentang Waktu */}
              <div className="flex items-start justify-between gap-3 pb-3 border-b border-gray-200 shrink-0">
                <div className="flex items-start space-x-2.5 min-w-0">
                  <div
                    className={`p-2.5 rounded-xl text-white shrink-0 ${
                      selectedStatsCard === 'completed'
                        ? 'bg-[#166554]'
                        : selectedStatsCard === 'pages'
                        ? 'bg-amber-800'
                        : 'bg-sky-800'
                    }`}
                  >
                    {selectedStatsCard === 'completed' && <BookmarkCheck className="w-4 h-4 sm:w-5 sm:h-5" />}
                    {selectedStatsCard === 'pages' && <FileText className="w-4 h-4 sm:w-5 sm:h-5" />}
                    {selectedStatsCard === 'hours' && <Clock className="w-4 h-4 sm:w-5 sm:h-5" />}
                  </div>
                  <div className="min-w-0">
                    <h3 className="text-sm sm:text-base font-bold text-[#0D3222] font-serif leading-snug">
                      {headerTitle}
                    </h3>
                    <p className="text-[11px] text-[#2E5244] leading-relaxed mt-0.5">
                      {headerDesc}
                    </p>
                  </div>
                </div>

                <button
                  type="button"
                  onClick={() => setSelectedStatsCard(null)}
                  className="w-7 h-7 rounded-full bg-gray-100 hover:bg-gray-200 flex items-center justify-center text-gray-500 hover:text-gray-800 text-xs font-bold transition-colors cursor-pointer shrink-0"
                  aria-label={isIndonesian ? 'Tutup' : 'Close'}
                >
                  ✕
                </button>
              </div>

              {/* Tab Navigasi 3 Kartu Statistik + Filter Waktu */}
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 shrink-0">
                <div className="grid grid-cols-3 gap-1 p-1 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/30 flex-1">
                  <button
                    type="button"
                    onClick={() => setSelectedStatsCard('completed')}
                    className={`py-1.5 px-2 rounded-lg text-[11px] font-bold flex items-center justify-center gap-1 transition-all cursor-pointer ${
                      selectedStatsCard === 'completed'
                        ? 'bg-[#166554] text-[#2EAF90] shadow-2xs'
                        : 'text-[#2E5244] hover:text-[#166554]'
                    }`}
                  >
                    <BookmarkCheck className="w-3.5 h-3.5 shrink-0" />
                    <span className="truncate">{isIndonesian ? 'Buku Selesai' : 'Finished'}</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setSelectedStatsCard('pages')}
                    className={`py-1.5 px-2 rounded-lg text-[11px] font-bold flex items-center justify-center gap-1 transition-all cursor-pointer ${
                      selectedStatsCard === 'pages'
                        ? 'bg-amber-800 text-amber-100 shadow-2xs'
                        : 'text-[#2E5244] hover:text-amber-900'
                    }`}
                  >
                    <FileText className="w-3.5 h-3.5 shrink-0" />
                    <span className="truncate">{isIndonesian ? 'Total Halaman' : 'Pages'}</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setSelectedStatsCard('hours')}
                    className={`py-1.5 px-2 rounded-lg text-[11px] font-bold flex items-center justify-center gap-1 transition-all cursor-pointer ${
                      selectedStatsCard === 'hours'
                        ? 'bg-sky-800 text-sky-100 shadow-2xs'
                        : 'text-[#2E5244] hover:text-sky-900'
                    }`}
                  >
                    <Clock className="w-3.5 h-3.5 shrink-0" />
                    <span className="truncate">{isIndonesian ? 'Durasi Baca' : 'Reading Time'}</span>
                  </button>
                </div>

                <select
                  aria-label={isIndonesian ? 'Filter rentang waktu statistik' : 'Filter statistics period'}
                  value={statsFilter}
                  onChange={(e) => setStatsFilter(e.target.value as '1d' | '1w' | '1m' | 'all')}
                  className="py-1.5 px-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/40 text-[11px] font-bold text-[#166554] focus:outline-none cursor-pointer shrink-0"
                >
                  <option value="1d">{t('dashboardFilterToday')}</option>
                  <option value="1w">{t('dashboardFilterThisWeek')}</option>
                  <option value="1m">{t('dashboardFilterThisMonth')}</option>
                  <option value="all">{t('dashboardFilterAllTime')}</option>
                </select>
              </div>

              {/* Ringkasan Banner Angka Kartu Aktif */}
              <div className="p-3 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/30 flex items-center justify-between gap-3 shrink-0">
                <div className="space-y-0.5">
                  <span className="text-[10px] font-mono font-bold uppercase tracking-wider text-[#2E5244] block">
                    {selectedStatsCard === 'completed'
                      ? t('dashboardStatCompletedBooks')
                      : selectedStatsCard === 'pages'
                      ? t('dashboardStatTotalPages')
                      : t('dashboardStatHoursRead')}
                  </span>
                  <span className="text-lg sm:text-xl font-extrabold font-serif text-[#166554]">
                    {selectedStatsCard === 'completed'
                      ? `${filteredStats.completedBooks} ${isIndonesian ? 'Buku Tamat' : 'Completed Books'}`
                      : selectedStatsCard === 'pages'
                      ? `${filteredStats.pageCount} ${
                          statsFilter === '1d'
                            ? (isIndonesian ? 'Halaman Baru Hari Ini' : 'New Pages Today')
                            : statsFilter === '1w'
                            ? (isIndonesian ? 'Halaman Baru 7 Hari' : 'New Pages (7d)')
                            : statsFilter === '1m'
                            ? (isIndonesian ? 'Halaman Baru 30 Hari' : 'New Pages (30d)')
                            : (isIndonesian ? 'Halaman Tercatat' : 'Pages Recorded')
                        }`
                      : `${filteredStats.hoursRead} ${isIndonesian ? 'Jam Membaca' : 'Hours Read'}`}
                  </span>
                </div>
                <span className="text-[11px] font-mono font-bold text-[#166554] bg-[#166554]/10 border border-[#166554]/20 px-2.5 py-1 rounded-full shrink-0">
                  {activeItems.length} {isIndonesian ? 'Naskah' : 'Books'}
                </span>
              </div>

              {/* Daftar Buku Hasil Inspeksi */}
              <div className="flex-1 min-h-0 overflow-y-auto overscroll-contain space-y-2.5 pr-1">
                {activeItems.length > 0 ? (
                  activeItems.map((item, idx) => {
                    const matchedBook =
                      catalogBooks.find((cb) => cb.id === item.bookId) ||
                      catalogBooks.find(
                        (cb) => cb.title.trim().toLowerCase() === (item.bookTitle || '').trim().toLowerCase()
                      );
                    const recentMatch = recentBooks.find((rb) => rb.book.id === (matchedBook?.id || item.bookId));
                    const effectiveTitle = matchedBook?.title || item.bookTitle || 'Naskah Digital';
                    const effectiveAuthor = item.author || matchedBook?.author || null;
                    const effectiveDdc = item.ddcCode || matchedBook?.ddc_number || null;
                    const effectiveCoverPath = item.coverPath || matchedBook?.cover_path || null;
                    const effectiveTotalPages = item.totalPages || matchedBook?.page_count || 0;
                    const durationRatio = Math.min(
                      100,
                      Math.max(6, Math.round(((item.durationSeconds || 60) / maxDurationSecs) * 100))
                    );

                    return (
                      <div
                        key={item.bookId || idx}
                        onClick={() => {
                          if (matchedBook) {
                            setSelectedStatsCard(null);
                            onReadBook(matchedBook, item.currentPage || 1);
                          }
                        }}
                        role={matchedBook ? 'button' : undefined}
                        tabIndex={matchedBook ? 0 : undefined}
                        onKeyDown={
                          matchedBook
                            ? (e) => {
                                if (e.key === 'Enter' || e.key === ' ') {
                                  e.preventDefault();
                                  setSelectedStatsCard(null);
                                  onReadBook(matchedBook, item.currentPage || 1);
                                }
                              }
                            : undefined
                        }
                        className={`group p-3 rounded-2xl bg-[#FAF7F0] border transition-all flex items-center gap-3.5 shadow-2xs ${
                          item.isCompleted
                            ? 'border-emerald-500/45 hover:border-emerald-600'
                            : 'border-[#2EAF90]/35 hover:border-[#166554]/60'
                        } ${matchedBook ? 'cursor-pointer hover:bg-[#F4EFE4] hover:shadow-sm' : ''}`}
                      >
                        {/* Sampul Buku 3D */}
                        <ManuscriptBookCoverThumb
                          title={effectiveTitle}
                          author={effectiveAuthor}
                          ddcCode={effectiveDdc}
                          coverPath={effectiveCoverPath}
                          initialCoverUrl={recentMatch?.coverUrl}
                          isCompleted={item.isCompleted}
                        />

                        {/* Informasi Spesifik Sesuai Kartu yang Diinspeksi */}
                        <div className="min-w-0 flex-1 space-y-1.5">
                          <div className="flex items-start justify-between gap-2">
                            <div className="min-w-0 flex-1">
                              <h4 className="text-xs sm:text-[13px] font-bold text-[#0D3222] group-hover:text-[#166554] transition-colors font-serif leading-snug line-clamp-2">
                                {effectiveTitle}
                              </h4>
                              {(effectiveAuthor || effectiveDdc) && (
                                <div className="flex items-center gap-1.5 mt-0.5 text-[10px] text-[#2E5244] truncate">
                                  {effectiveAuthor && <span className="truncate italic">{effectiveAuthor}</span>}
                                  {effectiveAuthor && effectiveDdc && <span>&bull;</span>}
                                  {effectiveDdc && (
                                    <span className="font-mono font-semibold text-[#166554] shrink-0">
                                      DDC {effectiveDdc}
                                    </span>
                                  )}
                                </div>
                              )}
                            </div>

                            {/* Badge Kanan Atas sesuai Mode Kartu */}
                            {selectedStatsCard === 'completed' && (
                              <span className="text-[10px] font-mono font-extrabold px-2 py-0.5 rounded-lg shrink-0 bg-emerald-100 text-emerald-900 border border-emerald-300 flex items-center gap-1">
                                <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                                <span>100%</span>
                              </span>
                            )}

                            {selectedStatsCard === 'pages' && (
                              <span
                                className={`text-[10px] font-mono font-extrabold px-2 py-0.5 rounded-lg shrink-0 border ${
                                  item.isCompleted
                                    ? 'bg-emerald-100 text-emerald-900 border-emerald-300'
                                    : 'bg-amber-100/80 text-amber-950 border-amber-300'
                                }`}
                              >
                                {statsFilter !== 'all'
                                  ? `+${item.pagesReadInRange ?? item.currentPage} ${isIndonesian ? 'Hal.' : 'P.'}`
                                  : `${isIndonesian ? `Hal. ${item.currentPage}` : `P. ${item.currentPage}`}${
                                      effectiveTotalPages > 0 ? ` / ${effectiveTotalPages}` : ''
                                    }`}
                              </span>
                            )}

                            {selectedStatsCard === 'hours' && (
                              <span className="text-[10px] font-mono font-extrabold px-2 py-0.5 rounded-lg shrink-0 bg-sky-100 text-sky-950 border border-sky-300 flex items-center gap-1">
                                <Clock className="w-3 h-3 text-sky-700" />
                                <span>{isIndonesian ? item.formattedDurationId : item.formattedDurationEn}</span>
                              </span>
                            )}
                          </div>

                          {/* Detail Baris Bawah & Progress Bar */}
                          {selectedStatsCard === 'completed' && (
                            <div className="space-y-1">
                              <div className="flex items-center justify-between text-[10px] font-mono text-[#2E5244]">
                                <span>
                                  {isIndonesian ? 'Tuntas penuh:' : 'Completed:'}{' '}
                                  <strong className="text-emerald-800">
                                    {effectiveTotalPages > 0
                                      ? `${effectiveTotalPages} / ${effectiveTotalPages} ${isIndonesian ? 'Halaman' : 'Pages'}`
                                      : `${isIndonesian ? 'Hal.' : 'Page'} ${item.currentPage}`}
                                  </strong>
                                  {item.completedAt ? ` • ${item.completedAt.split('T')[0]}` : ''}
                                </span>
                                {matchedBook && (
                                  <span className="text-[10px] font-bold text-[#166554] flex items-center gap-0.5">
                                    <span>{isIndonesian ? 'Baca Ulang' : 'Re-read'}</span>
                                    <ChevronRight className="w-3 h-3" />
                                  </span>
                                )}
                              </div>
                              <div className="w-full h-1.5 bg-emerald-200/70 rounded-full overflow-hidden">
                                <div className="h-full w-full bg-gradient-to-r from-emerald-500 to-[#2EAF90] rounded-full" />
                              </div>
                            </div>
                          )}

                          {selectedStatsCard === 'pages' && (
                            <div className="space-y-1">
                              <div className="flex items-center justify-between text-[10px] font-mono text-[#2E5244]">
                                <span>
                                  {statsFilter !== 'all' ? (
                                    <>
                                      {statsFilter === '1d'
                                        ? (isIndonesian ? 'Hari ini:' : 'Today:')
                                        : statsFilter === '1w'
                                        ? (isIndonesian ? '7 hari:' : '7 days:')
                                        : (isIndonesian ? '30 hari:' : '30 days:')}{' '}
                                      <strong className="text-[#166554] font-extrabold">
                                        +{item.pagesReadInRange ?? item.currentPage} {isIndonesian ? 'hal.' : 'p.'}
                                      </strong>{' '}
                                      {(item.previousLastReadPage || 0) > 0
                                        ? `(${isIndonesian ? 'Hal.' : 'P.'} ${item.previousLastReadPage} → ${item.currentPage}${
                                            effectiveTotalPages > 0 ? ` / ${effectiveTotalPages}` : ''
                                          })`
                                        : `(${isIndonesian ? 'Hal.' : 'P.'} ${item.currentPage}${
                                            effectiveTotalPages > 0 ? ` / ${effectiveTotalPages}` : ''
                                          })`}
                                    </>
                                  ) : (
                                    <>
                                      {isIndonesian ? 'Halaman saat ini:' : 'Current page:'}{' '}
                                      <strong className="text-[#166554] font-extrabold">
                                        {isIndonesian ? 'Hal.' : 'Page'} {item.currentPage}
                                      </strong>{' '}
                                      {effectiveTotalPages > 0
                                        ? `${isIndonesian ? 'dari' : 'of'} ${effectiveTotalPages} (${item.progressPercent}%)`
                                        : `(${item.progressPercent}%)`}
                                    </>
                                  )}
                                </span>
                                {matchedBook && (
                                  <span className="text-[10px] font-bold text-[#166554] flex items-center gap-0.5">
                                    <span>{isIndonesian ? 'Lanjutkan' : 'Resume'}</span>
                                    <ChevronRight className="w-3 h-3" />
                                  </span>
                                )}
                              </div>
                              <div className="w-full h-1.5 bg-stone-200/90 rounded-full overflow-hidden">
                                <div
                                  className={`h-full rounded-full transition-all duration-500 ${
                                    item.isCompleted
                                      ? 'bg-gradient-to-r from-emerald-500 to-[#2EAF90]'
                                      : 'bg-gradient-to-r from-amber-600 to-amber-400'
                                  }`}
                                  style={{ width: `${Math.max(4, item.progressPercent)}%` }}
                                />
                              </div>
                            </div>
                          )}

                          {selectedStatsCard === 'hours' && (
                            <div className="space-y-1">
                              <div className="flex items-center justify-between text-[10px] font-mono text-[#2E5244]">
                                <span>
                                  {isIndonesian ? 'Waktu dibaca:' : 'Time read:'}{' '}
                                  <strong className="text-sky-900 font-extrabold">
                                    {isIndonesian ? item.formattedDurationId : item.formattedDurationEn}
                                  </strong>
                                  {item.currentPage >= 1 && (
                                    <span className="text-[#2E5244]">
                                      {' '}
                                      • {isIndonesian ? `Posisi Hal. ${item.currentPage}` : `At Page ${item.currentPage}`}
                                    </span>
                                  )}
                                </span>
                                {matchedBook && (
                                  <span className="text-[10px] font-bold text-[#166554] flex items-center gap-0.5">
                                    <span>{isIndonesian ? 'Buka' : 'Open'}</span>
                                    <ChevronRight className="w-3 h-3" />
                                  </span>
                                )}
                              </div>
                              <div className="w-full h-1.5 bg-stone-200/90 rounded-full overflow-hidden">
                                <div
                                  className="h-full rounded-full bg-gradient-to-r from-sky-700 to-[#2EAF90] transition-all duration-500"
                                  style={{ width: `${durationRatio}%` }}
                                />
                              </div>
                            </div>
                          )}
                        </div>
                      </div>
                    );
                  })
                ) : (
                  <div className="p-6 rounded-2xl bg-[#FAF7F0]/70 border border-stone-200 text-center space-y-2.5">
                    <p className="text-xs font-semibold text-[#0D3222]">
                      {selectedStatsCard === 'completed'
                        ? (isIndonesian
                            ? 'Belum ada naskah buku yang selesai 100% pada periode ini.'
                            : 'No completed manuscripts (100%) in this period yet.')
                        : selectedStatsCard === 'pages'
                        ? (isIndonesian
                            ? 'Belum ada aktivitas halaman buku yang tercatat pada periode ini.'
                            : 'No page progress recorded in this period yet.')
                        : (isIndonesian
                            ? 'Belum ada durasi membaca buku yang tercatat pada periode ini.'
                            : 'No reading duration recorded in this period yet.')}
                    </p>
                    <div className="flex flex-wrap items-center justify-center gap-2 pt-1">
                      {statsFilter !== 'all' && (
                        <button
                          type="button"
                          onClick={() => setStatsFilter('all')}
                          className="py-1.5 px-3 rounded-xl bg-white border border-[#166554]/30 text-[#166554] hover:bg-[#166554] hover:text-white text-xs font-bold transition-colors cursor-pointer"
                        >
                          {isIndonesian ? 'Tampilkan Semua Waktu' : 'Show All Time'}
                        </button>
                      )}
                      <button
                        type="button"
                        onClick={() => {
                          setSelectedStatsCard(null);
                          onNavigateDiscover();
                        }}
                        className="py-1.5 px-3.5 rounded-xl bg-[#166554] text-[#2EAF90] hover:bg-[#0D3222] text-xs font-bold transition-colors cursor-pointer"
                      >
                        {isIndonesian ? 'Jelajahi Katalog Buku' : 'Explore Book Catalog'}
                      </button>
                    </div>
                  </div>
                )}
              </div>

              <button
                type="button"
                onClick={() => setSelectedStatsCard(null)}
                className="w-full py-2.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white font-bold text-xs shadow-md transition-all cursor-pointer shrink-0"
              >
                {isIndonesian ? 'Tutup Inspeksi Statistik' : 'Close Inspection'}
              </button>
            </div>
          </div>
        );
      })()}
      
      {/* Modal Detail Aktivitas Kalender (Re-designed Reading Activity Details) */}
      {selectedCalendarDay && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/60 overscroll-contain"
          onClick={() => setSelectedCalendarDay(null)}
        >
          <div
            className="bg-white rounded-2xl sm:rounded-3xl max-w-md w-full p-4 sm:p-6 shadow-xl border border-[#2EAF90]/25 space-y-4 relative max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain flex flex-col"
            onClick={(e) => e.stopPropagation()}
          >
            {/* Header Modal */}
            <div className="flex items-center justify-between pb-3 border-b border-gray-200 shrink-0">
              <div className="flex items-center space-x-2.5">
                <div className={`p-2.5 rounded-xl border ${
                  selectedCalendarDay.status === 'qualified' 
                    ? 'bg-emerald-50 text-[#166554] border-emerald-200' 
                    : selectedCalendarDay.status === 'in_progress'
                    ? 'bg-amber-50 text-amber-800 border-amber-200'
                    : 'bg-gray-100 text-gray-600 border-gray-200'
                }`}>
                  <CalendarIcon className="w-4 h-4" />
                </div>
                <div>
                  <h3 className="text-sm sm:text-base font-bold text-[#0D3222] font-serif leading-tight">
                    {t('dashboardDayDetailTitle')}
                  </h3>
                  <span className="text-[11px] text-[#2E5244] font-mono tabular-nums">
                    {selectedCalendarDay.dateStr}
                  </span>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setSelectedCalendarDay(null)}
                className="w-7 h-7 rounded-full bg-gray-100 hover:bg-gray-200 flex items-center justify-center text-gray-500 hover:text-gray-800 text-xs font-bold transition-colors cursor-pointer"
              >
                ✕
              </button>
            </div>

            {/* Status Validasi Obor */}
            <div className={`p-3.5 rounded-2xl border flex items-center space-x-3 shrink-0 ${
              selectedCalendarDay.status === 'qualified'
                ? 'bg-emerald-50/80 border-emerald-300 text-emerald-950'
                : selectedCalendarDay.status === 'in_progress'
                ? 'bg-amber-50/80 border-amber-300 text-amber-950'
                : selectedCalendarDay.status === 'future'
                ? 'bg-stone-50 border-stone-200 text-stone-500'
                : 'bg-stone-50 border-stone-200 text-stone-600'
            }`}>
              <div className="shrink-0">
                {selectedCalendarDay.status === 'qualified' ? (
                  <StreakFlameMiniIcon state="active" size={34} />
                ) : selectedCalendarDay.status === 'in_progress' ? (
                  <StreakFlameMiniIcon state="in_progress" size={30} />
                ) : selectedCalendarDay.status === 'future' ? (
                  <Sparkles className="w-5 h-5 text-stone-400" />
                ) : (
                  <StreakFlameMiniIcon state="inactive" size={28} />
                )}
              </div>
              <div className="space-y-0.5">
                <span className="text-xs font-bold block">
                  {selectedCalendarDay.status === 'qualified'
                    ? (selectedCalendarDay.dateStr < todayDateStr && selectedCalendarDay.minutes < 15
                        ? (isIndonesian ? 'Syarat Streak Terpenuhi (Historis 5 Menit)' : 'Streak Requirement Met (5-Min Historical)')
                        : t('dashboardDayDetailQualified'))
                    : selectedCalendarDay.status === 'in_progress'
                    ? t('dashboardDayDetailInProgress')
                    : selectedCalendarDay.status === 'future'
                    ? t('dashboardDayDetailFuture')
                    : t('dashboardDayDetailInactive')}
                </span>
                <span className="text-[11px] leading-tight block opacity-90">
                  {selectedCalendarDay.status === 'qualified'
                    ? t('dashboardDayDetailQualifiedDesc')
                    : selectedCalendarDay.status === 'in_progress'
                    ? t('dashboardDayDetailInProgressDesc')
                    : selectedCalendarDay.status === 'future'
                    ? t('dashboardDayDetailFutureDesc')
                    : t('dashboardDayDetailInactiveDesc')}
                </span>
              </div>
            </div>

            {/* Rincian Angka */}
            <div className="grid grid-cols-3 gap-2 text-center shrink-0">
              <div className="p-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25">
                <span className="text-[10px] text-[#2E5244] block">{t('dashboardDayDetailDuration')}</span>
                <span className="text-sm font-extrabold font-mono text-[#0D3222]">
                  {selectedCalendarDay.minutes}m
                </span>
              </div>
              <div className="p-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25">
                <span className="text-[10px] text-[#2E5244] block">{t('dashboardDayDetailPages')}</span>
                <span className="text-sm font-extrabold font-mono text-[#0D3222]">
                  {selectedCalendarDay.pages}
                </span>
              </div>
              <div className="p-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25">
                <span className="text-[10px] text-[#2E5244] block">{t('dashboardDayDetailBooks')}</span>
                <span className="text-sm font-extrabold font-mono text-[#0D3222]">
                  {selectedCalendarDay.booksReadCount}
                </span>
              </div>
            </div>

            {/* Rincian Naskah Dibaca Pada Hari Itu (Menampilkan Bentuk Cover Buku) */}
            <div className="pt-2.5 border-t border-stone-200 space-y-2.5 text-left flex-1 min-h-0 flex flex-col">
              <div className="flex items-center justify-between shrink-0">
                <span className="text-[11px] font-mono font-bold text-[#166554] uppercase tracking-wider flex items-center gap-1.5">
                  <BookOpen className="w-3.5 h-3.5 text-[#2EAF90]" />
                  <span>{isIndonesian ? 'Naskah Dibaca' : 'Manuscripts Read'}</span>
                </span>
                <span className="text-[10px] font-mono text-[#166554] bg-[#166554]/10 px-2 py-0.5 rounded-full font-bold">
                  {selectedCalendarDay.bookDetails?.length || selectedCalendarDay.booksReadCount} {isIndonesian ? 'Buku' : 'Books'}
                </span>
              </div>

              {selectedCalendarDay.bookDetails && selectedCalendarDay.bookDetails.length > 0 ? (
                <div className="space-y-2.5 max-h-60 overflow-y-auto pr-1">
                  {selectedCalendarDay.bookDetails.map((b, idx) => {
                    const matchedBook =
                      catalogBooks.find((cb) => cb.id === b.bookId) ||
                      catalogBooks.find(
                        (cb) => cb.title.trim().toLowerCase() === (b.bookTitle || '').trim().toLowerCase()
                      );
                    const recentMatch = recentBooks.find((rb) => rb.book.id === (matchedBook?.id || b.bookId));
                    const effectiveCoverPath = b.coverPath || matchedBook?.cover_path || null;
                    const effectiveAuthor = b.author || matchedBook?.author || null;
                    const effectiveDdc = b.ddcCode || matchedBook?.ddc_number || null;
                    const effectiveTotalPages = b.totalPages || matchedBook?.page_count || 0;
                    const percent =
                      effectiveTotalPages > 0
                        ? Math.min(100, Math.round((b.lastReadPage / effectiveTotalPages) * 100))
                        : null;
                    const isCompleted = percent !== null && percent >= 100;

                    return (
                      <div
                        key={b.bookId || idx}
                        onClick={() => {
                          if (matchedBook) {
                            setSelectedCalendarDay(null);
                            onReadBook(matchedBook, b.lastReadPage);
                          }
                        }}
                        role={matchedBook ? 'button' : undefined}
                        tabIndex={matchedBook ? 0 : undefined}
                        onKeyDown={
                          matchedBook
                            ? (e) => {
                                if (e.key === 'Enter' || e.key === ' ') {
                                  e.preventDefault();
                                  setSelectedCalendarDay(null);
                                  onReadBook(matchedBook, b.lastReadPage);
                                }
                              }
                            : undefined
                        }
                        title={
                          matchedBook
                            ? isIndonesian
                              ? `Klik untuk melanjutkan membaca "${b.bookTitle}" dari Hal. ${b.lastReadPage}`
                              : `Click to continue reading "${b.bookTitle}" at Page ${b.lastReadPage}`
                            : b.bookTitle
                        }
                        className={`group p-2.5 sm:p-3 rounded-2xl bg-[#FAF7F0] border transition-all flex items-center gap-3.5 shadow-2xs ${
                          isCompleted
                            ? 'border-emerald-500/45 hover:border-emerald-600'
                            : 'border-[#2EAF90]/35 hover:border-[#166554]/60'
                        } ${matchedBook ? 'cursor-pointer hover:bg-[#F4EFE4] hover:shadow-sm' : ''}`}
                      >
                        {/* Bentuk Cover Buku 3D (Thumbnail Sampul Buku) */}
                        <ManuscriptBookCoverThumb
                          title={b.bookTitle}
                          author={effectiveAuthor}
                          ddcCode={effectiveDdc}
                          coverPath={effectiveCoverPath}
                          initialCoverUrl={recentMatch?.coverUrl}
                          isCompleted={isCompleted}
                        />

                        {/* Detail Metadata & Progres Halaman */}
                        <div className="min-w-0 flex-1 space-y-1.5">
                          <div className="flex items-start justify-between gap-2">
                            <div className="min-w-0 flex-1">
                              <h4 className="text-xs sm:text-[13px] font-bold text-[#0D3222] group-hover:text-[#166554] transition-colors font-serif leading-snug line-clamp-2">
                                {b.bookTitle}
                              </h4>
                              {(effectiveAuthor || effectiveDdc) && (
                                <div className="flex items-center gap-1.5 mt-0.5 text-[10px] text-[#2E5244] truncate">
                                  {effectiveAuthor && <span className="truncate italic">{effectiveAuthor}</span>}
                                  {effectiveAuthor && effectiveDdc && <span>&bull;</span>}
                                  {effectiveDdc && (
                                    <span className="font-mono font-semibold text-[#166554] shrink-0">
                                      DDC {effectiveDdc}
                                    </span>
                                  )}
                                </div>
                              )}
                            </div>

                            {percent !== null && (
                              <span
                                className={`text-[10px] font-mono font-extrabold px-2 py-0.5 rounded-lg shrink-0 border ${
                                  isCompleted
                                    ? 'bg-emerald-100 text-emerald-900 border-emerald-300'
                                    : 'bg-[#166554]/10 text-[#166554] border-[#2EAF90]/30'
                                }`}
                              >
                                {percent}%
                              </span>
                            )}
                          </div>

                          <div className="space-y-1">
                            <div className="flex items-center justify-between text-[10px] font-mono text-[#2E5244]">
                              <span>
                                {isIndonesian ? 'Halaman terakhir:' : 'Last page:'}{' '}
                                <strong className="text-[#166554] font-extrabold">
                                  {isIndonesian ? 'Hal.' : 'p.'} {b.lastReadPage}
                                </strong>{' '}
                                {effectiveTotalPages > 0 ? (isIndonesian ? `dari ${effectiveTotalPages}` : `of ${effectiveTotalPages}`) : ''}
                              </span>
                              {matchedBook && (
                                <span className="text-[9px] font-bold text-[#2EAF90] opacity-0 group-hover:opacity-100 transition-opacity flex items-center gap-0.5">
                                  <span>{isIndonesian ? 'Buka' : 'Open'}</span>
                                  <ChevronRight className="w-3 h-3" />
                                </span>
                              )}
                            </div>

                            {percent !== null && (
                              <div className="w-full h-1.5 bg-stone-200/90 rounded-full overflow-hidden">
                                <div
                                  className={`h-full rounded-full transition-all duration-500 ${
                                    isCompleted
                                      ? 'bg-gradient-to-r from-emerald-500 to-[#2EAF90]'
                                      : 'bg-gradient-to-r from-[#166554] to-[#2EAF90]'
                                  }`}
                                  style={{ width: `${Math.max(4, percent)}%` }}
                                />
                              </div>
                            )}
                          </div>
                        </div>
                      </div>
                    );
                  })}
                </div>
              ) : (
                <div className="p-4 rounded-2xl bg-stone-50 border border-stone-200 text-center text-xs text-stone-500 italic">
                  {selectedCalendarDay.status === 'future'
                    ? (isIndonesian ? 'Hari ini belum terjadi' : 'Future date')
                    : (isIndonesian ? 'Belum ada naskah yang dibaca pada tanggal ini.' : 'No manuscripts read on this date.')}
                </div>
              )}
            </div>

            <button
              onClick={() => setSelectedCalendarDay(null)}
              className="w-full py-2.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white font-bold text-xs shadow-md transition-all cursor-pointer shrink-0"
            >
              {t('dashboardDayDetailCloseBtn')}
            </button>
          </div>
        </div>
      )}

      {/* Modal Fullscreen Badge Showcase (Maktabah Honors Medallion) */}
      {selectedHonorBadge && (
        <div 
          className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-6 bg-black/75 overscroll-contain"
          onClick={() => setSelectedHonorBadge(null)}
        >
          <div 
            className="relative w-full max-w-lg bg-[#0D3222] rounded-2xl sm:rounded-3xl p-5 sm:p-8 text-white border border-[#2EAF90]/40 shadow-xl max-h-[calc(100dvh-1.5rem)] sm:max-h-[92dvh] overflow-y-auto overscroll-contain space-y-5"
            onClick={(e) => e.stopPropagation()}
          >
            <button
              type="button"
              onClick={() => setSelectedHonorBadge(null)}
              className="absolute top-4 right-4 z-20 w-8 h-8 rounded-full bg-black/40 hover:bg-black/70 border border-white/20 flex items-center justify-center text-stone-300 hover:text-white transition-colors cursor-pointer"
            >
              ✕
            </button>

            {/* Medallion Showcase 3D */}
            <div className="flex flex-col items-center text-center space-y-3 pt-2">
              <Medallion3DCanvas 
                unlocked={selectedHonorBadge.unlocked} 
                color={selectedHonorBadge.badgeColor} 
                size={120} 
                iconSymbol={selectedHonorBadge.icon} 
                badgeId={selectedHonorBadge.id}
                title={selectedHonorBadge.title}
              />
              
              <div>
                <span className="text-[10px] font-mono font-bold tracking-widest text-[#2EAF90] uppercase block">
                  MAKTABAH HONOR MEDALLION
                </span>
                <h2 className="text-xl font-extrabold font-serif leading-tight text-white mt-0.5">
                  {selectedHonorBadge.title}
                </h2>
                <p className="text-xs font-serif italic text-amber-200/90 mt-1">
                  "{selectedHonorBadge.quote}"
                </p>
              </div>
            </div>

            <div className="p-4 rounded-xl bg-black/30 border border-[#2EAF90]/25 space-y-2">
              <p className="text-xs text-stone-200 leading-relaxed">
                {selectedHonorBadge.desc}
              </p>
              <p className="text-[11px] text-amber-300/90 font-mono">
                {selectedHonorBadge.requirementsText}
              </p>
            </div>

            <button
              type="button"
              onClick={() => setSelectedHonorBadge(null)}
              className="w-full py-2.5 rounded-xl bg-[#2EAF90] hover:bg-[#23967a] text-[#0D3222] font-bold text-xs transition-colors cursor-pointer"
            >
              {isIndonesian ? 'Tutup Showcase Lencana' : 'Close Badge Showcase'}
            </button>
          </div>
        </div>
      )}

      {/* Modal 6 Jenjang Maratib Al-Qurra' */}
      {showAllTiersModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/60 overscroll-contain">
          <div className="bg-white rounded-2xl sm:rounded-3xl max-w-lg w-full p-4 sm:p-6 shadow-xl border border-[#2EAF90]/25 space-y-4 relative max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] flex flex-col">
            <div className="flex items-center justify-between pb-3 border-b border-gray-200 shrink-0">
              <div className="flex items-center space-x-2">
                <div className="p-2 rounded-xl bg-[#166554] text-[#2EAF90]">
                  <Award className="w-5 h-5" />
                </div>
                <div>
                  <h3 className="text-base font-bold text-[#0D3222] font-serif">MARATIB AL-QURRA'</h3>
                  <span className="text-xs text-[#2E5244]">
                    {isIndonesian ? 'The Ranks of Readers (6 Tingkatan)' : 'The Ranks of Readers (6 Tiers)'}
                  </span>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setShowAllTiersModal(false)}
                className="w-7 h-7 rounded-full bg-gray-100 hover:bg-gray-200 flex items-center justify-center text-gray-500 hover:text-gray-800 text-xs font-bold transition-colors cursor-pointer"
              >
                ✕
              </button>
            </div>

            <div className="overflow-y-auto pr-1 space-y-3 flex-1">
              {MAKTABAH_MASTERY_TIERS.map((tTier) => {
                const isCurrent = tTier.level === currentTier.level;
                const isUnlocked = currentStreak >= tTier.minStreak;
                const isMaxRank = tTier.level === 6;

                return (
                  <div
                    key={tTier.level}
                    className={`p-4 rounded-2xl border transition-all ${
                      isCurrent
                        ? 'bg-[#166554] text-white border-[#2EAF90] shadow-md'
                        : isUnlocked
                        ? 'bg-amber-50/50 border-amber-200 text-stone-800'
                        : 'bg-stone-50 border-stone-200 text-stone-400'
                    }`}
                  >
                    <div className="flex items-start gap-3.5">
                      <img
                        src={tTier.logoUrl}
                        alt={`Level ${tTier.level} - ${tTier.title}`}
                        className={`w-14 h-14 sm:w-16 sm:h-16 object-contain shrink-0 drop-shadow-md ${
                          !isUnlocked ? 'opacity-60 grayscale-[35%]' : ''
                        }`}
                      />
                      <div className="flex-1 min-w-0">
                        <div className="flex items-center justify-between mb-1">
                          <span className="text-[10px] font-mono font-bold tracking-wider uppercase text-[#2EAF90]">
                            LEVEL {tTier.level}
                          </span>
                          {isCurrent && (
                            <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-amber-400 text-stone-900">
                              {isIndonesian ? 'Tingkatan Aktif' : 'Current Rank'}
                            </span>
                          )}
                        </div>

                        <h4 className="text-base font-bold font-serif leading-tight">
                          {tTier.title}
                        </h4>
                        <p className={`text-xs mt-0.5 ${isCurrent ? 'text-amber-200 font-semibold' : 'text-[#2E5244]'}`}>
                          {tTier.meaning}
                        </p>
                        <p className={`text-xs mt-1.5 ${isCurrent ? 'text-stone-200' : 'text-stone-600'}`}>
                          {isIndonesian ? tTier.description : tTier.descriptionEn}
                        </p>
                      </div>
                    </div>

                    <div className="mt-3 pt-2 border-t border-current/10 flex items-center justify-between text-[11px] font-mono">
                      <span>
                        {isUnlocked ? (
                          <span className="text-emerald-500 font-bold flex items-center gap-1">
                            <CheckCircle2 className="w-3.5 h-3.5" />
                            {isIndonesian ? 'Tercapai' : 'Unlocked'}
                          </span>
                        ) : (
                          <span>
                            {tTier.minStreak - currentStreak} {isIndonesian ? 'hari lagi' : 'days left'}
                          </span>
                        )}
                      </span>
                      <span>
                        {isMaxRank
                          ? (isIndonesian ? '91+ Hari' : '91+ Days')
                          : `${tTier.minStreak}–${tTier.maxStreak} ${isIndonesian ? 'Hari' : 'Days'}`}
                      </span>
                    </div>
                  </div>
                );
              })}
            </div>

            <button
              onClick={() => setShowAllTiersModal(false)}
              className="w-full py-2.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white font-bold text-xs shadow-md transition-all cursor-pointer shrink-0"
            >
              {isIndonesian ? 'Tutup' : 'Close'}
            </button>
          </div>
        </div>
      )}

      {/* Modal Kartu Digital Member */}
      {isCardModalOpen && (
        <MemberCardModal 
          isOpen={isCardModalOpen} 
          onClose={() => setIsCardModalOpen(false)} 
          profile={authProfile || ({
            id: user?.id || 'demo_user',
            role: 'member',
            display_name: displayName,
            email: user?.email || 'pemustaka@maktabah.id',
            created_at: new Date().toISOString()
          } as any)}
        />
      )}
    </div>
  );
}
