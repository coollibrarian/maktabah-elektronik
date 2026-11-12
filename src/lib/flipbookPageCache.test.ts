import test from 'node:test';
import assert from 'node:assert/strict';
import {
  buildBookCacheKey,
  makePageCacheKey,
  buildPreloadPagePriorityQueue,
  saveCachedBookMeta,
  getCachedBookMeta,
  invalidateBookFlipbookCache,
  clearAllFlipbookCache
} from './flipbookPageCache';

test('flipbookPageCache: buildBookCacheKey normalizes storage path and binds to bookId', () => {
  const key1 = buildBookCacheKey('book-123', '/ebooks-private/book-123/book_170000.pdf');
  const key2 = buildBookCacheKey('book-123', 'book-123/book_170000.pdf');
  assert.equal(key1, 'book-123::book-123/book_170000.pdf');
  assert.equal(key1, key2);
  assert.equal(makePageCacheKey(key1, 5), 'book-123::book-123/book_170000.pdf:p:5');
});

test('flipbookPageCache: buildPreloadPagePriorityQueue prioritizes nearby pages first then remaining pages', () => {
  const alreadyCached = new Set<number>([1]);
  const queue = buildPreloadPagePriorityQueue(15, 5, alreadyCached);

  // Halaman 5 belum di-cache sehingga harus berada di urutan pertama, diikuti halaman sekitar (6, 4, 7, 3, dst.)
  assert.equal(queue[0], 5);
  assert.ok(!queue.includes(1), 'Halaman 1 yang sudah di-cache tidak boleh masuk antrean ulang');
  assert.equal(queue.length, 14);

  // Pastikan halaman 6 dan 4 diprioritaskan di awal antrean sebelum halaman jauh seperti 15
  const idxPage6 = queue.indexOf(6);
  const idxPage4 = queue.indexOf(4);
  const idxPage15 = queue.indexOf(15);
  assert.ok(idxPage6 < idxPage15);
  assert.ok(idxPage4 < idxPage15);
});

test('flipbookPageCache: saveCachedBookMeta, getCachedBookMeta, invalidateBookFlipbookCache, and clearAllFlipbookCache work in L1 memory', async () => {
  const bookKey = buildBookCacheKey('book-abc', 'book-abc/naskah.pdf');
  await saveCachedBookMeta({
    bookKey,
    bookId: 'book-abc',
    pdfPath: 'book-abc/naskah.pdf',
    totalPages: 42,
    pageWidth: 595,
    pageHeight: 842,
    updatedAt: Date.now()
  });

  const fetched = await getCachedBookMeta(bookKey);
  assert.ok(fetched);
  assert.equal(fetched?.totalPages, 42);
  assert.equal(fetched?.bookId, 'book-abc');

  await invalidateBookFlipbookCache('book-abc');
  const afterInvalidate = await getCachedBookMeta(bookKey);
  assert.equal(afterInvalidate, null);

  await saveCachedBookMeta({
    bookKey,
    bookId: 'book-abc',
    pdfPath: 'book-abc/naskah.pdf',
    totalPages: 10,
    pageWidth: 595,
    pageHeight: 842,
    updatedAt: Date.now()
  });
  await clearAllFlipbookCache();
  const afterClear = await getCachedBookMeta(bookKey);
  assert.equal(afterClear, null);
});
