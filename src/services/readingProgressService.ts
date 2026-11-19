/**
 * Maktabah Elektronik — Service Memori Halaman Terakhir (Resume Reading)
 * Menyimpan dan mengambil progres membaca buku secara persisten
 * menggunakan LocalStorage (offline-first) dan sinkronisasi opsional ke Supabase (my_library).
 */

import { getSupabaseClient } from '../lib/supabase';
import { offlineSyncService } from './offlineSyncService';
import { isNetworkOnline } from '../lib/platform/runtime';

export interface BookReadingProgress {
  bookId: string;
  bookTitle?: string;
  ddcCode?: string;
  coverPath?: string | null;
  author?: string | null;
  page: number;
  highestPage?: number;
  previousDayHighestPage?: number;
  previousDayRecordedDate?: string;
  todayHighestPage?: number;
  totalPages: number;
  progressPercent: number;
  isCompleted?: boolean;
  completedAt?: string | null;
  updatedAt: string;
}

const STORAGE_PREFIX = 'maktabah_reading_progress';
const ACTIVE_READINGS_KEY = 'maktabah_active_readings';

function toWibDateStr(isoOrDate?: string | Date | null): string {
  if (!isoOrDate) return '';
  if (typeof isoOrDate === 'string') {
    const trimmed = isoOrDate.trim();
    if (/^\d{4}-\d{2}-\d{2}$/.test(trimmed)) return trimmed;
  }
  const parsedDate = isoOrDate instanceof Date ? isoOrDate : new Date(isoOrDate);
  if (Number.isNaN(parsedDate.getTime())) {
    return typeof isoOrDate === 'string' ? isoOrDate.split('T')[0] : '';
  }
  return new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Asia/Jakarta',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  }).format(parsedDate);
}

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
    bookTitle?: string,
    ddcCode?: string,
    coverPath?: string | null,
    author?: string | null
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

    const todayWib = toWibDateStr(new Date());
    const prevAllHighest = Math.max(existing?.highestPage || 0, existing?.page || 0);
    const prevUpdatedWib = toWibDateStr(existing?.updatedAt || existing?.completedAt);

    let previousDayHighestPage = 0;
    let todayHighestPage = page;
    if (existing) {
      if (existing.previousDayRecordedDate === todayWib) {
        previousDayHighestPage = existing.previousDayHighestPage || 0;
        todayHighestPage = Math.max(existing.todayHighestPage || 0, existing.page || 0, page);
      } else if (prevUpdatedWib === todayWib) {
        previousDayHighestPage = 0;
        todayHighestPage = Math.max(existing.todayHighestPage || 0, existing.page || 0, page);
      } else {
        previousDayHighestPage = prevAllHighest;
        todayHighestPage = page;
      }
    }

    const highestPage = Math.max(prevAllHighest, page);

    const progress: BookReadingProgress = {
      bookId,
      bookTitle: bookTitle || existing?.bookTitle,
      ddcCode: ddcCode || existing?.ddcCode,
      coverPath: coverPath !== undefined ? coverPath : existing?.coverPath,
      author: author !== undefined ? author : existing?.author,
      page,
      highestPage,
      previousDayHighestPage,
      previousDayRecordedDate: todayWib,
      todayHighestPage,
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

      // Sinkronisasi background ke Supabase (upsert ke my_library agar naskah yang belum dikoleksi tetap tersimpan lintas perangkat)
      if (userId && userId !== 'guest' && userId !== 'default_user' && userId !== 'demo_user') {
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
      if (!raw) {
        const all = this.getAllProgress(userId);
        return all[bookId] || null;
      }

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
   * Menghidrasi dan menggabungkan progres bacaan dari Supabase (my_library, reading_sessions, dan cloud snapshot)
   * ke dalam penyimpanan lokal agar seluruh perangkat (Mobile, Tablet, Laptop) menampilkan progres & statistik yang 100% identik.
   */
  hydrateFromCloudData(
    userId: string,
    libraryRows: any[] = [],
    sessionRows: any[] = [],
    cloudProgressMap?: Record<string, BookReadingProgress> | null
  ): {
    mergedProgress: Record<string, BookReadingProgress>;
    unsyncedToLibrary: BookReadingProgress[];
  } {
    if (!userId || userId === 'guest') {
      return { mergedProgress: this.getAllProgress(userId), unsyncedToLibrary: [] };
    }

    const safeUser = userId.trim();
    const listKey = `${ACTIVE_READINGS_KEY}_${safeUser}`;
    const activeMap: Record<string, BookReadingProgress> = { ...this.getAllProgress(safeUser) };
    const remoteLibraryPages = new Map<string, number>();
    let hasChanges = false;

    const todayWib = toWibDateStr(new Date());

    const mergeEntry = (
      bookId: string,
      candidatePage: number,
      candidateTotal: number,
      bookTitle?: string,
      ddcCode?: string,
      timestamp?: string,
      forceCompleted?: boolean,
      coverPath?: string | null,
      author?: string | null,
      cloudMeta?: Partial<BookReadingProgress>
    ) => {
      if (!bookId) return;
      const existing = activeMap[bookId] || this.getProgress(bookId, safeUser);
      const bestPage = Math.max(existing?.page || 0, Math.max(0, Number(candidatePage) || 0));
      if (bestPage < 1 && !forceCompleted) return;

      const resolvedTotal = Math.max(
        Number(candidateTotal) || 0,
        existing?.totalPages || 0,
        bestPage
      );
      const safeTotal = Math.max(1, resolvedTotal);
      const finalPage = forceCompleted && safeTotal > bestPage ? safeTotal : Math.max(1, bestPage);
      const ratio = finalPage / safeTotal;
      const progressPercent = Math.min(100, Math.max(1, Math.round(ratio * 100)));
      const isCompleted = Boolean(
        existing?.isCompleted ||
        forceCompleted ||
        (finalPage >= safeTotal && safeTotal > 0 && progressPercent >= 100)
      );

      const resolvedUpdatedAt = (() => {
        const t1 = existing?.updatedAt ? new Date(existing.updatedAt).getTime() : 0;
        const t2 = timestamp ? new Date(timestamp).getTime() : 0;
        if (t2 > t1 && timestamp) return timestamp;
        return existing?.updatedAt || timestamp || new Date().toISOString();
      })();

      const resolvedCompletedAt = isCompleted
        ? (existing?.completedAt || timestamp || resolvedUpdatedAt)
        : null;

      const mergedHighestPage = Math.max(
        existing?.highestPage || 0,
        cloudMeta?.highestPage || 0,
        finalPage
      );
      const mergedPrevDayBaseline = Math.max(
        existing?.previousDayRecordedDate === todayWib ? (existing.previousDayHighestPage || 0) : 0,
        cloudMeta?.previousDayRecordedDate === todayWib ? (cloudMeta.previousDayHighestPage || 0) : 0
      );
      const resolvedPrevDayDate =
        existing?.previousDayRecordedDate === todayWib || cloudMeta?.previousDayRecordedDate === todayWib
          ? todayWib
          : (existing?.previousDayRecordedDate || cloudMeta?.previousDayRecordedDate);
      const mergedTodayHighest = Math.max(
        existing?.previousDayRecordedDate === todayWib ? (existing.todayHighestPage || 0) : 0,
        cloudMeta?.previousDayRecordedDate === todayWib ? (cloudMeta.todayHighestPage || 0) : 0
      );

      const nextProg: BookReadingProgress = {
        bookId,
        bookTitle: bookTitle || existing?.bookTitle,
        ddcCode: ddcCode || existing?.ddcCode,
        coverPath: coverPath || existing?.coverPath || null,
        author: author || existing?.author || null,
        page: finalPage,
        highestPage: mergedHighestPage,
        ...(mergedPrevDayBaseline > 0 ? { previousDayHighestPage: mergedPrevDayBaseline } : {}),
        ...(resolvedPrevDayDate ? { previousDayRecordedDate: resolvedPrevDayDate } : {}),
        ...(mergedTodayHighest > 0 ? { todayHighestPage: mergedTodayHighest } : {}),
        totalPages: safeTotal,
        progressPercent,
        isCompleted,
        completedAt: resolvedCompletedAt,
        updatedAt: resolvedUpdatedAt
      };

      if (
        !existing ||
        existing.page !== nextProg.page ||
        existing.highestPage !== nextProg.highestPage ||
        existing.previousDayHighestPage !== nextProg.previousDayHighestPage ||
        existing.todayHighestPage !== nextProg.todayHighestPage ||
        existing.totalPages !== nextProg.totalPages ||
        existing.progressPercent !== nextProg.progressPercent ||
        existing.isCompleted !== nextProg.isCompleted ||
        (!existing.bookTitle && nextProg.bookTitle) ||
        (!existing.ddcCode && nextProg.ddcCode) ||
        (!existing.coverPath && nextProg.coverPath) ||
        (!existing.author && nextProg.author)
      ) {
        activeMap[bookId] = nextProg;
        try {
          localStorage.setItem(this.getStorageKey(bookId, safeUser), JSON.stringify(nextProg));
        } catch {}
        hasChanges = true;
      } else if (!activeMap[bookId]) {
        activeMap[bookId] = existing;
        hasChanges = true;
      }
    };

    // 1. Gabungkan dari Cloud Snapshot (Supabase Auth user_metadata jika tersedia)
    if (cloudProgressMap && typeof cloudProgressMap === 'object') {
      Object.values(cloudProgressMap).forEach((cp) => {
        if (cp && cp.bookId) {
          mergeEntry(
            cp.bookId,
            cp.page,
            cp.totalPages,
            cp.bookTitle,
            cp.ddcCode,
            cp.updatedAt || cp.completedAt || undefined,
            cp.isCompleted,
            cp.coverPath,
            cp.author,
            cp
          );
        }
      });
    }

    // 2. Gabungkan dari baris reading_sessions
    sessionRows.forEach((row: any) => {
      if (!row?.book_id) return;
      const pages = Math.max(0, Number(row.pages_read) || 0);
      const bookTotal = Number(row.book?.page_count) || 0;
      const isDone = Boolean(row.is_completed || (bookTotal > 0 && pages >= bookTotal));
      if (pages > 0 || isDone) {
        mergeEntry(
          row.book_id,
          pages,
          bookTotal,
          row.book?.title,
          row.book?.ddc_number ? String(row.book.ddc_number) : undefined,
          row.created_at,
          isDone,
          row.book?.cover_path || null,
          row.book?.author || null
        );
      }
    });

    // 3. Gabungkan dari baris my_library
    libraryRows.forEach((row: any) => {
      if (!row?.book_id) return;
      const libPage = Math.max(0, Number(row.last_read_page) || 0);
      remoteLibraryPages.set(row.book_id, Math.max(remoteLibraryPages.get(row.book_id) || 0, libPage));
      const bookTotal = Number(row.book?.page_count) || 0;
      const isDone = Boolean(bookTotal > 0 && libPage >= bookTotal);
      if (libPage > 0 || activeMap[row.book_id]) {
        mergeEntry(
          row.book_id,
          libPage,
          bookTotal,
          row.book?.title,
          row.book?.ddc_number ? String(row.book.ddc_number) : undefined,
          row.last_read_at || row.added_at,
          isDone,
          row.book?.cover_path || null,
          row.book?.author || null
        );
      }
    });

    if (hasChanges) {
      try {
        localStorage.setItem(listKey, JSON.stringify(activeMap));
        if (typeof window !== 'undefined') {
          window.dispatchEvent(new CustomEvent('maktabah:reading_progress_updated', {
            detail: activeMap
          }));
        }
      } catch {}
    }

    // Identifikasi progres lokal yang belum tersinkron ke tabel my_library di Supabase
    const unsyncedToLibrary: BookReadingProgress[] = [];
    Object.values(activeMap).forEach((prog) => {
      const remotePage = remoteLibraryPages.get(prog.bookId) || 0;
      if (prog.page > remotePage) {
        unsyncedToLibrary.push(prog);
      }
    });

    return { mergedProgress: activeMap, unsyncedToLibrary };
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
   * Menghapus catatan progres untuk buku-buku yang sudah dihapus/tidak lagi terbit di katalog
   * berdasarkan daftar validBookIds terverifikasi dari Supabase.
   */
  pruneDeletedBooks(userId: string, validBookIds: Set<string>): string[] {
    if (!userId || userId === 'guest') return [];
    const safeUser = userId.trim();
    const removedIds: string[] = [];

    try {
      const listKey = `${ACTIVE_READINGS_KEY}_${safeUser}`;
      const raw = localStorage.getItem(listKey);
      if (raw) {
        const activeMap: Record<string, BookReadingProgress> = JSON.parse(raw);
        let changed = false;

        Object.keys(activeMap).forEach((bookId) => {
          if (!validBookIds.has(bookId)) {
            delete activeMap[bookId];
            removedIds.push(bookId);
            changed = true;
            try {
              localStorage.removeItem(this.getStorageKey(bookId, safeUser));
            } catch {}
          }
        });

        if (changed) {
          localStorage.setItem(listKey, JSON.stringify(activeMap));
          if (typeof window !== 'undefined') {
            window.dispatchEvent(new CustomEvent('maktabah:reading_progress_updated', {
              detail: activeMap
            }));
          }
        }
      }
    } catch {}

    return removedIds;
  },

  /**
   * Menghapus rekaman progres suatu buku dari seluruh profil lokal di perangkat ini saat buku dihapus pustakawan
   */
  clearBookAcrossAllUsers(bookId: string): void {
    if (!bookId || typeof localStorage === 'undefined') return;
    try {
      const keysToCheck: string[] = [];
      for (let i = 0; i < localStorage.length; i++) {
        const k = localStorage.key(i);
        if (k) keysToCheck.push(k);
      }

      let changed = false;
      for (const key of keysToCheck) {
        if (key.startsWith(`${STORAGE_PREFIX}_`) && key.endsWith(`_${bookId}`)) {
          localStorage.removeItem(key);
          changed = true;
        } else if (key.startsWith(`${ACTIVE_READINGS_KEY}_`)) {
          try {
            const raw = localStorage.getItem(key);
            if (raw) {
              const map = JSON.parse(raw);
              if (map && typeof map === 'object' && bookId in map) {
                delete map[bookId];
                localStorage.setItem(key, JSON.stringify(map));
                changed = true;
              }
            }
          } catch {}
        }
      }

      if (changed && typeof window !== 'undefined') {
        window.dispatchEvent(new CustomEvent('maktabah:reading_progress_updated', {
          detail: { deletedBookId: bookId }
        }));
      }
    } catch {}
  },

  /**
   * Sinkronisasi ke database Supabase (tabel my_library) menggunakan UPSERT
   * agar progres halaman terakhir tetap tersimpan lintas perangkat walaupun buku belum ditambahkan manual ke koleksi.
   */
  async syncToSupabase(userId: string, bookId: string, page: number): Promise<void> {
    if (!userId || !bookId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') return;
    const nowIso = new Date().toISOString();
    const supabase = getSupabaseClient();

    if (!supabase || !isNetworkOnline()) {
      offlineSyncService.enqueueOfflineMutation(userId, {
        type: 'reading_progress',
        bookId,
        lastReadPage: page,
        lastReadAt: nowIso
      });
      return;
    }

    try {
      const { error } = await supabase
        .from('my_library')
        .upsert({
          user_id: userId,
          book_id: bookId,
          last_read_page: page,
          last_read_at: nowIso
        }, {
          onConflict: 'user_id,book_id'
        });
      if (error) {
        offlineSyncService.enqueueOfflineMutation(userId, {
          type: 'reading_progress',
          bookId,
          lastReadPage: page,
          lastReadAt: nowIso
        });
      }
    } catch {
      offlineSyncService.enqueueOfflineMutation(userId, {
        type: 'reading_progress',
        bookId,
        lastReadPage: page,
        lastReadAt: nowIso
      });
    }
  }
};
