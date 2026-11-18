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

test('readingStreakService: hari-hari sebelumnya tetap diakui (>= 5 menit), sedangkan hari ini dan ke depannya wajib minimal 15 menit (900 detik) untuk menyalakan obor (+1 streak)', () => {
  localStorage.clear();
  const testUserId = 'user-streak-test-001';
  const todayStr = readingStreakService.getTodayDateStr();
  const day1Str = readingStreakService.getPreviousDateStr(todayStr, 3);
  const day2Str = readingStreakService.getPreviousDateStr(todayStr, 1);

  const summaries: Record<string, ReadingDailySummary> = {
    [day1Str]: {
      dateStr: day1Str,
      totalMinutes: 8,
      totalSeconds: 480,
      totalPages: 10,
      booksRead: ['b1'],
      ddcCodes: ['200'],
      isQualified: true,
      isTargetMet: false
    },
    [day2Str]: {
      dateStr: day2Str,
      totalMinutes: 11,
      totalSeconds: 660,
      totalPages: 8,
      booksRead: ['b1'],
      ddcCodes: ['200'],
      isQualified: true,
      isTargetMet: false
    }
  };

  readingStreakService.saveDailySummaries(testUserId, summaries);

  // Sebelum hari ini menyala: 2 hari sebelumnya (8m dan 11m) tetap diakui -> streak = 2
  const beforeToday = readingStreakService.calculateDeterministicStreak(testUserId, summaries);
  assert.equal(beforeToday.yesterdayStreak, 2);
  assert.equal(beforeToday.isTodayQualified, false);
  assert.equal(beforeToday.currentStreak, 2);

  // Saat hari ini baru membaca 5 menit (300 detik) -> belum mencapai syarat baru 15 menit (streak tetap 2)
  const partialToday = readingStreakService.recordReadingSession({
    userId: testUserId,
    bookId: 'b2',
    bookTitle: 'Kitab Adab',
    ddcCode: '200',
    pagesRead: 5,
    durationSeconds: 300,
    skipSupabaseSync: true
  });
  assert.equal(partialToday.isQualifiedToday, false);
  const profilePartial = readingStreakService.getStreakProfile(testUserId);
  assert.equal(profilePartial.currentStreak, 2);
  assert.equal(profilePartial.totalReadingDays, 2);

  // Saat hari ini genap mencapai 15 menit (+600 detik -> total 900 detik = 15 menit) -> obor menyala (+1 menjadi 3 HARI!)
  const qualifiedToday = readingStreakService.recordReadingSession({
    userId: testUserId,
    bookId: 'b2',
    bookTitle: 'Kitab Adab',
    ddcCode: '200',
    pagesRead: 10,
    durationSeconds: 600,
    skipSupabaseSync: true
  });
  assert.equal(qualifiedToday.isQualifiedToday, true);

  const profileAfter = readingStreakService.getStreakProfile(testUserId);
  assert.equal(profileAfter.currentStreak, 3);
  assert.equal(profileAfter.totalReadingDays, 3);
});

test('readingStreakService: mengagregasi baris reading_sessions (batch 30 detik) dengan menjaga hari sebelumnya (>= 5m) dan menerapkan syarat 15m (900 detik) untuk hari ini', () => {
  localStorage.clear();
  const testUserId = 'user-streak-test-002';
  const todayStr = readingStreakService.getTodayDateStr();
  const yesterdayStr = readingStreakService.getPreviousDateStr(todayStr, 1);
  const twoDaysAgoStr = readingStreakService.getPreviousDateStr(todayStr, 2);

  // Fungsi pembuat baris batch @30 detik
  const createBatchRows = (wibDateStr: string, batchCount: number) =>
    Array.from({ length: batchCount }, (_, idx) => ({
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
    ...createBatchRows(twoDaysAgoStr, 10), // 300 detik (5 menit) pada 2 hari lalu -> tetap menyala
    ...createBatchRows(yesterdayStr, 16),  // 480 detik (8 menit) pada kemarin -> tetap menyala
    ...createBatchRows(todayStr, 30)       // 900 detik (15 menit) pada hari ini -> menyala dengan syarat baru 15 menit
  ];

  const updatedProfile = readingStreakService.syncSessionsFromSupabaseRows(testUserId, sessionRows, []);

  // 2 hari historis + hari ini (15 menit) = 3 HARI
  assert.equal(updatedProfile.currentStreak, 3);
  assert.equal(updatedProfile.totalReadingDays, 3);
  assert.ok(updatedProfile.totalLoginDays >= 3);

  // Pastikan 30 batch @30 detik hari ini dihitung tepat 900 detik (15 menit)
  const summaries = readingStreakService.getDailySummaries(testUserId);
  assert.equal(summaries[todayStr]?.totalSeconds, 900);
  assert.equal(summaries[todayStr]?.totalMinutes, 15);
  assert.equal(summaries[todayStr]?.isQualified, true);
  assert.equal(summaries[yesterdayStr]?.isQualified, true);
  assert.equal(summaries[twoDaysAgoStr]?.isQualified, true);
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

test('readingStreakService: getLiteracyStatsBreakdown menyediakan rincian buku selesai, halaman saat ini, dan durasi jam/menit per buku secara akurat', async () => {
  const { readingProgressService } = await import('./readingProgressService');
  localStorage.clear();

  const userId = 'user-breakdown-inspection-99';

  assert.equal(readingStreakService.formatReadingDuration(45, true), '45 detik');
  assert.equal(readingStreakService.formatReadingDuration(270, true), '4 menit 30 detik');
  assert.equal(readingStreakService.formatReadingDuration(900, true), '15 menit');
  assert.equal(readingStreakService.formatReadingDuration(4800, true), '1 jam 20 menit');

  // Simpan progres baca untuk 2 buku (1 selesai 100%, 1 sedang dibaca halaman 54 dari 400)
  readingProgressService.saveProgress('book-done-1', 598, 598, userId, 'Hands-On Large Language Models', '006');
  readingProgressService.saveProgress('book-reading-2', 54, 400, userId, 'Matahari', '899');

  // Rekam sesi membaca dengan durasi spesifik per buku
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'book-done-1',
    bookTitle: 'Hands-On Large Language Models',
    ddcCode: '006',
    pagesRead: 598,
    durationSeconds: 5400, // 1 jam 30 menit
    skipSupabaseSync: true
  });

  readingStreakService.recordReadingSession({
    userId,
    bookId: 'book-reading-2',
    bookTitle: 'Matahari',
    ddcCode: '899',
    pagesRead: 54,
    durationSeconds: 1500, // 25 menit
    skipSupabaseSync: true
  });

  const progressMap = readingProgressService.getAllProgress(userId);
  const breakdownAll = readingStreakService.getLiteracyStatsBreakdown(userId, 'all', progressMap);

  // 1. Kartu Buku Selesai (Finish)
  assert.equal(breakdownAll.completedBooks.length, 1);
  assert.equal(breakdownAll.completedBooks[0].bookId, 'book-done-1');
  assert.equal(breakdownAll.completedBooks[0].progressPercent, 100);
  assert.equal(breakdownAll.completedBooks[0].currentPage, 598);

  // 2. Kartu Total Halaman (Total Page -> halaman saat ini & total halaman)
  assert.equal(breakdownAll.pageProgressBooks.length, 2);
  const readingItem = breakdownAll.pageProgressBooks.find((b) => b.bookId === 'book-reading-2');
  assert.ok(readingItem);
  assert.equal(readingItem.currentPage, 54);
  assert.equal(readingItem.totalPages, 400);

  // 3. Kartu Durasi Membaca (Reading -> jam/menit per buku)
  assert.equal(breakdownAll.readingDurationBooks.length, 2);
  assert.equal(breakdownAll.readingDurationBooks[0].bookId, 'book-done-1');
  assert.equal(breakdownAll.readingDurationBooks[0].durationSeconds, 5400);
  assert.equal(
    readingStreakService.formatReadingDuration(breakdownAll.readingDurationBooks[0].durationSeconds, true),
    '1 jam 30 menit'
  );
  assert.equal(breakdownAll.readingDurationBooks[1].bookId, 'book-reading-2');
  assert.equal(breakdownAll.readingDurationBooks[1].durationSeconds, 1500);
  assert.equal(
    readingStreakService.formatReadingDuration(breakdownAll.readingDurationBooks[1].durationSeconds, true),
    '25 menit'
  );
});

test('readingStreakService: purgeDeletedBooks & validBookIds menghapus total buku, halaman, jam baca, serta riwayat harian milik buku yang sudah dihapus', async () => {
  const { readingProgressService } = await import('./readingProgressService');
  localStorage.clear();

  const userId = 'user-curation-purge-001';
  const todayStr = readingStreakService.getTodayDateStr();
  const yesterdayStr = readingStreakService.getPreviousDateStr(todayStr, 1);

  // 1. Seed 2 buku aktif + 1 buku contoh yang akan dihapus (completed 100%)
  readingProgressService.saveProgress('valid-1', 100, 100, userId, 'Kitab Sahih Aktif', '297');
  readingProgressService.saveProgress('valid-2', 40, 200, userId, 'Filsafat Aktif', '100');
  readingProgressService.saveProgress('deleted-sample-3', 250, 250, userId, 'Contoh Buku Dihapus', '000');

  // Rekam aktivitas: kemarin hanya baca buku yang dihapus; hari ini baca buku aktif + buku yang dihapus
  const summaries: Record<string, ReadingDailySummary> = {
    [yesterdayStr]: {
      dateStr: yesterdayStr,
      totalMinutes: 30,
      totalSeconds: 1800,
      totalPages: 250,
      booksRead: ['deleted-sample-3'],
      bookDetails: {
        'deleted-sample-3': {
          bookId: 'deleted-sample-3',
          bookTitle: 'Contoh Buku Dihapus',
          ddcCode: '000',
          lastReadPage: 250,
          totalPages: 250,
          durationSeconds: 1800
        }
      },
      ddcCodes: ['000'],
      isQualified: true,
      isTargetMet: true
    },
    [todayStr]: {
      dateStr: todayStr,
      totalMinutes: 40,
      totalSeconds: 2400,
      totalPages: 140,
      booksRead: ['valid-1', 'valid-2', 'deleted-sample-3'],
      bookDetails: {
        'valid-1': {
          bookId: 'valid-1',
          bookTitle: 'Kitab Sahih Aktif',
          ddcCode: '297',
          lastReadPage: 100,
          totalPages: 100,
          durationSeconds: 1200
        },
        'valid-2': {
          bookId: 'valid-2',
          bookTitle: 'Filsafat Aktif',
          ddcCode: '100',
          lastReadPage: 40,
          totalPages: 200,
          durationSeconds: 600
        },
        'deleted-sample-3': {
          bookId: 'deleted-sample-3',
          bookTitle: 'Contoh Buku Dihapus',
          ddcCode: '000',
          lastReadPage: 250,
          totalPages: 250,
          durationSeconds: 600
        }
      },
      ddcCodes: ['297', '100', '000'],
      isQualified: true,
      isTargetMet: true
    }
  };
  readingStreakService.saveDailySummaries(userId, summaries);

  // Setel angka profil lama yang masih mengandung data buku contoh terhapus
  const staleProfile = readingStreakService.getStreakProfile(userId);
  staleProfile.totalCompletedBooks = 5;
  staleProfile.totalPageCount = 9999;
  staleProfile.totalHoursRead = 88.5;
  readingStreakService.saveStreakProfile(staleProfile);

  const validBookIds = new Set(['valid-1', 'valid-2']);

  // 2. Jalankan purgeDeletedBooks
  const purgeResult = readingStreakService.purgeDeletedBooks(userId, validBookIds);
  assert.equal(purgeResult.updated, true);
  assert.deepEqual(purgeResult.removedBookIds, ['deleted-sample-3']);

  // Pastikan progres lokal buku terhapus hilang
  const progressAfterPurge = readingProgressService.getAllProgress(userId);
  assert.equal(progressAfterPurge['deleted-sample-3'], undefined);
  assert.ok(progressAfterPurge['valid-1']);
  assert.ok(progressAfterPurge['valid-2']);

  // Pastikan hari yang seluruh bukunya terhapus ikut bersih, dan hari campuran hanya menyimpan buku aktif
  const summariesAfterPurge = readingStreakService.getDailySummaries(userId);
  assert.equal(summariesAfterPurge[yesterdayStr], undefined);
  assert.ok(summariesAfterPurge[todayStr]);
  assert.deepEqual(summariesAfterPurge[todayStr].booksRead, ['valid-1', 'valid-2']);
  assert.equal(summariesAfterPurge[todayStr].totalSeconds, 1800); // 1200 + 600 (30 menit)
  assert.equal(summariesAfterPurge[todayStr].totalMinutes, 30);

  // 3. Verifikasi akumulasi Statistik Literasi & modal breakdown hanya menghitung 2 buku aktif
  const stats = readingStreakService.getCalculatedUserStats(userId, progressAfterPurge, validBookIds);
  assert.equal(stats.totalCompletedBooks, 1); // Hanya valid-1
  assert.equal(stats.totalPageCount, 140);    // 100 (valid-1) + 40 (valid-2)
  assert.equal(stats.totalHoursRead, 0.5);    // 1800 detik = 0.5 jam

  const breakdown = readingStreakService.getLiteracyStatsBreakdown(userId, 'all', progressAfterPurge, validBookIds);
  assert.equal(breakdown.completedBooks.length, 1);
  assert.equal(breakdown.completedBooks[0].bookId, 'valid-1');
  assert.equal(breakdown.pageProgressBooks.length, 2);
  assert.equal(breakdown.readingDurationBooks.length, 2);
  assert.equal(
    breakdown.completedBooks.some((b) => b.bookId === 'deleted-sample-3'),
    false
  );
  assert.equal(
    breakdown.pageProgressBooks.some((b) => b.bookId === 'deleted-sample-3'),
    false
  );
  assert.equal(
    breakdown.readingDurationBooks.some((b) => b.bookId === 'deleted-sample-3'),
    false
  );

  // Pastikan honor badge Penuntas Naskah hanya melihat 1 buku tamat (valid-1), bukan stale/deleted
  const honors = readingStreakService.getMaktabahHonors(userId, progressAfterPurge, validBookIds);
  const finisherHonor = honors.find((h) => h.id === 'manuscript_finisher');
  assert.ok(finisherHonor);
  assert.equal(finisherHonor.unlocked, true);
});

test('readingStreakService: syncSessionsFromSupabaseRows menyaring cloudSnapshot & rows buku terhapus saat validBookIds diberikan', async () => {
  const { readingProgressService } = await import('./readingProgressService');
  localStorage.clear();

  const userId = 'user-cloud-filter-002';
  const todayStr = readingStreakService.getTodayDateStr();
  const validBookIds = new Set(['active-book-a']);

  const cloudSnapshot = {
    dailySummaries: {
      [todayStr]: {
        dateStr: todayStr,
        totalMinutes: 45,
        totalSeconds: 2700,
        totalPages: 300,
        booksRead: ['active-book-a', 'deleted-book-b'],
        bookDetails: {
          'active-book-a': {
            bookId: 'active-book-a',
            bookTitle: 'Naskah Aktif A',
            ddcCode: '297',
            lastReadPage: 50,
            totalPages: 120,
            durationSeconds: 900
          },
          'deleted-book-b': {
            bookId: 'deleted-book-b',
            bookTitle: 'Naskah Dihapus B',
            ddcCode: '000',
            lastReadPage: 250,
            totalPages: 250,
            durationSeconds: 1800
          }
        },
        ddcCodes: ['297', '000'],
        isQualified: true,
        isTargetMet: true
      }
    },
    progressMap: {
      'active-book-a': {
        page: 50,
        totalPages: 120,
        progressPercent: 42,
        isCompleted: false,
        bookTitle: 'Naskah Aktif A',
        ddcCode: '297',
        updatedAt: `${todayStr}T05:00:00.000Z`
      },
      'deleted-book-b': {
        page: 250,
        totalPages: 250,
        progressPercent: 100,
        isCompleted: true,
        bookTitle: 'Naskah Dihapus B',
        ddcCode: '000',
        updatedAt: `${todayStr}T04:00:00.000Z`
      }
    },
    loginDates: [todayStr],
    xpPoints: 100
  };

  readingStreakService.syncSessionsFromSupabaseRows(
    userId,
    [
      {
        id: 's-valid',
        user_id: userId,
        book_id: 'active-book-a',
        pages_read: 50,
        duration_minutes: 15,
        duration_seconds: 900,
        is_completed: false,
        created_at: `${todayStr}T05:00:00.000Z`,
        book: { id: 'active-book-a', title: 'Naskah Aktif A', page_count: 120, ddc_number: '297', status: 'published', deleted_at: null }
      },
      {
        id: 's-deleted',
        user_id: userId,
        book_id: 'deleted-book-b',
        pages_read: 250,
        duration_minutes: 30,
        duration_seconds: 1800,
        is_completed: true,
        created_at: `${todayStr}T04:00:00.000Z`,
        book: null
      }
    ],
    [
      {
        user_id: userId,
        book_id: 'deleted-book-b',
        last_read_page: 250,
        last_read_at: `${todayStr}T04:00:00.000Z`,
        book: null
      }
    ],
    cloudSnapshot,
    validBookIds
  );

  const hydratedProgress = readingProgressService.getAllProgress(userId);
  assert.ok(hydratedProgress['active-book-a']);
  assert.equal(hydratedProgress['deleted-book-b'], undefined);

  const stats = readingStreakService.getCalculatedUserStats(userId, hydratedProgress, validBookIds);
  assert.equal(stats.totalCompletedBooks, 0);
  assert.equal(stats.totalPageCount, 50);
  assert.equal(stats.totalHoursRead, 0.3); // 900 detik = 0.25 -> 0.3 jam
});

test('readingStreakService: filter Today (1d) menghitung halaman terakhir terbaru - sebelumnya (50 - 25 = 25) dan mengabaikan mundur atau baca ulang dari awal kecuali membuka halaman baru', async () => {
  const { readingProgressService } = await import('./readingProgressService');
  localStorage.clear();

  const userId = 'user-today-delta-001';
  const todayStr = readingStreakService.getTodayDateStr();
  const yesterdayStr = readingStreakService.getPreviousDateStr(todayStr, 1);

  // Kasus 1: Kemarin baca buku-1 sampai hal 25, hari ini lanjut sampai hal 50 -> 50 - 25 = 25
  readingStreakService.saveDailySummaries(userId, {
    [yesterdayStr]: {
      dateStr: yesterdayStr,
      totalMinutes: 20,
      totalSeconds: 1200,
      totalPages: 25,
      booksRead: ['buku-1'],
      bookDetails: {
        'buku-1': {
          bookId: 'buku-1',
          bookTitle: 'Kitab Ushul Fiqh',
          lastReadPage: 25,
          totalPages: 200,
          durationSeconds: 1200
        }
      },
      ddcCodes: ['297'],
      isQualified: true,
      isTargetMet: true
    }
  });

  // Simulasikan progres yang sebelumnya tercatat kemarin di hal 25
  localStorage.setItem(
    readingProgressService.getStorageKey('buku-1', userId),
    JSON.stringify({
      bookId: 'buku-1',
      bookTitle: 'Kitab Ushul Fiqh',
      page: 25,
      highestPage: 25,
      totalPages: 200,
      progressPercent: 13,
      updatedAt: `${yesterdayStr}T10:00:00.000Z`
    })
  );

  // Hari ini membaca hingga hal 50
  readingProgressService.saveProgress('buku-1', 50, 200, userId, 'Kitab Ushul Fiqh', '297');
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'buku-1',
    bookTitle: 'Kitab Ushul Fiqh',
    ddcCode: '297',
    pagesRead: 25,
    durationSeconds: 900,
    skipSupabaseSync: true
  });

  let breakdownToday = readingStreakService.getLiteracyStatsBreakdown(userId, '1d');
  assert.equal(breakdownToday.pageProgressBooks.length, 1);
  assert.equal(breakdownToday.pageProgressBooks[0].pagesReadInRange, 25);
  assert.equal(breakdownToday.pageProgressBooks[0].previousLastReadPage, 25);
  assert.equal(breakdownToday.pageProgressBooks[0].currentPage, 50);

  let statsToday = readingStreakService.getCalculatedUserStats(userId);
  assert.equal(statsToday.todayPages, 25);
  // Filter All Time tetap menampilkan total posisi halaman (50)
  assert.equal(statsToday.totalPageCount, 50);

  // Jika nanti di hari yang sama user mundur ke hal 10, capaian 25 halaman baru hari ini tidak hilang & tidak bertambah
  readingProgressService.saveProgress('buku-1', 10, 200, userId, 'Kitab Ushul Fiqh', '297');
  breakdownToday = readingStreakService.getLiteracyStatsBreakdown(userId, '1d');
  assert.equal(breakdownToday.pageProgressBooks[0].pagesReadInRange, 25);

  // Kasus 2: Buku-2 kemarin sampai hal 25; hari ini user mundur ke hal 15 -> 0 halaman baru
  localStorage.setItem(
    readingProgressService.getStorageKey('buku-2', userId),
    JSON.stringify({
      bookId: 'buku-2',
      bookTitle: 'Sirah Nabawiyah',
      page: 25,
      highestPage: 25,
      totalPages: 300,
      progressPercent: 8,
      updatedAt: `${yesterdayStr}T09:00:00.000Z`
    })
  );
  const currentSums = readingStreakService.getDailySummaries(userId);
  currentSums[yesterdayStr].booksRead.push('buku-2');
  currentSums[yesterdayStr].bookDetails!['buku-2'] = {
    bookId: 'buku-2',
    bookTitle: 'Sirah Nabawiyah',
    lastReadPage: 25,
    totalPages: 300,
    durationSeconds: 600
  };
  readingStreakService.saveDailySummaries(userId, currentSums);

  readingProgressService.saveProgress('buku-2', 15, 300, userId, 'Sirah Nabawiyah', '297');
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'buku-2',
    bookTitle: 'Sirah Nabawiyah',
    ddcCode: '297',
    pagesRead: 0,
    durationSeconds: 300,
    skipSupabaseSync: true
  });

  breakdownToday = readingStreakService.getLiteracyStatsBreakdown(userId, '1d');
  assert.equal(breakdownToday.pageProgressBooks.some((b) => b.bookId === 'buku-2'), false);
  // Namun durasi membaca hari ini tetap tercatat
  assert.equal(breakdownToday.readingDurationBooks.some((b) => b.bookId === 'buku-2'), true);
  assert.equal(readingStreakService.getCalculatedUserStats(userId).todayPages, 25);

  // Kasus 3: User baca ulang dari awal (hal 1 -> 25) pada buku-2 -> tetap 0
  readingProgressService.saveProgress('buku-2', 1, 300, userId, 'Sirah Nabawiyah', '297');
  readingProgressService.saveProgress('buku-2', 25, 300, userId, 'Sirah Nabawiyah', '297');
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'buku-2',
    bookTitle: 'Sirah Nabawiyah',
    pagesRead: 0,
    durationSeconds: 120,
    skipSupabaseSync: true
  });

  breakdownToday = readingStreakService.getLiteracyStatsBreakdown(userId, '1d');
  assert.equal(breakdownToday.pageProgressBooks.some((b) => b.bookId === 'buku-2'), false);
  assert.equal(readingStreakService.getCalculatedUserStats(userId).todayPages, 25);

  // Kasus 4: User melanjutkan melebihi halaman lama (hal 25 -> 35 pada buku-2) -> +10 halaman baru!
  readingProgressService.saveProgress('buku-2', 35, 300, userId, 'Sirah Nabawiyah', '297');
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'buku-2',
    bookTitle: 'Sirah Nabawiyah',
    pagesRead: 10,
    durationSeconds: 180,
    skipSupabaseSync: true
  });

  breakdownToday = readingStreakService.getLiteracyStatsBreakdown(userId, '1d');
  const buku2Item = breakdownToday.pageProgressBooks.find((b) => b.bookId === 'buku-2');
  assert.ok(buku2Item);
  assert.equal(buku2Item.previousLastReadPage, 25);
  assert.equal(buku2Item.currentPage, 35);
  assert.equal(buku2Item.pagesReadInRange, 10);

  // Kasus 5: Buku baru pertama kali dibuka hari ini (hal 1 -> 12) -> +12 halaman baru
  readingProgressService.saveProgress('buku-3', 12, 100, userId, 'Risalah Adab', '297');
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'buku-3',
    bookTitle: 'Risalah Adab',
    pagesRead: 12,
    durationSeconds: 240,
    skipSupabaseSync: true
  });

  statsToday = readingStreakService.getCalculatedUserStats(userId);
  // Total Today Pages = 25 (buku-1) + 10 (buku-2) + 12 (buku-3) = 47
  assert.equal(statsToday.todayPages, 47);
});

test('readingStreakService: filter Minggu Ini (1w), Bulan Ini (1m), dan kalender historis menghitung selisih bersih antar rentang waktu & mengabaikan baca ulang/mundur', async () => {
  const { readingProgressService } = await import('./readingProgressService');
  localStorage.clear();

  const userId = 'user-multi-day-delta-002';
  const todayStr = readingStreakService.getTodayDateStr();
  const daysAgo2 = readingStreakService.getPreviousDateStr(todayStr, 2);
  const daysAgo4 = readingStreakService.getPreviousDateStr(todayStr, 4);
  const daysAgo5 = readingStreakService.getPreviousDateStr(todayStr, 5);
  const daysAgo9 = readingStreakService.getPreviousDateStr(todayStr, 9);   // Di luar 7 hari, masih di dalam 30 hari
  const daysAgo35 = readingStreakService.getPreviousDateStr(todayStr, 35); // Di luar 30 hari

  // Skenario Buku A:
  // - 35 hari lalu: sampai hal. 10 (sebelum jendela 1m)
  // - 9 hari lalu:  sampai hal. 20 (di dalam 1m, sebelum jendela 1w)
  // - 5 hari lalu:  mundur ke hal. 15 -> 0 halaman baru!
  // - 4 hari lalu:  lanjut sampai hal. 35 (+15 dari 20)
  // - 2 hari lalu:  baca ulang hal. 1..28 -> 0 halaman baru!
  // - Hari ini:     lanjut sampai hal. 50 (+15 dari 35)
  //
  // Skenario Buku B:
  // - 9 hari lalu:  sampai hal. 40
  // - 2 hari lalu:  hanya mundur baca hal. 10 -> 0 halaman baru di 1w!
  readingStreakService.saveDailySummaries(userId, {
    [daysAgo35]: {
      dateStr: daysAgo35,
      totalMinutes: 15,
      totalSeconds: 900,
      totalPages: 10,
      booksRead: ['buku-A'],
      bookDetails: {
        'buku-A': { bookId: 'buku-A', bookTitle: 'Kitab A', lastReadPage: 10, totalPages: 200, durationSeconds: 900 }
      },
      ddcCodes: ['297'],
      isQualified: true,
      isTargetMet: true
    },
    [daysAgo9]: {
      dateStr: daysAgo9,
      totalMinutes: 30,
      totalSeconds: 1800,
      totalPages: 60,
      booksRead: ['buku-A', 'buku-B'],
      bookDetails: {
        'buku-A': { bookId: 'buku-A', bookTitle: 'Kitab A', lastReadPage: 20, previousLastReadPage: 10, totalPages: 200, durationSeconds: 900 },
        'buku-B': { bookId: 'buku-B', bookTitle: 'Kitab B', lastReadPage: 40, totalPages: 150, durationSeconds: 900 }
      },
      ddcCodes: ['297'],
      isQualified: true,
      isTargetMet: true
    },
    [daysAgo5]: {
      dateStr: daysAgo5,
      totalMinutes: 15,
      totalSeconds: 900,
      totalPages: 15,
      booksRead: ['buku-A'],
      bookDetails: {
        'buku-A': { bookId: 'buku-A', bookTitle: 'Kitab A', lastReadPage: 15, previousLastReadPage: 20, totalPages: 200, durationSeconds: 900 }
      },
      ddcCodes: ['297'],
      isQualified: true,
      isTargetMet: true
    },
    [daysAgo4]: {
      dateStr: daysAgo4,
      totalMinutes: 20,
      totalSeconds: 1200,
      totalPages: 35,
      booksRead: ['buku-A'],
      bookDetails: {
        'buku-A': { bookId: 'buku-A', bookTitle: 'Kitab A', lastReadPage: 35, previousLastReadPage: 20, totalPages: 200, durationSeconds: 1200 }
      },
      ddcCodes: ['297'],
      isQualified: true,
      isTargetMet: true
    },
    [daysAgo2]: {
      dateStr: daysAgo2,
      totalMinutes: 25,
      totalSeconds: 1500,
      totalPages: 38,
      booksRead: ['buku-A', 'buku-B'],
      bookDetails: {
        'buku-A': { bookId: 'buku-A', bookTitle: 'Kitab A', lastReadPage: 28, previousLastReadPage: 35, totalPages: 200, durationSeconds: 900 },
        'buku-B': { bookId: 'buku-B', bookTitle: 'Kitab B', lastReadPage: 10, previousLastReadPage: 40, totalPages: 150, durationSeconds: 600 }
      },
      ddcCodes: ['297'],
      isQualified: true,
      isTargetMet: true
    }
  });

  localStorage.setItem(
    readingProgressService.getStorageKey('buku-A', userId),
    JSON.stringify({
      bookId: 'buku-A',
      bookTitle: 'Kitab A',
      page: 35,
      highestPage: 35,
      totalPages: 200,
      progressPercent: 18,
      updatedAt: `${daysAgo4}T10:00:00.000Z`
    })
  );
  localStorage.setItem(
    readingProgressService.getStorageKey('buku-B', userId),
    JSON.stringify({
      bookId: 'buku-B',
      bookTitle: 'Kitab B',
      page: 10,
      highestPage: 40,
      totalPages: 150,
      progressPercent: 7,
      updatedAt: `${daysAgo2}T10:00:00.000Z`
    })
  );

  // Hari ini Buku A lanjut ke halaman 50
  readingProgressService.saveProgress('buku-A', 50, 200, userId, 'Kitab A', '297');
  readingStreakService.recordReadingSession({
    userId,
    bookId: 'buku-A',
    bookTitle: 'Kitab A',
    pagesRead: 15,
    durationSeconds: 900,
    skipSupabaseSync: true
  });

  // 1. Cek Filter Today (1d): 50 - 35 = 15 halaman baru (hanya Buku A)
  const breakdown1d = readingStreakService.getLiteracyStatsBreakdown(userId, '1d');
  assert.equal(breakdown1d.pageProgressBooks.length, 1);
  assert.equal(breakdown1d.pageProgressBooks[0].pagesReadInRange, 15);
  assert.equal(breakdown1d.pageProgressBooks[0].previousLastReadPage, 35);

  // 2. Cek Filter Minggu Ini (1w, 7 hari terakhir):
  //    Buku A: puncak 7 hari = 50, rekor sebelum 7 hari = 20 -> 50 - 20 = 30 halaman baru!
  //    Buku B: hanya mundur ke 10 (< 40) -> tidak dihitung!
  const breakdown1w = readingStreakService.getLiteracyStatsBreakdown(userId, '1w');
  assert.equal(breakdown1w.pageProgressBooks.length, 1);
  assert.equal(breakdown1w.pageProgressBooks[0].bookId, 'buku-A');
  assert.equal(breakdown1w.pageProgressBooks[0].previousLastReadPage, 20);
  assert.equal(breakdown1w.pageProgressBooks[0].pagesReadInRange, 30);

  // 3. Cek Filter Bulan Ini (1m, 30 hari terakhir):
  //    Buku A: puncak 30 hari = 50, rekor sebelum 30 hari (35 hari lalu) = 10 -> 50 - 10 = 40 halaman baru!
  //    Buku B: puncak 30 hari (9 hari lalu) = 40, sebelumnya = 0 -> 40 halaman baru!
  const breakdown1m = readingStreakService.getLiteracyStatsBreakdown(userId, '1m');
  const itemA1m = breakdown1m.pageProgressBooks.find((b) => b.bookId === 'buku-A');
  const itemB1m = breakdown1m.pageProgressBooks.find((b) => b.bookId === 'buku-B');
  assert.ok(itemA1m && itemB1m);
  assert.equal(itemA1m.previousLastReadPage, 10);
  assert.equal(itemA1m.pagesReadInRange, 40);
  assert.equal(itemB1m.previousLastReadPage, 0);
  assert.equal(itemB1m.pagesReadInRange, 40);
  const total1m = breakdown1m.pageProgressBooks.reduce((s, b) => s + (b.pagesReadInRange ?? 0), 0);
  assert.equal(total1m, 80);

  // 4. Cek Peta Harian Kalender (computeNetPagesMapByDate):
  const netByDate = readingStreakService.computeNetPagesMapByDate(userId);
  assert.equal(netByDate.get(daysAgo35), 10); // 10 - 0
  assert.equal(netByDate.get(daysAgo9), 50);  // Buku A (20 - 10 = 10) + Buku B (40 - 0 = 40)
  assert.equal(netByDate.get(daysAgo5), 0);   // Buku A mundur ke 15 (< 20)
  assert.equal(netByDate.get(daysAgo4), 15);  // Buku A maju 20 -> 35
  assert.equal(netByDate.get(daysAgo2), 0);   // Buku A baca ulang 28 (< 35) & Buku B mundur ke 10 (< 40)
  assert.equal(netByDate.get(todayStr), 15);  // Buku A maju 35 -> 50
});

test('readingStreakService: Opsi 1 (kompensasi 2 hari melindungi streak) & Opsi 2 (melewati 2 hari kompensasi reset streak ke 0)', () => {
  localStorage.clear();
  const todayStr = readingStreakService.getTodayDateStr();

  const makeDay = (dateStr: string, minutes = 20): ReadingDailySummary => ({
    dateStr,
    totalMinutes: minutes,
    totalSeconds: minutes * 60,
    totalPages: 10,
    booksRead: ['b-streak'],
    ddcCodes: ['297'],
    isQualified: minutes >= 15,
    isTargetMet: minutes >= 15,
    requiredMinutes: 15
  });

  // 1. Opsi 1 (Jeda 1 hari: kemarin terlewat, 2-5 hari lalu aktif -> streak 4 bertahan, sisa 1 Freeze)
  const userGap1 = 'user-comp-gap-1';
  readingStreakService.saveDailySummaries(userGap1, {
    [readingStreakService.getPreviousDateStr(todayStr, 5)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 5)),
    [readingStreakService.getPreviousDateStr(todayStr, 4)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 4)),
    [readingStreakService.getPreviousDateStr(todayStr, 3)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 3)),
    [readingStreakService.getPreviousDateStr(todayStr, 2)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 2))
  });

  let calc = readingStreakService.calculateDeterministicStreak(userGap1);
  assert.equal(calc.isTodayQualified, false);
  assert.equal(calc.yesterdayStreak, 4);
  assert.equal(calc.currentStreak, 4);
  assert.equal(calc.compensationDaysUsed, 1);
  assert.equal(calc.freezeRemaining, 1);
  assert.equal(calc.wasResetAfterGracePeriod, false);

  // Ketika user kembali memenuhi syarat 15 menit hari ini, streak berlanjut menjadi 5 & Freeze pulih ke 2
  readingStreakService.recordReadingSession({
    userId: userGap1,
    bookId: 'b-streak',
    pagesRead: 5,
    durationSeconds: 900,
    skipSupabaseSync: true
  });
  calc = readingStreakService.calculateDeterministicStreak(userGap1);
  assert.equal(calc.isTodayQualified, true);
  assert.equal(calc.currentStreak, 5);
  assert.equal(calc.freezeRemaining, 2);
  assert.equal(calc.compensationDaysUsed, 0);

  // 2. Opsi 1 Batas Maksimal (Jeda 2 hari penuh: today-1 & today-2 kosong -> streak 4 tetap bertahan, 0 Freeze tersisa)
  const userGap2 = 'user-comp-gap-2';
  readingStreakService.saveDailySummaries(userGap2, {
    [readingStreakService.getPreviousDateStr(todayStr, 6)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 6)),
    [readingStreakService.getPreviousDateStr(todayStr, 5)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 5)),
    [readingStreakService.getPreviousDateStr(todayStr, 4)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 4)),
    [readingStreakService.getPreviousDateStr(todayStr, 3)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 3))
  });

  calc = readingStreakService.calculateDeterministicStreak(userGap2);
  assert.equal(calc.isTodayQualified, false);
  assert.equal(calc.yesterdayStreak, 4);
  assert.equal(calc.currentStreak, 4);
  assert.equal(calc.compensationDaysUsed, 2);
  assert.equal(calc.freezeRemaining, 0);
  assert.equal(calc.wasResetAfterGracePeriod, false);

  // Kembali pada hari batas terakhir kompensasi -> streak tetap berlanjut menjadi 5
  readingStreakService.recordReadingSession({
    userId: userGap2,
    bookId: 'b-streak',
    pagesRead: 5,
    durationSeconds: 900,
    skipSupabaseSync: true
  });
  calc = readingStreakService.calculateDeterministicStreak(userGap2);
  assert.equal(calc.currentStreak, 5);
  assert.equal(calc.freezeRemaining, 2);

  // 3. Opsi 2 (Tidak kembali setelah 2 hari kompensasi: 3 hari penuh terlewat -> streak di-reset ke 0)
  const userGap3 = 'user-comp-gap-3';
  readingStreakService.saveDailySummaries(userGap3, {
    [readingStreakService.getPreviousDateStr(todayStr, 7)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 7)),
    [readingStreakService.getPreviousDateStr(todayStr, 6)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 6)),
    [readingStreakService.getPreviousDateStr(todayStr, 5)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 5)),
    [readingStreakService.getPreviousDateStr(todayStr, 4)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 4))
  });

  calc = readingStreakService.calculateDeterministicStreak(userGap3);
  assert.equal(calc.isTodayQualified, false);
  assert.equal(calc.yesterdayStreak, 0);
  assert.equal(calc.currentStreak, 0);
  assert.equal(calc.wasResetAfterGracePeriod, true);
  assert.equal(calc.freezeRemaining, 2);
  assert.equal(calc.longestChain, 4);

  const profileAfterReset = readingStreakService.getStreakProfile(userGap3);
  assert.equal(profileAfterReset.currentStreak, 0);
  assert.equal(profileAfterReset.longestStreak, 4);

  // Setelah reset ke 0, jika user membaca 15 menit hari ini, streak dimulai lagi dari 1
  readingStreakService.recordReadingSession({
    userId: userGap3,
    bookId: 'b-streak',
    pagesRead: 5,
    durationSeconds: 900,
    skipSupabaseSync: true
  });
  calc = readingStreakService.calculateDeterministicStreak(userGap3);
  assert.equal(calc.currentStreak, 1);
  assert.equal(calc.wasResetAfterGracePeriod, false);

  // 4. Putus streak historis di masa lalu tidak ikut dijumlahkan ke streak aktif terbaru
  const userHistoricalBreak = 'user-hist-break';
  readingStreakService.saveDailySummaries(userHistoricalBreak, {
    // Rangkaian lama (5 hari): today-20 .. today-16
    [readingStreakService.getPreviousDateStr(todayStr, 20)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 20)),
    [readingStreakService.getPreviousDateStr(todayStr, 19)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 19)),
    [readingStreakService.getPreviousDateStr(todayStr, 18)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 18)),
    [readingStreakService.getPreviousDateStr(todayStr, 17)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 17)),
    [readingStreakService.getPreviousDateStr(todayStr, 16)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 16)),
    // Jeda 13 hari (> 2 hari), lalu rangkaian baru 2 hari: today-2 & today-1
    [readingStreakService.getPreviousDateStr(todayStr, 2)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 2)),
    [readingStreakService.getPreviousDateStr(todayStr, 1)]: makeDay(readingStreakService.getPreviousDateStr(todayStr, 1))
  });

  calc = readingStreakService.calculateDeterministicStreak(userHistoricalBreak);
  assert.equal(calc.currentStreak, 2);
  assert.equal(calc.longestChain, 5);
});

test('readingStreakService: computeRankFromSessionRows menghitung Rank Maratib Al-Qurra secara read-only tanpa mengubah localStorage', () => {
  localStorage.clear();
  const todayStr = readingStreakService.getTodayDateStr();

  // 1. Sesi kosong atau belum memenuhi syarat -> Rank Level 1 (Mubtadi' al-Qira'ah)
  const emptyRank = readingStreakService.computeRankFromSessionRows([]);
  assert.equal(emptyRank.currentStreak, 0);
  assert.equal(emptyRank.tier.level, 1);
  assert.equal(emptyRank.tier.title, "Mubtadi' al-Qira'ah");
  assert.equal(emptyRank.totalQualifiedDays, 0);

  // 2. 4 hari berturut-turut memenuhi syarat -> naik ke Level 2 (Talib al-Ma'rifah) + mengabaikan buku non-published/terhapus
  const sessionRows = [
    {
      id: 'r1',
      book_id: 'b-active',
      duration_seconds: 900,
      created_at: `${readingStreakService.getPreviousDateStr(todayStr, 3)}T10:00:00+07:00`,
      book: { id: 'b-active', status: 'published', deleted_at: null }
    },
    {
      id: 'r2',
      book_id: 'b-active',
      duration_seconds: 600,
      created_at: `${readingStreakService.getPreviousDateStr(todayStr, 2)}T10:00:00+07:00`,
      book: { id: 'b-active', status: 'published', deleted_at: null }
    },
    {
      id: 'r3',
      book_id: 'b-active',
      duration_seconds: 600,
      created_at: `${readingStreakService.getPreviousDateStr(todayStr, 1)}T10:00:00+07:00`,
      book: { id: 'b-active', status: 'published', deleted_at: null }
    },
    {
      id: 'r4',
      book_id: 'b-active',
      duration_seconds: 900,
      created_at: `${todayStr}T10:00:00+07:00`,
      book: { id: 'b-active', status: 'published', deleted_at: null }
    },
    // Baris dari buku terhapus atau archived diabaikan
    {
      id: 'r-deleted',
      book_id: 'b-deleted',
      duration_seconds: 3600,
      created_at: `${readingStreakService.getPreviousDateStr(todayStr, 4)}T10:00:00+07:00`,
      book: null
    },
    {
      id: 'r-archived',
      book_id: 'b-arch',
      duration_seconds: 3600,
      created_at: `${readingStreakService.getPreviousDateStr(todayStr, 5)}T10:00:00+07:00`,
      book: { id: 'b-arch', status: 'archived', deleted_at: null }
    }
  ];

  const rank = readingStreakService.computeRankFromSessionRows(sessionRows);
  assert.equal(rank.currentStreak, 4);
  assert.equal(rank.totalQualifiedDays, 4);
  assert.equal(rank.tier.level, 2);
  assert.equal(rank.tier.title, "Talib al-Ma'rifah");

  // Pastikan localStorage pustakawan tetap bersih (read-only, tidak ada side-effect penulisan)
  assert.equal(localStorage.getItem('maktabah_reading_streak_daily___readonly_rank__'), null);
  assert.equal(localStorage.getItem('maktabah_reading_streak_profile___readonly_rank__'), null);
});


