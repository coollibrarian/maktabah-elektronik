import React, { useState, useEffect, useMemo } from 'react';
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
import { formatMemberNumber } from '../../services/memberCardService';
import { catalogService } from '../../services/catalogService';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { Book } from '../../types/database';
import { dashboardService } from '../../services/dashboardService';
import { MemberCardModal } from '../common/MemberCardModal';
import { ReadingTimeReminder } from '../common/ReadingTimeReminder';

// Components 3D Interaktif
import { Bookshelf3DCanvas } from '../3d/Bookshelf3DCanvas';
import { Interactive3DBook } from '../3d/Interactive3DBook';
import { Flame3DCanvas } from '../3d/Flame3DCanvas';
import { Medallion3DCanvas } from '../3d/Medallion3DCanvas';
import { Stats3DCard } from '../3d/Stats3DCard';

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

  const [recentBooks, setRecentBooks] = useState<{ book: Book; progress: BookReadingProgress; coverUrl?: string | null }[]>([]);
  const [loadingRecent, setLoadingRecent] = useState(true);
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
  const memberId = formatMemberNumber({
    id: user?.id || 'demo_user',
    role: 'member',
    createdAt: authProfile?.created_at
  });

  const weeklyCalendar = readingStreakService.getWeeklyCalendar(user?.id, weekOffset);
  const monthlyCalendar = readingStreakService.getMonthlyCalendarGrid(user?.id, selectedYear, selectedMonth);
  
  // 3 Lencana Kehormatan Maktabah (Maktabah Honors)
  const allUserProgress = readingProgressService.getAllProgress(user?.id);
  const maktabahHonors = readingStreakService.getMaktabahHonors(user?.id, allUserProgress);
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

  // Efek untuk memperbarui statistik membaca pengguna secara reaktif lintas perangkat (Mobile, Tablet, Laptop)
  useEffect(() => {
    readingStreakService.trackDailyLogin(user?.id);

    function refreshStats() {
      const allProg = readingProgressService.getAllProgress(user?.id);
      const calculated = readingStreakService.getCalculatedUserStats(user?.id, allProg);
      setUserStats(calculated);
      setStreakProfile(readingStreakService.recalculateStreak(user?.id));
    }

    function syncFromCloud() {
      if (!user?.id) return;
      dashboardService.fetchDashboardUserStats(user.id).then(dashStats => {
        if (dashStats) {
          setUserStats(dashStats);
          setLibraryCount(dashStats.userLibraryCount);
          setStreakProfile(readingStreakService.recalculateStreak(user.id));
        }
      }).catch(() => {});
    }

    function handleVisibilityChange() {
      if (typeof document !== 'undefined' && document.visibilityState === 'visible') {
        syncFromCloud();
      }
    }

    refreshStats();
    syncFromCloud();

    if (typeof window !== 'undefined') {
      window.addEventListener('maktabah:reading_progress_updated', refreshStats);
      window.addEventListener('maktabah:streak_updated', refreshStats);
      window.addEventListener('focus', syncFromCloud);
    }
    if (typeof document !== 'undefined') {
      document.addEventListener('visibilitychange', handleVisibilityChange);
    }

    return () => {
      if (typeof window !== 'undefined') {
        window.removeEventListener('maktabah:reading_progress_updated', refreshStats);
        window.removeEventListener('maktabah:streak_updated', refreshStats);
        window.removeEventListener('focus', syncFromCloud);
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
      setLoadingRecent(true);
      try {
        const { books } = await catalogService.getBooks({ status: 'published', pageSize: 20 });
        const allProgress = readingProgressService.getAllProgress(user?.id);
        const inProgressItems: { book: Book; progress: BookReadingProgress; coverUrl?: string | null }[] = [];

        for (const b of books) {
          const prog = allProgress[b.id];
          if (prog && prog.page > 1) {
            let signedCover: string | null = null;
            if (b.cover_path) {
              signedCover = await catalogService.getSignedMediaUrl('book-covers', b.cover_path);
            }
            inProgressItems.push({ book: b, progress: prog, coverUrl: signedCover });
          }
        }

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
  const [mobileDashTab, setMobileDashTab] = useState<'streak' | 'honors' | 'bookshelf'>('streak');

  // Perhitungan Detik & Menit Membaca Hari Ini secara Presisi
  const todayDateStr = readingStreakService.getTodayDateStr();
  const allSummaries = readingStreakService.getDailySummaries(user?.id);
  const todaySummary = allSummaries[todayDateStr];
  const todaySeconds = todaySummary?.totalSeconds || ((todaySummary?.totalMinutes || 0) * 60) || ((userStats.todayMinutes || 0) * 60);
  const todayMinutes = Math.floor(todaySeconds / 60);
  const targetSeconds = 300; // Syarat minimal 5 menit = 300 detik
  const remainingSeconds = Math.max(0, targetSeconds - todaySeconds);
  const remMins = Math.floor(remainingSeconds / 60);
  const remSecs = remainingSeconds % 60;
  const timeStr = isIndonesian
    ? (remMins > 0 ? `${remMins} menit ${remSecs > 0 ? `${remSecs} detik` : ''}` : `${remSecs} detik`)
    : (remMins > 0 ? `${remMins} min${remMins !== 1 ? 's' : ''} ${remSecs > 0 ? `${remSecs} sec${remSecs !== 1 ? 's' : ''}` : ''}` : `${remSecs} seconds`);

  type FlameVisualState = 'inactive' | 'in_progress' | 'active';
  const flameState: FlameVisualState = (todaySeconds >= 300 || readingStreakService.isDayStreakIgnited(todaySummary))
    ? 'active' 
    : todaySeconds > 0 
    ? 'in_progress' 
    : 'inactive';

  const deterministicStreak = readingStreakService.calculateDeterministicStreak(user?.id, allSummaries);
  const yesterdayStreak = deterministicStreak.yesterdayStreak;
  const currentStreak = Math.max(streakProfile.currentStreak || 0, deterministicStreak.currentStreak);
  const currentTier = readingStreakService.getMasteryTier(currentStreak);
  const nextTier = readingStreakService.getNextMasteryTier(currentTier);
  const daysToNext = nextTier ? nextTier.minStreak - currentStreak : 0;
  const daysRemaining = daysToNext;
  const isMaxRank = currentTier.level === 6;
  const progressToNextTier = isMaxRank
    ? 100
    : Math.min(100, Math.round(((currentStreak - currentTier.minStreak) / Math.max(1, (nextTier ? nextTier.minStreak : currentTier.minStreak) - currentTier.minStreak)) * 100));
  const totalLoginDays = Math.max(streakProfile.totalLoginDays || 1, currentStreak, 1);

  // Perhitungan Statistik Literasi Dinamis berdasarkan Dropdown Filter
  const filteredStats = useMemo(() => {
    if (statsFilter === 'all') {
      return {
        completedBooks: userStats.totalCompletedBooks,
        pageCount: userStats.totalPageCount,
        hoursRead: userStats.totalHoursRead,
        label: isIndonesian ? 'Seluruh riwayat membaca tersimpan' : 'All saved reading history'
      };
    }

    const todayStr = readingStreakService.getTodayDateStr();
    const allProgressList = Object.values(allUserProgress);

    // Helper untuk mengambil rentang N tanggal WIB terakhir (YYYY-MM-DD) secara murni tanpa pergeseran timezone
    const getWibPastDateStrings = (days: number): string[] => {
      const dates: string[] = [];
      for (let i = 0; i < days; i++) {
        dates.push(readingStreakService.getPreviousDateStr(todayStr, i));
      }
      return dates;
    };

    const resolveWibDate = (ts?: string | null): string => {
      if (!ts) return '';
      if (/^\d{4}-\d{2}-\d{2}$/.test(ts)) return ts;
      return readingStreakService.toWibDateStr(ts);
    };

    const isBookCompletedOnDates = (p: any, targetDates: string[]): boolean => {
      const isCompleted = p.isCompleted || p.progressPercent >= 100 || (p.totalPages > 0 && p.page >= p.totalPages);
      if (!isCompleted) return false;
      const dateStr = resolveWibDate(p.completedAt || p.updatedAt || '');
      return targetDates.includes(dateStr);
    };

    if (statsFilter === '1d') {
      const todayProgressPages = allProgressList
        .filter((p: any) => resolveWibDate(p.updatedAt || p.completedAt || '') === todayStr)
        .reduce((acc: number, p: any) => acc + (p.page || 0), 0);

      const pages = Math.max(todaySummary?.totalPages || 0, todayProgressPages, userStats.todayPages || 0);
      const seconds = todaySummary?.totalSeconds || ((todaySummary?.totalMinutes || 0) * 60) || 0;
      const hours = Number((seconds / 3600).toFixed(1));
      const completedToday = allProgressList.filter(p => isBookCompletedOnDates(p, [todayStr])).length;

      return {
        completedBooks: completedToday,
        pageCount: pages,
        hoursRead: hours,
        label: isIndonesian ? 'Akumulasi aktivitas hari ini' : 'Accumulated activity today'
      };
    }

    if (statsFilter === '1w') {
      const past7Dates = getWibPastDateStrings(7);
      let pagesFromSummaries = 0;
      let seconds = 0;
      past7Dates.forEach(ds => {
        const sum = allSummaries[ds];
        if (sum) {
          pagesFromSummaries += sum.totalPages || 0;
          seconds += sum.totalSeconds || ((sum.totalMinutes || 0) * 60) || 0;
        }
      });

      const pagesFromProgress7d = allProgressList
        .filter((p: any) => {
          const ds = resolveWibDate(p.updatedAt || p.completedAt || '');
          return past7Dates.includes(ds);
        })
        .reduce((acc: number, p: any) => acc + (p.page || 0), 0);

      const pages = Math.max(pagesFromSummaries, pagesFromProgress7d);
      const completed7d = allProgressList.filter(p => isBookCompletedOnDates(p, past7Dates)).length;

      return {
        completedBooks: completed7d,
        pageCount: pages,
        hoursRead: Number((seconds / 3600).toFixed(1)),
        label: isIndonesian ? 'Akumulasi 7 hari terakhir' : 'Accumulated past 7 days'
      };
    }

    if (statsFilter === '1m') {
      const past30Dates = getWibPastDateStrings(30);
      let pagesFromSummaries = 0;
      let seconds = 0;
      past30Dates.forEach(ds => {
        const sum = allSummaries[ds];
        if (sum) {
          pagesFromSummaries += sum.totalPages || 0;
          seconds += sum.totalSeconds || ((sum.totalMinutes || 0) * 60) || 0;
        }
      });

      const pagesFromProgress30d = allProgressList
        .filter((p: any) => {
          const ds = resolveWibDate(p.updatedAt || p.completedAt || '');
          return past30Dates.includes(ds);
        })
        .reduce((acc: number, p: any) => acc + (p.page || 0), 0);

      const pages = Math.max(pagesFromSummaries, pagesFromProgress30d);
      const completed30d = allProgressList.filter(p => isBookCompletedOnDates(p, past30Dates)).length;

      return {
        completedBooks: completed30d,
        pageCount: pages,
        hoursRead: Number((seconds / 3600).toFixed(1)),
        label: isIndonesian ? 'Akumulasi 30 hari terakhir' : 'Accumulated past 30 days'
      };
    }

    return {
      completedBooks: userStats.totalCompletedBooks,
      pageCount: userStats.totalPageCount,
      hoursRead: userStats.totalHoursRead,
      label: ''
    };
  }, [statsFilter, userStats, todaySummary, allSummaries, allUserProgress, isIndonesian]);

  return (
    <div className="w-full space-y-4 lg:space-y-6 select-none">
      {/* Toast Notification */}
      {toastMessage && (
        <div className="fixed top-5 right-5 z-50 bg-[#174B35] text-[#D9B76A] border border-[#D9B76A]/50 px-4 py-3 rounded-2xl shadow-2xl font-bold text-xs flex items-center space-x-2 animate-bounce">
          <Sparkles className="w-4 h-4 text-[#D9B76A]" />
          <span>{toastMessage}</span>
        </div>
      )}

      {/* Automatic Reading Time Notification System */}
      <ReadingTimeReminder
        userId={user?.id}
        todaySeconds={todaySeconds}
        targetSeconds={300}
        onNavigateDiscover={onNavigateDiscover}
        isIndonesian={isIndonesian}
      />

      {/* 1. TOP BAR: COMPACT UNIFIED HEADER */}
      <div className="flex items-center justify-between gap-2 bg-white p-2.5 sm:p-3.5 lg:p-4 rounded-2xl lg:rounded-3xl border border-[#D9B76A]/30 shadow-xs shrink-0">
        <div className="hidden sm:flex items-center space-x-2.5 min-w-0">
          <div className="min-w-0">
            <div className="flex items-center space-x-2">
              <h1 className="text-sm sm:text-base lg:text-lg font-bold text-[#174B35] font-serif tracking-tight leading-snug truncate">
                {t('dashboardWelcomeBack')}, <span className="text-[#211E19]">{displayName}</span>
              </h1>
              <span className="hidden sm:inline-block font-mono text-[10px] text-[#D9B76A] bg-[#174B35] px-2 py-0.5 rounded-md font-bold shrink-0">
                {memberId}
              </span>
            </div>
            <p className="hidden sm:block text-[11px] text-[#594A3B] leading-tight mt-0.5 truncate">
              {t('dashboardWelcomeSubtitle')}
            </p>
          </div>
        </div>

        {/* Action Bar Right: Cetak Kartu Digital & Target Prompt */}
        <div className="w-full sm:w-auto flex items-center justify-between sm:justify-end space-x-1.5 sm:space-x-2 shrink-0">
          {remainingSeconds > 0 ? (
            <button
              onClick={onNavigateDiscover}
              className="py-1 sm:py-1.5 px-2.5 sm:px-3 rounded-xl bg-amber-500/15 hover:bg-amber-500/25 border border-amber-400/60 text-amber-950 font-bold text-[10px] sm:text-xs transition-all flex items-center space-x-1 cursor-pointer shadow-2xs"
              title={isIndonesian ? `Kurang ${timeStr} untuk mengunci streak hari ini` : `Need ${timeStr} more for daily streak`}
            >
              <Clock className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-amber-600 animate-pulse shrink-0" />
              <span className="hidden sm:inline">{isIndonesian ? `Target: Kurang ${timeStr}` : `Target: ${timeStr} left`}</span>
              <span className="sm:hidden">{isIndonesian ? `Target: ${remMins > 0 ? `${remMins}m` : `${remSecs}s`}` : `${remMins > 0 ? `${remMins}m` : `${remSecs}s`} left`}</span>
            </button>
          ) : (
            <span className="py-1 sm:py-1.5 px-2.5 sm:px-2.5 rounded-xl bg-emerald-50 text-emerald-800 border border-emerald-300 font-bold text-[10px] sm:text-[11px] font-mono flex items-center space-x-1">
              <CheckCircle2 className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-emerald-600 shrink-0" />
              <span className="hidden sm:inline">{isIndonesian ? 'Streak Hari Ini Terkunci' : 'Daily Streak Locked'}</span>
              <span className="sm:hidden">Streak OK</span>
            </span>
          )}

          <button
            onClick={() => setIsCardModalOpen(true)}
            className="py-1 sm:py-1.5 px-2.5 sm:px-3 rounded-xl bg-gradient-to-r from-[#174B35] to-[#0E3825] hover:from-[#123d2b] hover:to-[#0a281a] active:scale-[0.98] text-white font-bold text-[10px] sm:text-xs shadow-2xs transition-all flex items-center space-x-1 sm:space-x-1.5 border border-[#D9B76A]/50 cursor-pointer"
          >
            <CreditCard className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#D9B76A] shrink-0" />
            <span>{t('dashboardPrintCard')}</span>
          </button>
        </div>
      </div>

      {/* 2. MOBILE & TABLET SEGMENTED TAB BAR (< 1024px) - ZERO VERTICAL SCROLL */}
      <div className="lg:hidden grid grid-cols-3 gap-1.5 p-1 bg-white rounded-2xl border border-[#D9B76A]/30 shadow-2xs shrink-0">
        <button
          type="button"
          onClick={() => setMobileDashTab('streak')}
          className={`py-1.5 px-2 rounded-xl text-[11px] font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobileDashTab === 'streak'
              ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
              : 'text-[#594A3B] hover:bg-[#F5F0E6]'
          }`}
        >
          <Flame className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Streak & Stat' : 'Streak & Stats'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileDashTab('honors')}
          className={`py-1.5 px-2 rounded-xl text-[11px] font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobileDashTab === 'honors'
              ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
              : 'text-[#594A3B] hover:bg-[#F5F0E6]'
          }`}
        >
          <Sparkles className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Pangkat & Lencana' : 'Rank & Honors'}</span>
        </button>
        <button
          type="button"
          onClick={() => setMobileDashTab('bookshelf')}
          className={`py-1.5 px-2 rounded-xl text-[11px] font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobileDashTab === 'bookshelf'
              ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
              : 'text-[#594A3B] hover:bg-[#F5F0E6]'
          }`}
        >
          <BookOpen className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">{isIndonesian ? 'Rak Buku 3D' : '3D Bookshelf'}</span>
        </button>
      </div>

      {/* 3. SECTION GRID: READING STREAK (3D FLAME) & MARATIB AL-QURRA' (3D RANK) */}
      <div className={`${mobileDashTab === 'bookshelf' ? 'hidden lg:grid' : 'flex-1 min-h-0 flex flex-col lg:grid'} lg:grid-cols-12 gap-2.5 sm:gap-3 lg:gap-4 items-stretch`}>
        {/* KOLOM KIRI (6 COLS): 3D READING STREAK & ETERNAL FLAME */}
        <div className={`${mobileDashTab === 'streak' ? 'flex-1 min-h-0 flex' : 'hidden lg:flex'} lg:col-span-6 bg-gradient-to-br from-[#0E2E20] via-[#14422F] to-[#0A2217] rounded-2xl lg:rounded-3xl p-3 sm:p-4 lg:p-5 text-white border border-[#D9B76A]/35 shadow-xl relative overflow-hidden space-y-2 sm:space-y-3 lg:space-y-3.5 flex-col justify-between`}>
          {/* Ambient Background Glow */}
          <div className="absolute top-0 right-0 w-64 h-64 bg-amber-500/10 rounded-full blur-3xl pointer-events-none" />

          {/* Header Badge Atas Card */}
          <div className="flex items-center justify-between gap-2 relative z-10 text-[11px]">
            <div className="flex items-center space-x-1.5">
              {flameState === 'active' ? (
                <span className="px-2.5 py-0.5 rounded-lg font-bold bg-[#D9B76A]/20 text-[#D9B76A] border border-[#D9B76A]/40 flex items-center space-x-1">
                  <span className="w-1.5 h-1.5 rounded-full bg-amber-400 animate-pulse" />
                  <span>{t('dashboardFlameActiveBadge')}</span>
                </span>
              ) : flameState === 'in_progress' ? (
                <span className="px-2.5 py-0.5 rounded-lg font-bold bg-amber-500/20 text-amber-300 border border-amber-500/40 flex items-center space-x-1">
                  <span className="w-1.5 h-1.5 rounded-full bg-amber-400 animate-ping" />
                  <span>{t('dashboardFlameWarmingBadge')}</span>
                </span>
              ) : (
                <span className="px-2.5 py-0.5 rounded-lg font-bold bg-stone-800/80 text-stone-400 border border-stone-700/60 flex items-center space-x-1">
                  <span className="w-1.5 h-1.5 rounded-full bg-stone-500" />
                  <span>{t('dashboardFlameInactiveBadge')}</span>
                </span>
              )}

              <span className="px-2 py-0.5 rounded-lg font-bold bg-emerald-500/20 text-emerald-300 border border-emerald-500/40 flex items-center space-x-1 font-mono text-[10px]">
                <ShieldCheck className="w-3 h-3 text-emerald-400" />
                <span>{streakProfile.streakFreezeCount} Freeze</span>
              </span>
            </div>

            <span className="text-[10px] font-mono text-[#D9B76A]/90">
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
                <span className="text-sm">{currentTier.icon}</span>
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
              ) : (
                <span className="text-[10px] text-amber-200/90 flex items-center gap-1">
                  ✨ {t('dashboardTorchCountdownNote').replace('{streak}', String(yesterdayStreak + 1))}
                </span>
              )}
            </div>

            {/* 3D Flame Object */}
            <div className="flex flex-col items-center justify-center p-1 rounded-2xl bg-black/40 border border-[#D9B76A]/30 shrink-0 shadow-lg">
              <Flame3DCanvas isActive={flameState === 'active' || flameState === 'in_progress'} size={110} />
            </div>
          </div>

          {/* Target 5 Menit Membaca Progress Bar */}
          <div className="p-3 rounded-2xl bg-black/35 border border-[#D9B76A]/25 space-y-1.5 shadow-inner relative z-10">
            <div className="flex items-center justify-between text-xs">
              <span className="font-semibold text-stone-200 text-[11px]">{t('dashboardDailyStreakRequirement')}</span>
              <span className="font-mono font-bold text-amber-300 text-[11px]">
                {todayMinutes} / 5 {isIndonesian ? 'mnt' : 'min'} ({Math.min(100, Math.round((todaySeconds / 300) * 100))}%)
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
                style={{ width: `${Math.min(100, Math.round((todaySeconds / 300) * 100))}%` }}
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
                        const details = readingStreakService.getBookDetailsForDate(user?.id, item.dateStr);
                        setSelectedCalendarDay({
                          ...item,
                          booksReadCount: details.length || item.booksReadCount,
                          bookDetails: details
                        });
                      }
                    }}
                    disabled={!isClickable}
                    className={`p-1 rounded-xl border text-center transition-all flex flex-col items-center justify-between min-h-[58px] ${
                      item.isToday ? 'ring-2 ring-amber-400 shadow-md' : ''
                    } ${
                      item.status === 'future'
                        ? 'bg-black/10 border-white/5 text-stone-600 cursor-default opacity-50'
                        : item.status === 'qualified'
                        ? 'bg-emerald-950/60 border-emerald-500/50 text-emerald-200 hover:scale-105 hover:border-emerald-400 cursor-pointer shadow-2xs'
                        : item.status === 'in_progress'
                        ? 'bg-amber-950/40 border-amber-500/50 text-amber-200 hover:scale-105 hover:border-amber-400 cursor-pointer'
                        : 'bg-black/30 border-white/10 text-stone-400 hover:bg-black/50 cursor-pointer'
                    }`}
                  >
                    <span className="text-[8px] font-mono font-bold uppercase">{isIndonesian ? item.dayName : item.dayNameEn}</span>
                    <span className="text-[8px] text-stone-400 font-mono -mt-1">{item.dayNumber}</span>
                    <div className="my-0.5">
                      {item.status === 'qualified' ? (
                        <Flame className="w-3.5 h-3.5 text-amber-400 fill-amber-400 animate-pulse drop-shadow-[0_0_5px_rgba(245,158,11,0.6)]" />
                      ) : item.status === 'in_progress' ? (
                        <Flame className="w-3 h-3 text-amber-500 fill-amber-600/50 animate-pulse" />
                      ) : (
                        <Sparkles className="w-3 h-3 text-stone-600" />
                      )}
                    </div>
                    <span className="text-[8px] font-mono font-semibold">
                      {item.status === 'future' ? '-' : `${item.minutes}m`}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>
        </div>

        {/* KOLOM KANAN (6 COLS): 3D MARATIB AL-QURRA' RANK & MAKTABAH HONORS */}
        <div className={`${mobileDashTab === 'honors' ? 'flex-1 min-h-0 flex' : 'hidden lg:flex'} lg:col-span-6 bg-gradient-to-br from-[#174B35] via-[#13402D] to-[#0D2E20] rounded-2xl lg:rounded-3xl p-3 sm:p-4 lg:p-5 border border-[#D9B76A]/40 text-white shadow-xl relative overflow-hidden flex-col justify-between gap-2.5 sm:gap-3`}>
          <div className="absolute top-0 right-0 w-44 h-44 bg-[#D9B76A]/10 rounded-full blur-3xl pointer-events-none" />

          {/* 1. Header Maqam & Emblem Gelar Literasi */}
          <div className="relative z-10 space-y-2.5">
            <div className="flex items-start justify-between gap-2.5">
              <div className="flex items-center gap-3 min-w-0">
                {/* Emblem Ikon Pangkat */}
                <div className="w-11 h-11 sm:w-12 sm:h-12 rounded-2xl bg-gradient-to-br from-[#D9B76A]/25 via-[#0E2E20] to-[#091F16] border border-[#D9B76A]/55 flex flex-col items-center justify-center shadow-md shrink-0">
                  <span className="text-lg sm:text-xl leading-none">{currentTier.icon}</span>
                  <span className="text-[8px] font-mono font-bold text-[#D9B76A] mt-0.5">LV.{currentTier.level}</span>
                </div>

                <div className="min-w-0">
                  <div className="flex items-center gap-1.5 flex-wrap">
                    <span className="text-[10px] font-mono font-bold tracking-wider text-[#D9B76A] uppercase">
                      MARATIB AL-QURRA' (LEVEL {currentTier.level}/6)
                    </span>
                    <span className="text-[10px] font-mono text-amber-200/90 px-1.5 py-0.2 rounded bg-black/25 border border-[#D9B76A]/25">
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
                className="px-2.5 py-1.5 rounded-xl bg-[#D9B76A]/20 hover:bg-[#D9B76A]/30 text-[#D9B76A] border border-[#D9B76A]/45 text-[11px] font-bold transition-all cursor-pointer flex items-center space-x-1 shadow-2xs shrink-0 whitespace-nowrap"
              >
                <span>{isIndonesian ? '6 Tingkatan' : '6 Tiers'}</span>
                <ChevronRight className="w-3.5 h-3.5" />
              </button>
            </div>

            {/* 2. Progress Bar Menuju Maqam Berikutnya + Ringkasan 3 Metrik Maqam */}
            <div className="p-2.5 sm:p-3 rounded-2xl bg-[#0A2318]/85 border border-[#D9B76A]/30 space-y-2 shadow-inner">
              <div className="flex items-center justify-between gap-2 text-[10px] sm:text-[11px] text-stone-200 font-mono">
                <span className="truncate">{isIndonesian ? currentTier.description : currentTier.descriptionEn}</span>
                <span className="font-bold text-[#D9B76A] shrink-0">
                  {isMaxRank ? 'PUNCAK MAQAM' : `${daysRemaining} ${isIndonesian ? 'hari lagi' : 'days left'}`}
                </span>
              </div>

              <div className="w-full bg-[#071911] h-2 rounded-full overflow-hidden border border-[#D9B76A]/30 p-0.5">
                <div
                  className="bg-gradient-to-r from-amber-500 via-[#D9B76A] to-emerald-400 h-full rounded-full transition-all duration-500"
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
                  <span className="text-[11px] sm:text-xs font-mono font-bold text-[#D9B76A] truncate block tabular-nums">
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
                      className={`p-1 sm:p-1.5 rounded-xl border text-center transition-all cursor-pointer flex flex-col items-center justify-between min-h-[52px] ${
                        isCurrent
                          ? 'bg-[#D9B76A]/25 border-[#D9B76A] text-white ring-1 ring-[#D9B76A]/60 shadow-sm'
                          : isPassed
                          ? 'bg-emerald-950/70 border-emerald-400/40 text-emerald-200 hover:border-emerald-300'
                          : 'bg-black/25 border-white/10 text-stone-400 hover:bg-black/40 hover:text-stone-200'
                      }`}
                      title={`${tier.title} (${tier.meaning}) — Minimal ${tier.minStreak} Hari Streak`}
                    >
                      <span className="text-[8px] font-mono font-bold uppercase text-[#D9B76A]">
                        Lv.{tier.level}
                      </span>
                      <span className="text-xs sm:text-sm my-0.5 leading-none">{tier.icon}</span>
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
              <span className="text-[10px] sm:text-[11px] font-mono font-bold text-[#D9B76A] tracking-wider uppercase">
                MAKTABAH HONORS (3 LENCANA)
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
                  className={`p-1.5 sm:p-2 rounded-2xl border transition-all duration-300 cursor-pointer flex flex-col items-center text-center space-y-0.5 sm:space-y-1 ${
                    badge.unlocked
                      ? 'bg-gradient-to-b from-[#1c5c42] to-[#123d2b] border-[#D9B76A] shadow-lg hover:scale-[1.03]'
                      : 'bg-black/30 border-white/10 opacity-70 hover:opacity-90'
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
                  <span className="text-[9px] font-mono text-[#D9B76A]">
                    {badge.unlocked ? (isIndonesian ? 'Terbuka' : 'Unlocked') : 'Terkunci'}
                  </span>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>

      {/* 4. SECTION: LITERACY STATISTICS WITH 3D DATA OBJECTS */}
      <div className={`${mobileDashTab === 'streak' ? 'block' : 'hidden lg:block'} bg-white rounded-2xl lg:rounded-3xl p-2.5 sm:p-3.5 lg:p-5 border border-[#D9B76A]/30 shadow-xs space-y-2 lg:space-y-3 shrink-0`}>
        <div className="flex items-center justify-between">
          <div className="flex items-center space-x-2">
            <div className="p-1.5 lg:p-2 rounded-xl bg-[#174B35] text-[#D9B76A] shadow-xs">
              <TrendingUp className="w-3.5 h-3.5 lg:w-4 lg:h-4" />
            </div>
            <div>
              <h3 className="text-xs sm:text-sm font-bold font-serif text-[#174B35] uppercase tracking-wider">
                {isIndonesian ? 'Statistik Literasi' : 'Literacy Statistics'}
              </h3>
              <p className="hidden sm:block text-[10px] lg:text-[11px] text-[#594A3B]">
                {filteredStats.label}
              </p>
            </div>
          </div>

          <select
            value={statsFilter}
            onChange={(e) => setStatsFilter(e.target.value as '1d' | '1w' | '1m' | 'all')}
            className="py-1 sm:py-1.5 px-2.5 sm:px-3 rounded-xl bg-[#FAF8F5] border border-[#D9B76A]/40 text-[11px] sm:text-xs font-bold text-[#174B35] focus:outline-none cursor-pointer shadow-2xs"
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
            colorGradient="from-[#174B35] to-[#0E3825]"
            accentBorder="border-[#174B35]/30"
            sublabel={t('statsCompletedSub')}
          />

          <Stats3DCard 
            title={t('dashboardStatTotalPages')}
            value={filteredStats.pageCount}
            iconType="pages"
            colorGradient="from-amber-700 to-amber-900"
            accentBorder="border-amber-700/30"
            sublabel={t('statsPagesSub')}
          />

          <Stats3DCard 
            title={t('dashboardStatHoursRead')}
            value={`${filteredStats.hoursRead} ${isIndonesian ? 'jam' : 'hrs'}`}
            iconType="hours"
            colorGradient="from-sky-700 to-sky-900"
            accentBorder="border-sky-700/30"
            sublabel={t('statsHoursSub')}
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
      
      {/* Modal Detail Aktivitas Kalender */}
      {selectedCalendarDay && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-xs animate-fade-in">
          <div className="bg-white rounded-3xl max-w-sm w-full p-6 shadow-2xl border border-[#D9B76A]/40 space-y-4 relative animate-scale-up">
            <div className="flex items-center justify-between pb-3 border-b border-stone-200">
              <div className="flex items-center space-x-2">
                <div className={`p-2 rounded-xl ${
                  selectedCalendarDay.status === 'qualified' 
                    ? 'bg-emerald-100 text-emerald-800' 
                    : selectedCalendarDay.status === 'in_progress'
                    ? 'bg-amber-100 text-amber-800'
                    : 'bg-stone-100 text-stone-600'
                }`}>
                  <CalendarIcon className="w-4 h-4" />
                </div>
                <div>
                  <h3 className="text-sm font-bold text-[#174B35] font-serif">{t('dashboardDayDetailTitle')}</h3>
                  <span className="text-[11px] text-[#594A3B] font-mono">{selectedCalendarDay.dateStr}</span>
                </div>
              </div>
              <button
                onClick={() => setSelectedCalendarDay(null)}
                className="w-7 h-7 rounded-full bg-stone-100 hover:bg-stone-200 flex items-center justify-center text-stone-500 hover:text-stone-800 text-xs font-bold transition-all cursor-pointer"
              >
                ✕
              </button>
            </div>

            {/* Status Validasi Obor */}
            <div className={`p-3.5 rounded-2xl border flex items-center space-x-3 ${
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
                  <Flame className="w-6 h-6 text-amber-500 fill-amber-400 animate-pulse" />
                ) : selectedCalendarDay.status === 'in_progress' ? (
                  <Flame className="w-5 h-5 text-amber-600 fill-amber-500/40" />
                ) : (
                  <Sparkles className="w-5 h-5 text-stone-400" />
                )}
              </div>
              <div className="space-y-0.5">
                <span className="text-xs font-bold block">
                  {selectedCalendarDay.status === 'qualified'
                    ? t('dashboardDayDetailQualified')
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
            <div className="grid grid-cols-3 gap-2 text-center pt-1">
              <div className="p-2.5 rounded-xl bg-stone-50 border border-stone-200">
                <span className="text-[10px] text-stone-500 block">{t('dashboardDayDetailDuration')}</span>
                <span className="text-sm font-extrabold font-mono text-[#174B35]">
                  {selectedCalendarDay.minutes}m
                </span>
              </div>
              <div className="p-2.5 rounded-xl bg-stone-50 border border-stone-200">
                <span className="text-[10px] text-stone-500 block">{t('dashboardDayDetailPages')}</span>
                <span className="text-sm font-extrabold font-mono text-[#174B35]">
                  {selectedCalendarDay.pages}
                </span>
              </div>
              <div className="p-2.5 rounded-xl bg-stone-50 border border-stone-200">
                <span className="text-[10px] text-stone-500 block">{t('dashboardDayDetailBooks')}</span>
                <span className="text-sm font-extrabold font-mono text-[#174B35]">
                  {selectedCalendarDay.booksReadCount}
                </span>
              </div>
            </div>

            {/* Rincian Naskah Dibaca Pada Hari Itu & Halaman Terakhir Dibaca */}
            <div className="pt-2.5 border-t border-stone-200 space-y-2 text-left">
              <div className="flex items-center justify-between">
                <span className="text-[11px] font-mono font-bold text-[#174B35] uppercase tracking-wider block">
                  {isIndonesian ? 'Naskah Dibaca' : 'Manuscripts Read'}
                </span>
                <span className="text-[10px] font-mono text-stone-500 font-bold">
                  {selectedCalendarDay.bookDetails?.length || selectedCalendarDay.booksReadCount} {isIndonesian ? 'Buku' : 'Books'}
                </span>
              </div>

              {selectedCalendarDay.bookDetails && selectedCalendarDay.bookDetails.length > 0 ? (
                <div className="space-y-2 max-h-44 overflow-y-auto pr-1">
                  {selectedCalendarDay.bookDetails.map((b, idx) => (
                    <div key={idx} className="p-2.5 rounded-xl bg-[#FAF8F5] border border-[#D9B76A]/30 flex items-center justify-between space-x-2 shadow-2xs">
                      <div className="flex items-center space-x-2.5 min-w-0 flex-1">
                        <div className="w-8 h-8 rounded-lg bg-[#174B35] text-[#D9B76A] flex items-center justify-center shrink-0 shadow-2xs">
                          <BookOpen className="w-4 h-4" />
                        </div>
                        <div className="min-w-0 flex-1">
                          <span className="text-xs font-bold text-[#174B35] block truncate font-serif">
                            {b.bookTitle}
                          </span>
                          <span className="text-[10px] text-[#594A3B] block font-mono mt-0.5">
                            {isIndonesian ? 'Halaman terakhir:' : 'Last page:'} <strong className="text-[#174B35] font-extrabold">Hal. {b.lastReadPage}</strong> {b.totalPages ? `dari ${b.totalPages}` : ''}
                          </span>
                        </div>
                      </div>
                      {b.totalPages && b.totalPages > 0 ? (
                        <span className="text-[10px] font-mono font-bold text-[#174B35] bg-[#174B35]/10 px-2 py-0.5 rounded-md shrink-0">
                          {Math.min(100, Math.round((b.lastReadPage / b.totalPages) * 100))}%
                        </span>
                      ) : null}
                    </div>
                  ))}
                </div>
              ) : (
                <div className="p-3 rounded-xl bg-stone-50 border border-stone-200 text-center text-xs text-stone-500 italic">
                  {selectedCalendarDay.status === 'future'
                    ? (isIndonesian ? 'Hari ini belum terjadi' : 'Future date')
                    : (isIndonesian ? 'Belum ada naskah yang dibaca pada tanggal ini.' : 'No manuscripts read on this date.')}
                </div>
              )}
            </div>

            <button
              onClick={() => setSelectedCalendarDay(null)}
              className="w-full py-2.5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white font-bold text-xs shadow-md transition-all cursor-pointer"
            >
              {t('dashboardDayDetailCloseBtn')}
            </button>
          </div>
        </div>
      )}

      {/* Modal Fullscreen Badge Showcase (Maktabah Honors Medallion) */}
      {selectedHonorBadge && (
        <div 
          className="fixed inset-0 z-50 flex items-center justify-center p-4 sm:p-6 bg-black/80 backdrop-blur-md animate-fade-in"
          onClick={() => setSelectedHonorBadge(null)}
        >
          <div 
            className="relative w-full max-w-lg bg-gradient-to-b from-[#0E2E20] via-[#14422F] to-[#0A2217] rounded-3xl p-6 sm:p-8 text-white border-2 border-[#D9B76A]/60 shadow-[0_25px_60px_-15px_rgba(0,0,0,0.8)] overflow-hidden animate-scale-up max-h-[92vh] overflow-y-auto space-y-5"
            onClick={(e) => e.stopPropagation()}
          >
            <div className={`absolute top-10 left-1/2 -translate-x-1/2 w-64 h-64 bg-gradient-to-tr ${selectedHonorBadge.accentGradient} opacity-30 rounded-full blur-3xl pointer-events-none animate-pulse`} />

            <button
              onClick={() => setSelectedHonorBadge(null)}
              className="absolute top-4 right-4 z-20 w-8 h-8 rounded-full bg-black/40 hover:bg-black/70 border border-white/20 flex items-center justify-center text-stone-300 hover:text-white transition-all cursor-pointer"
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
                <span className="text-[10px] font-mono font-bold tracking-widest text-[#D9B76A] uppercase block">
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

            <div className="p-4 rounded-2xl bg-black/40 border border-[#D9B76A]/30 space-y-2">
              <p className="text-xs text-stone-200 leading-relaxed">
                {selectedHonorBadge.desc}
              </p>
              <p className="text-[11px] text-amber-300/90 font-mono">
                📋 {selectedHonorBadge.requirementsText}
              </p>
            </div>

            <button
              onClick={() => setSelectedHonorBadge(null)}
              className="w-full py-3 rounded-2xl bg-gradient-to-r from-[#D9B76A] to-[#cbb061] text-[#174B35] font-extrabold text-xs shadow-xl transition-all hover:brightness-110 cursor-pointer"
            >
              Tutup Showcase Lencana
            </button>
          </div>
        </div>
      )}

      {/* Modal 6 Jenjang Maratib Al-Qurra' */}
      {showAllTiersModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-xs animate-fade-in">
          <div className="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-[#D9B76A]/40 space-y-4 relative animate-scale-up max-h-[90vh] flex flex-col">
            <div className="flex items-center justify-between pb-3 border-b border-stone-200 shrink-0">
              <div className="flex items-center space-x-2">
                <div className="p-2 rounded-xl bg-[#174B35] text-[#D9B76A]">
                  <Award className="w-5 h-5" />
                </div>
                <div>
                  <h3 className="text-base font-bold text-[#174B35] font-serif">MARATIB AL-QURRA'</h3>
                  <span className="text-xs text-[#594A3B]">The Ranks of Readers (6 Tingkatan)</span>
                </div>
              </div>
              <button
                onClick={() => setShowAllTiersModal(false)}
                className="w-7 h-7 rounded-full bg-stone-100 hover:bg-stone-200 flex items-center justify-center text-stone-500 hover:text-stone-800 text-xs font-bold transition-all cursor-pointer"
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
                        ? 'bg-[#174B35] text-white border-[#D9B76A] shadow-md'
                        : isUnlocked
                        ? 'bg-amber-50/50 border-amber-200 text-stone-800'
                        : 'bg-stone-50 border-stone-200 text-stone-400'
                    }`}
                  >
                    <div className="flex items-center justify-between mb-1">
                      <span className="text-[10px] font-mono font-bold tracking-wider uppercase text-[#D9B76A]">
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
                    <p className={`text-xs mt-0.5 ${isCurrent ? 'text-amber-200 font-semibold' : 'text-[#594A3B]'}`}>
                      {tTier.meaning}
                    </p>
                    <p className={`text-xs mt-2 ${isCurrent ? 'text-stone-200' : 'text-stone-600'}`}>
                      {isIndonesian ? tTier.description : tTier.descriptionEn}
                    </p>

                    <div className="mt-3 pt-2 border-t border-current/10 flex items-center justify-between text-[11px] font-mono">
                      <span>
                        {isUnlocked ? (
                          <span className="text-emerald-500 font-bold flex items-center gap-1">
                            <CheckCircle2 className="w-3.5 h-3.5" />
                            {isIndonesian ? 'Tercapai' : 'Unlocked'}
                          </span>
                        ) : (
                          <span>{tTier.minStreak - currentStreak} hari lagi</span>
                        )}
                      </span>
                      <span>
                        {isMaxRank ? '91+ Hari' : `${tTier.minStreak}–${tTier.maxStreak} Hari`}
                      </span>
                    </div>
                  </div>
                );
              })}
            </div>

            <button
              onClick={() => setShowAllTiersModal(false)}
              className="w-full py-2.5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white font-bold text-xs shadow-md transition-all cursor-pointer shrink-0"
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
