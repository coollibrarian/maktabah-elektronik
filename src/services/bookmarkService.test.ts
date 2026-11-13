import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  bookmarkService,
  MAX_BOOKMARK_LABEL_LENGTH,
  sanitizeBookmarkLabel,
  sortBookmarksByPage
} from './bookmarkService';
import { BookBookmark } from '../types/database';

function createMockLocalStorage() {
  const store = new Map<string, string>();
  return {
    get length() {
      return store.size;
    },
    key(index: number) {
      return Array.from(store.keys())[index] ?? null;
    },
    getItem(key: string) {
      return store.get(key) ?? null;
    },
    setItem(key: string, value: string) {
      store.set(key, String(value));
    },
    removeItem(key: string) {
      store.delete(key);
    },
    clear() {
      store.clear();
    }
  };
}

test('sanitizeBookmarkLabel: collapses whitespace and enforces 160-char ceiling', () => {
  assert.equal(sanitizeBookmarkLabel('  Dalil   Bab   3  '), 'Dalil Bab 3');
  const longText = 'a'.repeat(210);
  assert.equal(sanitizeBookmarkLabel(longText).length, MAX_BOOKMARK_LABEL_LENGTH);
  assert.equal(sanitizeBookmarkLabel(null), '');
});

test('sortBookmarksByPage: orders bookmarks ascending by page_number without mutating input', () => {
  const input: BookBookmark[] = [
    { id: '2', user_id: 'u1', book_id: 'b1', page_number: 45, label: 'Bab 4', created_at: '', updated_at: '' },
    { id: '1', user_id: 'u1', book_id: 'b1', page_number: 12, label: 'Bab 1', created_at: '', updated_at: '' },
  ];
  const sorted = sortBookmarksByPage(input);
  assert.deepEqual(sorted.map((b) => b.page_number), [12, 45]);
  assert.deepEqual(input.map((b) => b.page_number), [45, 12]);
});

test('bookmarkService: upsert, list, delete, and clearLocalBookmarkCache isolate per user and book', async () => {
  const prevStorage = (globalThis as any).localStorage;
  (globalThis as any).localStorage = createMockLocalStorage();

  try {
    const userA = '11111111-1111-1111-1111-111111111111';
    const userB = '22222222-2222-2222-2222-222222222222';
    const bookId = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa';

    await bookmarkService.upsertBookmark(bookId, 24, 'Pasal Faraidh', userA);
    await bookmarkService.upsertBookmark(bookId, 5, 'Muqaddimah', userA);
    await bookmarkService.upsertBookmark(bookId, 5, 'Muqaddimah Penting', userA);
    await bookmarkService.upsertBookmark(bookId, 10, 'Catatan User B', userB);

    const listA = await bookmarkService.listBookmarks(bookId, userA);
    assert.deepEqual(
      listA.bookmarks.map((b) => [b.page_number, b.label]),
      [
        [5, 'Muqaddimah Penting'],
        [24, 'Pasal Faraidh']
      ]
    );

    const listB = await bookmarkService.listBookmarks(bookId, userB);
    assert.deepEqual(listB.bookmarks.map((b) => b.page_number), [10]);

    const afterDelete = await bookmarkService.deleteBookmark(bookId, 5, userA);
    assert.deepEqual(afterDelete.bookmarks.map((b) => b.page_number), [24]);

    // Logout userA membersihkan cache miliknya saja tanpa menghapus milik userB
    bookmarkService.clearLocalBookmarkCache(userA);
    const listAAfterSignOut = await bookmarkService.listBookmarks(bookId, userA);
    const listBAfterSignOut = await bookmarkService.listBookmarks(bookId, userB);
    assert.equal(listAAfterSignOut.bookmarks.length, 0);
    assert.equal(listBAfterSignOut.bookmarks.length, 1);
  } finally {
    if (prevStorage === undefined) {
      delete (globalThis as any).localStorage;
    } else {
      (globalThis as any).localStorage = prevStorage;
    }
  }
});
