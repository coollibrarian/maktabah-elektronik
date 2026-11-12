import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readingStreakService, ReadingDailySummary } from './readingStreakService';

// Polyfill minimal localStorage untuk lingkungan Node.js test runner
const storageMap = new Map<string, string>();
if (typeof globalThis.localStorage === 'undefined') {
  (globalThis as any).localStorage = {
    getItem: (key: string) => storageMap.get(key) ?? null,
    setItem: (key: string, val: string) => storageMap.set(key, val),
    removeItem: (key: string) => storageMap.delete(key),
    clear: () => storageMap.clear()
  };
}

test('readingStreakService: menghitung getPreviousDateStr dan calculateDaysBetween secara murni tanpa pergeseran timezone', () => {
  assert.equal(readingStreakService.getPreviousDateStr('2026-11-10', 1), '2026-11-09');
  assert.equal(readingStreakService.getPreviousDateStr('2026-11-10', 2), '2026-11-08');
  assert.equal(readingStreakService.getPreviousDateStr('2026-11-01', 1), '2026-10-31');
  assert.equal(readingStreakService.calculateDaysBetween('2026-11-08', '2026-11-10'), 2);
});

test('readingStreakService: menambah +1 pada angka streak setiap kali obor streak harian menyala (>= 5 menit / 300 detik)', () => {
  localStorage.clear();
  const testUserId = 'user-streak-test-001';
  const todayStr = readingStreakService.getTodayDateStr();
  const day1Str = readingStreakService.getPreviousDateStr(todayStr, 3);
  const day2Str = readingStreakService.getPreviousDateStr(todayStr, 1);

  const summaries: Record<string, ReadingDailySummary> = {
    [day1Str]: {
      dateStr: day1Str,
      totalMinutes: 6,
      totalSeconds: 360,
      totalPages: 10,
      booksRead: ['b1'],
      ddcCodes: ['200'],
      isQualified: true,
      isTargetMet: false
    },
    [day2Str]: {
      dateStr: day2Str,
      totalMinutes: 5,
      totalSeconds: 300,
      totalPages: 8,
      booksRead: ['b1'],
      ddcCodes: ['200'],
      isQualified: true,
      isTargetMet: false
    }
  };

  readingStreakService.saveDailySummaries(testUserId, summaries);

  // Sebelum hari ini menyala: sudah ada 2 hari menyala -> streak = 2
  const beforeToday = readingStreakService.calculateDeterministicStreak(testUserId, summaries);
  assert.equal(beforeToday.yesterdayStreak, 2);
  assert.equal(beforeToday.isTodayQualified, false);
  assert.equal(beforeToday.currentStreak, 2);

  // Saat hari ini menyala (300 detik = 5 menit) -> otomatis bertambah +1 menjadi 3 HARI!
  readingStreakService.recordReadingSession({
    userId: testUserId,
    bookId: 'b2',
    bookTitle: 'Kitab Adab',
    ddcCode: '200',
    pagesRead: 5,
    durationSeconds: 300,
    skipSupabaseSync: true
  });

  const profileAfter = readingStreakService.getStreakProfile(testUserId);
  assert.equal(profileAfter.currentStreak, 3);
  assert.equal(profileAfter.totalReadingDays, 3);
});

test('readingStreakService: mengagregasi beberapa baris reading_sessions (batch 30 detik) pada tanggal yang sama dari Supabase hingga obor menyala (+1 per hari)', () => {
  localStorage.clear();
  const testUserId = 'user-streak-test-002';
  const todayStr = readingStreakService.getTodayDateStr();
  const yesterdayStr = readingStreakService.getPreviousDateStr(todayStr, 1);
  const twoDaysAgoStr = readingStreakService.getPreviousDateStr(todayStr, 2);

  // Simulasi 10 baris batch @30 detik (total 300 detik = 5 menit) untuk setiap hari
  const createBatchRows = (wibDateStr: string) =>
    Array.from({ length: 10 }, (_, idx) => ({
      id: `${wibDateStr}-${idx}`,
      user_id: testUserId,
      book_id: 'book-turats-1',
      pages_read: idx === 0 ? 4 : 0,
      duration_minutes: 1,
      duration_seconds: 30,
      is_completed: false,
      // Pukul 12:00 WIB = 05:00 UTC pada tanggal yang sama
      created_at: `${wibDateStr}T05:00:00.000Z`,
      book: { id: 'book-turats-1', title: 'Al-Hikam', page_count: 120, ddc_number: '297' }
    }));

  const sessionRows = [
    ...createBatchRows(twoDaysAgoStr),
    ...createBatchRows(yesterdayStr),
    ...createBatchRows(todayStr)
  ];

  const updatedProfile = readingStreakService.syncSessionsFromSupabaseRows(testUserId, sessionRows, []);

  // Ketiga hari masing-masing memiliki akumulasi 300 detik (5 menit) -> 3 hari menyala = 3 HARI
  assert.equal(updatedProfile.currentStreak, 3);
  assert.equal(updatedProfile.totalReadingDays, 3);
  assert.ok(updatedProfile.totalLoginDays >= 3);

  // Pastikan 10 batch @30 detik dihitung tepat 300 detik (5 menit), bukan digelembungkan menjadi 10 menit
  const summaries = readingStreakService.getDailySummaries(testUserId);
  assert.equal(summaries[todayStr]?.totalSeconds, 300);
  assert.equal(summaries[todayStr]?.totalMinutes, 5);
});

test('readingStreakService & readingProgressService: sinkronisasi lintas perangkat (Laptop vs Mobile) menghasilkan Statistik Literasi yang 100% identik untuk akun yang sama', async () => {
  const { readingProgressService } = await import('./readingProgressService');
  localStorage.clear();

  const accountUserId = 'user-sync-cross-device-777';
  const todayStr = readingStreakService.getTodayDateStr();

  // 1. Simulasi aktivitas membaca pada Perangkat A (Laptop)
  readingProgressService.saveProgress('naskah-tafsir-001', 120, 120, accountUserId, 'Tafsir Al-Misbah', '297');
  readingProgressService.saveProgress('naskah-filsafat-002', 45, 200, accountUserId, 'Filsafat Ilmu', '100');
  readingProgressService.saveProgress('naskah-sejarah-003', 30, 150, accountUserId, 'Sejarah Peradaban', '900');

  readingStreakService.recordReadingSession({
    userId: accountUserId,
    bookId: 'naskah-tafsir-001',
    bookTitle: 'Tafsir Al-Misbah',
    ddcCode: '297',
    pagesRead: 120,
    durationSeconds: 1800, // 30 menit (0.5 jam)
    skipSupabaseSync: true
  });

  readingStreakService.recordReadingSession({
    userId: accountUserId,
    bookId: 'naskah-filsafat-002',
    bookTitle: 'Filsafat Ilmu',
    ddcCode: '100',
    pagesRead: 45,
    durationSeconds: 1800, // +30 menit (total 3600 detik = 1.0 jam)
    skipSupabaseSync: true
  });

  const laptopProgress = readingProgressService.getAllProgress(accountUserId);
  const laptopSummaries = readingStreakService.getDailySummaries(accountUserId);
  const laptopStats = readingStreakService.getCalculatedUserStats(accountUserId, laptopProgress);
  const laptopHonors = readingStreakService.getMaktabahHonors(accountUserId, laptopProgress);

  assert.equal(laptopStats.totalCompletedBooks, 1); // naskah-tafsir-001 selesai 100% (120/120)
  assert.equal(laptopStats.totalPageCount, 195);    // 120 + 45 + 30 = 195 halaman
  assert.equal(laptopStats.totalHoursRead, 1.0);    // 3600 detik = 1.0 jam
  assert.equal(laptopStats.todayMinutes, 60);       // 60 menit

  // Bentuk payload baris Supabase & Cloud Snapshot yang tersimpan dari Perangkat A
  const supabaseLibraryRows = [
    {
      user_id: accountUserId,
      book_id: 'naskah-tafsir-001',
      last_read_page: 120,
      last_read_at: `${todayStr}T04:00:00.000Z`,
      book: { id: 'naskah-tafsir-001', title: 'Tafsir Al-Misbah', page_count: 120, ddc_number: '297' }
    },
    {
      user_id: accountUserId,
      book_id: 'naskah-filsafat-002',
      last_read_page: 45,
      last_read_at: `${todayStr}T05:00:00.000Z`,
      book: { id: 'naskah-filsafat-002', title: 'Filsafat Ilmu', page_count: 200, ddc_number: '100' }
    },
    {
      user_id: accountUserId,
      book_id: 'naskah-sejarah-003',
      last_read_page: 30,
      last_read_at: `${todayStr}T06:00:00.000Z`,
      book: { id: 'naskah-sejarah-003', title: 'Sejarah Peradaban', page_count: 150, ddc_number: '900' }
    }
  ];

  const supabaseSessionRows = [
    {
      id: 'sess-1',
      user_id: accountUserId,
      book_id: 'naskah-tafsir-001',
      pages_read: 120,
      duration_minutes: 30,
      duration_seconds: 1800,
      is_completed: true,
      created_at: `${todayStr}T04:00:00.000Z`,
      book: { id: 'naskah-tafsir-001', title: 'Tafsir Al-Misbah', page_count: 120, ddc_number: '297' }
    },
    {
      id: 'sess-2',
      user_id: accountUserId,
      book_id: 'naskah-filsafat-002',
      pages_read: 45,
      duration_minutes: 30,
      duration_seconds: 1800,
      is_completed: false,
      created_at: `${todayStr}T05:00:00.000Z`,
      book: { id: 'naskah-filsafat-002', title: 'Filsafat Ilmu', page_count: 200, ddc_number: '100' }
    }
  ];

  const cloudSnapshot = {
    dailySummaries: laptopSummaries,
    progressMap: laptopProgress,
    loginDates: [todayStr],
    xpPoints: 170
  };

  // 2. Simulasi login pada Perangkat B (Mobile) dengan localStorage awal kosong
  localStorage.clear();
  assert.deepEqual(readingProgressService.getAllProgress(accountUserId), {});

  // Hidrasi Perangkat B dari data Supabase
  readingStreakService.syncSessionsFromSupabaseRows(
    accountUserId,
    supabaseSessionRows,
    supabaseLibraryRows,
    cloudSnapshot
  );

  const mobileProgress = readingProgressService.getAllProgress(accountUserId);
  const mobileStats = readingStreakService.getCalculatedUserStats(accountUserId, mobileProgress);
  const mobileHonors = readingStreakService.getMaktabahHonors(accountUserId, mobileProgress);

  // Statistik Literasi pada Mobile wajib 100% identik dengan Laptop
  assert.equal(mobileStats.totalCompletedBooks, laptopStats.totalCompletedBooks);
  assert.equal(mobileStats.totalPageCount, laptopStats.totalPageCount);
  assert.equal(mobileStats.totalHoursRead, laptopStats.totalHoursRead);
  assert.equal(mobileStats.todayMinutes, laptopStats.todayMinutes);
  assert.equal(mobileStats.todayPages, laptopStats.todayPages);
  assert.equal(
    mobileHonors.filter(h => h.unlocked).length,
    laptopHonors.filter(h => h.unlocked).length
  );
});

