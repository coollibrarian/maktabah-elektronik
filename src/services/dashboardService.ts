/**
 * Maktabah Elektronik — Dashboard Data Service
 * Mengelola pengambilan data statistik spesifik pengguna dari Supabase
 * melalui query relasional / join antara tabel reading_sessions, my_library, profiles, dan books.
 */

import { getSupabaseClient } from '../lib/supabase';
import { Book, Profile } from '../types/database';
import { readingProgressService } from './readingProgressService';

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
  const now = new Date();
  const options: Intl.DateTimeFormatOptions = {
    timeZone: 'Asia/Jakarta',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  };
  return new Intl.DateTimeFormat('en-CA', options).format(now);
}

class DashboardService {
  /**
   * Mengambil data statistik pengguna dari Supabase dengan melakukkan JOIN
   * antara tabel reading_sessions, my_library, profiles, dan books.
   */
  public async fetchDashboardUserStats(userId: string): Promise<DashboardUserStats> {
    const supabase = getSupabaseClient();
    const todayStr = getWibTodayDateStr();

    let completedBooksCount = 0;
    let totalPagesSum = 0;
    let totalMinutesSum = 0;
    let todayPagesSum = 0;
    let todayMinutesSum = 0;
    let libraryCount = 0;
    const activeDatesSet = new Set<string>();
    const joinedSessions: JoinedReadingSession[] = [];

    // Fallback data dari LocalStorage jika belum terhubung ke Supabase
    const allLocalProgress = readingProgressService.getAllProgress(userId);
    const localProgressList = Object.values(allLocalProgress);
    const localCompleted = localProgressList.filter(p => p.progressPercent >= 100 || (p.totalPages > 0 && p.page >= p.totalPages)).length;
    const localPages = localProgressList.reduce((acc, p) => acc + (p.page || 0), 0);

    if (supabase && userId && userId !== 'guest' && userId !== 'demo_user') {
      try {
        // 1. Join relasional antara reading_sessions, books, dan profiles
        const { data: sessionRows, error: sessionErr } = await supabase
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
          .order('created_at', { ascending: false });

        if (!sessionErr && sessionRows && sessionRows.length > 0) {
          sessionRows.forEach((row: any) => {
            const pages = Number(row.pages_read) || 0;
            const mins = Number(row.duration_minutes) || (row.duration_seconds ? Math.round(row.duration_seconds / 60) : 0);
            const dateStr = row.created_at ? row.created_at.split('T')[0] : '';

            totalPagesSum += pages;
            totalMinutesSum += mins;

            if (dateStr) {
              activeDatesSet.add(dateStr);
              if (dateStr === todayStr) {
                todayPagesSum += pages;
                todayMinutesSum += mins;
              }
            }

            const isDone = row.is_completed || (row.book?.page_count && pages >= row.book.page_count);
            if (isDone) {
              completedBooksCount += 1;
            }

            joinedSessions.push({
              id: row.id,
              user_id: row.user_id,
              book_id: row.book_id,
              pages_read: pages,
              duration_minutes: mins,
              duration_seconds: Number(row.duration_seconds) || mins * 60,
              is_completed: Boolean(isDone),
              created_at: row.created_at,
              book: row.book as Book,
              profile: row.profile as Profile
            });
          });
        }

        // 2. Join relasional antara my_library, books, dan profiles
        const { data: libraryRows, error: libErr } = await supabase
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
          .eq('user_id', userId);

        if (!libErr && libraryRows && libraryRows.length > 0) {
          libraryCount = libraryRows.length;
          let libCompletedCount = 0;
          let libPagesSum = 0;

          libraryRows.forEach((row: any) => {
            const readPage = Number(row.last_read_page) || 0;
            libPagesSum += readPage;

            if (row.book?.page_count && readPage >= row.book.page_count) {
              libCompletedCount += 1;
            }

            if (row.last_read_at) {
              activeDatesSet.add(row.last_read_at.split('T')[0]);
            }
          });

          completedBooksCount = Math.max(completedBooksCount, libCompletedCount);
          totalPagesSum = Math.max(totalPagesSum, libPagesSum);
        }
      } catch (err) {
        console.warn('Gagal memuat statistik dashboard dari Supabase:', err);
      }
    }

    const finalCompleted = Math.max(completedBooksCount, localCompleted);
    const finalPages = Math.max(totalPagesSum, localPages);
    const totalActiveDays = Math.max(1, activeDatesSet.size);
    const totalHoursRead = Number((totalMinutesSum / 60).toFixed(1));
    const avgMinutesPerDay = Math.round(totalMinutesSum > 0 ? totalMinutesSum / totalActiveDays : 0);

    return {
      userId,
      totalCompletedBooks: finalCompleted,
      totalPageCount: finalPages,
      totalHoursRead,
      todayPages: todayPagesSum,
      todayMinutes: todayMinutesSum,
      avgMinutesPerDay,
      totalActiveDays,
      userLibraryCount: libraryCount,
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
