/**
 * Maktabah Elektronik — Service Memori Halaman Terakhir (Resume Reading)
 * Menyimpan dan mengambil progres membaca buku secara persisten
 * menggunakan LocalStorage (offline-first) dan sinkronisasi opsional ke Supabase (my_library).
 */

import { getSupabaseClient } from '../lib/supabase';

export interface BookReadingProgress {
  bookId: string;
  bookTitle?: string;
  page: number;
  totalPages: number;
  progressPercent: number;
  isCompleted?: boolean;
  completedAt?: string | null;
  updatedAt: string;
}

const STORAGE_PREFIX = 'maktabah_reading_progress';
const ACTIVE_READINGS_KEY = 'maktabah_active_readings';

export const readingProgressService = {
  /**
   * Menghasilkan storage key unik berdasarkan user dan buku
   */
  getStorageKey(bookId: string, userId?: string | null): string {
    const safeUser = userId ? userId.trim() : 'guest';
    return `${STORAGE_PREFIX}_${safeUser}_${bookId}`;
  },

  /**
   * Menyimpan progres membaca terakhir untuk buku tertentu
   * Menghitung rasio pembacaan secara akurat:
   * Buku berstatus 100% (isCompleted: true) HANYA jika rasio (page / totalPages) >= 1.0
   */
  saveProgress(
    bookId: string, 
    page: number, 
    totalPages: number, 
    userId?: string | null,
    bookTitle?: string
  ): BookReadingProgress | null {
    if (!bookId || page < 1) return null;

    const existing = this.getProgress(bookId, userId);
    const resolvedTotal = totalPages > 0 ? totalPages : (existing?.totalPages || page);
    const safeTotal = Math.max(1, resolvedTotal);

    // Rasio pembacaan dari 1 buku: (page / safeTotal)
    // Selesai 100% jika pembaca telah mencapai atau melewati halaman terakhir (page >= safeTotal)
    const ratio = page / safeTotal;
    const progressPercent = Math.min(100, Math.max(1, Math.round(ratio * 100)));
    const isCompleted = page >= safeTotal && safeTotal > 0 && progressPercent >= 100;

    const progress: BookReadingProgress = {
      bookId,
      bookTitle: bookTitle || existing?.bookTitle,
      page,
      totalPages: safeTotal,
      progressPercent,
      isCompleted,
      completedAt: isCompleted ? (existing?.completedAt || new Date().toISOString()) : null,
      updatedAt: new Date().toISOString()
    };

    try {
      const key = this.getStorageKey(bookId, userId);
      localStorage.setItem(key, JSON.stringify(progress));

      // Catat juga ke daftar bacaan aktif user
      const listKey = `${ACTIVE_READINGS_KEY}_${userId ? userId.trim() : 'guest'}`;
      let activeMap: Record<string, BookReadingProgress> = {};
      try {
        const raw = localStorage.getItem(listKey);
        if (raw) activeMap = JSON.parse(raw);
      } catch {}

      activeMap[bookId] = progress;
      localStorage.setItem(listKey, JSON.stringify(activeMap));

      // Siarkan event pembaruan agar komponen UI dapat merender perubahan secara reaktif
      if (typeof window !== 'undefined') {
        window.dispatchEvent(new CustomEvent('maktabah:reading_progress_updated', {
          detail: progress
        }));
      }

      // Sinkronisasi background ke Supabase jika tabel my_library memiliki kolom last_read_page
      if (userId) {
        this.syncToSupabase(userId, bookId, page).catch(() => {});
      }

      return progress;
    } catch (err) {
      console.warn('Gagal menyimpan memori bacaan di localStorage:', err);
      return progress;
    }
  },

  /**
   * Mengambil progres membaca buku tertentu
   */
  getProgress(bookId: string, userId?: string | null): BookReadingProgress | null {
    if (!bookId) return null;
    try {
      const key = this.getStorageKey(bookId, userId);
      const raw = localStorage.getItem(key);
      if (!raw) return null;

      const data: BookReadingProgress = JSON.parse(raw);
      if (!data || typeof data.page !== 'number') return null;
      return data;
    } catch {
      return null;
    }
  },

  /**
   * Mengambil seluruh progres bacaan aktif untuk akun tertentu
   */
  getAllProgress(userId?: string | null): Record<string, BookReadingProgress> {
    try {
      const listKey = `${ACTIVE_READINGS_KEY}_${userId ? userId.trim() : 'guest'}`;
      const raw = localStorage.getItem(listKey);
      if (!raw) return {};
      return JSON.parse(raw);
    } catch {
      return {};
    }
  },

  /**
   * Menghapus progres membaca suatu buku
   */
  clearProgress(bookId: string, userId?: string | null): void {
    if (!bookId) return;
    try {
      const key = this.getStorageKey(bookId, userId);
      localStorage.removeItem(key);

      const listKey = `${ACTIVE_READINGS_KEY}_${userId ? userId.trim() : 'guest'}`;
      const raw = localStorage.getItem(listKey);
      if (raw) {
        const activeMap: Record<string, BookReadingProgress> = JSON.parse(raw);
        delete activeMap[bookId];
        localStorage.setItem(listKey, JSON.stringify(activeMap));
      }

      if (typeof window !== 'undefined') {
        window.dispatchEvent(new CustomEvent('maktabah:reading_progress_updated', {
          detail: { bookId, page: 1, totalPages: 1, progressPercent: 0, updatedAt: new Date().toISOString() }
        }));
      }
    } catch {}
  },

  /**
   * Sinkronisasi ke database Supabase (tabel my_library) jika akun terautentikasi
   */
  async syncToSupabase(userId: string, bookId: string, page: number): Promise<void> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId || !bookId) return;

    try {
      await supabase
        .from('my_library')
        .update({
          last_read_page: page,
          last_read_at: new Date().toISOString()
        })
        .eq('user_id', userId)
        .eq('book_id', bookId);
    } catch {
      // Abaikan jika kolom database belum dimigrasikan
    }
  }
};
