import { getSupabaseClient } from '../lib/supabase';
import { readingProgressService } from './readingProgressService';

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
  totalPages?: number;
  coverPath?: string | null;
  author?: string | null;
  ddcCode?: string | null;
}

export interface ReadingDailySummary {
  dateStr: string;
  totalMinutes: number;
  totalSeconds?: number;
  totalPages: number;
  booksRead: string[]; // unique bookIds
  bookDetails?: Record<string, DailyBookDetail>; // rincian judul buku & halaman terakhir dibaca pada hari itu
  ddcCodes: string[]; // unique ddcCodes
  isQualified: boolean; // >= 5 mins
  isTargetMet: boolean; // >= dailyTargetMinutes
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
   * Memeriksa apakah obor streak pada suatu hari dinyatakan menyala (qualified):
   * minimal 5 menit (300 detik) membaca aktif atau telah ditandai isQualified.
   */
  public isDayStreakIgnited(summary?: ReadingDailySummary | null): boolean {
    if (!summary) return false;
    return Boolean(
      summary.isQualified ||
      (summary.totalSeconds ?? 0) >= 300 ||
      (summary.totalMinutes ?? 0) >= 5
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

        // Sanitasi ketat: Jika pengguna belum memiliki hari kualifikasi (>= 5 menit) di database/summaries,
        // maka currentStreak dan totalReadingDays WAJIB 0! Bersihkan angka 14 mock legacy apapun kondisinya.
        if (qualifiedDays === 0) {
          parsed.currentStreak = 0;
          parsed.longestStreak = 0;
          parsed.totalReadingDays = 0;
          parsed.lastQualifiedDate = null;
        } else {
          // Sinkronkan streak secara deterministik dari seluruh hari di mana obor streak menyala (+1 per hari menyala)
          const calculatedStreak = this.calculateDeterministicStreak(userId, summaries);
          parsed.currentStreak = calculatedStreak.currentStreak;
          parsed.longestStreak = Math.max(parsed.longestStreak || 0, calculatedStreak.currentStreak);
          parsed.totalReadingDays = qualifiedDays;
          const sortedIgnited = [...ignitedDates].sort();
          parsed.lastQualifiedDate = sortedIgnited[sortedIgnited.length - 1] || parsed.lastQualifiedDate;
        }

        // Validasi apakah hari ini sudah berganti untuk status klaim & streak freeze
        if (parsed.lastQualifiedDate && parsed.lastQualifiedDate !== today) {
          const daysDiff = this.calculateDaysBetween(parsed.lastQualifiedDate, today);
          if (daysDiff > 1 && parsed.streakFreezeCount > 0) {
            parsed.streakFreezeCount = Math.max(0, parsed.streakFreezeCount - 1);
            parsed.lastQualifiedDate = this.getPreviousDateStr(today, 1);
          }
          parsed.isClaimedToday = false;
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
      longestStreak: initialCalculated.currentStreak,
      totalReadingDays: qualifiedDays,
      totalLoginDays: Math.max(1, qualifiedDays),
      consecutiveLoginDays: Math.max(1, qualifiedDays),
      lastLoginDate: today,
      loginDates: Array.from(new Set([today, ...ignitedDates])).sort(),
      lastQualifiedDate: ignitedDates.length > 0 ? [...ignitedDates].sort()[ignitedDates.length - 1] : null,
      xpPoints: 0,
      streakFreezeCount: 2,
      dailyTargetMinutes: 15,
      isClaimedToday: false,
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
   * Menghitung streak deterministik:
   * - Setiap hari sebelum hari ini di mana obor streak pengguna menyala (qualified >= 5 menit / 300 detik)
   *   terhitung +1 ke dalam yesterdayStreak.
   * - Jika hari ini obor api sudah menyala (>= 5 menit / 300 detik), maka currentStreak bertambah +1 hari
   *   (yesterdayStreak + 1), sesuai dengan jumlah hari streak yang dinyalakan pengguna.
   * - Jika hari ini obor belum menyala, currentStreak mempertahankan jumlah hari streak yang telah dinyalakan sebelumnya.
   */
  public calculateDeterministicStreak(
    userId: string = 'default_user', 
    customSummaries?: Record<string, ReadingDailySummary>
  ): { currentStreak: number; yesterdayStreak: number; isTodayQualified: boolean } {
    const summaries = customSummaries || this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();

    const todaySummary = summaries[todayStr];
    const isTodayQualified = this.isDayStreakIgnited(todaySummary);

    // Hitung seluruh hari sebelum hari ini di mana obor streak pengguna menyala (+1 setiap hari menyala)
    const pastIgnitedDates = Object.keys(summaries).filter(
      dateStr => dateStr < todayStr && this.isDayStreakIgnited(summaries[dateStr])
    );
    const yesterdayStreak = pastIgnitedDates.length;

    // Apabila streak hari ini menyala (>= 5 menit / 300 detik) maka angka tersebut +1!
    const currentStreak = isTodayQualified ? yesterdayStreak + 1 : yesterdayStreak;

    return {
      currentStreak,
      yesterdayStreak,
      isTodayQualified
    };
  }

  /**
   * Menghitung ulang rantai streak secara murni dan deterministik berdasarkan riwayat harian
   */
  public recalculateStreak(userId: string = 'default_user'): UserStreakProfile {
    const profile = this.getStreakProfile(userId);
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();

    const { currentStreak, isTodayQualified } = this.calculateDeterministicStreak(userId, summaries);

    profile.currentStreak = currentStreak;
    profile.longestStreak = Math.max(profile.longestStreak || 0, currentStreak);
    if (isTodayQualified) {
      profile.lastQualifiedDate = todayStr;
      if (!profile.loginDates.includes(todayStr)) {
        profile.loginDates.push(todayStr);
      }
    }

    const qualifiedDays = Object.keys(summaries).filter(d => this.isDayStreakIgnited(summaries[d])).length;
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

    if (params.bookId) {
      if (!currentDaily.booksRead.includes(params.bookId)) {
        currentDaily.booksRead.push(params.bookId);
      }
      if (!currentDaily.bookDetails) {
        currentDaily.bookDetails = {};
      }
      const existingDetail = currentDaily.bookDetails[params.bookId] || {
        bookId: params.bookId,
        bookTitle: params.bookTitle || 'Naskah Digital',
        lastReadPage: 1,
        totalPages: 0,
        coverPath: params.coverPath || null,
        author: params.author || null,
        ddcCode: params.ddcCode || null
      };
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
      const currentProg = readingProgressService.getProgress(params.bookId, userId);
      if (currentProg) {
        existingDetail.lastReadPage = Math.max(existingDetail.lastReadPage, currentProg.page);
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

    // Validasi 5 menit (300 detik) durasi aktif harian
    const wasQualified = this.isDayStreakIgnited(currentDaily);
    currentDaily.isQualified = currentDaily.totalSeconds >= 300 || currentDaily.totalMinutes >= 5;
    currentDaily.isTargetMet = currentDaily.totalMinutes >= (profile.dailyTargetMinutes || 15);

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
              last_read_page: params.pagesRead,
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
   * riwayat membaca, progres buku, dan ringkasan harian per pengguna.
   */
  public getCalculatedUserStats(
    userId: string = 'default_user', 
    allProgressMap?: Record<string, { page: number; totalPages: number; progressPercent: number; isCompleted?: boolean; updatedAt?: string; completedAt?: string | null }>
  ): {
    totalCompletedBooks: number;
    totalPageCount: number;
    totalHoursRead: number;
    todayPages: number;
    todayMinutes: number;
    avgMinutesPerDay: number;
    totalActiveDays: number;
  } {
    const profile = this.getStreakProfile(userId);
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();

    const effectiveProgressMap =
      allProgressMap && Object.keys(allProgressMap).length > 0
        ? allProgressMap
        : readingProgressService.getAllProgress(userId);

    const summaryValues = Object.values(summaries);
    const totalSecondsRecorded = summaryValues.reduce(
      (acc, s) => acc + (s.totalSeconds ?? (s.totalMinutes || 0) * 60),
      0
    );
    const totalMinutesRecorded = Math.floor(totalSecondsRecorded / 60);
    const totalPagesFromSummaries = summaryValues.reduce((acc, s) => acc + (s.totalPages || 0), 0);
    const activeDaysCount = Math.max(
      1,
      summaryValues.filter(s => (s.totalSeconds ?? 0) > 0 || (s.totalMinutes || 0) > 0 || s.isQualified).length
    );

    let completedFromProgress = 0;
    let totalPagesFromProgress = 0;
    let todayPagesFromProgress = 0;

    if (effectiveProgressMap) {
      const progressItems = Object.values(effectiveProgressMap);
      completedFromProgress = progressItems.filter(
        (p: any) => p.isCompleted || p.progressPercent >= 100 || (p.totalPages > 0 && p.page >= p.totalPages)
      ).length;
      totalPagesFromProgress = progressItems.reduce((acc: number, p: any) => acc + (p.page || 0), 0);
      todayPagesFromProgress = progressItems
        .filter((p: any) => {
          const ts = p.updatedAt || p.completedAt || '';
          if (!ts) return false;
          return ts.startsWith(todayStr) || this.toWibDateStr(ts) === todayStr;
        })
        .reduce((acc: number, p: any) => acc + (p.page || 0), 0);
    }

    const todaySummary = summaries[todayStr];
    const todayPages = Math.max(todaySummary?.totalPages || 0, todayPagesFromProgress);
    const todayMinutes = todaySummary?.totalMinutes ?? Math.floor((todaySummary?.totalSeconds || 0) / 60);

    const totalCompletedBooks = Math.max(completedFromProgress, profile.totalCompletedBooks || 0);
    const totalPageCount = Math.max(totalPagesFromProgress, totalPagesFromSummaries, profile.totalPageCount || 0);
    const rawHours = Math.max(totalSecondsRecorded / 3600, totalMinutesRecorded / 60, profile.totalHoursRead || 0);
    const totalHoursRead = Number(rawHours.toFixed(1));

    const avgMinutesPerDay = Math.round(
      totalMinutesRecorded > 0 && activeDaysCount > 0
        ? totalMinutesRecorded / activeDaysCount 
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
    } | null
  ): UserStreakProfile {
    if (!userId || userId === 'guest') {
      return this.getStreakProfile(userId);
    }

    // Hidrasi progres buku per naskah terlebih dahulu agar semua perangkat memiliki daftar bacaan aktif yang sama
    readingProgressService.hydrateFromCloudData(
      userId,
      libraryRows,
      sessionRows,
      cloudSnapshot?.progressMap || null
    );

    const summaries = this.getDailySummaries(userId);
    const activeDates = new Set<string>();
    let summariesUpdated = false;

    // 0. Jika terdapat Cloud Snapshot dari Supabase Auth metadata, gabungkan terlebih dahulu dengan state lokal
    if (cloudSnapshot?.dailySummaries && typeof cloudSnapshot.dailySummaries === 'object') {
      Object.entries(cloudSnapshot.dailySummaries).forEach(([dateStr, cs]) => {
        if (!dateStr || !cs) return;
        activeDates.add(dateStr);
        const existing = summaries[dateStr];
        const csSecs = cs.totalSeconds ?? (cs.totalMinutes || 0) * 60;
        const csMins = Math.max(cs.totalMinutes || 0, Math.floor(csSecs / 60));

        if (!existing) {
          summaries[dateStr] = {
            dateStr,
            totalSeconds: csSecs,
            totalMinutes: csMins,
            totalPages: cs.totalPages || 0,
            booksRead: Array.from(new Set(cs.booksRead || [])),
            ddcCodes: Array.from(new Set(cs.ddcCodes || [])),
            bookDetails: cs.bookDetails ? { ...cs.bookDetails } : {},
            isQualified: Boolean(cs.isQualified || csSecs >= 300 || csMins >= 5),
            isTargetMet: Boolean(cs.isTargetMet || csMins >= 15)
          };
          summariesUpdated = true;
        } else {
          const prevSecs = existing.totalSeconds ?? (existing.totalMinutes || 0) * 60;
          const mergedSecs = Math.max(prevSecs, csSecs);
          const mergedMins = Math.max(existing.totalMinutes || 0, csMins, Math.floor(mergedSecs / 60));
          const mergedPages = Math.max(existing.totalPages || 0, cs.totalPages || 0);
          const mergedBooks = Array.from(new Set([...(existing.booksRead || []), ...(cs.booksRead || [])]));
          const mergedDdc = Array.from(new Set([...(existing.ddcCodes || []), ...(cs.ddcCodes || [])]));
          const mergedDetails = { ...(existing.bookDetails || {}), ...(cs.bookDetails || {}) };
          const mergedQualified = Boolean(existing.isQualified || cs.isQualified || mergedSecs >= 300 || mergedMins >= 5);
          const mergedTargetMet = Boolean(existing.isTargetMet || cs.isTargetMet || mergedMins >= 15);

          if (
            mergedSecs !== prevSecs ||
            mergedMins !== existing.totalMinutes ||
            mergedPages !== existing.totalPages ||
            mergedQualified !== existing.isQualified ||
            mergedBooks.length !== (existing.booksRead?.length || 0) ||
            mergedDdc.length !== (existing.ddcCodes?.length || 0)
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

    sessionRows.forEach((row: any) => {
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
          ddcCode: row.book?.ddc_number ? String(row.book.ddc_number) : (existingBook?.ddcCode || null)
        };
      }

      if (row.book?.ddc_number) {
        bucket.ddcCodes.add(String(row.book.ddc_number));
      }
    });

    // 2. Catat juga aktivitas dari my_library.last_read_at ke dalam dailyAgg & activeDates
    libraryRows.forEach((row: any) => {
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
          ddcCode: row.book?.ddc_number ? String(row.book.ddc_number) : (existingBook?.ddcCode || null)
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

      if (!existing) {
        summaries[dateStr] = {
          dateStr,
          totalMinutes: effectiveAggMinutes,
          totalSeconds: effectiveAggSeconds,
          totalPages: effectiveAggPages,
          booksRead: Array.from(agg.booksRead),
          ddcCodes: Array.from(agg.ddcCodes),
          bookDetails: agg.bookDetails,
          isQualified: effectiveAggSeconds >= 300 || effectiveAggMinutes >= 5,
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
        const mergedDetails = { ...(existing.bookDetails || {}), ...agg.bookDetails };
        const mergedQualified = Boolean(existing.isQualified || mergedSeconds >= 300 || mergedMinutes >= 5);
        const mergedTargetMet = Boolean(existing.isTargetMet || mergedMinutes >= 15);

        if (
          mergedSeconds !== prevSeconds ||
          mergedMinutes !== existing.totalMinutes ||
          mergedQualified !== existing.isQualified ||
          mergedPages !== existing.totalPages ||
          mergedBooks.length !== (existing.booksRead?.length || 0) ||
          mergedDdc.length !== (existing.ddcCodes?.length || 0)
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
    const progressList = Object.values(hydratedProgress);
    const completedCount = progressList.filter(
      p => p.isCompleted || p.progressPercent >= 100 || (p.totalPages > 0 && p.page >= p.totalPages)
    ).length;
    const pagesFromProgress = progressList.reduce((acc, p) => acc + (p.page || 0), 0);
    const pagesFromSummaries = Object.values(summaries).reduce((acc, s) => acc + (s.totalPages || 0), 0);
    const totalSecondsAll = Object.values(summaries).reduce(
      (acc, s) => acc + (s.totalSeconds ?? (s.totalMinutes || 0) * 60),
      0
    );

    profile.totalCompletedBooks = completedCount;
    profile.totalPageCount = Math.max(pagesFromProgress, pagesFromSummaries);
    profile.totalHoursRead = Number((totalSecondsAll / 3600).toFixed(1));
    this.saveStreakProfile(profile);

    const updatedProfile = this.recalculateStreak(userId);
    if (typeof window !== 'undefined') {
      window.dispatchEvent(new CustomEvent('maktabah:streak_updated', { detail: updatedProfile }));
    }
    return updatedProfile;
  }

  /**
   * Mengambil Cloud Literacy Snapshot dari Supabase Auth user_metadata (jika ada)
   */
  public async fetchCloudLiteracySnapshot(userId: string): Promise<{
    dailySummaries?: Record<string, ReadingDailySummary>;
    progressMap?: Record<string, any>;
    loginDates?: string[];
    xpPoints?: number;
    updatedAt?: string;
  } | null> {
    if (!userId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') return null;
    const supabase = getSupabaseClient();
    if (!supabase) return null;

    try {
      const { data, error } = await supabase.auth.getUser();
      if (error || !data?.user || data.user.id !== userId) return null;
      const snap = data.user.user_metadata?.maktabah_literacy_v1;
      if (snap && typeof snap === 'object') {
        return snap;
      }
      return null;
    } catch {
      return null;
    }
  }

  /**
   * Menyimpan Cloud Literacy Snapshot ke Supabase Auth user_metadata agar 100% sinkron lintas perangkat
   * (Mobile, Tablet, Laptop) bahkan jika perangkat berpindah jaringan.
   */
  public async syncCloudLiteracySnapshot(userId: string): Promise<void> {
    if (!userId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') return;
    const supabase = getSupabaseClient();
    if (!supabase) return;

    try {
      const summaries = this.getDailySummaries(userId);
      const progressMap = readingProgressService.getAllProgress(userId);
      const profile = this.getStreakProfile(userId);

      // Simpan 90 hari terakhir ringkasan harian agar payload metadata tetap ringan & cepat
      const sortedDates = Object.keys(summaries).sort().slice(-90);
      const compactSummaries: Record<string, ReadingDailySummary> = {};
      sortedDates.forEach(d => {
        compactSummaries[d] = summaries[d];
      });

      const snapshot = {
        dailySummaries: compactSummaries,
        progressMap,
        loginDates: (profile.loginDates || []).slice(-180),
        xpPoints: profile.xpPoints || 0,
        updatedAt: new Date().toISOString()
      };

      await supabase.auth.updateUser({
        data: {
          maktabah_literacy_v1: snapshot
        }
      });
    } catch {
      // Abaikan jika offline
    }
  }

  /**
   * Mengambil rincian naskah yang dibaca beserta halaman terakhir dibaca pada tanggal tertentu
   */
  public getBookDetailsForDate(userId: string = 'default_user', dateStr: string): DailyBookDetail[] {
    const summaries = this.getDailySummaries(userId);
    const summary = summaries[dateStr];
    
    const detailsMap: Record<string, DailyBookDetail> = {};

    if (summary && summary.bookDetails) {
      Object.values(summary.bookDetails).forEach(detail => {
        const prog = readingProgressService.getProgress(detail.bookId, userId);
        detailsMap[detail.bookId] = {
          ...detail,
          lastReadPage: Math.max(detail.lastReadPage || 1, prog?.page || 1),
          totalPages: detail.totalPages || prog?.totalPages || 0,
          coverPath: detail.coverPath || prog?.coverPath || null,
          author: detail.author || prog?.author || null,
          ddcCode: detail.ddcCode || prog?.ddcCode || null
        };
      });
    }

    if (summary && summary.booksRead && summary.booksRead.length > 0) {
      summary.booksRead.forEach(bookId => {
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
          detailsMap[bookId].lastReadPage = Math.max(detailsMap[bookId].lastReadPage, prog.page);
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
      const pages = summary?.totalPages || 0;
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

    // Kriteria validasi 5 menit (300 detik)
    if (!this.isDayStreakIgnited(todaySummary)) {
      return {
        success: false,
        message: `Aktivitas membaca hari ini baru ${currentMinutes} / 5 menit. Membaca naskah minimal 5 menit di PDF Reader untuk mengunci streak!`,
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
      const pages = summary?.totalPages || 0;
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
    const result = [];

    for (let i = 83; i >= 0; i--) {
      const dateStr = this.getPreviousDateStr(todayStr, i);
      const summary = summaries[dateStr];

      const minutes = summary?.totalMinutes || 0;
      const pages = summary?.totalPages || 0;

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
    allProgressMap?: Record<string, { page: number; totalPages: number; progressPercent: number; updatedAt?: string }>
  ): MaktabahHonorBadge[] {
    const profile = this.getStreakProfile(userId);
    const summaries = this.getDailySummaries(userId);
    const todayStr = this.getTodayDateStr();
    const todaySummary = summaries[todayStr];
    const todayMinutes = todaySummary?.totalMinutes || 0;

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
    // Syarat: Minimal 5 menit membaca aktif dalam 1 hari.
    // Sekali tercapai, badge ini terbuka permanen!
    const hasQualifiedDay = profile.totalReadingDays >= 1 || todayMinutes >= 5 || Object.values(summaries).some(s => (s.totalMinutes || 0) >= 5);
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
      desc: 'Penghargaan atas keistiqamahan membaca naskah harian minimal 5 menit.',
      quote: 'Obor keistiqamahan menyalakan lentera hati di setiap baris naskah ilmu.',
      icon: '🔥',
      status: torchStatus,
      unlocked: torchUnlocked,
      unlockedAt: savedMeta['torch_keeper']?.unlockedAt || (torchUnlocked ? todayStr : null),
      progressCurrent: torchUnlocked ? 5 : Math.min(5, todayMinutes),
      progressTarget: 5,
      progressText: torchUnlocked 
        ? 'Obor Abadi Terbuka' 
        : todayMinutes > 0 
        ? `${todayMinutes} / 5 menit hari ini` 
        : 'Belum membaca hari ini',
      badgeColor: torchUnlocked 
        ? 'bg-amber-500/10 border-amber-500/50 text-amber-800' 
        : torchStatus === 'IN_PROGRESS' 
        ? 'bg-amber-500/5 border-amber-500/30 text-amber-700' 
        : 'bg-stone-100 border-stone-200 text-stone-400 opacity-60',
      accentGradient: 'from-amber-500 via-orange-500 to-amber-600',
      requirementsText: 'Minimal 5 menit membaca aktif dalam 1 hari di Book Reader atau PDF Reader.',
      details: [
        { label: 'Syarat Minimal', value: '5 Menit Sesi Aktif' },
        { label: 'Status Obor Hari Ini', value: todayMinutes >= 5 ? 'Aktif (Memenuhi Syarat)' : `${todayMinutes} Menit` },
        { label: 'Total Hari Terverifikasi', value: `${profile.totalReadingDays} Hari` }
      ]
    };

    // 2. PENJELAJAH DDC (ddc_explorer)
    // Syarat: Membaca buku dari minimal 3 bidang klasifikasi DDC yang berbeda (000 - 900).
    const exploredDdcMap = new Map<string, { code: string; name: string }>();

    const effectiveProgressMap =
      allProgressMap && Object.keys(allProgressMap).length > 0
        ? allProgressMap
        : readingProgressService.getAllProgress(userId);

    // Ambil dari ringkasan harian
    Object.values(summaries).forEach(s => {
      s.ddcCodes?.forEach(code => {
        const info = this.getDdcClassInfo(code);
        exploredDdcMap.set(info.code, info);
      });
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
