import { getSupabaseClient } from '../lib/supabase';
import { readingProgressService } from './readingProgressService';
import {
  hasBloatedAuthMetadata,
  purgeLegacyBloatedAuthMetadata
} from '../lib/authHeaderGuard';

export interface MasteryTier {
  level: number;
  title: string; // Nama Arab Latin
  meaning: string; // Makna bahasa Indonesia
  titleEn: string;
  minStreak: number;
  maxStreak: number;
  icon: string;
  logoUrl: string;
  color: string;
  bgColor: string;
  borderColor: string;
  description: string;
  descriptionEn: string;
}

export type HonorBadgeKey = 'torch_keeper' | 'ddc_explorer' | 'manuscript_finisher';
export type HonorBadgeStatus = 'LOCKED' | 'IN_PROGRESS' | 'UNLOCKED';

export interface MaktabahHonorBadge {
  id: HonorBadgeKey;
  title: string;
  subtitle: string;
  arabicTitle: string;
  desc: string;
  quote: string;
  icon: string;
  status: HonorBadgeStatus;
  unlocked: boolean;
  unlockedAt?: string | null;
  progressCurrent: number;
  progressTarget: number;
  progressText: string;
  badgeColor: string;
  accentGradient: string;
  requirementsText: string;
  details: {
    label: string;
    value: string | number;
  }[];
  extraList?: { title: string; subtitle?: string; date?: string }[];
}

export const MARATIB_AL_QURRA_SYSTEM = {
  title: "MARATIB AL-QURRA'",
  subtitle: "The Ranks of Readers",
  meaning: "Jenjang atau tingkatan para pembaca berdasarkan kedisiplinan membaca.",
};

export const MAKTABAH_MASTERY_TIERS: MasteryTier[] = [
  {
    level: 1,
    title: "Mubtadi' al-Qira'ah",
    meaning: "Pemula Membaca",
    titleEn: "The Novice Reader",
    minStreak: 0,
    maxStreak: 3,
    icon: '🌱',
    logoUrl: '/assets/aistudio/rank_level_1.png',
    color: '#10B981',
    bgColor: 'bg-emerald-50 text-emerald-800',
    borderColor: 'border-emerald-300',
    description: 'Tahap awal membangun kebiasaan membaca harian di perpustakaan digital Maktabah.',
    descriptionEn: 'The initial stage of cultivating daily reading habits in the digital library.'
  },
  {
    level: 2,
    title: "Talib al-Ma'rifah",
    meaning: "Pencari Pengetahuan",
    titleEn: "The Seeker of Knowledge",
    minStreak: 4,
    maxStreak: 7,
    icon: '📜',
    logoUrl: '/assets/aistudio/rank_level_2.png',
    color: '#2EAF90',
    bgColor: 'bg-amber-50 text-amber-900',
    borderColor: 'border-amber-300',
    description: 'Pencari ilmu yang istikamah menjelajahi lembaran naskah ilmu perpustakaan.',
    descriptionEn: 'A steadfast knowledge seeker exploring the library’s classical manuscripts.'
  },
  {
    level: 3,
    title: "Alim Nashi'",
    meaning: "Cendekia yang Berkembang",
    titleEn: "The Emerging Scholar",
    minStreak: 8,
    maxStreak: 21,
    icon: '💡',
    logoUrl: '/assets/aistudio/rank_level_3.png',
    color: '#F59E0B',
    bgColor: 'bg-yellow-50 text-yellow-900',
    borderColor: 'border-yellow-400',
    description: 'Cendekia muda yang menguasai ritme membaca dan membangun kedalaman literasi.',
    descriptionEn: 'An emerging scholar mastering reading rhythms and cultivating deep literacy.'
  },
  {
    level: 4,
    title: "Qari' Mutamarris",
    meaning: "Pembaca Berpengalaman",
    titleEn: "The Seasoned Reader",
    minStreak: 22,
    maxStreak: 45,
    icon: '📖',
    logoUrl: '/assets/aistudio/rank_level_4.png',
    color: '#059669',
    bgColor: 'bg-[#166554]/15 text-[#166554]',
    borderColor: 'border-[#166554]',
    description: 'Pembaca berpengalaman dengan kedisiplinan membaca tinggi dan konsistensi kuat.',
    descriptionEn: 'A seasoned reader with high literacy discipline and enduring consistency.'
  },
  {
    level: 5,
    title: "Haris al-Ma'rifah",
    meaning: "Penjaga Pengetahuan",
    titleEn: "The Guardian of Knowledge",
    minStreak: 46,
    maxStreak: 90,
    icon: '🏛️',
    logoUrl: '/assets/aistudio/rank_level_5.png',
    color: '#047857',
    bgColor: 'bg-teal-50 text-teal-900',
    borderColor: 'border-teal-400',
    description: 'Penjaga khazanah pengetahuan sejati dengan pemahaman lintas disiplin DDC.',
    descriptionEn: 'A true guardian of knowledge with cross-disciplinary DDC understanding.'
  },
  {
    level: 6,
    title: "Khazin al-Ma'rifah",
    meaning: "Penjaga Khazanah Pengetahuan",
    titleEn: "The Treasury Keeper",
    minStreak: 91,
    maxStreak: 9999,
    icon: '👑',
    logoUrl: '/assets/aistudio/rank_level_6.png',
    color: '#EAB308',
    bgColor: 'bg-gradient-to-r from-amber-100 to-yellow-200 text-amber-950',
    borderColor: 'border-amber-500',
    description: 'Tingkatan tertinggi (MAX RANK), penguasa obor abadi penjaga khazanah naskah Maktabah.',
    descriptionEn: 'The supreme rank, legendary keeper of the eternal library torch.'
  }
];

export interface ReadingSessionRecord {
  id: string;
  bookId: string;
  bookTitle?: string;
  ddcCode?: string;
  pagesRead: number;
  durationSeconds: number;
  dateStr: string; // YYYY-MM-DD
  timestamp: string;
}

export interface DailyBookDetail {
  bookId: string;
  bookTitle: string;
  lastReadPage: number;
  previousLastReadPage?: number;
  totalPages?: number;
  coverPath?: string | null;
  author?: string | null;
  ddcCode?: string | null;
  durationSeconds?: number;
  pagesRead?: number;
}

export interface LiteracyBookStatItem {
  bookId: string;
  bookTitle: string;
  author: string | null;
  ddcCode: string | null;
  coverPath: string | null;
  currentPage: number;
  previousLastReadPage?: number;
  pagesReadInRange?: number;
  totalPages: number;
  progressPercent: number;
  isCompleted: boolean;
  completedAt: string | null;
  updatedAt: string;
  durationSeconds: number;
  formattedDurationId: string;
  formattedDurationEn: string;
}

export interface ReadingDailySummary {
  dateStr: string;
  totalMinutes: number;
  totalSeconds?: number;
  totalPages: number;
  booksRead: string[]; // unique bookIds
  bookDetails?: Record<string, DailyBookDetail>; // rincian judul buku & halaman terakhir dibaca pada hari itu
  ddcCodes: string[]; // unique ddcCodes
  isQualified: boolean; // >= 15 mins (900s) mulai hari ini ke depan; >= 5 mins (300s) untuk hari-hari sebelumnya
  isTargetMet: boolean; // >= dailyTargetMinutes (15 mins)
  requiredMinutes?: number; // 15 untuk hari baru, 5 untuk hari historis
}

export interface UserStreakProfile {
  userId: string;
  currentStreak: number;
  longestStreak: number;
  totalReadingDays: number;
  totalLoginDays: number; // Jumlah total hari unik pemustaka login
  consecutiveLoginDays: number; // Rangkaian hari login berturut-turut
  lastLoginDate: string | null;
  loginDates: string[]; // Riwayat tanggal unik login pemustaka
  lastQualifiedDate: string | null;
  xpPoints: number;
  streakFreezeCount: number;
  dailyTargetMinutes: number; // default 15 mins
  isClaimedToday: boolean;
  totalHoursRead: number;
  totalCompletedBooks: number;
  totalPageCount: number;
}

const STORAGE_PREFIX = 'maktabah_reading_streak_';
export const CURRENT_STREAK_TARGET_MINUTES = 15;
export const CURRENT_STREAK_TARGET_SECONDS = 900;
export const LEGACY_STREAK_TARGET_MINUTES = 5;
export const LEGACY_STREAK_TARGET_SECONDS = 300;
export const STREAK_COMPENSATION_MAX_DAYS = 2;

class ReadingStreakService {
  /**
   * Mengambil tanggal kalender hari ini dalam format WIB / Asia/Jakarta (YYYY-MM-DD)
   */
  public getTodayDateStr(): string {
    return this.toWibDateStr(new Date());
  }

  /**
   * Mengonversi ISO timestamp atau objek Date ke format tanggal kalender WIB / Asia/Jakarta (YYYY-MM-DD).
   * Jika input sudah berformat YYYY-MM-DD, dikembalikan apa adanya.
   */
  public toWibDateStr(isoOrDate?: string | Date | null): string {
    if (!isoOrDate) return '';
    if (typeof isoOrDate === 'string') {
      const trimmed = isoOrDate.trim();
      if (/^\d{4}-\d{2}-\d{2}$/.test(trimmed)) {
        return trimmed;
      }
    }
    const parsedDate = isoOrDate instanceof Date ? isoOrDate : new Date(isoOrDate);
    if (Number.isNaN(parsedDate.getTime())) {
      return typeof isoOrDate === 'string' ? isoOrDate.split('T')[0] : '';
    }
    const formatter = new Intl.DateTimeFormat('en-CA', {
      timeZone: 'Asia/Jakarta',
      year: 'numeric',
      month: '2-digit',
      day: '2-digit'
    });
    return formatter.format(parsedDate);
  }

  /**
   * Menentukan batas syarat minimal streak untuk suatu tanggal:
   * - Hari-hari sebelumnya (dateStr < todayStr) yang belum ditandai aturan 15 menit tetap memakai syarat historis 5 menit (300 detik).
   * - Hari ini dan ke depannya (dateStr >= todayStr) memakai syarat 15 menit (900 detik).
   */
  public getStreakRequirementForDate(
    dateStr?: string,
    summary?: ReadingDailySummary | null,
    todayDateStr?: string
  ): { minSeconds: number; minMinutes: number } {
    const today = todayDateStr || this.getTodayDateStr();
    const isLegacyDay =
      Boolean(dateStr && dateStr < today) &&
      summary?.requiredMinutes !== CURRENT_STREAK_TARGET_MINUTES;

    if (isLegacyDay) {
      return {
        minSeconds: LEGACY_STREAK_TARGET_SECONDS,
        minMinutes: LEGACY_STREAK_TARGET_MINUTES
      };
    }

    return {
      minSeconds: CURRENT_STREAK_TARGET_SECONDS,
      minMinutes: CURRENT_STREAK_TARGET_MINUTES
    };
  }

  /**
   * Memeriksa apakah obor streak pada suatu hari dinyatakan menyala (qualified):
   * - Untuk hari-hari sebelumnya (dateStr < today): tetap menyala bila sudah isQualified atau >= 5 menit (300 detik).
   * - Untuk hari ini dan ke depannya: wajib minimal 15 menit (900 detik) membaca aktif.
   */
  public isDayStreakIgnited(summary?: ReadingDailySummary | null, todayDateStr?: string): boolean {
    if (!summary) return false;
    const today = todayDateStr || this.getTodayDateStr();
    const { minSeconds, minMinutes } = this.getStreakRequirementForDate(summary.dateStr, summary, today);
    const isHistoricalLegacy =
      Boolean(summary.dateStr && summary.dateStr < today) &&
      summary.requiredMinutes !== CURRENT_STREAK_TARGET_MINUTES;

    if (isHistoricalLegacy && summary.isQualified) {
      return true;
    }

    return Boolean(
      (summary.totalSeconds ?? 0) >= minSeconds ||
      (summary.totalMinutes ?? 0) >= minMinutes
    );
  }

  /**
   * Mengambil profil streak pemustaka dari localStorage dengan sanitasi ketat
   */
  public getStreakProfile(userId: string = 'default_user'): UserStreakProfile {
    const key = `${STORAGE_PREFIX}profile_${userId}`;
    const today = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);
    const ignitedDates = Object.keys(summaries).filter(d => this.isDayStreakIgnited(summaries[d]));
    const qualifiedDays = ignitedDates.length;

    try {
      const saved = localStorage.getItem(key);
      if (saved) {
        const parsed: UserStreakProfile = JSON.parse(saved);

        // Pastikan field login terdefinisi dan mencakup seluruh hari aktif membaca
        const loginSet = new Set<string>(Array.isArray(parsed.loginDates) ? parsed.loginDates : []);
        loginSet.add(today);
        Object.keys(summaries).forEach(dateKey => {
          const s = summaries[dateKey];
          if (s && ((s.totalSeconds ?? 0) > 0 || (s.totalMinutes ?? 0) > 0 || s.isQualified)) {
            loginSet.add(dateKey);
          }
        });
        parsed.loginDates = Array.from(loginSet).sort();
        parsed.totalLoginDays = Math.max(1, parsed.loginDates.length);

        // Sanitasi ketat: Jika pengguna belum memiliki hari kualifikasi di database/summaries,
        // maka currentStreak dan totalReadingDays WAJIB 0!
        const calculatedStreak = this.calculateDeterministicStreak(userId, summaries);
        if (qualifiedDays === 0) {
          parsed.currentStreak = 0;
          parsed.longestStreak = 0;
          parsed.totalReadingDays = 0;
          parsed.lastQualifiedDate = null;
          parsed.streakFreezeCount = STREAK_COMPENSATION_MAX_DAYS;
          parsed.isClaimedToday = false;
        } else {
          // Sinkronkan streak, kompensasi 2 hari (freeze), dan reset ke 0 secara deterministik
          parsed.currentStreak = calculatedStreak.currentStreak;
          parsed.longestStreak = Math.max(
            parsed.longestStreak || 0,
            calculatedStreak.longestChain,
            calculatedStreak.currentStreak
          );
          parsed.totalReadingDays = qualifiedDays;
          parsed.streakFreezeCount = calculatedStreak.freezeRemaining;
          parsed.isClaimedToday = calculatedStreak.isTodayQualified;
          const sortedIgnited = [...ignitedDates].sort();
          parsed.lastQualifiedDate = sortedIgnited[sortedIgnited.length - 1] || null;
        }

        this.saveStreakProfile(parsed);
        return parsed;
      }
    } catch (e) {
      console.warn('Gagal membaca profile streak:', e);
    }

    // Default Profil Pemustaka Baru (Mulai murni dari 0 tanpa data palsu/hardcode)
    const initialCalculated = this.calculateDeterministicStreak(userId, summaries);
    const initialProfile: UserStreakProfile = {
      userId,
      currentStreak: initialCalculated.currentStreak,
      longestStreak: Math.max(initialCalculated.longestChain, initialCalculated.currentStreak),
      totalReadingDays: qualifiedDays,
      totalLoginDays: Math.max(1, qualifiedDays),
      consecutiveLoginDays: Math.max(1, qualifiedDays),
      lastLoginDate: today,
      loginDates: Array.from(new Set([today, ...ignitedDates])).sort(),
      lastQualifiedDate: ignitedDates.length > 0 ? [...ignitedDates].sort()[ignitedDates.length - 1] : null,
      xpPoints: 0,
      streakFreezeCount: initialCalculated.freezeRemaining,
      dailyTargetMinutes: 15,
      isClaimedToday: initialCalculated.isTodayQualified,
      totalHoursRead: 0,
      totalCompletedBooks: 0,
      totalPageCount: 0
    };
    this.saveStreakProfile(initialProfile);
    return initialProfile;
  }

  /**
   * Menyimpan data profil streak pemustaka
   */
  public saveStreakProfile(profile: UserStreakProfile): void {
    const key = `${STORAGE_PREFIX}profile_${profile.userId}`;
    try {
      localStorage.setItem(key, JSON.stringify(profile));
    } catch (e) {
      console.warn('Gagal menyimpan profile streak:', e);
    }
  }

  /**
   * Mencatat dan memperbarui hari login harian pengguna secara otomatis
   */
  public trackDailyLogin(userId: string = 'default_user'): { totalLoginDays: number; consecutiveLoginDays: number } {
    const profile = this.getStreakProfile(userId);
    const today = this.getTodayDateStr();

    if (!Array.isArray(profile.loginDates)) {
      profile.loginDates = [];
    }

    if (!profile.loginDates.includes(today)) {
      profile.loginDates.push(today);
      profile.loginDates.sort();
      profile.totalLoginDays = profile.loginDates.length;

      const yesterdayStr = this.getPreviousDateStr(today, 1);
      if (profile.lastLoginDate === yesterdayStr) {
        profile.consecutiveLoginDays = (profile.consecutiveLoginDays || 1) + 1;
      } else if (profile.lastLoginDate !== today) {
        profile.consecutiveLoginDays = 1;
      }
      profile.lastLoginDate = today;
      this.saveStreakProfile(profile);
    } else {
      profile.totalLoginDays = Math.max(profile.totalLoginDays || 1, profile.loginDates.length);
      this.saveStreakProfile(profile);
    }

    return {
      totalLoginDays: profile.totalLoginDays || 1,
      consecutiveLoginDays: profile.consecutiveLoginDays || 1
    };
  }

  /**
   * Menghitung streak deterministik dengan aturan perlindungan kompensasi 2 hari:
   * - Apabila user tidak memenuhi syarat menyalakan api pada suatu hari, api hari itu tetap padam.
   * - Opsi 1 (Perlindungan Kompensasi 2 Hari): Jeda maksimal 2 hari kalender penuh yang terlewat
   *   masih melindungi rangkaian streak. Jika sebelum/selama batas 2 hari kompensasi user kembali
   *   menjalankan syarat, streak berlanjut (+1 dari rangkaian sebelumnya).
   * - Opsi 2 (Melebihi 2 Hari Kompensasi): Jika user tidak kembali setelah 2 hari kompensasi berakhir
   *   (jeda > 2 hari penuh / >= 3 hari terlewat), streak otomatis di-reset mulai dari 0 (atau 1 bila hari ini menyala).
   */
  public calculateDeterministicStreak(
    userId: string = 'default_user', 
    customSummaries?: Record<string, ReadingDailySummary>
  ): {
    currentStreak: number;
    yesterdayStreak: number;
    isTodayQualified: boolean;
    freezeRemaining: number;
    compensationDaysUsed: number;
    wasResetAfterGracePeriod: boolean;
    longestChain: number;
  } {
    const summaries = customSummaries || this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();

    const todaySummary = summaries[todayStr];
    const isTodayQualified = this.isDayStreakIgnited(todaySummary, todayStr);

    // Ambil seluruh tanggal sebelum hari ini di mana obor streak pengguna menyala, urut kronologis
    const pastIgnitedDates = Object.keys(summaries)
      .filter(dateStr => dateStr < todayStr && this.isDayStreakIgnited(summaries[dateStr], todayStr))
      .sort();

    if (pastIgnitedDates.length === 0) {
      return {
        currentStreak: isTodayQualified ? 1 : 0,
        yesterdayStreak: 0,
        isTodayQualified,
        freezeRemaining: STREAK_COMPENSATION_MAX_DAYS,
        compensationDaysUsed: 0,
        wasResetAfterGracePeriod: false,
        longestChain: isTodayQualified ? 1 : 0
      };
    }

    // Evaluasi rantai kronologis antar hari aktif sebelumnya dengan toleransi kompensasi maks. 2 hari
    let activeChain = 1;
    let bestPastChain = 1;
    for (let i = 1; i < pastIgnitedDates.length; i++) {
      const prevDate = pastIgnitedDates[i - 1];
      const currDate = pastIgnitedDates[i];
      const missedDays = Math.max(0, this.calculateDaysBetween(prevDate, currDate) - 1);
      if (missedDays <= STREAK_COMPENSATION_MAX_DAYS) {
        activeChain += 1;
      } else {
        activeChain = 1;
      }
      if (activeChain > bestPastChain) {
        bestPastChain = activeChain;
      }
    }

    // Evaluasi jeda berjalan dari hari aktif terakhir menuju hari ini (jumlah hari penuh yang terlewat sebelum hari ini)
    const lastPastDate = pastIgnitedDates[pastIgnitedDates.length - 1];
    const trailingMissedDays = Math.max(0, this.calculateDaysBetween(lastPastDate, todayStr) - 1);

    let yesterdayStreak = activeChain;
    let compensationDaysUsed = 0;
    let freezeRemaining = STREAK_COMPENSATION_MAX_DAYS;
    let wasResetAfterGracePeriod = false;

    if (trailingMissedDays <= STREAK_COMPENSATION_MAX_DAYS) {
      // Opsi 1: Masih dalam perlindungan kompensasi 2 hari
      yesterdayStreak = activeChain;
      if (isTodayQualified) {
        // Kembali memenuhi syarat tepat waktu -> streak berlanjut & kuota kompensasi pulih
        compensationDaysUsed = 0;
        freezeRemaining = STREAK_COMPENSATION_MAX_DAYS;
      } else {
        compensationDaysUsed = trailingMissedDays;
        freezeRemaining = Math.max(0, STREAK_COMPENSATION_MAX_DAYS - trailingMissedDays);
      }
    } else {
      // Opsi 2: Melewati batas 2 hari kompensasi -> streak dimulai dari 0
      yesterdayStreak = 0;
      compensationDaysUsed = 0;
      freezeRemaining = STREAK_COMPENSATION_MAX_DAYS;
      wasResetAfterGracePeriod = !isTodayQualified;
    }

    const currentStreak = isTodayQualified ? yesterdayStreak + 1 : yesterdayStreak;
    const longestChain = Math.max(bestPastChain, currentStreak);

    return {
      currentStreak,
      yesterdayStreak,
      isTodayQualified,
      freezeRemaining,
      compensationDaysUsed,
      wasResetAfterGracePeriod,
      longestChain
    };
  }

  /**
   * Menghitung ulang rantai streak secara murni dan deterministik berdasarkan riwayat harian
   */
  public recalculateStreak(userId: string = 'default_user'): UserStreakProfile {
    const profile = this.getStreakProfile(userId);
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();

    const calculated = this.calculateDeterministicStreak(userId, summaries);
    const { currentStreak, isTodayQualified, freezeRemaining, longestChain } = calculated;

    profile.currentStreak = currentStreak;
    profile.longestStreak = Math.max(profile.longestStreak || 0, longestChain, currentStreak);
    profile.streakFreezeCount = freezeRemaining;
    profile.isClaimedToday = isTodayQualified;

    const ignitedDates = Object.keys(summaries)
      .filter(d => this.isDayStreakIgnited(summaries[d], todayStr))
      .sort();

    if (isTodayQualified) {
      profile.lastQualifiedDate = todayStr;
      if (!profile.loginDates.includes(todayStr)) {
        profile.loginDates.push(todayStr);
      }
    } else {
      profile.lastQualifiedDate = ignitedDates.length > 0 ? ignitedDates[ignitedDates.length - 1] : null;
    }

    const qualifiedDays = ignitedDates.length;
    profile.totalReadingDays = qualifiedDays;
    profile.totalLoginDays = Math.max(profile.totalLoginDays || 1, profile.loginDates.length, qualifiedDays);

    this.saveStreakProfile(profile);
    return profile;
  }

  /**
   * Mengambil tier level berdasarkan hari streak
   */
  public getMasteryTier(streakDays: number): MasteryTier {
    for (let i = MAKTABAH_MASTERY_TIERS.length - 1; i >= 0; i--) {
      if (streakDays >= MAKTABAH_MASTERY_TIERS[i].minStreak) {
        return MAKTABAH_MASTERY_TIERS[i];
      }
    }
    return MAKTABAH_MASTERY_TIERS[0];
  }

  /**
   * Mengambil tier berikutnya
   */
  public getNextMasteryTier(currentTier: MasteryTier): MasteryTier | null {
    const nextIndex = currentTier.level;
    if (nextIndex < MAKTABAH_MASTERY_TIERS.length) {
      return MAKTABAH_MASTERY_TIERS[nextIndex];
    }
    return null;
  }

  /**
   * Menghitung peringkat Maratib Al-Qurra' secara murni (read-only, tanpa mengubah localStorage)
   * dari daftar baris reading_sessions milik pemustaka tertentu.
   */
  public computeRankFromSessionRows(sessionRows: any[] = []): {
    currentStreak: number;
    tier: MasteryTier;
    totalQualifiedDays: number;
  } {
    if (!Array.isArray(sessionRows) || sessionRows.length === 0) {
      return {
        currentStreak: 0,
        tier: MAKTABAH_MASTERY_TIERS[0],
        totalQualifiedDays: 0
      };
    }

    const todayStr = this.getTodayDateStr();
    const dailySecondsMap: Record<string, number> = {};

    sessionRows.forEach((row: any) => {
      if (!row?.created_at) return;
      // Abaikan buku yang sudah diarsipkan, tidak published, atau dihapus jika relasi book disertakan
      if ('book' in row && row.book === null) return;
      if (row.book) {
        if (row.book.status && row.book.status !== 'published') return;
        if (row.book.deleted_at) return;
      }

      const dateStr = this.toWibDateStr(row.created_at);
      if (!dateStr) return;

      const rawSeconds = Number(row.duration_seconds) || 0;
      const rawMinutes = Number(row.duration_minutes) || 0;
      const addedSeconds = rawSeconds > 0 ? rawSeconds : Math.round(rawMinutes * 60);
      if (addedSeconds <= 0) return;

      dailySecondsMap[dateStr] = (dailySecondsMap[dateStr] || 0) + addedSeconds;
    });

    const tempSummaries: Record<string, ReadingDailySummary> = {};
    let totalQualifiedDays = 0;

    Object.entries(dailySecondsMap).forEach(([dateStr, totalSeconds]) => {
      const totalMinutes = Math.floor(totalSeconds / 60);
      const { minSeconds, minMinutes } = this.getStreakRequirementForDate(dateStr, null, todayStr);
      const isLegacyDay = dateStr < todayStr;
      const isQualified = totalSeconds >= minSeconds || totalMinutes >= minMinutes;
      if (isQualified) totalQualifiedDays += 1;

      tempSummaries[dateStr] = {
        dateStr,
        totalMinutes,
        totalSeconds,
        totalPages: 0,
        booksRead: [],
        ddcCodes: [],
        requiredMinutes: isLegacyDay ? LEGACY_STREAK_TARGET_MINUTES : CURRENT_STREAK_TARGET_MINUTES,
        isQualified,
        isTargetMet: totalMinutes >= CURRENT_STREAK_TARGET_MINUTES
      };
    });

    const { currentStreak } = this.calculateDeterministicStreak('__readonly_rank__', tempSummaries);
    return {
      currentStreak,
      tier: this.getMasteryTier(currentStreak),
      totalQualifiedDays
    };
  }

  /**
   * Mengambil dan menghitung peringkat (Rank) aktual milik anggota dari tabel reading_sessions Supabase
   * secara read-only (khusus tampilan detail profil di direktori pustakawan).
   */
  public async fetchMemberRankFromSupabase(memberId: string): Promise<{
    currentStreak: number;
    tier: MasteryTier;
    totalQualifiedDays: number;
  }> {
    const fallback = {
      currentStreak: 0,
      tier: MAKTABAH_MASTERY_TIERS[0],
      totalQualifiedDays: 0
    };

    const supabase = getSupabaseClient();
    if (!supabase || !memberId || memberId === 'guest') {
      return fallback;
    }

    try {
      const { data, error } = await supabase
        .from('reading_sessions')
        .select(`
          id,
          book_id,
          duration_minutes,
          duration_seconds,
          created_at,
          book:books (id, status, deleted_at)
        `)
        .eq('user_id', memberId);

      if (error || !Array.isArray(data)) {
        return fallback;
      }

      return this.computeRankFromSessionRows(data);
    } catch {
      return fallback;
    }
  }

  /**
   * Mengambil riwayat ringkasan harian membaca (untuk heatmap & kalender)
   */
  public getDailySummaries(userId: string = 'default_user'): Record<string, ReadingDailySummary> {
    const key = `${STORAGE_PREFIX}daily_${userId}`;
    try {
      const saved = localStorage.getItem(key);
      if (saved) {
        const parsed: Record<string, ReadingDailySummary> = JSON.parse(saved);
        // Hapus data mock awal yang berisi buku dummy 'book-1' / 'book-2'
        const hasLegacyMock = Object.values(parsed).some(s => s.booksRead?.includes('book-1'));
        if (hasLegacyMock) {
          localStorage.removeItem(key);
          return {};
        }
        return parsed;
      }
    } catch (e) {
      console.warn('Gagal membaca ringkasan harian:', e);
    }

    // Akun baru dimulai dari histori murni kosong
    return {};
  }

  public saveDailySummaries(userId: string, summaries: Record<string, ReadingDailySummary>): void {
    const key = `${STORAGE_PREFIX}daily_${userId}`;
    try {
      localStorage.setItem(key, JSON.stringify(summaries));
    } catch (e) {
      console.warn('Gagal menyimpan ringkasan harian:', e);
    }
  }

  /**
   * Mengambil halaman tertinggi yang pernah dicapai pengguna untuk buku tertentu
   * dari ringkasan harian (opsional hanya tanggal < beforeDateStr) dan progres lokal.
   */
  public getBookHighestPage(
    bookId: string,
    userId: string = 'default_user',
    beforeDateStr?: string
  ): number {
    if (!bookId) return 0;
    let highest = 0;
    const summaries = this.getDailySummaries(userId);
    Object.entries(summaries).forEach(([dStr, sum]) => {
      if (beforeDateStr && dStr >= beforeDateStr) return;
      const p = Number(sum?.bookDetails?.[bookId]?.lastReadPage) || 0;
      if (p > highest) highest = p;
    });

    const prog = readingProgressService.getProgress(bookId, userId);
    if (prog) {
      if (!beforeDateStr) {
        highest = Math.max(highest, prog.highestPage || 0, prog.page || 0);
      } else if (prog.previousDayRecordedDate === beforeDateStr) {
        highest = Math.max(highest, prog.previousDayHighestPage || 0);
      } else {
        const progDate = this.toWibDateStr(prog.updatedAt || prog.completedAt);
        if (progDate && progDate < beforeDateStr) {
          highest = Math.max(highest, prog.highestPage || 0, prog.page || 0);
        }
      }
    }
    return highest;
  }

  /**
   * Mencatat sesi membaca aktif yang tervalidasi dari Book / PDF Reader
   */
  public recordReadingSession(params: {
    userId?: string;
    bookId: string;
    bookTitle?: string;
    ddcCode?: string;
    coverPath?: string | null;
    author?: string | null;
    pagesRead: number;
    durationSeconds: number;
    skipSupabaseSync?: boolean;
  }): { isQualifiedToday: boolean; totalMinutesToday: number; xpEarned: number } {
    const userId = params.userId || 'default_user';
    const profile = this.getStreakProfile(userId);
    const today = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);

    const addedPages = Math.max(0, params.pagesRead);
    const addedSeconds = Math.max(0, params.durationSeconds);

    const currentDaily = summaries[today] || {
      dateStr: today,
      totalMinutes: 0,
      totalSeconds: 0,
      totalPages: 0,
      booksRead: [],
      ddcCodes: [],
      isQualified: false,
      isTargetMet: false
    };

    const prevSeconds = currentDaily.totalSeconds || (currentDaily.totalMinutes * 60);
    const newTotalSeconds = prevSeconds + addedSeconds;
    currentDaily.totalSeconds = newTotalSeconds;
    currentDaily.totalMinutes = Math.floor(newTotalSeconds / 60);
    currentDaily.totalPages += addedPages;

    const currentProg = params.bookId ? readingProgressService.getProgress(params.bookId, userId) : null;

    if (params.bookId) {
      if (!currentDaily.booksRead.includes(params.bookId)) {
        currentDaily.booksRead.push(params.bookId);
      }
      if (!currentDaily.bookDetails) {
        currentDaily.bookDetails = {};
      }
      const priorSummaryBaseline = this.getBookHighestPage(params.bookId, userId, today);
      const existingDetail = currentDaily.bookDetails[params.bookId] || {
        bookId: params.bookId,
        bookTitle: params.bookTitle || 'Naskah Digital',
        lastReadPage: 1,
        previousLastReadPage: priorSummaryBaseline,
        totalPages: 0,
        coverPath: params.coverPath || null,
        author: params.author || null,
        ddcCode: params.ddcCode || null,
        durationSeconds: 0,
        pagesRead: 0
      };
      const resolvedPrevLastPage = Math.max(existingDetail.previousLastReadPage || 0, priorSummaryBaseline);
      if (resolvedPrevLastPage > 0) {
        existingDetail.previousLastReadPage = resolvedPrevLastPage;
      }
      existingDetail.durationSeconds = (existingDetail.durationSeconds || 0) + addedSeconds;
      existingDetail.pagesRead = (existingDetail.pagesRead || 0) + addedPages;
      if (params.bookTitle) {
        existingDetail.bookTitle = params.bookTitle;
      }
      if (params.coverPath) {
        existingDetail.coverPath = params.coverPath;
      }
      if (params.author) {
        existingDetail.author = params.author;
      }
      if (params.ddcCode) {
        existingDetail.ddcCode = params.ddcCode;
      }
      if (currentProg) {
        const progDate = this.toWibDateStr(currentProg.updatedAt || currentProg.completedAt);
        const currentTodayPage =
          currentProg.previousDayRecordedDate === today && typeof currentProg.todayHighestPage === 'number'
            ? Math.max(currentProg.todayHighestPage, currentProg.page || 0)
            : progDate === today || !progDate
            ? currentProg.page
            : currentProg.page;
        existingDetail.lastReadPage = Math.max(existingDetail.lastReadPage, currentTodayPage);
        if (currentProg.totalPages) existingDetail.totalPages = currentProg.totalPages;
        if (!existingDetail.coverPath && currentProg.coverPath) existingDetail.coverPath = currentProg.coverPath;
        if (!existingDetail.author && currentProg.author) existingDetail.author = currentProg.author;
        if (!existingDetail.ddcCode && currentProg.ddcCode) existingDetail.ddcCode = currentProg.ddcCode;
      } else if (params.pagesRead && params.pagesRead > 0) {
        existingDetail.lastReadPage = Math.max(existingDetail.lastReadPage, params.pagesRead);
      }
      currentDaily.bookDetails[params.bookId] = existingDetail;
    }
    if (params.ddcCode && !currentDaily.ddcCodes.includes(params.ddcCode)) {
      currentDaily.ddcCodes.push(params.ddcCode);
    }

    // Validasi 15 menit (900 detik) durasi aktif harian untuk hari ini dan ke depannya
    const wasQualified = this.isDayStreakIgnited(currentDaily, today);
    currentDaily.requiredMinutes = CURRENT_STREAK_TARGET_MINUTES;
    currentDaily.isQualified =
      currentDaily.totalSeconds >= CURRENT_STREAK_TARGET_SECONDS ||
      currentDaily.totalMinutes >= CURRENT_STREAK_TARGET_MINUTES;
    currentDaily.isTargetMet =
      currentDaily.totalSeconds >= CURRENT_STREAK_TARGET_SECONDS ||
      currentDaily.totalMinutes >= (profile.dailyTargetMinutes || CURRENT_STREAK_TARGET_MINUTES);

    summaries[today] = currentDaily;
    this.saveDailySummaries(userId, summaries);

    // Update total statistik akumulasi
    profile.totalHoursRead = Number(((profile.totalHoursRead * 3600 + addedSeconds) / 3600).toFixed(2));
    profile.totalPageCount += addedPages;

    let xpEarned = Math.max(1, Math.round(addedSeconds / 30));
    if (!wasQualified && currentDaily.isQualified) {
      xpEarned += 50; // Bonus XP kualifikasi harian saat obor hari ini menyala
    }
    profile.xpPoints += xpEarned;
    this.saveStreakProfile(profile);

    // Selalu sinkronkan ulang profil streak agar currentStreak (+1 saat menyala) langsung terbarui
    const updatedProfile = this.recalculateStreak(userId);

    // Sync ke Supabase reading_sessions & my_library hanya jika tidak di-skip (misal saat batch flush/closing reader)
    if (!params.skipSupabaseSync && userId && userId !== 'default_user' && userId !== 'demo_user') {
      const supabase = getSupabaseClient();
      if (supabase && addedSeconds > 0) {
        const durMins = Math.max(1, Math.round(addedSeconds / 60));
        (async () => {
          try {
            await supabase.from('reading_sessions').insert({
              user_id: userId,
              book_id: params.bookId,
              pages_read: addedPages,
              duration_minutes: durMins,
              duration_seconds: addedSeconds,
              created_at: new Date().toISOString()
            });
            await supabase.from('my_library').upsert({
              user_id: userId,
              book_id: params.bookId,
              last_read_page: currentProg?.page || params.pagesRead,
              last_read_at: new Date().toISOString()
            }, { onConflict: 'user_id,book_id' });
          } catch (err) {
            console.warn('Gagal sinkronisasi sesi baca ke Supabase:', err);
          }
        })();
      }
    }

    if (typeof window !== 'undefined') {
      window.dispatchEvent(new CustomEvent('maktabah:streak_updated', { detail: updatedProfile }));
    }

    return {
      isQualifiedToday: currentDaily.isQualified,
      totalMinutesToday: currentDaily.totalMinutes,
      xpEarned
    };
  }

  /**
   * Mengkalkulasi statistik membaca aktual pengguna secara dinamis dari
   * riwayat membaca, progres buku, dan ringkasan harian per pengguna (hanya buku yang masih ada/aktif).
   */
  public getCalculatedUserStats(
    userId: string = 'default_user', 
    allProgressMap?: Record<string, { page: number; totalPages: number; progressPercent: number; isCompleted?: boolean; updatedAt?: string; completedAt?: string | null }>,
    validBookIds?: Set<string> | null
  ): {
    totalCompletedBooks: number;
    totalPageCount: number;
    totalHoursRead: number;
    todayPages: number;
    todayMinutes: number;
    avgMinutesPerDay: number;
    totalActiveDays: number;
  } {
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();

    const rawProgressMap =
      allProgressMap && Object.keys(allProgressMap).length > 0
        ? allProgressMap
        : readingProgressService.getAllProgress(userId);

    const effectiveProgressMap: Record<string, any> = {};
    if (rawProgressMap) {
      Object.entries(rawProgressMap).forEach(([bId, prog]) => {
        if (!validBookIds || validBookIds.has(bId)) {
          effectiveProgressMap[bId] = prog;
        }
      });
    }

    const breakdownAll = this.getLiteracyStatsBreakdown(userId, 'all', effectiveProgressMap, validBookIds);
    const breakdownToday = this.getLiteracyStatsBreakdown(userId, '1d', effectiveProgressMap, validBookIds);

    // Hitung hari aktif dan total detik/menit terkurasi (mengecualikan hari yang seluruh bukunya sudah dihapus)
    let curatedSecondsAll = 0;
    let curatedPagesFromSummaries = 0;
    let activeDaysCount = 0;

    Object.values(summaries).forEach((s) => {
      if (!s) return;
      const dayBookIds = Array.from(
        new Set([...(s.booksRead || []), ...Object.keys(s.bookDetails || {})])
      ).filter(Boolean);

      if (validBookIds) {
        if (dayBookIds.length > 0 && !dayBookIds.some((id) => validBookIds.has(id))) {
          return; // Semua buku pada hari ini sudah terhapus
        }
        if (dayBookIds.length === 0 && validBookIds.size === 0) {
          return;
        }
      }

      const daySec = s.totalSeconds ?? (s.totalMinutes || 0) * 60;
      if (daySec > 0 || (s.totalMinutes || 0) > 0 || s.isQualified) {
        activeDaysCount += 1;
      }
      curatedSecondsAll += daySec;
      curatedPagesFromSummaries += s.totalPages || 0;
    });

    activeDaysCount = Math.max(1, activeDaysCount);

    // Akumulasi detik baca aktual dari naskah yang masih ada (mencegah sisa durasi buku terhapus tertinggal)
    const breakdownSecondsAll = breakdownAll.readingDurationBooks.reduce(
      (acc, item) => acc + (item.durationSeconds || 0),
      0
    );
    const hasAttributedOrValidFilter = Boolean(validBookIds) || breakdownAll.readingDurationBooks.length > 0;
    const effectiveTotalSeconds = hasAttributedOrValidFilter ? breakdownSecondsAll : curatedSecondsAll;
    const effectiveTotalMinutes = Math.floor(effectiveTotalSeconds / 60);

    // Total buku selesai 100% dari buku yang masih ada (tidak memakai Math.max terhadap cache profil lama)
    const totalCompletedBooks = breakdownAll.completedBooks.length;

    // Total halaman terkurasi: akumulasi posisi halaman aktif dari semua buku yang masih ada
    const pagesFromBreakdownAll = breakdownAll.pageProgressBooks.reduce(
      (acc, item) => acc + (item.currentPage || 0),
      0
    );
    const totalPageCount =
      breakdownAll.pageProgressBooks.length > 0 || validBookIds
        ? pagesFromBreakdownAll
        : curatedPagesFromSummaries;

    const totalHoursRead = Number((effectiveTotalSeconds / 3600).toFixed(1));

    const breakdownTodayPages = breakdownToday.pageProgressBooks.reduce(
      (acc, item) => acc + (item.pagesReadInRange ?? item.currentPage ?? 0),
      0
    );
    const breakdownTodaySeconds = breakdownToday.readingDurationBooks.reduce(
      (acc, item) => acc + (item.durationSeconds || 0),
      0
    );

    const todaySummary = summaries[todayStr];
    const hasTodayBookEvidence =
      breakdownToday.pageProgressBooks.length > 0 ||
      Boolean(validBookIds) ||
      Boolean(todaySummary?.bookDetails && Object.keys(todaySummary.bookDetails).length > 0) ||
      Object.keys(effectiveProgressMap).length > 0;
    const todayPages = hasTodayBookEvidence ? breakdownTodayPages : (todaySummary?.totalPages || 0);
    const todayMinutes =
      breakdownToday.readingDurationBooks.length > 0 || validBookIds
        ? Math.floor(breakdownTodaySeconds / 60)
        : (todaySummary?.totalMinutes ?? Math.floor((todaySummary?.totalSeconds || 0) / 60));

    const avgMinutesPerDay = Math.round(
      effectiveTotalMinutes > 0 && activeDaysCount > 0
        ? effectiveTotalMinutes / activeDaysCount
        : 0
    );

    return {
      totalCompletedBooks,
      totalPageCount,
      totalHoursRead,
      todayPages,
      todayMinutes,
      avgMinutesPerDay,
      totalActiveDays: activeDaysCount
    };
  }

  /**
   * Mengambil statistik membaca aktual per pengguna dari Supabase dengan melakukan 
   * query relasional / join antara tabel reading_sessions (atau my_library), profiles, dan books.
   */
  public async fetchUserReadingStatsFromSupabase(userId: string): Promise<{
    totalCompletedBooks: number;
    totalPageCount: number;
    totalHoursRead: number;
    todayPages: number;
    todayMinutes: number;
    avgMinutesPerDay: number;
    totalActiveDays: number;
  } | null> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId || userId === 'guest') return null;

    try {
      let completedBooksCount = 0;
      let totalPagesSum = 0;
      let totalMinutesSum = 0;
      const datesSet = new Set<string>();

      // 1. Join antara reading_sessions, books, dan profiles
      const { data: sessionData, error: sessionErr } = await supabase
        .from('reading_sessions')
        .select(`
          id,
          user_id,
          book_id,
          pages_read,
          duration_minutes,
          duration_seconds,
          is_completed,
          created_at,
          book:books (id, title, page_count),
          profile:profiles (id, display_name)
        `)
        .eq('user_id', userId);

      const summaries = this.getDailySummaries(userId);

      // 2. Join antara my_library, books, dan profiles
      const { data: libraryData, error: libErr } = await supabase
        .from('my_library')
        .select(`
          user_id,
          book_id,
          last_read_page,
          last_read_at,
          added_at,
          book:books (id, title, page_count, ddc_number),
          profile:profiles (id, display_name)
        `)
        .eq('user_id', userId);

      // Sinkronkan seluruh baris sesi membaca dan library ke ringkasan harian & profil streak
      this.syncSessionsFromSupabaseRows(
        userId,
        !sessionErr && sessionData ? sessionData : [],
        !libErr && libraryData ? libraryData : []
      );

      const allProg = readingProgressService.getAllProgress(userId);
      const calc = this.getCalculatedUserStats(userId, allProg);
      const profile = this.recalculateStreak(userId);
      profile.totalCompletedBooks = calc.totalCompletedBooks;
      profile.totalPageCount = calc.totalPageCount;
      profile.totalHoursRead = calc.totalHoursRead;
      this.saveStreakProfile(profile);

      return calc;
    } catch (err) {
      console.warn('Gagal mengambil user reading stats dari Supabase:', err);
      return null;
    }
  }

  /**
   * Mengagregasi seluruh baris reading_sessions, my_library, serta cloud snapshot dari Supabase ke dalam
   * ringkasan harian (dailySummaries), progres buku (readingProgressService), dan profil streak (loginDates & currentStreak)
   * berdasarkan zona waktu WIB (Asia/Jakarta).
   * Memastikan beberapa sesi pada tanggal yang sama dijumlahkan secara presisi berdasarkan detik aktual.
   */
  public syncSessionsFromSupabaseRows(
    userId: string,
    sessionRows: any[] = [],
    libraryRows: any[] = [],
    cloudSnapshot?: {
      dailySummaries?: Record<string, ReadingDailySummary>;
      progressMap?: Record<string, any>;
      loginDates?: string[];
      xpPoints?: number;
    } | null,
    validBookIds?: Set<string> | null
  ): UserStreakProfile {
    if (!userId || userId === 'guest') {
      return this.getStreakProfile(userId);
    }

    // Jika daftar validBookIds tersedia, saring row & cloud snapshot agar hanya naskah aktif yang dipertahankan
    const isRowBookActive = (row: any): boolean => {
      const bId = row?.book_id;
      if (!bId) return false;
      if (validBookIds) return validBookIds.has(bId);
      if (row.book && (row.book.status && row.book.status !== 'published')) return false;
      if (row.book && row.book.deleted_at) return false;
      return true;
    };

    const curatedSessionRows = sessionRows.filter(isRowBookActive);
    const curatedLibraryRows = libraryRows.filter(isRowBookActive);

    const curatedCloudProgressMap: Record<string, any> | null = cloudSnapshot?.progressMap
      ? Object.fromEntries(
          Object.entries(cloudSnapshot.progressMap).filter(([bId]) => !validBookIds || validBookIds.has(bId))
        )
      : null;

    // Hidrasi progres buku per naskah terlebih dahulu agar semua perangkat memiliki daftar bacaan aktif yang sama
    readingProgressService.hydrateFromCloudData(
      userId,
      curatedLibraryRows,
      curatedSessionRows,
      curatedCloudProgressMap
    );

    if (validBookIds) {
      this.purgeDeletedBooks(userId, validBookIds);
    }

    const todayStr = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);
    const activeDates = new Set<string>();
    let summariesUpdated = false;

    // 0. Jika terdapat Cloud Snapshot dari Supabase Auth metadata, gabungkan terlebih dahulu dengan state lokal
    if (cloudSnapshot?.dailySummaries && typeof cloudSnapshot.dailySummaries === 'object') {
      Object.entries(cloudSnapshot.dailySummaries).forEach(([dateStr, cs]) => {
        if (!dateStr || !cs) return;
        const csBookIds = Array.from(
          new Set([...(cs.booksRead || []), ...Object.keys(cs.bookDetails || {})])
        ).filter(Boolean);
        if (validBookIds) {
          if (csBookIds.length > 0 && !csBookIds.some((id) => validBookIds.has(id))) {
            return; // Abaikan ringkasan hari dari cloud snapshot jika seluruh bukunya sudah terhapus
          }
          if (csBookIds.length === 0 && validBookIds.size === 0) {
            return;
          }
        }

        const filteredCsBooks = validBookIds
          ? (cs.booksRead || []).filter((id) => validBookIds.has(id))
          : (cs.booksRead || []);
        const filteredCsDetails: Record<string, DailyBookDetail> = {};
        if (cs.bookDetails) {
          Object.entries(cs.bookDetails).forEach(([id, det]) => {
            if (!validBookIds || validBookIds.has(id)) {
              filteredCsDetails[id] = det;
            }
          });
        }

        activeDates.add(dateStr);
        const existing = summaries[dateStr];
        let csSecs = cs.totalSeconds ?? (cs.totalMinutes || 0) * 60;
        if (validBookIds && csBookIds.length > filteredCsBooks.length) {
          const keptExplicit = Object.values(filteredCsDetails).reduce((acc, d) => acc + (d.durationSeconds || 0), 0);
          csSecs = keptExplicit > 0
            ? keptExplicit
            : Math.round((csSecs * filteredCsBooks.length) / Math.max(1, csBookIds.length));
        }
        const csMins = Math.floor(csSecs / 60);
        const { minSeconds, minMinutes } = this.getStreakRequirementForDate(dateStr, existing || cs, todayStr);
        const isLegacyDay = dateStr < todayStr && (existing?.requiredMinutes ?? cs.requiredMinutes) !== CURRENT_STREAK_TARGET_MINUTES;

        if (!existing) {
          summaries[dateStr] = {
            dateStr,
            totalSeconds: csSecs,
            totalMinutes: csMins,
            totalPages: cs.totalPages || 0,
            booksRead: Array.from(new Set(filteredCsBooks)),
            ddcCodes: Array.from(new Set(cs.ddcCodes || [])),
            bookDetails: filteredCsDetails,
            requiredMinutes: isLegacyDay ? LEGACY_STREAK_TARGET_MINUTES : CURRENT_STREAK_TARGET_MINUTES,
            isQualified: Boolean((isLegacyDay && cs.isQualified) || csSecs >= minSeconds || csMins >= minMinutes),
            isTargetMet: Boolean(cs.isTargetMet || csMins >= 15)
          };
          summariesUpdated = true;
        } else {
          const prevSecs = existing.totalSeconds ?? (existing.totalMinutes || 0) * 60;
          const mergedSecs = Math.max(prevSecs, csSecs);
          const mergedMins = Math.max(existing.totalMinutes || 0, csMins, Math.floor(mergedSecs / 60));
          const mergedPages = Math.max(existing.totalPages || 0, cs.totalPages || 0);
          const mergedBooks = Array.from(new Set([...(existing.booksRead || []), ...filteredCsBooks]));
          const mergedDdc = Array.from(new Set([...(existing.ddcCodes || []), ...(cs.ddcCodes || [])]));
          const mergedDetails: Record<string, DailyBookDetail> = { ...(existing.bookDetails || {}) };
          let detailsChanged = false;
          Object.entries(filteredCsDetails).forEach(([bId, csDet]) => {
            const prevDet = mergedDetails[bId];
            if (!prevDet) {
              mergedDetails[bId] = { ...csDet };
              detailsChanged = true;
            } else {
              const nextLast = Math.max(prevDet.lastReadPage || 1, csDet.lastReadPage || 1);
              const nextPrevLast = Math.max(prevDet.previousLastReadPage || 0, csDet.previousLastReadPage || 0);
              const nextDur = Math.max(prevDet.durationSeconds || 0, csDet.durationSeconds || 0);
              const nextPages = Math.max(prevDet.pagesRead || 0, csDet.pagesRead || 0);
              if (
                nextLast !== (prevDet.lastReadPage || 1) ||
                nextPrevLast !== (prevDet.previousLastReadPage || 0) ||
                nextDur !== (prevDet.durationSeconds || 0)
              ) {
                detailsChanged = true;
              }
              mergedDetails[bId] = {
                ...prevDet,
                ...csDet,
                lastReadPage: nextLast,
                ...(nextPrevLast > 0 ? { previousLastReadPage: nextPrevLast } : {}),
                totalPages: Math.max(prevDet.totalPages || 0, csDet.totalPages || 0),
                durationSeconds: nextDur,
                pagesRead: nextPages,
                coverPath: csDet.coverPath || prevDet.coverPath || null,
                author: csDet.author || prevDet.author || null,
                ddcCode: csDet.ddcCode || prevDet.ddcCode || null
              };
            }
          });
          const mergedQualified = Boolean(
            (isLegacyDay && (existing.isQualified || cs.isQualified)) ||
            mergedSecs >= minSeconds ||
            mergedMins >= minMinutes
          );
          const mergedTargetMet = Boolean(existing.isTargetMet || cs.isTargetMet || mergedMins >= 15);

          if (
            mergedSecs !== prevSecs ||
            mergedMins !== existing.totalMinutes ||
            mergedPages !== existing.totalPages ||
            mergedQualified !== existing.isQualified ||
            mergedBooks.length !== (existing.booksRead?.length || 0) ||
            mergedDdc.length !== (existing.ddcCodes?.length || 0) ||
            detailsChanged
          ) {
            summaries[dateStr] = {
              ...existing,
              dateStr,
              totalSeconds: mergedSecs,
              totalMinutes: mergedMins,
              totalPages: mergedPages,
              booksRead: mergedBooks,
              ddcCodes: mergedDdc,
              bookDetails: mergedDetails,
              isQualified: mergedQualified,
              isTargetMet: mergedTargetMet
            };
            summariesUpdated = true;
          }
        }
      });
    }

    // 1. Kelompokkan dan jumlahkan seluruh baris reading_sessions per tanggal WIB
    const dailyAgg: Record<string, {
      totalSeconds: number;
      totalPages: number;
      booksRead: Set<string>;
      ddcCodes: Set<string>;
      bookDetails: Record<string, DailyBookDetail>;
    }> = {};

    curatedSessionRows.forEach((row: any) => {
      if (!row?.created_at) return;
      const dateStr = this.toWibDateStr(row.created_at);
      if (!dateStr) return;

      activeDates.add(dateStr);

      if (!dailyAgg[dateStr]) {
        dailyAgg[dateStr] = {
          totalSeconds: 0,
          totalPages: 0,
          booksRead: new Set<string>(),
          ddcCodes: new Set<string>(),
          bookDetails: {}
        };
      }

      const bucket = dailyAgg[dateStr];
      const pages = Math.max(0, Number(row.pages_read) || 0);
      const rawSeconds = Number(row.duration_seconds) || 0;
      const rawMinutes = Number(row.duration_minutes) || 0;
      // Gunakan duration_seconds sebagai sumber kebenaran utama agar batch 30 detik tidak dibulatkan ganda menjadi 1 menit per baris
      const addedSeconds = rawSeconds > 0 ? rawSeconds : Math.round(rawMinutes * 60);

      bucket.totalSeconds += addedSeconds;
      bucket.totalPages += pages;

      if (row.book_id) {
        bucket.booksRead.add(row.book_id);
        const existingBook = bucket.bookDetails[row.book_id];
        const bookTitle = row.book?.title || existingBook?.bookTitle || 'Naskah Digital';
        const totalPages = Number(row.book?.page_count) || existingBook?.totalPages || 0;
        const lastReadPage = Math.max(existingBook?.lastReadPage || 1, pages || 1);
        bucket.bookDetails[row.book_id] = {
          bookId: row.book_id,
          bookTitle,
          lastReadPage,
          totalPages,
          coverPath: row.book?.cover_path || existingBook?.coverPath || null,
          author: row.book?.author || existingBook?.author || null,
          ddcCode: row.book?.ddc_number ? String(row.book.ddc_number) : (existingBook?.ddcCode || null),
          durationSeconds: (existingBook?.durationSeconds || 0) + addedSeconds,
          pagesRead: (existingBook?.pagesRead || 0) + pages
        };
      }

      if (row.book?.ddc_number) {
        bucket.ddcCodes.add(String(row.book.ddc_number));
      }
    });

    // 2. Catat juga aktivitas dari my_library.last_read_at ke dalam dailyAgg & activeDates
    curatedLibraryRows.forEach((row: any) => {
      const ts = row?.last_read_at || row?.added_at;
      if (!ts) return;
      const dStr = this.toWibDateStr(ts);
      if (!dStr) return;
      activeDates.add(dStr);

      const libPage = Math.max(0, Number(row.last_read_page) || 0);
      if (libPage > 0 && row.book_id) {
        if (!dailyAgg[dStr]) {
          dailyAgg[dStr] = {
            totalSeconds: 0,
            totalPages: 0,
            booksRead: new Set<string>(),
            ddcCodes: new Set<string>(),
            bookDetails: {}
          };
        }
        const bucket = dailyAgg[dStr];
        bucket.booksRead.add(row.book_id);
        if (row.book?.ddc_number) {
          bucket.ddcCodes.add(String(row.book.ddc_number));
        }
        const existingBook = bucket.bookDetails[row.book_id];
        bucket.bookDetails[row.book_id] = {
          bookId: row.book_id,
          bookTitle: row.book?.title || existingBook?.bookTitle || 'Naskah Digital',
          lastReadPage: Math.max(existingBook?.lastReadPage || 1, libPage),
          totalPages: Number(row.book?.page_count) || existingBook?.totalPages || 0,
          coverPath: row.book?.cover_path || existingBook?.coverPath || null,
          author: row.book?.author || existingBook?.author || null,
          ddcCode: row.book?.ddc_number ? String(row.book.ddc_number) : (existingBook?.ddcCode || null),
          durationSeconds: existingBook?.durationSeconds || 0,
          pagesRead: existingBook?.pagesRead || libPage
        };
      }
    });

    // 3. Gabungkan hasil agregasi per tanggal dengan summaries lokal (ambil nilai maksimum agar tidak kehilangan progres)
    Object.entries(dailyAgg).forEach(([dateStr, agg]) => {
      const existing = summaries[dateStr];
      const effectiveAggSeconds = agg.totalSeconds;
      const effectiveAggMinutes = Math.floor(effectiveAggSeconds / 60);
      const maxPageFromDetails = Object.values(agg.bookDetails).reduce((acc, b) => acc + (b.lastReadPage || 0), 0);
      const effectiveAggPages = Math.max(agg.totalPages, maxPageFromDetails);
      const { minSeconds, minMinutes } = this.getStreakRequirementForDate(dateStr, existing, todayStr);
      const isLegacyDay = dateStr < todayStr && existing?.requiredMinutes !== CURRENT_STREAK_TARGET_MINUTES;

      if (!existing) {
        summaries[dateStr] = {
          dateStr,
          totalMinutes: effectiveAggMinutes,
          totalSeconds: effectiveAggSeconds,
          totalPages: effectiveAggPages,
          booksRead: Array.from(agg.booksRead),
          ddcCodes: Array.from(agg.ddcCodes),
          bookDetails: agg.bookDetails,
          requiredMinutes: isLegacyDay ? LEGACY_STREAK_TARGET_MINUTES : CURRENT_STREAK_TARGET_MINUTES,
          isQualified: effectiveAggSeconds >= minSeconds || effectiveAggMinutes >= minMinutes,
          isTargetMet: effectiveAggMinutes >= 15
        };
        summariesUpdated = true;
      } else {
        const prevSeconds = existing.totalSeconds ?? (existing.totalMinutes || 0) * 60;
        const mergedSeconds = Math.max(prevSeconds, effectiveAggSeconds);
        const mergedMinutes = Math.max(existing.totalMinutes || 0, Math.floor(mergedSeconds / 60), effectiveAggMinutes);
        const mergedPages = Math.max(existing.totalPages || 0, effectiveAggPages);
        const mergedBooks = Array.from(new Set([...(existing.booksRead || []), ...Array.from(agg.booksRead)]));
        const mergedDdc = Array.from(new Set([...(existing.ddcCodes || []), ...Array.from(agg.ddcCodes)]));
        const mergedDetails: Record<string, DailyBookDetail> = { ...(existing.bookDetails || {}) };
        let detailsChanged = false;
        Object.entries(agg.bookDetails).forEach(([bId, aggDet]) => {
          const prevDet = mergedDetails[bId];
          if (!prevDet) {
            mergedDetails[bId] = { ...aggDet };
            detailsChanged = true;
          } else {
            const nextLast = Math.max(prevDet.lastReadPage || 1, aggDet.lastReadPage || 1);
            const nextPrevLast = Math.max(prevDet.previousLastReadPage || 0, aggDet.previousLastReadPage || 0);
            const nextDur = Math.max(prevDet.durationSeconds || 0, aggDet.durationSeconds || 0);
            if (
              nextLast !== (prevDet.lastReadPage || 1) ||
              nextPrevLast !== (prevDet.previousLastReadPage || 0) ||
              nextDur !== (prevDet.durationSeconds || 0)
            ) {
              detailsChanged = true;
            }
            mergedDetails[bId] = {
              ...prevDet,
              ...aggDet,
              lastReadPage: nextLast,
              ...(nextPrevLast > 0 ? { previousLastReadPage: nextPrevLast } : {}),
              totalPages: Math.max(prevDet.totalPages || 0, aggDet.totalPages || 0),
              durationSeconds: nextDur,
              pagesRead: Math.max(prevDet.pagesRead || 0, aggDet.pagesRead || 0),
              coverPath: aggDet.coverPath || prevDet.coverPath || null,
              author: aggDet.author || prevDet.author || null,
              ddcCode: aggDet.ddcCode || prevDet.ddcCode || null
            };
          }
        });
        const mergedQualified = Boolean(
          (isLegacyDay && existing.isQualified) ||
          mergedSeconds >= minSeconds ||
          mergedMinutes >= minMinutes
        );
        const mergedTargetMet = Boolean(existing.isTargetMet || mergedMinutes >= 15);

        if (
          mergedSeconds !== prevSeconds ||
          mergedMinutes !== existing.totalMinutes ||
          mergedQualified !== existing.isQualified ||
          mergedPages !== existing.totalPages ||
          mergedBooks.length !== (existing.booksRead?.length || 0) ||
          mergedDdc.length !== (existing.ddcCodes?.length || 0) ||
          detailsChanged
        ) {
          summaries[dateStr] = {
            ...existing,
            dateStr,
            totalSeconds: mergedSeconds,
            totalMinutes: mergedMinutes,
            totalPages: mergedPages,
            booksRead: mergedBooks,
            ddcCodes: mergedDdc,
            bookDetails: mergedDetails,
            isQualified: mergedQualified,
            isTargetMet: mergedTargetMet
          };
          summariesUpdated = true;
        }
      }
    });

    if (summariesUpdated) {
      this.saveDailySummaries(userId, summaries);
    }

    // 4. Perbarui loginDates, statistik total profil, & hitung ulang currentStreak secara deterministik
    const profile = this.getStreakProfile(userId);
    const loginSet = new Set<string>(Array.isArray(profile.loginDates) ? profile.loginDates : []);
    if (Array.isArray(cloudSnapshot?.loginDates)) {
      cloudSnapshot.loginDates.forEach(d => {
        if (d) loginSet.add(d);
      });
    }
    activeDates.forEach(d => loginSet.add(d));
    Object.keys(summaries).forEach(d => {
      const s = summaries[d];
      if (s && ((s.totalSeconds ?? 0) > 0 || (s.totalMinutes ?? 0) > 0 || s.isQualified)) {
        loginSet.add(d);
      }
    });
    profile.loginDates = Array.from(loginSet).sort();
    profile.totalLoginDays = Math.max(1, profile.loginDates.length);
    if (typeof cloudSnapshot?.xpPoints === 'number' && cloudSnapshot.xpPoints > profile.xpPoints) {
      profile.xpPoints = cloudSnapshot.xpPoints;
    }

    const hydratedProgress = readingProgressService.getAllProgress(userId);
    const curatedStats = this.getCalculatedUserStats(userId, hydratedProgress, validBookIds);

    profile.totalCompletedBooks = curatedStats.totalCompletedBooks;
    profile.totalPageCount = curatedStats.totalPageCount;
    profile.totalHoursRead = curatedStats.totalHoursRead;
    this.saveStreakProfile(profile);

    const updatedProfile = this.recalculateStreak(userId);
    if (typeof window !== 'undefined') {
      window.dispatchEvent(new CustomEvent('maktabah:streak_updated', { detail: updatedProfile }));
    }
    return updatedProfile;
  }

  /**
   * Mengurasi dan membersihkan catatan buku yang sudah dihapus/diarsipkan dari seluruh
   * ringkasan harian (dailySummaries), progres bacaan, dan profil statistik pengguna.
   */
  public purgeDeletedBooks(
    userId: string = 'default_user',
    validBookIds: Set<string>
  ): { removedBookIds: string[]; updated: boolean } {
    if (!userId || userId === 'guest') {
      return { removedBookIds: [], updated: false };
    }

    const removedSet = new Set<string>(readingProgressService.pruneDeletedBooks(userId, validBookIds));
    const progressMap = readingProgressService.getAllProgress(userId);
    const summaries = this.getDailySummaries(userId);
    let summariesChanged = false;

    Object.entries(summaries).forEach(([dateStr, sum]) => {
      if (!sum) return;
      const dateBookIds = Array.from(
        new Set([...(sum.booksRead || []), ...Object.keys(sum.bookDetails || {})])
      ).filter(Boolean);

      const keptIds = dateBookIds.filter((id) => validBookIds.has(id));
      const removedIds = dateBookIds.filter((id) => !validBookIds.has(id));

      if (removedIds.length > 0 || (dateBookIds.length === 0 && validBookIds.size === 0)) {
        summariesChanged = true;
        removedIds.forEach((id) => removedSet.add(id));

        if (keptIds.length === 0) {
          delete summaries[dateStr];
          return;
        }

        const dayTotalSec = Math.max(0, sum.totalSeconds ?? (sum.totalMinutes || 0) * 60);
        const keptExplicitSec = keptIds.reduce(
          (acc, id) => acc + Math.max(0, sum.bookDetails?.[id]?.durationSeconds || 0),
          0
        );
        const removedExplicitSec = removedIds.reduce(
          (acc, id) => acc + Math.max(0, sum.bookDetails?.[id]?.durationSeconds || 0),
          0
        );

        let newDaySecs = 0;
        if (keptExplicitSec > 0 && keptIds.every((id) => (sum.bookDetails?.[id]?.durationSeconds || 0) > 0)) {
          newDaySecs = keptExplicitSec;
        } else if (removedExplicitSec > 0 && dayTotalSec >= removedExplicitSec) {
          newDaySecs = Math.max(keptExplicitSec, dayTotalSec - removedExplicitSec);
        } else {
          newDaySecs = Math.round((dayTotalSec * keptIds.length) / Math.max(1, dateBookIds.length));
        }

        const newBookDetails: Record<string, DailyBookDetail> = {};
        const ddcSet = new Set<string>();
        let newDayPages = 0;

        const unattributedKept = keptIds.filter((id) => !(sum.bookDetails?.[id]?.durationSeconds));
        const unattributedSecs = Math.max(0, newDaySecs - keptExplicitSec);

        keptIds.forEach((id) => {
          const prevDet = sum.bookDetails?.[id];
          const prog = progressMap[id];
          const extraShare =
            unattributedKept.includes(id) && unattributedSecs > 0
              ? Math.round(unattributedSecs / unattributedKept.length)
              : 0;
          const bookSec = (prevDet?.durationSeconds || 0) + extraShare;
          const ddcCode = prevDet?.ddcCode || prog?.ddcCode || null;
          if (ddcCode) ddcSet.add(String(ddcCode));

          const maxBookPages = Math.max(prevDet?.totalPages || 0, prog?.totalPages || 0);
          const rawPages = Math.max(prevDet?.pagesRead || 0, prevDet?.lastReadPage || 0, prog?.page || 0);
          const safePages = maxBookPages > 0 ? Math.min(rawPages, maxBookPages) : rawPages;
          newDayPages += safePages;

          newBookDetails[id] = {
            bookId: id,
            bookTitle: prevDet?.bookTitle || prog?.bookTitle || 'Naskah Digital',
            lastReadPage: Math.max(prevDet?.lastReadPage || 1, prog?.page || 1),
            totalPages: maxBookPages,
            coverPath: prevDet?.coverPath || prog?.coverPath || null,
            author: prevDet?.author || prog?.author || null,
            ddcCode,
            durationSeconds: bookSec,
            pagesRead: safePages
          };
        });

        const newDayMins = Math.floor(newDaySecs / 60);
        const { minSeconds, minMinutes } = this.getStreakRequirementForDate(dateStr, sum);
        summaries[dateStr] = {
          ...sum,
          dateStr,
          totalSeconds: newDaySecs,
          totalMinutes: newDayMins,
          totalPages: newDayPages,
          booksRead: keptIds,
          bookDetails: newBookDetails,
          ddcCodes: Array.from(ddcSet),
          isQualified: newDaySecs >= minSeconds || newDayMins >= minMinutes,
          isTargetMet: newDayMins >= 15
        };
      }
    });

    if (summariesChanged) {
      this.saveDailySummaries(userId, summaries);
    }

    const updated = removedSet.size > 0 || summariesChanged;
    if (updated) {
      const profile = this.getStreakProfile(userId);
      const calc = this.getCalculatedUserStats(userId, progressMap, validBookIds);
      profile.totalCompletedBooks = calc.totalCompletedBooks;
      profile.totalPageCount = calc.totalPageCount;
      profile.totalHoursRead = calc.totalHoursRead;
      this.saveStreakProfile(profile);

      if (typeof window !== 'undefined') {
        window.dispatchEvent(new CustomEvent('maktabah:streak_updated', { detail: profile }));
      }
    }

    return {
      removedBookIds: Array.from(removedSet),
      updated
    };
  }

  /**
   * Menghapus catatan suatu buku yang dihapus pustakawan dari seluruh riwayat harian lokal di perangkat ini
   */
  public removeBookFromAllLocalHistories(bookId: string): void {
    if (!bookId || typeof localStorage === 'undefined') return;
    readingProgressService.clearBookAcrossAllUsers(bookId);

    try {
      const dailyPrefix = `${STORAGE_PREFIX}daily_`;
      const keysToProcess: string[] = [];
      for (let i = 0; i < localStorage.length; i++) {
        const k = localStorage.key(i);
        if (k && k.startsWith(dailyPrefix)) keysToProcess.push(k);
      }

      for (const key of keysToProcess) {
        const userId = key.slice(dailyPrefix.length);
        const summaries = this.getDailySummaries(userId);
        let changed = false;

        Object.entries(summaries).forEach(([dateStr, sum]) => {
          if (!sum) return;
          const hasInList = sum.booksRead?.includes(bookId);
          const hasInDetails = Boolean(sum.bookDetails?.[bookId]);
          if (!hasInList && !hasInDetails) return;

          changed = true;
          const allIds = Array.from(
            new Set([...(sum.booksRead || []), ...Object.keys(sum.bookDetails || {})])
          ).filter(Boolean);
          const keptIds = allIds.filter((id) => id !== bookId);

          if (keptIds.length === 0) {
            delete summaries[dateStr];
            return;
          }

          const dayTotalSec = Math.max(0, sum.totalSeconds ?? (sum.totalMinutes || 0) * 60);
          const removedSec = sum.bookDetails?.[bookId]?.durationSeconds || 0;
          const newDaySecs = removedSec > 0 && dayTotalSec >= removedSec
            ? dayTotalSec - removedSec
            : Math.round((dayTotalSec * keptIds.length) / Math.max(1, allIds.length));

          const nextDetails = { ...(sum.bookDetails || {}) };
          delete nextDetails[bookId];
          const newDayMins = Math.floor(newDaySecs / 60);
          const newDayPages = Object.values(nextDetails).reduce(
            (acc, d) => acc + (d.pagesRead || d.lastReadPage || 0),
            0
          );

          const { minSeconds, minMinutes } = this.getStreakRequirementForDate(dateStr, sum);
          summaries[dateStr] = {
            ...sum,
            booksRead: keptIds,
            bookDetails: nextDetails,
            totalSeconds: newDaySecs,
            totalMinutes: newDayMins,
            totalPages: newDayPages,
            isQualified: newDaySecs >= minSeconds || newDayMins >= minMinutes,
            isTargetMet: newDayMins >= 15
          };
        });

        if (changed) {
          this.saveDailySummaries(userId, summaries);
          const profile = this.getStreakProfile(userId);
          const calc = this.getCalculatedUserStats(userId);
          profile.totalCompletedBooks = calc.totalCompletedBooks;
          profile.totalPageCount = calc.totalPageCount;
          profile.totalHoursRead = calc.totalHoursRead;
          this.saveStreakProfile(profile);
        }
      }
    } catch {}
  }

  /**
   * Mengambil Cloud Literacy Snapshot warisan dari local backup migrasi atau user_metadata lama (sekali pakai)
   * lalu segera membersihkan payload besar dari user_metadata agar JWT tidak melebihi batas header HTTP.
   */
  public async fetchCloudLiteracySnapshot(userId: string): Promise<{
    dailySummaries?: Record<string, ReadingDailySummary>;
    progressMap?: Record<string, any>;
    loginDates?: string[];
    xpPoints?: number;
    updatedAt?: string;
  } | null> {
    if (!userId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') return null;

    // 1. Cek apakah AuthContext sudah mengamankan backup sementara sebelum membersihkan JWT
    const backupKey = `${STORAGE_PREFIX}legacy_cloud_backup_${userId}`;
    try {
      const localBackup = localStorage.getItem(backupKey);
      if (localBackup) {
        const parsed = JSON.parse(localBackup);
        if (parsed && typeof parsed === 'object') {
          return parsed;
        }
      }
    } catch {}

    const supabase = getSupabaseClient();
    if (!supabase) return null;

    try {
      const { data, error } = await supabase.auth.getUser();
      if (error || !data?.user || data.user.id !== userId) return null;
      const snap = data.user.user_metadata?.maktabah_literacy_v1;
      if (snap && typeof snap === 'object') {
        try {
          localStorage.setItem(backupKey, JSON.stringify(snap));
        } catch {}
        // Bersihkan maktabah_literacy_v1 dari user_metadata agar JWT kembali ramping
        void purgeLegacyBloatedAuthMetadata(supabase, data.user);
        return snap;
      }
      return null;
    } catch {
      return null;
    }
  }

  /**
   * Sinkronisasi state membaca lintas perangkat sekarang menggunakan tabel relasional Supabase
   * (`reading_sessions` dan `my_library`), TIDAK lagi menyimpan payload besar di Auth `user_metadata`
   * karena seluruh `user_metadata` disematkan ke header JWT Authorization dan menyebabkan error
   * "Exceeded maximum allowed HTTP header size" saat upload Storage.
   */
  public async syncCloudLiteracySnapshot(userId: string): Promise<void> {
    if (!userId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') return;
    const supabase = getSupabaseClient();
    if (!supabase) return;

    try {
      const { data } = await supabase.auth.getSession();
      const session = data?.session;
      if (session?.user?.id === userId && hasBloatedAuthMetadata(session.user, session.access_token)) {
        const backupKey = `${STORAGE_PREFIX}legacy_cloud_backup_${userId}`;
        await purgeLegacyBloatedAuthMetadata(supabase, session.user, {
          onBeforeClearLegacySnapshot: (snap) => {
            try {
              localStorage.setItem(backupKey, JSON.stringify(snap));
            } catch {}
          }
        });
      }
    } catch {
      // Abaikan jika offline
    }
  }

  /**
   * Mengambil rincian naskah yang dibaca beserta halaman terakhir dibaca pada tanggal tertentu
   */
  public getBookDetailsForDate(
    userId: string = 'default_user',
    dateStr: string,
    validBookIds?: Set<string> | null
  ): DailyBookDetail[] {
    const summaries = this.getDailySummaries(userId);
    const summary = summaries[dateStr];
    const todayStr = this.getTodayDateStr();
    const isCurrentOrFutureDate = dateStr >= todayStr;
    const isBookValid = (id: string) => !validBookIds || validBookIds.has(id);

    const detailsMap: Record<string, DailyBookDetail> = {};

    if (summary && summary.bookDetails) {
      Object.values(summary.bookDetails).forEach(detail => {
        if (!detail?.bookId || !isBookValid(detail.bookId)) return;
        const prog = readingProgressService.getProgress(detail.bookId, userId);
        detailsMap[detail.bookId] = {
          ...detail,
          lastReadPage: isCurrentOrFutureDate
            ? Math.max(detail.lastReadPage || 1, prog?.page || 1)
            : (detail.lastReadPage || prog?.page || 1),
          totalPages: detail.totalPages || prog?.totalPages || 0,
          coverPath: detail.coverPath || prog?.coverPath || null,
          author: detail.author || prog?.author || null,
          ddcCode: detail.ddcCode || prog?.ddcCode || null
        };
      });
    }

    if (summary && summary.booksRead && summary.booksRead.length > 0) {
      summary.booksRead.forEach(bookId => {
        if (!bookId || !isBookValid(bookId)) return;
        const prog = readingProgressService.getProgress(bookId, userId);
        if (!detailsMap[bookId]) {
          detailsMap[bookId] = {
            bookId,
            bookTitle: prog?.bookTitle || 'Naskah Digital',
            lastReadPage: prog?.page || 1,
            totalPages: prog?.totalPages || 0,
            coverPath: prog?.coverPath || null,
            author: prog?.author || null,
            ddcCode: prog?.ddcCode || null
          };
        } else if (prog && prog.page) {
          if (isCurrentOrFutureDate) {
            detailsMap[bookId].lastReadPage = Math.max(detailsMap[bookId].lastReadPage, prog.page);
          }
          if (prog.totalPages) detailsMap[bookId].totalPages = prog.totalPages;
          if (!detailsMap[bookId].coverPath && prog.coverPath) detailsMap[bookId].coverPath = prog.coverPath;
          if (!detailsMap[bookId].author && prog.author) detailsMap[bookId].author = prog.author;
          if (!detailsMap[bookId].ddcCode && prog.ddcCode) detailsMap[bookId].ddcCode = prog.ddcCode;
        }
      });
    }

    return Object.values(detailsMap);
  }

  /**
   * Memformat durasi detik membaca menjadi teks jam & menit yang mudah dibaca (contoh: "1 jam 20 menit" atau "18 menit")
   */
  public formatReadingDuration(totalSeconds: number, isIndonesian = true): string {
    const safeSecs = Math.max(0, Math.round(Number(totalSeconds) || 0));
    if (safeSecs === 0) {
      return isIndonesian ? '0 menit' : '0 mins';
    }
    if (safeSecs < 60) {
      return isIndonesian ? `${safeSecs} detik` : `${safeSecs} secs`;
    }
    const hours = Math.floor(safeSecs / 3600);
    const mins = Math.floor((safeSecs % 3600) / 60);
    const remSecs = safeSecs % 60;

    if (hours > 0) {
      if (mins > 0) {
        return isIndonesian
          ? `${hours} jam ${mins} menit`
          : `${hours} hr${hours !== 1 ? 's' : ''} ${mins} min${mins !== 1 ? 's' : ''}`;
      }
      return isIndonesian ? `${hours} jam` : `${hours} hr${hours !== 1 ? 's' : ''}`;
    }

    if (mins < 5 && remSecs > 0) {
      return isIndonesian
        ? `${mins} menit ${remSecs} detik`
        : `${mins} min${mins !== 1 ? 's' : ''} ${remSecs}s`;
    }

    return isIndonesian ? `${mins} menit` : `${mins} min${mins !== 1 ? 's' : ''}`;
  }

  /**
   * Menghitung jumlah halaman baru bersih (selisih terhadap rekor halaman tertinggi sebelum tanggal tersebut)
   * secara kronologis untuk setiap tanggal pada dailySummaries.
   */
  public computeNetPagesMapByDate(
    userId: string = 'default_user',
    summariesInput?: Record<string, ReadingDailySummary>
  ): Map<string, number> {
    const summaries = summariesInput || this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();
    const sortedDates = Object.keys(summaries).sort();
    const runningMaxByBook = new Map<string, number>();
    const result = new Map<string, number>();
    const progressMap = readingProgressService.getAllProgress(userId);

    for (const dateStr of sortedDates) {
      const summary = summaries[dateStr];
      if (!summary) continue;

      const details = summary.bookDetails ? Object.values(summary.bookDetails) : [];
      if (details.length === 0) {
        result.set(dateStr, summary.totalPages || 0);
        continue;
      }

      let dayNetPages = 0;
      for (const det of details) {
        if (!det?.bookId) continue;
        const prevMax = Math.max(
          runningMaxByBook.get(det.bookId) || 0,
          det.previousLastReadPage || 0
        );
        let dayPage = Number(det.lastReadPage) || 0;
        if (dateStr === todayStr) {
          const prog = progressMap?.[det.bookId];
          if (prog) {
            const progDate = this.toWibDateStr(prog.updatedAt || prog.completedAt);
            if (progDate === todayStr) {
              const progToday =
                prog.previousDayRecordedDate === todayStr && typeof prog.todayHighestPage === 'number'
                  ? Math.max(prog.todayHighestPage, prog.page || 0)
                  : (prog.page || 0);
              dayPage = Math.max(dayPage, progToday);
            }
          }
        }
        dayNetPages += Math.max(0, dayPage - prevMax);
        runningMaxByBook.set(det.bookId, Math.max(prevMax, dayPage));
      }

      result.set(dateStr, dayNetPages);
    }

    return result;
  }

  /**
   * Mengambil rincian buku untuk ketiga kartu "Statistik Literasi" sesuai filter waktu aktif ('1d' | '1w' | '1m' | 'all'):
   * 1. completedBooks: Daftar buku yang sudah selesai (100% tamat)
   * 2. pageProgressBooks: Daftar buku beserta cover & informasi halaman saat ini / halaman baru dalam rentang
   * 3. readingDurationBooks: Daftar buku beserta cover & durasi baca (jam/menit) per buku
   */
  public getLiteracyStatsBreakdown(
    userId: string = 'default_user',
    filter: '1d' | '1w' | '1m' | 'all' = 'all',
    customProgressMap?: Record<string, any>,
    validBookIds?: Set<string> | null
  ): {
    completedBooks: LiteracyBookStatItem[];
    pageProgressBooks: LiteracyBookStatItem[];
    readingDurationBooks: LiteracyBookStatItem[];
  } {
    const isBookValid = (id: string) => Boolean(id) && (!validBookIds || validBookIds.has(id));
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();
    const rawProgressMap =
      customProgressMap && Object.keys(customProgressMap).length > 0
        ? customProgressMap
        : readingProgressService.getAllProgress(userId);

    const effectiveProgressMap: Record<string, any> = {};
    if (rawProgressMap) {
      Object.entries(rawProgressMap).forEach(([id, p]) => {
        if (isBookValid(id)) {
          effectiveProgressMap[id] = p;
        }
      });
    }

    const targetDates: Set<string> | null = (() => {
      if (filter === '1d') return new Set([todayStr]);
      if (filter === '1w') {
        const s = new Set<string>();
        for (let i = 0; i < 7; i++) s.add(this.getPreviousDateStr(todayStr, i));
        return s;
      }
      if (filter === '1m') {
        const s = new Set<string>();
        for (let i = 0; i < 30; i++) s.add(this.getPreviousDateStr(todayStr, i));
        return s;
      }
      return null;
    })();

    const resolveWibDate = (ts?: string | null): string => {
      if (!ts) return '';
      if (/^\d{4}-\d{2}-\d{2}$/.test(ts)) return ts;
      return this.toWibDateStr(ts);
    };

    // 1. Hitung akumulasi durasi detik per buku yang masih aktif dari ringkasan harian dalam rentang tanggal
    const bookDurationMap = new Map<string, number>();
    const bookMetaFromSummaries = new Map<string, DailyBookDetail>();
    const activeBookIdsInWindow = new Set<string>();
    let unattributedWindowSeconds = 0;

    Object.entries(summaries).forEach(([dateStr, sum]) => {
      if (!sum) return;
      if (targetDates && !targetDates.has(dateStr)) return;

      const dayTotalSeconds = Math.max(0, sum.totalSeconds ?? (sum.totalMinutes || 0) * 60);
      const dayBookIds = new Set<string>(sum.booksRead || []);
      if (sum.bookDetails) {
        Object.keys(sum.bookDetails).forEach((id) => dayBookIds.add(id));
      }

      const allDayIds = Array.from(dayBookIds).filter(Boolean);
      const validDayIds = allDayIds.filter(isBookValid);

      // Jika pada hari ini ada buku namun semuanya sudah terhapus, abaikan aktivitas hari ini
      if (allDayIds.length > 0 && validDayIds.length === 0) {
        return;
      }
      if (allDayIds.length === 0 && validBookIds && validBookIds.size === 0) {
        return;
      }

      validDayIds.forEach((id) => activeBookIdsInWindow.add(id));

      if (sum.bookDetails) {
        Object.entries(sum.bookDetails).forEach(([id, det]) => {
          if (!isBookValid(id)) return;
          const prev = bookMetaFromSummaries.get(id);
          bookMetaFromSummaries.set(id, {
            bookId: id,
            bookTitle: det.bookTitle || prev?.bookTitle || 'Naskah Digital',
            lastReadPage: Math.max(det.lastReadPage || 1, prev?.lastReadPage || 1),
            totalPages: Math.max(det.totalPages || 0, prev?.totalPages || 0),
            coverPath: det.coverPath || prev?.coverPath || null,
            author: det.author || prev?.author || null,
            ddcCode: det.ddcCode || prev?.ddcCode || null,
            durationSeconds: (prev?.durationSeconds || 0) + (det.durationSeconds || 0),
            pagesRead: (prev?.pagesRead || 0) + (det.pagesRead || 0)
          });
        });
      }

      if (allDayIds.length === 0) {
        unattributedWindowSeconds += dayTotalSeconds;
        return;
      }

      let explicitAllDaySum = 0;
      allDayIds.forEach((id) => {
        const detSecs = sum.bookDetails?.[id]?.durationSeconds || 0;
        if (detSecs > 0) {
          explicitAllDaySum += detSecs;
          if (isBookValid(id)) {
            bookDurationMap.set(id, (bookDurationMap.get(id) || 0) + detSecs);
          }
        }
      });

      const remainder = Math.max(0, dayTotalSeconds - explicitAllDaySum);
      if (remainder > 0) {
        // Distribusikan sisa detik harian secara proporsional ke seluruh buku hari itu,
        // lalu hanya ambil porsi buku yang masih aktif (porsi buku terhapus ikut terbuang).
        const weights = allDayIds.map((id) => {
          const pageW = sum.bookDetails?.[id]?.lastReadPage || rawProgressMap?.[id]?.page || 1;
          return Math.max(1, pageW);
        });
        const totalWeight = weights.reduce((a, b) => a + b, 0) || allDayIds.length;
        allDayIds.forEach((id, idx) => {
          if (!isBookValid(id)) return;
          const share = Math.round((remainder * weights[idx]) / totalWeight);
          bookDurationMap.set(id, (bookDurationMap.get(id) || 0) + share);
        });
      }
    });

    // 2. Gabungkan seluruh buku valid dari effectiveProgressMap dan bookMetaFromSummaries
    const allBookIds = new Set<string>(
      [
        ...Object.keys(effectiveProgressMap || {}),
        ...Array.from(bookMetaFromSummaries.keys())
      ].filter(isBookValid)
    );

    // Jika ada unattributedWindowSeconds yang tidak terikat ke bookId,
    // distribusikan hanya ke buku valid yang aktif dalam rentang waktu tersebut
    const candidateIdsForUnattributed = Array.from(allBookIds).filter((id) => {
      const p = effectiveProgressMap?.[id];
      if (!p) return activeBookIdsInWindow.has(id);
      if (!targetDates) return (p.page || 0) >= 1;
      const dStr = resolveWibDate(p.updatedAt || p.completedAt || '');
      return targetDates.has(dStr) || activeBookIdsInWindow.has(id);
    });

    if (unattributedWindowSeconds > 0 && candidateIdsForUnattributed.length > 0) {
      const weights = candidateIdsForUnattributed.map((id) => Math.max(1, effectiveProgressMap?.[id]?.page || 1));
      const totalW = weights.reduce((a, b) => a + b, 0) || candidateIdsForUnattributed.length;
      candidateIdsForUnattributed.forEach((id, idx) => {
        const share = Math.round((unattributedWindowSeconds * weights[idx]) / totalW);
        bookDurationMap.set(id, (bookDurationMap.get(id) || 0) + share);
      });
    }

    const windowStartDateStr: string | null = (() => {
      if (filter === '1d') return todayStr;
      if (filter === '1w') return this.getPreviousDateStr(todayStr, 6);
      if (filter === '1m') return this.getPreviousDateStr(todayStr, 29);
      return null;
    })();

    // Precompute halaman terakhir dibaca tertinggi sebelum awal rentang waktu dan tanggal paling awal di dalam rentang
    const priorSummaryMaxMap = new Map<string, number>();
    const earliestDetailInWindowMap = new Map<string, { dateStr: string; previousLastReadPage: number }>();
    if (windowStartDateStr) {
      Object.entries(summaries).forEach(([dStr, sum]) => {
        if (!sum || !sum.bookDetails) return;
        if (dStr < windowStartDateStr) {
          Object.entries(sum.bookDetails).forEach(([bId, det]) => {
            if (!isBookValid(bId) || !det) return;
            const p = Number(det.lastReadPage) || 0;
            if (p > (priorSummaryMaxMap.get(bId) || 0)) {
              priorSummaryMaxMap.set(bId, p);
            }
          });
        } else if (targetDates?.has(dStr)) {
          Object.entries(sum.bookDetails).forEach(([bId, det]) => {
            if (!isBookValid(bId) || !det) return;
            const existingEarliest = earliestDetailInWindowMap.get(bId);
            if (!existingEarliest || dStr < existingEarliest.dateStr) {
              earliestDetailInWindowMap.set(bId, {
                dateStr: dStr,
                previousLastReadPage: Number(det.previousLastReadPage) || 0
              });
            }
          });
        }
      });
    }

    const todaySummaryObj = summaries[todayStr];
    const unifiedItems: LiteracyBookStatItem[] = [];

    allBookIds.forEach((bookId) => {
      if (!bookId) return;
      const prog = effectiveProgressMap?.[bookId];
      const meta = bookMetaFromSummaries.get(bookId);

      const updatedAt = prog?.updatedAt || prog?.completedAt || '';
      const progDate = resolveWibDate(updatedAt);

      let currentPage = Math.max(prog?.page || 0, meta?.lastReadPage || 0);
      let previousLastReadPage: number | undefined = undefined;
      let pagesReadInRange = currentPage;

      if (windowStartDateStr) {
        const todayDetail = todaySummaryObj?.bookDetails?.[bookId];
        const earliestInWindow = earliestDetailInWindowMap.get(bookId);
        const progUpdatedInsideWindow = Boolean(progDate && targetDates?.has(progDate));
        const progUpdatedBeforeWindow = Boolean(progDate && progDate < windowStartDateStr);

        let progPriorBaseline = 0;
        if (progUpdatedBeforeWindow) {
          progPriorBaseline = Math.max(prog?.highestPage || 0, prog?.page || 0);
        } else if (
          filter === '1d' &&
          progDate === todayStr &&
          prog?.previousDayRecordedDate === todayStr
        ) {
          progPriorBaseline = prog?.previousDayHighestPage || 0;
        } else if (
          progDate &&
          prog?.previousDayRecordedDate === progDate &&
          progDate >= windowStartDateStr &&
          (!earliestInWindow || progDate <= earliestInWindow.dateStr)
        ) {
          progPriorBaseline = prog?.previousDayHighestPage || 0;
        }

        const priorBaseline = Math.max(
          priorSummaryMaxMap.get(bookId) || 0,
          earliestInWindow?.previousLastReadPage || 0,
          filter === '1d' ? (todayDetail?.previousLastReadPage || 0) : 0,
          progPriorBaseline
        );

        let progWindowPeak = 0;
        if (progUpdatedInsideWindow) {
          if (
            progDate === todayStr &&
            prog?.previousDayRecordedDate === todayStr &&
            typeof prog?.todayHighestPage === 'number'
          ) {
            progWindowPeak = Math.max(prog.todayHighestPage, prog.page || 0);
          } else {
            progWindowPeak = prog?.page || 0;
          }
        }

        const peakInWindow = Math.max(meta?.lastReadPage || 0, progWindowPeak);
        pagesReadInRange = Math.max(0, peakInWindow - priorBaseline);
        previousLastReadPage = priorBaseline;
        currentPage = Math.max(peakInWindow, prog?.page || 0, meta?.lastReadPage || 0);
      }

      const rawTotalPages = Math.max(prog?.totalPages || 0, meta?.totalPages || 0);
      const totalPages = rawTotalPages > 0 ? rawTotalPages : Math.max(1, currentPage);
      const ratio = totalPages > 0 ? currentPage / totalPages : 0;
      const progressPercent = prog?.progressPercent
        ? Math.min(100, Math.max(1, Math.round(prog.progressPercent)))
        : currentPage > 0
        ? Math.min(100, Math.max(1, Math.round(ratio * 100)))
        : 0;

      const isCompleted = Boolean(
        prog?.isCompleted ||
        progressPercent >= 100 ||
        (rawTotalPages > 0 && currentPage >= rawTotalPages)
      );

      const completedAt = isCompleted ? (prog?.completedAt || prog?.updatedAt || null) : null;
      const durationSeconds = bookDurationMap.get(bookId) || 0;

      unifiedItems.push({
        bookId,
        bookTitle: prog?.bookTitle || meta?.bookTitle || 'Naskah Digital',
        author: prog?.author || meta?.author || null,
        ddcCode: prog?.ddcCode ? String(prog.ddcCode) : (meta?.ddcCode || null),
        coverPath: prog?.coverPath || meta?.coverPath || null,
        currentPage,
        ...(previousLastReadPage !== undefined ? { previousLastReadPage } : {}),
        pagesReadInRange,
        totalPages: rawTotalPages,
        progressPercent,
        isCompleted,
        completedAt,
        updatedAt,
        durationSeconds,
        formattedDurationId: this.formatReadingDuration(durationSeconds, true),
        formattedDurationEn: this.formatReadingDuration(durationSeconds, false)
      });
    });

    const isInDateWindow = (item: LiteracyBookStatItem, useCompletedDate = false): boolean => {
      if (!targetDates) return true;
      const dateToCheck = useCompletedDate
        ? resolveWibDate(item.completedAt || item.updatedAt)
        : resolveWibDate(item.updatedAt || item.completedAt);
      if (dateToCheck && targetDates.has(dateToCheck)) return true;
      if (!useCompletedDate && activeBookIdsInWindow.has(item.bookId)) return true;
      return false;
    };

    const completedBooks = unifiedItems
      .filter((item) => item.isCompleted && isInDateWindow(item, true))
      .sort((a, b) => {
        const tA = a.completedAt || a.updatedAt ? new Date(a.completedAt || a.updatedAt).getTime() : 0;
        const tB = b.completedAt || b.updatedAt ? new Date(b.completedAt || b.updatedAt).getTime() : 0;
        return tB - tA;
      });

    const pageProgressBooks = unifiedItems
      .filter((item) => {
        if (!isInDateWindow(item, false)) return false;
        if (filter !== 'all') {
          return (item.pagesReadInRange || 0) >= 1;
        }
        return item.currentPage >= 1;
      })
      .sort((a, b) => {
        const tA = a.updatedAt ? new Date(a.updatedAt).getTime() : 0;
        const tB = b.updatedAt ? new Date(b.updatedAt).getTime() : 0;
        if (tB !== tA) return tB - tA;
        if (filter !== 'all') {
          return (b.pagesReadInRange || 0) - (a.pagesReadInRange || 0);
        }
        return b.currentPage - a.currentPage;
      });

    const readingDurationBooks = unifiedItems
      .filter((item) => (item.durationSeconds > 0 || item.currentPage >= 1) && isInDateWindow(item, false))
      .sort((a, b) => {
        if (b.durationSeconds !== a.durationSeconds) return b.durationSeconds - a.durationSeconds;
        return b.currentPage - a.currentPage;
      });

    return {
      completedBooks,
      pageProgressBooks,
      readingDurationBooks
    };
  }

  /**
   * Mengambil data kalender bulanan lengkap (1 - 28/31) beserta keaktifan membaca pengguna
   */
  public getMonthlyCalendarGrid(
    userId: string = 'default_user', 
    year: number = new Date().getFullYear(), 
    monthIndex: number = new Date().getMonth()
  ): {
    dayNumber: number;
    dateStr: string;
    minutes: number;
    pages: number;
    isQualified: boolean;
    isTargetMet: boolean;
    isToday: boolean;
    isFuture: boolean;
  }[] {
    const todayStr = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);
    const netPagesByDate = this.computeNetPagesMapByDate(userId, summaries);
    const daysInMonth = new Date(year, monthIndex + 1, 0).getDate();
    const result = [];

    for (let day = 1; day <= daysInMonth; day++) {
      const mStr = String(monthIndex + 1).padStart(2, '0');
      const dStr = String(day).padStart(2, '0');
      const dateStr = `${year}-${mStr}-${dStr}`;

      const summary = summaries[dateStr];
      const minutes = summary
        ? Math.max(summary.totalMinutes || 0, Math.floor((summary.totalSeconds || 0) / 60))
        : 0;
      const pages = netPagesByDate.get(dateStr) ?? summary?.totalPages ?? 0;
      const isQualified = this.isDayStreakIgnited(summary);

      result.push({
        dayNumber: day,
        dateStr,
        minutes,
        pages,
        isQualified,
        isTargetMet: minutes >= 15,
        isToday: dateStr === todayStr,
        isFuture: dateStr > todayStr
      });
    }

    return result;
  }

  /**
   * Menekan tombol Klaim Baca Hari Ini (+1 Streak)
   */
  public claimTodayStreak(userId: string = 'default_user'): {
    success: boolean;
    message: string;
    streakCount: number;
    isQualified: boolean;
  } {
    const profile = this.getStreakProfile(userId);
    const today = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);
    const todaySummary = summaries[today];

    const currentSeconds = todaySummary?.totalSeconds ?? ((todaySummary?.totalMinutes || 0) * 60);
    const currentMinutes = Math.max(todaySummary?.totalMinutes || 0, Math.floor(currentSeconds / 60));

    // Kriteria validasi 15 menit (900 detik) untuk hari ini dan ke depannya
    if (!this.isDayStreakIgnited(todaySummary, today)) {
      return {
        success: false,
        message: `Aktivitas membaca hari ini baru ${currentMinutes} / ${CURRENT_STREAK_TARGET_MINUTES} menit. Membaca naskah minimal ${CURRENT_STREAK_TARGET_MINUTES} menit di PDF Reader untuk mengunci streak!`,
        streakCount: profile.currentStreak,
        isQualified: false
      };
    }

    if (todaySummary && !todaySummary.isQualified) {
      todaySummary.isQualified = true;
      summaries[today] = todaySummary;
      this.saveDailySummaries(userId, summaries);
    }

    const recalculated = this.recalculateStreak(userId);

    if (recalculated.isClaimedToday) {
      return {
        success: true,
        message: 'Aktivitas membaca hari ini sudah diklaim & tervalidasi!',
        streakCount: recalculated.currentStreak,
        isQualified: true
      };
    }

    recalculated.isClaimedToday = true;
    recalculated.xpPoints += 50;
    this.saveStreakProfile(recalculated);

    if (typeof window !== 'undefined') {
      window.dispatchEvent(new CustomEvent('maktabah:streak_updated', { detail: recalculated }));
    }

    return {
      success: true,
      message: 'Berhasil mengunci Reading Streak hari ini!',
      streakCount: recalculated.currentStreak,
      isQualified: true
    };
  }

  /**
   * Mengambil data kalender mingguan 7 hari (Senin - Minggu)
   * Mendukung offset navigasi minggu (0 = minggu ini, -1 = minggu lalu, +1 = minggu depan)
   */
  public getWeeklyCalendar(userId: string = 'default_user', weekOffset: number = 0): {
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
  }[] {
    const todayStr = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);
    const netPagesByDate = this.computeNetPagesMapByDate(userId, summaries);
    
    // Gunakan tanggal WIB berbasis UTC murni untuk menentukan hari Senin tanpa pergeseran timezone lokal
    const nowParts = todayStr.split('-').map(Number);
    const baseUtc = new Date(Date.UTC(nowParts[0], nowParts[1] - 1, nowParts[2]));

    // Hitung hari Senin (0: Sun, 1: Mon, ...)
    const dayOfWeek = baseUtc.getUTCDay();
    const distanceToMon = dayOfWeek === 0 ? -6 : 1 - dayOfWeek;
    const mondayUtc = new Date(Date.UTC(nowParts[0], nowParts[1] - 1, nowParts[2] + distanceToMon + (weekOffset * 7)));

    const daysName = [
      { id: 'SEN', en: 'MON' },
      { id: 'SEL', en: 'TUE' },
      { id: 'RAB', en: 'WED' },
      { id: 'KAM', en: 'THU' },
      { id: 'JUM', en: 'FRI' },
      { id: 'SAB', en: 'SAT' },
      { id: 'MIN', en: 'SUN' }
    ];

    return daysName.map((dayObj, index) => {
      const d = new Date(Date.UTC(
        mondayUtc.getUTCFullYear(),
        mondayUtc.getUTCMonth(),
        mondayUtc.getUTCDate() + index
      ));

      const year = d.getUTCFullYear();
      const month = String(d.getUTCMonth() + 1).padStart(2, '0');
      const day = String(d.getUTCDate()).padStart(2, '0');
      const dateStr = `${year}-${month}-${day}`;

      const summary = summaries[dateStr];
      const seconds = summary?.totalSeconds ?? ((summary?.totalMinutes || 0) * 60);
      const minutes = summary
        ? Math.max(summary.totalMinutes || 0, Math.floor(seconds / 60))
        : 0;
      const pages = netPagesByDate.get(dateStr) ?? summary?.totalPages ?? 0;
      const booksReadCount = summary?.booksRead?.length || 0;
      const isQualified = this.isDayStreakIgnited(summary);
      const isTargetMet = minutes >= 15;
      const isToday = dateStr === todayStr;
      const isFuture = dateStr > todayStr;

      let status: 'future' | 'qualified' | 'in_progress' | 'inactive' = 'inactive';
      if (isFuture) {
        status = 'future';
      } else if (isQualified) {
        status = 'qualified';
      } else if (seconds > 0 || minutes > 0) {
        status = 'in_progress';
      } else {
        status = 'inactive';
      }

      return {
        dayName: dayObj.id,
        dayNameEn: dayObj.en,
        dateStr,
        dayNumber: d.getUTCDate(),
        minutes,
        pages,
        booksReadCount,
        isQualified,
        isTargetMet,
        isToday,
        isFuture,
        status
      };
    });
  }

  /**
   * Mengambil data Heatmap 12 Minggu (84 hari)
   */
  public getHeatmapGrid(userId: string = 'default_user'): {
    dateStr: string;
    minutes: number;
    pages: number;
    level: 0 | 1 | 2 | 3 | 4; // 0: Kosong, 1: Ringan, 2: Sedang, 3: Tinggi, 4: Target Terpenuhi (Orange)
  }[] {
    const todayStr = this.getTodayDateStr();
    const summaries = this.getDailySummaries(userId);
    const netPagesByDate = this.computeNetPagesMapByDate(userId, summaries);
    const result = [];

    for (let i = 83; i >= 0; i--) {
      const dateStr = this.getPreviousDateStr(todayStr, i);
      const summary = summaries[dateStr];

      const minutes = summary?.totalMinutes || 0;
      const pages = netPagesByDate.get(dateStr) ?? summary?.totalPages ?? 0;

      let level: 0 | 1 | 2 | 3 | 4 = 0;
      if (minutes >= 30) level = 4; // Target Terpenuhi (Orange/Gold)
      else if (minutes >= 20) level = 3; // Hijau Gelap
      else if (minutes >= 10) level = 2; // Hijau Sedang
      else if (minutes >= 5) level = 1; // Hijau Muda

      result.push({
        dateStr,
        minutes,
        pages,
        level
      });
    }

    return result;
  }

  /**
   * Helper konversi kode DDC ke nama bidang ilmu utama (DDC 10 Main Classes)
   */
  public getDdcClassInfo(codeOrNumber?: string): { code: string; name: string } {
    const raw = (codeOrNumber || '').trim();
    const firstDigit = raw.length > 0 && !isNaN(Number(raw[0])) ? raw[0] : '2'; // Default ke 200 Turats/Agama jika format khusus
    const code = `${firstDigit}00`;
    const DDC_MAP: Record<string, string> = {
      '000': 'Karya Umum & Komputer',
      '100': 'Filsafat & Psikologi',
      '200': 'Agama & Turats Islam',
      '300': 'Ilmu Sosial & Kemasyarakatan',
      '400': 'Bahasa & Linguistik',
      '500': 'Sains Murni & Alam',
      '600': 'Teknologi & Terapan',
      '700': 'Kesenian & Arsitektur',
      '800': 'Kesusastraan & Manuskrip',
      '900': 'Sejarah & Biografi'
    };
    return {
      code,
      name: DDC_MAP[code] || 'Disiplin Ilmu DDC'
    };
  }

  /**
   * Mengambil 3 Lencana Kehormatan Pemustaka (MAKTABAH HONORS)
   * 1. Penjaga Obor (torch_keeper)
   * 2. Penjelajah DDC (ddc_explorer)
   * 3. Penuntas Naskah (manuscript_finisher)
   */
  public getMaktabahHonors(
    userId: string = 'default_user',
    allProgressMap?: Record<string, { page: number; totalPages: number; progressPercent: number; updatedAt?: string }>,
    validBookIds?: Set<string> | null
  ): MaktabahHonorBadge[] {
    const profile = this.getStreakProfile(userId);
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();
    const todaySummary = summaries[todayStr];
    const todayMinutes = todaySummary?.totalMinutes || 0;
    const isBookValid = (id: string) => Boolean(id) && (!validBookIds || validBookIds.has(id));

    // Cache key untuk menyimpan unlocked_at permanen per badge
    const badgeStorageKey = `${STORAGE_PREFIX}honors_meta_${userId}`;
    let savedMeta: Record<string, { unlockedAt?: string }> = {};
    try {
      const stored = localStorage.getItem(badgeStorageKey);
      if (stored) savedMeta = JSON.parse(stored);
    } catch (e) {
      // ignore
    }

    // 1. PENJAGA OBOR (torch_keeper)
    // Syarat: Minimal 15 menit membaca aktif dalam 1 hari (hari-hari sebelumnya yang telah menyala tetap diakui).
    // Sekali tercapai, badge ini terbuka permanen!
    const hasQualifiedDay =
      profile.totalReadingDays >= 1 ||
      this.isDayStreakIgnited(todaySummary, todayStr) ||
      Object.values(summaries).some(s => this.isDayStreakIgnited(s, todayStr));
    const torchUnlocked = Boolean(hasQualifiedDay || savedMeta['torch_keeper']?.unlockedAt);
    if (torchUnlocked && !savedMeta['torch_keeper']) {
      savedMeta['torch_keeper'] = { unlockedAt: todayStr };
    }

    let torchStatus: HonorBadgeStatus = 'LOCKED';
    if (torchUnlocked) {
      torchStatus = 'UNLOCKED';
    } else if (todayMinutes > 0) {
      torchStatus = 'IN_PROGRESS';
    }

    const torchBadge: MaktabahHonorBadge = {
      id: 'torch_keeper',
      title: 'Penjaga Obor',
      subtitle: 'The Torch Keeper',
      arabicTitle: 'حَارِسُ الشُّعْلَةِ',
      desc: 'Penghargaan atas keistiqamahan membaca naskah harian minimal 15 menit.',
      quote: 'Obor keistiqamahan menyalakan lentera hati di setiap baris naskah ilmu.',
      icon: '🔥',
      status: torchStatus,
      unlocked: torchUnlocked,
      unlockedAt: savedMeta['torch_keeper']?.unlockedAt || (torchUnlocked ? todayStr : null),
      progressCurrent: torchUnlocked ? CURRENT_STREAK_TARGET_MINUTES : Math.min(CURRENT_STREAK_TARGET_MINUTES, todayMinutes),
      progressTarget: CURRENT_STREAK_TARGET_MINUTES,
      progressText: torchUnlocked 
        ? 'Obor Abadi Terbuka' 
        : todayMinutes > 0 
        ? `${todayMinutes} / ${CURRENT_STREAK_TARGET_MINUTES} menit hari ini` 
        : 'Belum membaca hari ini',
      badgeColor: torchUnlocked 
        ? 'bg-amber-500/10 border-amber-500/50 text-amber-800' 
        : torchStatus === 'IN_PROGRESS' 
        ? 'bg-amber-500/5 border-amber-500/30 text-amber-700' 
        : 'bg-stone-100 border-stone-200 text-stone-400 opacity-60',
      accentGradient: 'from-amber-500 via-orange-500 to-amber-600',
      requirementsText: 'Minimal 15 menit membaca aktif dalam 1 hari di Book Reader atau PDF Reader.',
      details: [
        { label: 'Syarat Minimal', value: '15 Menit Sesi Aktif' },
        { label: 'Status Obor Hari Ini', value: this.isDayStreakIgnited(todaySummary, todayStr) ? 'Aktif (Memenuhi Syarat)' : `${todayMinutes} Menit` },
        { label: 'Total Hari Terverifikasi', value: `${profile.totalReadingDays} Hari` }
      ]
    };

    // 2. PENJELAJAH DDC (ddc_explorer)
    // Syarat: Membaca buku dari minimal 3 bidang klasifikasi DDC yang berbeda (000 - 900).
    const exploredDdcMap = new Map<string, { code: string; name: string }>();

    const rawProgressMap =
      allProgressMap && Object.keys(allProgressMap).length > 0
        ? allProgressMap
        : readingProgressService.getAllProgress(userId);

    const effectiveProgressMap: Record<string, any> = {};
    if (rawProgressMap) {
      Object.entries(rawProgressMap).forEach(([bId, prog]) => {
        if (isBookValid(bId)) {
          effectiveProgressMap[bId] = prog;
        }
      });
    }

    // Ambil dari ringkasan harian (hanya buku valid jika validBookIds tersedia)
    Object.values(summaries).forEach(s => {
      if (s.bookDetails && Object.keys(s.bookDetails).length > 0) {
        Object.values(s.bookDetails).forEach((det) => {
          if (det?.bookId && isBookValid(det.bookId) && det.ddcCode) {
            const info = this.getDdcClassInfo(String(det.ddcCode));
            exploredDdcMap.set(info.code, info);
          }
        });
      } else if (!validBookIds || (s.booksRead && s.booksRead.some(isBookValid))) {
        s.ddcCodes?.forEach(code => {
          const info = this.getDdcClassInfo(code);
          exploredDdcMap.set(info.code, info);
        });
      }
    });

    // Ambil juga dari progres naskah tersinkronisasi (my_library / reading_sessions)
    if (effectiveProgressMap) {
      Object.values(effectiveProgressMap).forEach((prog: any) => {
        if (prog?.ddcCode) {
          const info = this.getDdcClassInfo(String(prog.ddcCode));
          exploredDdcMap.set(info.code, info);
        }
      });
    }

    const exploredDdcList = Array.from(exploredDdcMap.values());
    const ddcCount = exploredDdcList.length;
    const ddcUnlocked = ddcCount >= 3 || Boolean(savedMeta['ddc_explorer']?.unlockedAt);
    if (ddcUnlocked && !savedMeta['ddc_explorer']) {
      savedMeta['ddc_explorer'] = { unlockedAt: todayStr };
    }

    let ddcStatus: HonorBadgeStatus = 'LOCKED';
    if (ddcUnlocked) {
      ddcStatus = 'UNLOCKED';
    } else if (ddcCount > 0) {
      ddcStatus = 'IN_PROGRESS';
    }

    const ddcBadge: MaktabahHonorBadge = {
      id: 'ddc_explorer',
      title: 'Penjelajah DDC',
      subtitle: 'The DDC Explorer',
      arabicTitle: 'رَائِدُ التَّصْنِيفِ',
      desc: 'Penghargaan atas keluasan wawasan membaca dengan menjelajahi minimal 3 disiplin ilmu klasifikasi DDC.',
      quote: 'Menjelajahi ragam cabang ilmu adalah gerbang menuju keluasan cakrawala akal budi.',
      icon: '🧭',
      status: ddcStatus,
      unlocked: ddcUnlocked,
      unlockedAt: savedMeta['ddc_explorer']?.unlockedAt || (ddcUnlocked ? todayStr : null),
      progressCurrent: Math.min(3, ddcCount),
      progressTarget: 3,
      progressText: ddcUnlocked 
        ? `${ddcCount} Bidang DDC Terjelajah` 
        : `${ddcCount} / 3 Bidang DDC`,
      badgeColor: ddcUnlocked 
        ? 'bg-emerald-500/10 border-emerald-500/50 text-emerald-800' 
        : ddcStatus === 'IN_PROGRESS' 
        ? 'bg-emerald-500/5 border-emerald-500/30 text-emerald-700' 
        : 'bg-stone-100 border-stone-200 text-stone-400 opacity-60',
      accentGradient: 'from-emerald-600 via-teal-600 to-emerald-700',
      requirementsText: 'Membaca naskah dari minimal 3 bidang notasi klasifikasi DDC yang berbeda (000-900).',
      details: [
        { label: 'Syarat Target', value: '3 Bidang DDC Berbeda' },
        { label: 'Bidang Terjelajah', value: `${ddcCount} Bidang` },
        { label: 'Sisa Kebutuhan', value: ddcUnlocked ? 'Tercapai Penuh' : `${Math.max(0, 3 - ddcCount)} Bidang Lagi` }
      ],
      extraList: exploredDdcList.map(item => ({
        title: `${item.code} - ${item.name}`,
        subtitle: 'Tercatat dalam riwayat pembacaan'
      }))
    };

    // 3. PENUNTAS NASKAH (manuscript_finisher)
    // Syarat: Menamatkan 100% dari rasio minimal 1 buku naskah (seluruh halaman tuntas).
    let completedCount = 0;
    let highestRatioPercent = 0;
    let activeReadingBookName = '';
    const completedList: { title: string; subtitle?: string; date?: string }[] = [];

    if (effectiveProgressMap) {
      Object.entries(effectiveProgressMap).forEach(([bookId, prog]: [string, any]) => {
        if (!isBookValid(bookId)) return;
        const total = prog.totalPages || 0;
        const page = prog.page || 0;
        const ratio = total > 0 ? page / total : 0;
        const percent = Math.min(100, Math.round(ratio * 100));

        if (percent > highestRatioPercent) {
          highestRatioPercent = percent;
          activeReadingBookName = prog.bookTitle || `Buku Naskah #${bookId.slice(0, 8)}`;
        }

        // Rasio 100% tuntas: pembaca harus mencapai halaman terakhir (page >= total) dan percent === 100%
        const isExact100 = (total > 0 && page >= total && percent >= 100) || Boolean(prog.isCompleted && percent >= 100);

        if (isExact100) {
          completedCount += 1;
          const bookName = prog.bookTitle || `Naskah Koleksi #${bookId.slice(0, 8)}`;
          completedList.push({
            title: bookName,
            subtitle: `Selesai 100% (${total}/${total} hal) • Tamat Paripurna`,
            date: prog.completedAt ? prog.completedAt.split('T')[0] : (prog.updatedAt ? prog.updatedAt.split('T')[0] : todayStr)
          });
        }
      });
    }

    // Lencana Penuntas Naskah HANYA terbuka jika ada minimal 1 buku yang telah 100% tamat
    const finisherUnlocked = completedCount >= 1;
    if (finisherUnlocked) {
      if (!savedMeta['manuscript_finisher']) {
        savedMeta['manuscript_finisher'] = { unlockedAt: todayStr };
      }
    } else {
      // Bersihkan flag unlocked jika belum ada satupun buku yang benar-benar 100% tamat
      delete savedMeta['manuscript_finisher'];
    }

    // Update totalCompletedBooks pada profil agar konsisten
    profile.totalCompletedBooks = completedCount;
    this.saveStreakProfile(profile);

    let finisherStatus: HonorBadgeStatus = 'LOCKED';
    if (finisherUnlocked) {
      finisherStatus = 'UNLOCKED';
    } else if (highestRatioPercent > 0) {
      finisherStatus = 'IN_PROGRESS';
    }

    const finisherBadge: MaktabahHonorBadge = {
      id: 'manuscript_finisher',
      title: 'Penuntas Naskah',
      subtitle: 'The Manuscript Finisher',
      arabicTitle: 'مُتِمُّ المَخْطُوطَةِ',
      desc: 'Penghargaan kehormatan atas kesabaran menuntaskan 100% seluruh lembaran naskah buku hingga halaman akhir.',
      quote: 'Sebaik-baik penuntut ilmu adalah yang menyempurnakan bacaannya hingga tuntas paripurna.',
      icon: '📜',
      status: finisherStatus,
      unlocked: finisherUnlocked,
      unlockedAt: finisherUnlocked ? (savedMeta['manuscript_finisher']?.unlockedAt || todayStr) : null,
      progressCurrent: finisherUnlocked ? completedCount : highestRatioPercent,
      progressTarget: finisherUnlocked ? Math.max(1, completedCount) : 100,
      progressText: finisherUnlocked 
        ? `${completedCount} Naskah Tamat (100%)` 
        : finisherStatus === 'IN_PROGRESS' 
        ? `${highestRatioPercent}% / 100% Selesai` 
        : '0 / 1 Naskah Tamat (0%)',
      badgeColor: finisherUnlocked 
        ? 'bg-[#166554]/10 border-[#166554]/50 text-[#166554]' 
        : finisherStatus === 'IN_PROGRESS' 
        ? 'bg-amber-500/10 border-amber-500/40 text-amber-800' 
        : 'bg-stone-100 border-stone-200 text-stone-400 opacity-60',
      accentGradient: 'from-[#166554] via-[#2D7352] to-[#0D3222]',
      requirementsText: 'Menamatkan 100% seluruh halaman dari minimal 1 naskah buku (rasio halaman dibaca 100%).',
      details: [
        { label: 'Syarat Target', value: '1 Buku Selesai 100%' },
        { 
          label: 'Status Rasio Saat Ini', 
          value: finisherUnlocked 
            ? `${completedCount} Buku Tamat 100%` 
            : highestRatioPercent > 0 
            ? `${highestRatioPercent}% (Sedang Membaca)` 
            : '0% (Belum Ada Naskah)' 
        },
        { 
          label: 'Status Lencana', 
          value: finisherUnlocked ? 'Terbuka Paripurna' : highestRatioPercent > 0 ? 'Sedang Dijalani' : 'Terkunci' 
        }
      ],
      extraList: finisherUnlocked ? completedList : (highestRatioPercent > 0 ? [
        {
          title: activeReadingBookName,
          subtitle: `Progres saat ini: ${highestRatioPercent}% • Baca hingga lembar terakhir (100%) untuk membuka lencana ini`
        }
      ] : undefined)
    };

    // Simpan metadata unlocked yang telah disanitasi
    try {
      localStorage.setItem(badgeStorageKey, JSON.stringify(savedMeta));
    } catch (e) {
      // ignore
    }

    return [torchBadge, ddcBadge, finisherBadge];
  }

  /**
   * Sinkronisasi lencana ke database Supabase tabel user_achievements
   */
  public async syncAchievementsToSupabase(userId: string, badges: MaktabahHonorBadge[]): Promise<void> {
    if (!userId || userId === 'default_user' || userId === 'demo_user' || userId === 'guest') return;
    const supabase = getSupabaseClient();
    if (!supabase) return;

    try {
      for (const badge of badges) {
        await supabase.from('user_achievements').upsert({
          user_id: userId,
          achievement_key: badge.id,
          achievement_status: badge.status,
          unlocked_at: badge.unlocked ? (badge.unlockedAt || new Date().toISOString()) : null,
          metadata: {
            progress_current: badge.progressCurrent,
            progress_target: badge.progressTarget,
            progress_text: badge.progressText,
            title: badge.title
          },
          updated_at: new Date().toISOString()
        }, {
          onConflict: 'user_id,achievement_key'
        });
      }
    } catch (err) {
      console.warn('Gagal sinkronisasi user_achievements ke Supabase:', err);
    }
  }

  /**
   * Mengambil daftar Lencana Kehormatan Pemustaka lama (Legacy fallback)
   */
  public getHonorBadges(userId: string = 'default_user'): {
    id: string;
    title: string;
    titleEn: string;
    desc: string;
    descEn: string;
    icon: string;
    unlocked: boolean;
    progressText: string;
    badgeColor: string;
  }[] {
    const honors = this.getMaktabahHonors(userId);
    return honors.map(h => ({
      id: h.id,
      title: h.title,
      titleEn: h.subtitle,
      desc: h.desc,
      descEn: h.desc,
      icon: h.icon,
      unlocked: h.unlocked,
      progressText: h.progressText,
      badgeColor: h.badgeColor
    }));
  }

  // --- Helper Date Utilities (Pure Calendar Arithmetic, Immune to Host Timezone Offset) ---
  public calculateDaysBetween(d1: string, d2: string): number {
    const [y1, m1, day1] = d1.split('-').map(Number);
    const [y2, m2, day2] = d2.split('-').map(Number);
    if (!y1 || !m1 || !day1 || !y2 || !m2 || !day2) {
      const t1 = new Date(d1).getTime();
      const t2 = new Date(d2).getTime();
      return Math.round((t2 - t1) / (1000 * 60 * 60 * 24));
    }
    const utc1 = Date.UTC(y1, m1 - 1, day1);
    const utc2 = Date.UTC(y2, m2 - 1, day2);
    return Math.round((utc2 - utc1) / (1000 * 60 * 60 * 24));
  }

  public getPreviousDateStr(baseDateStr: string, daysAgo: number): string {
    const [y, m, day] = baseDateStr.split('-').map(Number);
    if (!y || !m || !day) {
      const d = new Date(baseDateStr);
      d.setDate(d.getDate() - daysAgo);
      const year = d.getFullYear();
      const month = String(d.getMonth() + 1).padStart(2, '0');
      const dt = String(d.getDate()).padStart(2, '0');
      return `${year}-${month}-${dt}`;
    }
    const d = new Date(Date.UTC(y, m - 1, day - daysAgo));
    const year = d.getUTCFullYear();
    const month = String(d.getUTCMonth() + 1).padStart(2, '0');
    const dt = String(d.getUTCDate()).padStart(2, '0');
    return `${year}-${month}-${dt}`;
  }

  private generateInitialSummaries(): Record<string, ReadingDailySummary> {
    return {};
  }
}

export const readingStreakService = new ReadingStreakService();
