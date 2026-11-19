/**
 * Maktabah Elektronik — Offline Sync Queue Service
 *
 * Menyimpan antrean mutasi lokal secara persisten saat pemustaka membaca dalam mode offline
 * (progres halaman terakhir, sesi durasi baca, serta tambah/hapus bookmark) dan menyinkronkannya
 * secara otomatis ke Supabase segera setelah perangkat kembali online.
 */

import { getSupabaseClient } from '../lib/supabase';
import { isNetworkOnline } from '../lib/platform/runtime';
import { readingStreakService } from './readingStreakService';

export const OFFLINE_SYNC_UPDATED_EVENT = 'maktabah:offline_sync_updated';

const QUEUE_STORAGE_PREFIX = 'maktabah_offline_sync_queue_v1_';
const MAX_RETRY_COUNT = 10;

export type OfflineMutation =
  | {
      type: 'reading_progress';
      bookId: string;
      lastReadPage: number;
      lastReadAt: string;
    }
  | {
      type: 'reading_session';
      bookId: string;
      pagesRead: number;
      durationMinutes: number;
      durationSeconds: number;
      isCompleted: boolean;
      createdAt: string;
    }
  | {
      type: 'bookmark_upsert';
      bookId: string;
      pageNumber: number;
      label: string | null;
      updatedAt: string;
    }
  | {
      type: 'bookmark_delete';
      bookId: string;
      pageNumber: number;
    };

export type QueuedOfflineMutation = OfflineMutation & {
  id: string;
  enqueuedAt: number;
  retryCount: number;
  lastError?: string | null;
};

export interface OfflineSyncExecutors {
  syncReadingProgress: (userId: string, item: Extract<OfflineMutation, { type: 'reading_progress' }>) => Promise<void>;
  syncReadingSession: (userId: string, item: Extract<OfflineMutation, { type: 'reading_session' }>) => Promise<void>;
  syncBookmarkUpsert: (userId: string, item: Extract<OfflineMutation, { type: 'bookmark_upsert' }>) => Promise<void>;
  syncBookmarkDelete: (userId: string, item: Extract<OfflineMutation, { type: 'bookmark_delete' }>) => Promise<void>;
  afterReadingSynced?: (userId: string) => Promise<void>;
}

export interface OfflineFlushSummary {
  processed: number;
  synced: number;
  failed: number;
  remaining: number;
}

const memoryQueueStore = new Map<string, string>();
const flushingUsers = new Set<string>();

function createQueueId(): string {
  if (typeof globalThis !== 'undefined' && globalThis.crypto?.randomUUID) {
    return globalThis.crypto.randomUUID();
  }
  return `q_${Date.now()}_${Math.random().toString(36).slice(2, 10)}`;
}

function getQueueKey(userId: string): string {
  return `${QUEUE_STORAGE_PREFIX}${userId.trim()}`;
}

function readQueue(userId: string): QueuedOfflineMutation[] {
  if (!userId || userId === 'guest') return [];
  const key = getQueueKey(userId);
  let raw: string | null = null;
  try {
    if (typeof localStorage !== 'undefined') {
      raw = localStorage.getItem(key);
    } else {
      raw = memoryQueueStore.get(key) ?? null;
    }
  } catch {
    raw = memoryQueueStore.get(key) ?? null;
  }

  if (!raw) return [];
  try {
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed : [];
  } catch {
    return [];
  }
}

function writeQueue(userId: string, items: QueuedOfflineMutation[]): void {
  if (!userId || userId === 'guest') return;
  const key = getQueueKey(userId);
  const serialized = JSON.stringify(items);
  memoryQueueStore.set(key, serialized);
  try {
    if (typeof localStorage !== 'undefined') {
      localStorage.setItem(key, serialized);
    }
  } catch {}
  emitSyncUpdated(userId, items.length);
}

function emitSyncUpdated(userId?: string, pendingCount?: number): void {
  if (typeof window !== 'undefined') {
    window.dispatchEvent(
      new CustomEvent(OFFLINE_SYNC_UPDATED_EVENT, {
        detail: {
          userId: userId || null,
          pendingCount: pendingCount ?? 0,
          timestamp: Date.now()
        }
      })
    );
  }
}

function createDefaultSupabaseExecutors(): OfflineSyncExecutors | null {
  const supabase = getSupabaseClient();
  if (!supabase) return null;

  return {
    async syncReadingProgress(userId, item) {
      const { error } = await supabase
        .from('my_library')
        .upsert(
          {
            user_id: userId,
            book_id: item.bookId,
            last_read_page: item.lastReadPage,
            last_read_at: item.lastReadAt
          },
          { onConflict: 'user_id,book_id' }
        );
      if (error) throw new Error(error.message);
    },

    async syncReadingSession(userId, item) {
      const { error } = await supabase.from('reading_sessions').insert({
        user_id: userId,
        book_id: item.bookId,
        pages_read: item.pagesRead,
        duration_minutes: item.durationMinutes,
        duration_seconds: item.durationSeconds,
        is_completed: item.isCompleted,
        created_at: item.createdAt
      });
      if (error) throw new Error(error.message);
    },

    async syncBookmarkUpsert(userId, item) {
      const { error } = await supabase
        .from('book_bookmarks')
        .upsert(
          {
            user_id: userId,
            book_id: item.bookId,
            page_number: Math.floor(item.pageNumber),
            label: item.label
          },
          { onConflict: 'user_id,book_id,page_number' }
        );
      if (error) throw new Error(error.message);
    },

    async syncBookmarkDelete(userId, item) {
      const { error } = await supabase
        .from('book_bookmarks')
        .delete()
        .eq('user_id', userId)
        .eq('book_id', item.bookId)
        .eq('page_number', item.pageNumber);
      if (error) throw new Error(error.message);
    },

    async afterReadingSynced(userId) {
      await readingStreakService.syncCloudLiteracySnapshot(userId).catch(() => {});
    }
  };
}

export const offlineSyncService = {
  /**
   * Menambahkan mutasi ke antrean sinkronisasi offline dengan deduplikasi cerdas:
   * - `reading_progress` untuk buku yang sama digabung (ambil halaman tertinggi & waktu terbaru).
   * - `bookmark_upsert` & `bookmark_delete` untuk (bookId, pageNumber) yang sama saling menggantikan.
   */
  enqueueOfflineMutation(userId: string, mutation: OfflineMutation): QueuedOfflineMutation[] {
    if (!userId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') {
      return [];
    }

    const queue = readQueue(userId);
    const now = Date.now();

    if (mutation.type === 'reading_progress') {
      const existingIdx = queue.findIndex(
        (item) => item.type === 'reading_progress' && item.bookId === mutation.bookId
      );
      if (existingIdx >= 0) {
        const prev = queue[existingIdx] as Extract<QueuedOfflineMutation, { type: 'reading_progress' }>;
        queue[existingIdx] = {
          ...prev,
          lastReadPage: Math.max(prev.lastReadPage, mutation.lastReadPage),
          lastReadAt:
            new Date(mutation.lastReadAt).getTime() >= new Date(prev.lastReadAt).getTime()
              ? mutation.lastReadAt
              : prev.lastReadAt,
          enqueuedAt: now
        };
        writeQueue(userId, queue);
        return queue;
      }
    } else if (mutation.type === 'bookmark_upsert' || mutation.type === 'bookmark_delete') {
      const filtered = queue.filter(
        (item) =>
          !(
            (item.type === 'bookmark_upsert' || item.type === 'bookmark_delete') &&
            item.bookId === mutation.bookId &&
            item.pageNumber === mutation.pageNumber
          )
      );
      filtered.push({
        ...mutation,
        id: createQueueId(),
        enqueuedAt: now,
        retryCount: 0,
        lastError: null
      });
      writeQueue(userId, filtered);
      return filtered;
    }

    queue.push({
      ...mutation,
      id: createQueueId(),
      enqueuedAt: now,
      retryCount: 0,
      lastError: null
    });
    writeQueue(userId, queue);
    return queue;
  },

  getPendingSyncItems(userId?: string | null): QueuedOfflineMutation[] {
    if (!userId || userId === 'guest') return [];
    return readQueue(userId);
  },

  getPendingSyncCount(userId?: string | null): number {
    return this.getPendingSyncItems(userId).length;
  },

  /**
   * Mengirim seluruh antrean tertunda ke Supabase secara berurutan (FIFO).
   * Item yang sukses langsung dihapus; item yang gagal sementara tetap dipertahankan untuk dicoba ulang.
   */
  async flushOfflineSyncQueue(
    userId: string,
    customExecutors?: OfflineSyncExecutors
  ): Promise<OfflineFlushSummary> {
    if (!userId || userId === 'guest' || userId === 'default_user' || userId === 'demo_user') {
      return { processed: 0, synced: 0, failed: 0, remaining: 0 };
    }

    if (!customExecutors && !isNetworkOnline()) {
      const remaining = readQueue(userId).length;
      return { processed: 0, synced: 0, failed: 0, remaining };
    }

    if (flushingUsers.has(userId)) {
      const remaining = readQueue(userId).length;
      return { processed: 0, synced: 0, failed: 0, remaining };
    }

    const executors = customExecutors || createDefaultSupabaseExecutors();
    if (!executors) {
      const remaining = readQueue(userId).length;
      return { processed: 0, synced: 0, failed: 0, remaining };
    }

    const currentQueue = readQueue(userId);
    if (currentQueue.length === 0) {
      return { processed: 0, synced: 0, failed: 0, remaining: 0 };
    }

    flushingUsers.add(userId);
    let synced = 0;
    let failed = 0;
    let anyReadingSynced = false;
    const remainingItems: QueuedOfflineMutation[] = [];

    try {
      for (const item of currentQueue) {
        try {
          if (item.type === 'reading_progress') {
            await executors.syncReadingProgress(userId, item);
            anyReadingSynced = true;
          } else if (item.type === 'reading_session') {
            await executors.syncReadingSession(userId, item);
            anyReadingSynced = true;
          } else if (item.type === 'bookmark_upsert') {
            await executors.syncBookmarkUpsert(userId, item);
          } else if (item.type === 'bookmark_delete') {
            await executors.syncBookmarkDelete(userId, item);
          }
          synced += 1;
        } catch (err) {
          failed += 1;
          const nextRetry = (item.retryCount || 0) + 1;
          if (nextRetry <= MAX_RETRY_COUNT) {
            remainingItems.push({
              ...item,
              retryCount: nextRetry,
              lastError: err instanceof Error ? err.message : 'Gagal menyinkronkan item.'
            });
          }
        }
      }

      // Gabungkan item baru yang mungkin masuk saat flush sedang berjalan
      const latestQueue = readQueue(userId);
      const processedIds = new Set(currentQueue.map((i) => i.id));
      const newlyArrived = latestQueue.filter((i) => !processedIds.has(i.id));
      const finalQueue = [...remainingItems, ...newlyArrived];
      writeQueue(userId, finalQueue);

      if (anyReadingSynced && executors.afterReadingSynced) {
        await executors.afterReadingSynced(userId).catch(() => {});
      }

      return {
        processed: currentQueue.length,
        synced,
        failed,
        remaining: finalQueue.length
      };
    } finally {
      flushingUsers.delete(userId);
    }
  },

  clearOfflineSyncQueue(userId: string): void {
    if (!userId) return;
    const key = getQueueKey(userId);
    memoryQueueStore.delete(key);
    try {
      if (typeof localStorage !== 'undefined') {
        localStorage.removeItem(key);
      }
    } catch {}
    emitSyncUpdated(userId, 0);
  },

  clearAllOfflineSyncQueues(): void {
    memoryQueueStore.clear();
    try {
      if (typeof localStorage !== 'undefined') {
        const keysToRemove: string[] = [];
        for (let i = 0; i < localStorage.length; i++) {
          const k = localStorage.key(i);
          if (k && k.startsWith(QUEUE_STORAGE_PREFIX)) {
            keysToRemove.push(k);
          }
        }
        keysToRemove.forEach((k) => localStorage.removeItem(k));
      }
    } catch {}
    emitSyncUpdated(undefined, 0);
  }
};
