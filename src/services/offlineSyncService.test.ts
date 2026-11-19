import { describe, it, beforeEach } from 'node:test';
import assert from 'node:assert/strict';
import {
  OfflineSyncExecutors,
  offlineSyncService
} from './offlineSyncService';

describe('Offline Sync Queue Service', () => {
  const userId = 'member-sync-01';

  beforeEach(() => {
    offlineSyncService.clearAllOfflineSyncQueues();
  });

  it('menggabungkan (deduplikasi) beberapa pembaruan reading_progress untuk buku yang sama', () => {
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'reading_progress',
      bookId: 'book-1',
      lastReadPage: 12,
      lastReadAt: '2026-10-30T10:00:00.000Z'
    });
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'reading_progress',
      bookId: 'book-1',
      lastReadPage: 27,
      lastReadAt: '2026-10-30T10:05:00.000Z'
    });
    // Halaman lebih rendah tidak menurunkan halaman tertinggi yang sudah dicapai
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'reading_progress',
      bookId: 'book-1',
      lastReadPage: 18,
      lastReadAt: '2026-10-30T10:06:00.000Z'
    });

    const items = offlineSyncService.getPendingSyncItems(userId);
    assert.equal(items.length, 1);
    assert.equal(items[0].type, 'reading_progress');
    if (items[0].type === 'reading_progress') {
      assert.equal(items[0].lastReadPage, 27);
    }
  });

  it('mengganti bookmark_upsert dengan bookmark_delete untuk halaman yang sama secara bersih', () => {
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'bookmark_upsert',
      bookId: 'book-2',
      pageNumber: 44,
      label: 'Bab Fiqh',
      updatedAt: '2026-10-30T11:00:00.000Z'
    });
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'bookmark_delete',
      bookId: 'book-2',
      pageNumber: 44
    });

    const items = offlineSyncService.getPendingSyncItems(userId);
    assert.equal(items.length, 1);
    assert.equal(items[0].type, 'bookmark_delete');
  });

  it('menjalankan flush antrean berurutan, menghapus yang sukses, dan mempertahankan yang gagal untuk retry', async () => {
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'reading_progress',
      bookId: 'book-1',
      lastReadPage: 55,
      lastReadAt: '2026-10-30T12:00:00.000Z'
    });
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'reading_session',
      bookId: 'book-1',
      pagesRead: 10,
      durationMinutes: 5,
      durationSeconds: 300,
      isCompleted: false,
      createdAt: '2026-10-30T12:05:00.000Z'
    });
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'bookmark_upsert',
      bookId: 'book-1',
      pageNumber: 55,
      label: 'Catatan Penting',
      updatedAt: '2026-10-30T12:06:00.000Z'
    });

    const executed: string[] = [];
    let snapshotSynced = false;

    const executors: OfflineSyncExecutors = {
      async syncReadingProgress(_uid, item) {
        executed.push(`progress:${item.bookId}:${item.lastReadPage}`);
      },
      async syncReadingSession() {
        executed.push('session:fail');
        throw new Error('Temporary network timeout');
      },
      async syncBookmarkUpsert(_uid, item) {
        executed.push(`bookmark:${item.bookId}:${item.pageNumber}`);
      },
      async syncBookmarkDelete() {
        executed.push('bookmark_delete');
      },
      async afterReadingSynced() {
        snapshotSynced = true;
      }
    };

    const summary = await offlineSyncService.flushOfflineSyncQueue(userId, executors);
    assert.equal(summary.processed, 3);
    assert.equal(summary.synced, 2);
    assert.equal(summary.failed, 1);
    assert.equal(summary.remaining, 1);
    assert.equal(snapshotSynced, true);
    assert.deepEqual(executed, ['progress:book-1:55', 'session:fail', 'bookmark:book-1:55']);

    const remaining = offlineSyncService.getPendingSyncItems(userId);
    assert.equal(remaining.length, 1);
    assert.equal(remaining[0].type, 'reading_session');
    assert.equal(remaining[0].retryCount, 1);
  });

  it('mengosongkan seluruh antrean saat clearOfflineSyncQueue dipanggil (Logout)', () => {
    offlineSyncService.enqueueOfflineMutation(userId, {
      type: 'bookmark_upsert',
      bookId: 'book-9',
      pageNumber: 3,
      label: null,
      updatedAt: '2026-10-30T12:10:00.000Z'
    });
    assert.equal(offlineSyncService.getPendingSyncCount(userId), 1);

    offlineSyncService.clearOfflineSyncQueue(userId);
    assert.equal(offlineSyncService.getPendingSyncCount(userId), 0);
  });
});
