/**
 * Maktabah Elektronik — Dashboard Data Service
 * Mengelola pengambilan data statistik spesifik pengguna dari Supabase
 * melalui query relasional / join antara tabel reading_sessions, my_library, profiles, dan books.
 */

import { getSupabaseClient } from '../lib/supabase';
import { Book, Profile } from '../types/database';
import { readingProgressService } from './readingProgressService';
import { readingStreakService } from './readingStreakService';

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
  lastFetchedAt: string;
}

/**
 * Format tanggal hari ini dalam zona waktu Indonesia Barat (WIB / Asia/Jakarta: YYYY-MM-DD)
 */
export function getWibTodayDateStr(): string {
  return readingStreakService.getTodayDateStr();
}

class DashboardService {
  /**
   * Mengambil data statistik pengguna dari Supabase dengan melakukkan JOIN
   * antara tabel reading_sessions, my_library, profiles, dan books.
   */
  public async fetchDashboardUserStats(userId: string): Promise<DashboardUserStats> {
    const supabase = getSupabaseClient();
    let libraryCount = 0;
    const joinedSessions: JoinedReadingSession[] = [];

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
                id, title, author, cover_path, pdf_path, page_count, ddc_number, status
              ),
              profile:profiles (
                id, display_name, email, avatar_path, role
              )
            `)
            .eq('user_id', userId)
            .order('created_at', { ascending: false }),
          supabase
            .from('my_library')
            .select(`
              user_id,
              book_id,
              last_read_page,
              last_read_at,
              added_at,
              book:books (
                id, title, author, cover_path, page_count, ddc_number, status
              ),
              profile:profiles (
                id, display_name, email, avatar_path, role
              )
            `)
            .eq('user_id', userId),
          readingStreakService.fetchCloudLiteracySnapshot(userId)
        ]);

        const sessionRows = !sessionRes.error && sessionRes.data ? sessionRes.data : [];
        const libraryRows = !libraryRes.error && libraryRes.data ? libraryRes.data : [];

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
              profile: row.profile as unknown as Profile
            });
          });
        }

        // 1. Hidrasi dan rekonsiliasi progres naskah lintas perangkat
        const { mergedProgress, unsyncedToLibrary } = readingProgressService.hydrateFromCloudData(
          userId,
          libraryRows,
          sessionRows,
          cloudSnapshot?.progressMap || null
        );

        libraryCount = Math.max(libraryRows.length, Object.keys(mergedProgress).length);

        // 2. Sinkronkan seluruh riwayat reading_sessions, my_library, dan cloudSnapshot ke readingStreakService
        readingStreakService.syncSessionsFromSupabaseRows(
          userId,
          sessionRows,
          libraryRows,
          cloudSnapshot
        );

        // 3. Rekonsiliasi Dua Arah (Push progres lokal yang belum ada di Supabase my_library & perbarui Cloud Snapshot)
        if (unsyncedToLibrary.length > 0) {
          Promise.all(
            unsyncedToLibrary.map((prog) =>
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

        // Simpan state terpadu ke Cloud Snapshot agar perangkat lain (Mobile / Laptop) langsung mendapatkan angka identik
        readingStreakService.syncCloudLiteracySnapshot(userId).catch(() => {});
      } catch (err) {
        console.warn('Gagal memuat statistik dashboard dari Supabase:', err);
      }
    }

    // Hitung hasil akhir secara deterministik dari state yang sudah disatukan (Local + Relational + Cloud Snapshot)
    const unifiedProgress = readingProgressService.getAllProgress(userId);
    const calc = readingStreakService.getCalculatedUserStats(userId, unifiedProgress);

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

    // 2. Simpan ke database Supabase jika pengguna terautentikasi
    if (supabase && params.userId && params.userId !== 'guest' && params.userId !== 'demo_user') {
      try {
        await supabase.from('reading_sessions').insert({
          user_id: params.userId,
          book_id: params.bookId,
          pages_read: params.pagesRead,
          duration_minutes: durMins,
          duration_seconds: params.durationSeconds,
          is_completed: Boolean(params.isCompleted),
          created_at: new Date().toISOString()
        });

        await supabase.from('my_library').upsert({
          user_id: params.userId,
          book_id: params.bookId,
          last_read_page: params.pagesRead,
          last_read_at: new Date().toISOString()
        }, { onConflict: 'user_id,book_id' });

        return true;
      } catch (err) {
        console.warn('Gagal merekam sesi membaca ke Supabase:', err);
      }
    }

    return true;
  }
}

export const dashboardService = new DashboardService();
