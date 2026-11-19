/**
 * Maktabah Elektronik — Dashboard Data Service
 * Mengelola pengambilan data statistik spesifik pengguna dari Supabase
 * melalui query relasional / join antara tabel reading_sessions, my_library, profiles, dan books.
 */

import { getSupabaseClient } from '../lib/supabase';
import { Book, Profile } from '../types/database';
import { readingProgressService } from './readingProgressService';
import { readingStreakService } from './readingStreakService';
import { offlineSyncService } from './offlineSyncService';
import { isNetworkOnline } from '../lib/platform/runtime';

export interface JoinedReadingSession {
  id?: string;
  user_id: string;
  book_id: string;
  pages_read: number;
  duration_minutes: number;
  duration_seconds: number;
  is_completed: boolean;
  created_at: string;
  book?: Book | null;
  profile?: Profile | null;
}

export interface DashboardUserStats {
  userId: string;
  totalCompletedBooks: number;
  totalPageCount: number;
  totalHoursRead: number;
  todayPages: number;
  todayMinutes: number;
  avgMinutesPerDay: number;
  totalActiveDays: number;
  userLibraryCount: number;
  recentSessions: JoinedReadingSession[];
  validBookIds?: string[];
  lastFetchedAt: string;
}

/**
 * Format tanggal hari ini dalam zona waktu Indonesia Barat (WIB / Asia/Jakarta: YYYY-MM-DD)
 */
export function getWibTodayDateStr(): string {
  return readingStreakService.getTodayDateStr();
}

function isJoinedBookActive(book: { status?: string | null; deleted_at?: string | null } | null | undefined): boolean {
  if (!book) return false;
  return book.status === 'published' && !book.deleted_at;
}

class DashboardService {
  /**
   * Mengambil data statistik pengguna dari Supabase dengan melakukan JOIN
   * antara tabel reading_sessions, my_library, profiles, dan books,
   * sekaligus memverifikasi bahwa hanya naskah aktif (published & tidak dihapus) yang diakumulasikan.
   */
  public async fetchDashboardUserStats(userId: string): Promise<DashboardUserStats> {
    const supabase = getSupabaseClient();
    let libraryCount = 0;
    const joinedSessions: JoinedReadingSession[] = [];
    let verifiedValidBookIds: Set<string> | undefined = undefined;

    if (supabase && userId && userId !== 'guest' && userId !== 'demo_user') {
      try {
        // Ambil data dari 3 lapisan cloud secara paralel: reading_sessions, my_library, dan Auth Cloud Snapshot
        const [sessionRes, libraryRes, cloudSnapshot] = await Promise.all([
          supabase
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
              book:books (
                id, title, author, cover_path, page_count, ddc_number, status, deleted_at
              )
            `)
            .eq('user_id', userId)
            .order('created_at', { ascending: false })
            .limit(500),
          supabase
            .from('my_library')
            .select(`
              user_id,
              book_id,
              last_read_page,
              last_read_at,
              added_at,
              book:books (
                id, title, author, cover_path, page_count, ddc_number, status, deleted_at
              )
            `)
            .eq('user_id', userId),
          readingStreakService.fetchCloudLiteracySnapshot(userId)
        ]);

        const rawSessionRows = !sessionRes.error && sessionRes.data ? sessionRes.data : [];
        const rawLibraryRows = !libraryRes.error && libraryRes.data ? libraryRes.data : [];

        // Kumpulkan seluruh candidate book_id dari lokal, relational DB, dan Cloud Snapshot untuk verifikasi eksistensi di public.books
        const candidateBookIds = new Set<string>();
        const localProgress = readingProgressService.getAllProgress(userId);
        Object.keys(localProgress).forEach((id) => {
          if (id) candidateBookIds.add(id);
        });
        const localSummaries = readingStreakService.getDailySummaries(userId);
        Object.values(localSummaries).forEach((s) => {
          (s?.booksRead || []).forEach((id) => {
            if (id) candidateBookIds.add(id);
          });
          Object.keys(s?.bookDetails || {}).forEach((id) => {
            if (id) candidateBookIds.add(id);
          });
        });
        rawSessionRows.forEach((row: any) => {
          if (row?.book_id) candidateBookIds.add(row.book_id);
        });
        rawLibraryRows.forEach((row: any) => {
          if (row?.book_id) candidateBookIds.add(row.book_id);
        });
        if (cloudSnapshot?.progressMap) {
          Object.keys(cloudSnapshot.progressMap).forEach((id) => {
            if (id) candidateBookIds.add(id);
          });
        }
        if (cloudSnapshot?.dailySummaries) {
          Object.values(cloudSnapshot.dailySummaries).forEach((s) => {
            (s?.booksRead || []).forEach((id) => {
              if (id) candidateBookIds.add(id);
            });
            Object.keys(s?.bookDetails || {}).forEach((id) => {
              if (id) candidateBookIds.add(id);
            });
          });
        }

        const candidateList = Array.from(candidateBookIds);
        if (candidateList.length === 0) {
          verifiedValidBookIds = new Set<string>();
        } else {
          const validSet = new Set<string>();
          let verifySucceeded = true;
          const CHUNK_SIZE = 150;

          for (let i = 0; i < candidateList.length; i += CHUNK_SIZE) {
            const chunk = candidateList.slice(i, i + CHUNK_SIZE);
            const { data: activeBooks, error: booksErr } = await supabase
              .from('books')
              .select('id')
              .in('id', chunk)
              .eq('status', 'published')
              .is('deleted_at', null);

            if (booksErr) {
              verifySucceeded = false;
              break;
            }
            (activeBooks || []).forEach((b: { id: string }) => {
              if (b?.id) validSet.add(b.id);
            });
          }

          if (verifySucceeded) {
            verifiedValidBookIds = validSet;
          }
        }

        const isBookActive = (bookId: string, joinedBook?: any): boolean => {
          if (verifiedValidBookIds) {
            return verifiedValidBookIds.has(bookId);
          }
          if (joinedBook !== undefined) {
            return isJoinedBookActive(joinedBook);
          }
          return true;
        };

        const sessionRows = rawSessionRows.filter((row: any) => isBookActive(row.book_id, row.book));
        const libraryRows = rawLibraryRows.filter((row: any) => isBookActive(row.book_id, row.book));

        if (verifiedValidBookIds) {
          readingProgressService.pruneDeletedBooks(userId, verifiedValidBookIds);
        }

        const curatedCloudSnapshot = cloudSnapshot
          ? {
              ...cloudSnapshot,
              progressMap: verifiedValidBookIds && cloudSnapshot.progressMap
                ? Object.fromEntries(
                    Object.entries(cloudSnapshot.progressMap).filter(([bId]) => verifiedValidBookIds!.has(bId))
                  )
                : cloudSnapshot.progressMap
            }
          : null;

        if (sessionRows.length > 0) {
          sessionRows.forEach((row: any) => {
            const pages = Number(row.pages_read) || 0;
            const rawSecs = Number(row.duration_seconds) || 0;
            const rawMins = Number(row.duration_minutes) || 0;
            const secs = rawSecs > 0 ? rawSecs : Math.round(rawMins * 60);
            const mins = Math.floor(secs / 60);
            const isDone = row.is_completed || (row.book?.page_count && pages >= row.book.page_count);

            joinedSessions.push({
              id: row.id,
              user_id: row.user_id,
              book_id: row.book_id,
              pages_read: pages,
              duration_minutes: mins,
              duration_seconds: secs,
              is_completed: Boolean(isDone),
              created_at: row.created_at,
              book: row.book as unknown as Book,
              profile: null
            });
          });
        }

        // 1. Hidrasi dan rekonsiliasi progres naskah lintas perangkat (hanya buku aktif)
        const { mergedProgress, unsyncedToLibrary } = readingProgressService.hydrateFromCloudData(
          userId,
          libraryRows,
          sessionRows,
          curatedCloudSnapshot?.progressMap || null
        );

        libraryCount = Math.max(libraryRows.length, Object.keys(mergedProgress).length);

        // 2. Sinkronkan seluruh riwayat reading_sessions, my_library, dan cloudSnapshot terkurasi ke readingStreakService
        readingStreakService.syncSessionsFromSupabaseRows(
          userId,
          sessionRows,
          libraryRows,
          curatedCloudSnapshot,
          verifiedValidBookIds
        );

        // 3. Pastikan buku yang sudah dihapus dibersihkan dari lokal bila ada sisa yang masih menempel
        if (verifiedValidBookIds) {
          readingStreakService.purgeDeletedBooks(userId, verifiedValidBookIds);
        }

        // 4. Rekonsiliasi Dua Arah (Push progres lokal buku aktif yang belum ada di Supabase my_library & perbarui Cloud Snapshot)
        const activeUnsynced = verifiedValidBookIds
          ? unsyncedToLibrary.filter((prog) => verifiedValidBookIds!.has(prog.bookId))
          : unsyncedToLibrary;

        if (activeUnsynced.length > 0) {
          Promise.all(
            activeUnsynced.map((prog) =>
              supabase.from('my_library').upsert(
                {
                  user_id: userId,
                  book_id: prog.bookId,
                  last_read_page: prog.page,
                  last_read_at: prog.updatedAt || new Date().toISOString()
                },
                { onConflict: 'user_id,book_id' }
              )
            )
          ).catch(() => {});
        }

        // Simpan state terkurasi ke Cloud Snapshot agar perangkat lain ikut bersih dari record buku yang sudah dihapus
        readingStreakService.syncCloudLiteracySnapshot(userId).catch(() => {});
      } catch (err) {
        console.warn('Gagal memuat statistik dashboard dari Supabase:', err);
      }
    }

    // Hitung hasil akhir secara deterministik dari state terkurasi (Local + Relational + Cloud Snapshot)
    const unifiedProgress = readingProgressService.getAllProgress(userId);
    const calc = readingStreakService.getCalculatedUserStats(userId, unifiedProgress, verifiedValidBookIds);

    return {
      userId,
      totalCompletedBooks: calc.totalCompletedBooks,
      totalPageCount: calc.totalPageCount,
      totalHoursRead: calc.totalHoursRead,
      todayPages: calc.todayPages,
      todayMinutes: calc.todayMinutes,
      avgMinutesPerDay: calc.avgMinutesPerDay,
      totalActiveDays: calc.totalActiveDays,
      userLibraryCount: Math.max(libraryCount, Object.keys(unifiedProgress).length),
      recentSessions: joinedSessions.slice(0, 5),
      validBookIds: verifiedValidBookIds ? Array.from(verifiedValidBookIds) : undefined,
      lastFetchedAt: new Date().toISOString()
    };
  }

  /**
   * Menyimpan sesi membaca baru dan menyinkronkannya secara relasional ke Supabase & LocalStorage
   */
  public async recordDashboardReadingSession(params: {
    userId: string;
    bookId: string;
    pagesRead: number;
    durationSeconds: number;
    durationMinutes?: number;
    totalPages?: number;
    bookTitle?: string;
    isCompleted?: boolean;
  }): Promise<boolean> {
    const supabase = getSupabaseClient();
    const durMins = params.durationMinutes || Math.max(1, Math.round(params.durationSeconds / 60));

    // 1. Simpan progres lokal dengan mempertahankan totalPages yang sebenarnya
    const existingProg = readingProgressService.getProgress(params.bookId, params.userId);
    const resolvedTotal = params.totalPages || existingProg?.totalPages || 0;
    if (resolvedTotal > 0) {
      readingProgressService.saveProgress(params.bookId, params.pagesRead, resolvedTotal, params.userId, params.bookTitle);
    }

    // 2. Simpan ke database Supabase jika pengguna terautentikasi; antrekan bila offline/gagal
    if (params.userId && params.userId !== 'guest' && params.userId !== 'demo_user') {
      const nowIso = new Date().toISOString();
      if (!supabase || !isNetworkOnline()) {
        offlineSyncService.enqueueOfflineMutation(params.userId, {
          type: 'reading_session',
          bookId: params.bookId,
          pagesRead: params.pagesRead,
          durationMinutes: durMins,
          durationSeconds: params.durationSeconds,
          isCompleted: Boolean(params.isCompleted),
          createdAt: nowIso
        });
        offlineSyncService.enqueueOfflineMutation(params.userId, {
          type: 'reading_progress',
          bookId: params.bookId,
          lastReadPage: params.pagesRead,
          lastReadAt: nowIso
        });
        return true;
      }

      try {
        const { error: sessErr } = await supabase.from('reading_sessions').insert({
          user_id: params.userId,
          book_id: params.bookId,
          pages_read: params.pagesRead,
          duration_minutes: durMins,
          duration_seconds: params.durationSeconds,
          is_completed: Boolean(params.isCompleted),
          created_at: nowIso
        });
        if (sessErr) {
          offlineSyncService.enqueueOfflineMutation(params.userId, {
            type: 'reading_session',
            bookId: params.bookId,
            pagesRead: params.pagesRead,
            durationMinutes: durMins,
            durationSeconds: params.durationSeconds,
            isCompleted: Boolean(params.isCompleted),
            createdAt: nowIso
          });
        }

        const { error: libErr } = await supabase.from('my_library').upsert({
          user_id: params.userId,
          book_id: params.bookId,
          last_read_page: params.pagesRead,
          last_read_at: nowIso
        }, { onConflict: 'user_id,book_id' });
        if (libErr) {
          offlineSyncService.enqueueOfflineMutation(params.userId, {
            type: 'reading_progress',
            bookId: params.bookId,
            lastReadPage: params.pagesRead,
            lastReadAt: nowIso
          });
        }

        return true;
      } catch (err) {
        console.warn('Gagal merekam sesi membaca ke Supabase, dimasukkan ke antrean offline:', err);
        offlineSyncService.enqueueOfflineMutation(params.userId, {
          type: 'reading_session',
          bookId: params.bookId,
          pagesRead: params.pagesRead,
          durationMinutes: durMins,
          durationSeconds: params.durationSeconds,
          isCompleted: Boolean(params.isCompleted),
          createdAt: nowIso
        });
      }
    }

    return true;
  }
}

export const dashboardService = new DashboardService();
