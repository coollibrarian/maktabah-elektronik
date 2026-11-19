/**
 * Maktabah Elektronik — Layanan Bookmark Multi-Halaman
 * Mengelola penanda halaman multi-titik beserta catatan singkat pemustaka
 * dengan penyimpanan utama Supabase PostgreSQL (RLS per user_id) dan cache UI sementara.
 */

import { getSupabaseClient } from '../lib/supabase';
import { BookBookmark } from '../types/database';
import { offlineSyncService } from './offlineSyncService';
import { isNetworkOnline } from '../lib/platform/runtime';

const LOCAL_BOOKMARK_PREFIX = 'maktabah_book_bookmarks';
export const MAX_BOOKMARK_LABEL_LENGTH = 160;

export interface BookmarkListResult {
  bookmarks: BookBookmark[];
  syncedWithCloud: boolean;
  error?: string;
}

export interface BookmarkMutationResult {
  bookmark?: BookBookmark;
  bookmarks: BookBookmark[];
  syncedWithCloud: boolean;
  error?: string;
}

function isCloudEligibleUser(userId?: string | null): userId is string {
  if (!userId) return false;
  const trimmed = userId.trim();
  return Boolean(trimmed && trimmed !== 'guest' && trimmed !== 'default_user' && trimmed !== 'demo_user');
}

export function sanitizeBookmarkLabel(label?: string | null): string {
  return (label || '').replace(/\s+/g, ' ').trim().slice(0, MAX_BOOKMARK_LABEL_LENGTH);
}

export function sortBookmarksByPage(items: BookBookmark[]): BookBookmark[] {
  return [...items].sort((a, b) => a.page_number - b.page_number);
}

function getStorageKey(userId: string, bookId: string): string {
  return `${LOCAL_BOOKMARK_PREFIX}_${userId.trim()}_${bookId.trim()}`;
}

function readLocalBookmarks(userId: string, bookId: string): BookBookmark[] {
  if (typeof localStorage === 'undefined') return [];
  try {
    const raw = localStorage.getItem(getStorageKey(userId, bookId));
    if (!raw) return [];
    const parsed = JSON.parse(raw);
    if (!Array.isArray(parsed)) return [];
    return sortBookmarksByPage(parsed);
  } catch {
    return [];
  }
}

function writeLocalBookmarks(userId: string, bookId: string, items: BookBookmark[]): void {
  if (typeof localStorage === 'undefined') return;
  try {
    localStorage.setItem(getStorageKey(userId, bookId), JSON.stringify(sortBookmarksByPage(items)));
  } catch {
    // Abaikan kuota penuh pada fallback UI cache
  }
}

export const bookmarkService = {
  /**
   * Mengambil seluruh bookmark milik pengguna untuk satu naskah buku (urut nomor halaman).
   */
  async listBookmarks(bookId: string, userId?: string | null): Promise<BookmarkListResult> {
    if (!bookId || !isCloudEligibleUser(userId)) {
      return { bookmarks: [], syncedWithCloud: false };
    }

    const cached = readLocalBookmarks(userId, bookId);
    const supabase = getSupabaseClient();
    if (!supabase) {
      return { bookmarks: cached, syncedWithCloud: false };
    }

    try {
      const { data, error } = await supabase
        .from('book_bookmarks')
        .select('id, user_id, book_id, page_number, label, created_at, updated_at')
        .eq('user_id', userId)
        .eq('book_id', bookId)
        .order('page_number', { ascending: true });

      if (error) {
        return {
          bookmarks: cached,
          syncedWithCloud: false,
          error: error.message
        };
      }

      const sorted = sortBookmarksByPage((data || []) as BookBookmark[]);
      writeLocalBookmarks(userId, bookId, sorted);
      return { bookmarks: sorted, syncedWithCloud: true };
    } catch (err) {
      return {
        bookmarks: cached,
        syncedWithCloud: false,
        error: err instanceof Error ? err.message : 'Gagal memuat bookmark'
      };
    }
  },

  /**
   * Menambah atau memperbarui bookmark untuk nomor halaman tertentu pada buku.
   */
  async upsertBookmark(
    bookId: string,
    pageNumber: number,
    label: string,
    userId?: string | null
  ): Promise<BookmarkMutationResult> {
    if (!bookId || pageNumber < 1 || !isCloudEligibleUser(userId)) {
      return {
        bookmarks: [],
        syncedWithCloud: false,
        error: 'Sesi pengguna tidak valid untuk menyimpan bookmark.'
      };
    }

    const cleanLabel = sanitizeBookmarkLabel(label);
    const nowIso = new Date().toISOString();
    const existingList = readLocalBookmarks(userId, bookId);
    const existingItem = existingList.find((b) => b.page_number === pageNumber);

    const optimisticItem: BookBookmark = {
      id: existingItem?.id || `local-${userId}-${bookId}-${pageNumber}`,
      user_id: userId,
      book_id: bookId,
      page_number: Math.floor(pageNumber),
      label: cleanLabel,
      created_at: existingItem?.created_at || nowIso,
      updated_at: nowIso
    };

    const nextLocal = sortBookmarksByPage([
      ...existingList.filter((b) => b.page_number !== pageNumber),
      optimisticItem
    ]);
    writeLocalBookmarks(userId, bookId, nextLocal);

    const supabase = getSupabaseClient();
    if (!supabase || !isNetworkOnline()) {
      offlineSyncService.enqueueOfflineMutation(userId, {
        type: 'bookmark_upsert',
        bookId,
        pageNumber: Math.floor(pageNumber),
        label: cleanLabel,
        updatedAt: nowIso
      });
      return { bookmark: optimisticItem, bookmarks: nextLocal, syncedWithCloud: false };
    }

    try {
      const { data, error } = await supabase
        .from('book_bookmarks')
        .upsert(
          {
            user_id: userId,
            book_id: bookId,
            page_number: Math.floor(pageNumber),
            label: cleanLabel
          },
          { onConflict: 'user_id,book_id,page_number' }
        )
        .select('id, user_id, book_id, page_number, label, created_at, updated_at')
        .single();

      if (error || !data) {
        offlineSyncService.enqueueOfflineMutation(userId, {
          type: 'bookmark_upsert',
          bookId,
          pageNumber: Math.floor(pageNumber),
          label: cleanLabel,
          updatedAt: nowIso
        });
        return {
          bookmark: optimisticItem,
          bookmarks: nextLocal,
          syncedWithCloud: false,
          error: error?.message
        };
      }

      const saved = data as BookBookmark;
      const merged = sortBookmarksByPage([
        ...existingList.filter((b) => b.page_number !== pageNumber),
        saved
      ]);
      writeLocalBookmarks(userId, bookId, merged);
      return { bookmark: saved, bookmarks: merged, syncedWithCloud: true };
    } catch (err) {
      offlineSyncService.enqueueOfflineMutation(userId, {
        type: 'bookmark_upsert',
        bookId,
        pageNumber: Math.floor(pageNumber),
        label: cleanLabel,
        updatedAt: nowIso
      });
      return {
        bookmark: optimisticItem,
        bookmarks: nextLocal,
        syncedWithCloud: false,
        error: err instanceof Error ? err.message : 'Gagal menyinkronkan bookmark'
      };
    }
  },

  /**
   * Menghapus bookmark pada nomor halaman tertentu.
   */
  async deleteBookmark(
    bookId: string,
    pageNumber: number,
    userId?: string | null
  ): Promise<BookmarkMutationResult> {
    if (!bookId || pageNumber < 1 || !isCloudEligibleUser(userId)) {
      return { bookmarks: [], syncedWithCloud: false };
    }

    const existingList = readLocalBookmarks(userId, bookId);
    const nextLocal = sortBookmarksByPage(existingList.filter((b) => b.page_number !== pageNumber));
    writeLocalBookmarks(userId, bookId, nextLocal);

    const supabase = getSupabaseClient();
    if (!supabase || !isNetworkOnline()) {
      offlineSyncService.enqueueOfflineMutation(userId, {
        type: 'bookmark_delete',
        bookId,
        pageNumber: Math.floor(pageNumber)
      });
      return { bookmarks: nextLocal, syncedWithCloud: false };
    }

    try {
      const { error } = await supabase
        .from('book_bookmarks')
        .delete()
        .eq('user_id', userId)
        .eq('book_id', bookId)
        .eq('page_number', Math.floor(pageNumber));

      if (error) {
        offlineSyncService.enqueueOfflineMutation(userId, {
          type: 'bookmark_delete',
          bookId,
          pageNumber: Math.floor(pageNumber)
        });
        return {
          bookmarks: nextLocal,
          syncedWithCloud: false,
          error: error.message
        };
      }

      return { bookmarks: nextLocal, syncedWithCloud: true };
    } catch (err) {
      offlineSyncService.enqueueOfflineMutation(userId, {
        type: 'bookmark_delete',
        bookId,
        pageNumber: Math.floor(pageNumber)
      });
      return {
        bookmarks: nextLocal,
        syncedWithCloud: false,
        error: err instanceof Error ? err.message : 'Gagal menghapus bookmark dari server'
      };
    }
  },

  /**
   * Membersihkan seluruh cache UI bookmark saat logout atau sesi berakhir.
   */
  clearLocalBookmarkCache(userId?: string | null): void {
    if (typeof localStorage === 'undefined') return;
    try {
      const prefix = userId
        ? `${LOCAL_BOOKMARK_PREFIX}_${userId.trim()}_`
        : `${LOCAL_BOOKMARK_PREFIX}_`;
      const keysToRemove: string[] = [];
      for (let i = 0; i < localStorage.length; i++) {
        const key = localStorage.key(i);
        if (key && key.startsWith(prefix)) {
          keysToRemove.push(key);
        }
      }
      keysToRemove.forEach((k) => localStorage.removeItem(k));
    } catch {
      // Abaikan error storage
    }
  }
};
