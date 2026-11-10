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
});
