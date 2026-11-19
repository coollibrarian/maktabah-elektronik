import test from 'node:test';
import assert from 'node:assert/strict';
import {
  buildBookCacheKey,
  makePageCacheKey,
  buildPdfDocumentInitParams,
  isCanvasPixelDataBlank,
  CACHE_RENDER_VERSION,
  buildPreloadPagePriorityQueue,
  saveCachedBookMeta,
  getCachedBookMeta,
  invalidateBookFlipbookCache,
  clearAllFlipbookCache,
  clearVolatileFlipbookRamCache,
  PDF_STREAM_CHUNK_SIZE_BYTES,
  DEFAULT_BACKGROUND_PRELOAD_PAGES,
  shouldSkipInitialPdfNetworkFetch
} from './flipbookPageCache';

test('flipbookPageCache: buildBookCacheKey normalizes storage path and binds to bookId', () => {
  const key1 = buildBookCacheKey('book-123', '/ebooks-private/book-123/book_170000.pdf');
  const key2 = buildBookCacheKey('book-123', 'book-123/book_170000.pdf');
  assert.equal(key1, 'book-123::book-123/book_170000.pdf');
  assert.equal(key1, key2);
  assert.equal(makePageCacheKey(key1, 5), 'book-123::book-123/book_170000.pdf:p:5');
});

test('flipbookPageCache: buildPdfDocumentInitParams includes wasmUrl, cMapUrl, and standardFontDataUrl for scanned PDFs', () => {
  const sampleBytes = new Uint8Array([37, 80, 68, 70]);
  const params = buildPdfDocumentInitParams(sampleBytes);

  assert.equal(params.data, sampleBytes);
  assert.ok(typeof params.wasmUrl === 'string' && params.wasmUrl.includes('/wasm/'), 'wasmUrl harus dikonfigurasi untuk JBIG2 & JPEG2000');
  assert.ok(typeof params.cMapUrl === 'string' && params.cMapUrl.includes('/cmaps/'));
  assert.ok(typeof params.standardFontDataUrl === 'string' && params.standardFontDataUrl.includes('/standard_fonts/'));
  assert.equal(params.useSystemFonts, true);
});

test('flipbookPageCache: isCanvasPixelDataBlank detects pure white/transparent vs rendered ink pixels', () => {
  // 100% putih (RGBA: 255, 255, 255, 255)
  const allWhite = [255, 255, 255, 255, 254, 254, 254, 255];
  assert.equal(isCanvasPixelDataBlank(allWhite), true);

  // Transparan penuh
  const allTransparent = [0, 0, 0, 0, 120, 120, 120, 0];
  assert.equal(isCanvasPixelDataBlank(allTransparent), true);

  // Memiliki piksel teks/gambar gelap (misal hitam/abu-abu/warna)
  const withInk = [255, 255, 255, 255, 42, 42, 42, 255];
  assert.equal(isCanvasPixelDataBlank(withInk), false);
});

test('flipbookPageCache: buildPreloadPagePriorityQueue prioritizes nearby pages and respects maxCount on 633-page books', () => {
  const alreadyCached = new Set<number>([1]);
  const queue = buildPreloadPagePriorityQueue(15, 5, alreadyCached, 50);

  // Halaman 5 belum di-cache sehingga harus berada di urutan pertama, diikuti halaman sekitar
  assert.equal(queue[0], 5);
  assert.ok(!queue.includes(1), 'Halaman 1 yang sudah di-cache tidak boleh masuk antrean ulang');
  assert.equal(queue.length, 14);

  const idxPage6 = queue.indexOf(6);
  const idxPage4 = queue.indexOf(4);
  const idxPage15 = queue.indexOf(15);
  assert.ok(idxPage6 < idxPage15);
  assert.ok(idxPage4 < idxPage15);

  // Uji pembatasan windowed preload untuk buku tebal 633 halaman
  const largeBookQueue = buildPreloadPagePriorityQueue(633, 2, new Set([1]), 20);
  assert.equal(largeBookQueue.length, 20);
  assert.equal(largeBookQueue[0], 2);
  assert.ok(largeBookQueue.includes(3));
});

test('flipbookPageCache: saveCachedBookMeta attaches CACHE_RENDER_VERSION and supports invalidation', async () => {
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
  assert.equal(fetched?.renderVersion, CACHE_RENDER_VERSION);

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

test('flipbookPageCache: buildPdfDocumentInitParams configures 256KB HTTP Range streaming for signed URLs', () => {
  const signedUrl = 'https://example.supabase.co/storage/v1/object/sign/ebooks-private/book-1/doc.pdf?token=abc';
  const params = buildPdfDocumentInitParams({ url: signedUrl });

  assert.equal(PDF_STREAM_CHUNK_SIZE_BYTES, 262144);
  assert.equal(params.url, signedUrl);
  assert.equal(params.rangeChunkSize, 262144);
  assert.equal(params.disableAutoFetch, true);
  assert.equal(params.disableRange, false);
  assert.equal(params.disableStream, false);
  assert.equal(params.withCredentials, false);
  assert.equal(params.data, undefined);

  assert.doesNotThrow(() => clearVolatileFlipbookRamCache());
});

test('flipbookPageCache: DEFAULT_BACKGROUND_PRELOAD_PAGES is 4 and shouldSkipInitialPdfNetworkFetch avoids network egress when target pages are cached', () => {
  assert.equal(DEFAULT_BACKGROUND_PRELOAD_PAGES, 4);

  const meta = {
    bookKey: 'book-1::book-1/doc.pdf',
    bookId: 'book-1',
    pdfPath: 'book-1/doc.pdf',
    totalPages: 120,
    pageWidth: 595,
    pageHeight: 842,
    updatedAt: Date.now()
  };

  // Tanpa metadata tidak boleh melewati fetch jaringan
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: null,
      cachedPages: new Set([1]),
      targetInitialPage: 1,
      viewMode: 'flipbook'
    }),
    false
  );

  // Mode standar selalu membutuhkan objek pdfDoc untuk render kanvas interaktif
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([1, 2, 3]),
      targetInitialPage: 1,
      viewMode: 'standard'
    }),
    false
  );

  // Halaman sampul (1) di mode flipbook: cukup halaman 1 tersedia di IndexedDB
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([1]),
      targetInitialPage: 1,
      viewMode: 'flipbook'
    }),
    true
  );

  // Mode satu halaman (mobile/single): cukup halaman target tersedia di IndexedDB
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([4]),
      targetInitialPage: 4,
      viewMode: 'single'
    }),
    true
  );

  // Spread genap+ganjil (halaman 4 & 5): harus lengkap kedua sisinya agar zero-egress aman
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([4]),
      targetInitialPage: 4,
      viewMode: 'flipbook'
    }),
    false
  );
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([4, 5]),
      targetInitialPage: 4,
      viewMode: 'flipbook'
    }),
    true
  );
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([4, 5]),
      targetInitialPage: 5,
      viewMode: 'flipbook'
    }),
    true
  );

  // Halaman terakhir genap (tidak punya pasangan kanan): cukup halaman terakhir saja
  assert.equal(
    shouldSkipInitialPdfNetworkFetch({
      cachedMeta: meta,
      cachedPages: new Set([120]),
      targetInitialPage: 120,
      viewMode: 'flipbook'
    }),
    true
  );
});

