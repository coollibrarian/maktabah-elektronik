import * as pdfjsLib from 'pdfjs-dist';

const DB_NAME = 'maktabah_flipbook_cache_v1';
const DB_VERSION = 1;
const STORE_META = 'book_meta';
const STORE_PAGES = 'book_pages';

export interface CachedBookMeta {
  bookKey: string;
  bookId: string;
  pdfPath: string;
  totalPages: number;
  pageWidth: number;
  pageHeight: number;
  updatedAt: number;
}

export interface CachedPageRecord {
  id: string; // `${bookKey}:p:${pageNum}`
  bookKey: string;
  pageNumber: number;
  blob: Blob;
  width: number;
  height: number;
  createdAt: number;
}

/**
 * L1 In-Memory Cache (RAM) untuk akses instan 0ms saat membalik halaman.
 * Menyimpan HTMLImageElement yang sudah ter-decode penuh di GPU/RAM.
 */
const memoryImageCache = new Map<string, HTMLImageElement>();
const memoryObjectUrls = new Map<string, string>();
const memoryMetaCache = new Map<string, CachedBookMeta>();

/**
 * Buat kunci unik berbasis ID buku + path PDF agar jika Pustakawan mengganti file PDF,
 * cache otomatis menggunakan versi file terbaru.
 */
export function buildBookCacheKey(bookId: string, pdfPath?: string | null): string {
  const cleanId = (bookId || 'unknown').trim();
  const cleanPath = (pdfPath || 'default').trim().replace(/^\/?(ebooks-private\/)?/, '');
  return `${cleanId}::${cleanPath}`;
}

export function makePageCacheKey(bookKey: string, pageNum: number): string {
  return `${bookKey}:p:${pageNum}`;
}

/**
 * Membuka koneksi IndexedDB (aman untuk semua browser modern, mobile WebView, dan lingkungan test Node)
 */
function openCacheDb(): Promise<IDBDatabase | null> {
  if (typeof window === 'undefined' || !('indexedDB' in window) || !window.indexedDB) {
    return Promise.resolve(null);
  }

  return new Promise((resolve) => {
    try {
      const req = window.indexedDB.open(DB_NAME, DB_VERSION);

      req.onupgradeneeded = () => {
        const db = req.result;
        if (!db.objectStoreNames.contains(STORE_META)) {
          db.createObjectStore(STORE_META, { keyPath: 'bookKey' });
        }
        if (!db.objectStoreNames.contains(STORE_PAGES)) {
          const pageStore = db.createObjectStore(STORE_PAGES, { keyPath: 'id' });
          pageStore.createIndex('by_bookKey', 'bookKey', { unique: false });
        }
      };

      req.onsuccess = () => resolve(req.result);
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

/**
 * Ambil metadata buku dari L1 RAM atau L2 IndexedDB
 */
export async function getCachedBookMeta(bookKey: string): Promise<CachedBookMeta | null> {
  const mem = memoryMetaCache.get(bookKey);
  if (mem) return mem;

  const db = await openCacheDb();
  if (!db) return null;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(STORE_META, 'readonly');
      const store = tx.objectStore(STORE_META);
      const req = store.get(bookKey);
      req.onsuccess = () => {
        const result = (req.result as CachedBookMeta) || null;
        if (result) memoryMetaCache.set(bookKey, result);
        resolve(result);
      };
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

/**
 * Simpan metadata buku ke L1 RAM dan L2 IndexedDB
 */
export async function saveCachedBookMeta(meta: CachedBookMeta): Promise<void> {
  memoryMetaCache.set(meta.bookKey, meta);
  const db = await openCacheDb();
  if (!db) return;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(STORE_META, 'readwrite');
      tx.objectStore(STORE_META).put(meta);
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

/**
 * Mengubah Blob gambar WebP menjadi HTMLImageElement yang sudah di-decode penuh di luar thread UI
 */
async function decodeBlobToImage(pageKey: string, blob: Blob): Promise<HTMLImageElement | null> {
  const existing = memoryImageCache.get(pageKey);
  if (existing) return existing;

  if (typeof window === 'undefined' || typeof Image === 'undefined' || typeof URL === 'undefined' || !URL.createObjectURL) {
    return null;
  }

  return new Promise((resolve) => {
    const url = URL.createObjectURL(blob);
    const img = new Image();
    img.decoding = 'async';

    img.onload = async () => {
      try {
        if ('decode' in img && typeof img.decode === 'function') {
          await img.decode().catch(() => {});
        }
      } catch {
        // Abaikan jika decode() sudah selesai saat onload
      }
      const prevUrl = memoryObjectUrls.get(pageKey);
      if (prevUrl && prevUrl !== url) {
        URL.revokeObjectURL(prevUrl);
      }
      memoryObjectUrls.set(pageKey, url);
      memoryImageCache.set(pageKey, img);
      resolve(img);
    };

    img.onerror = () => {
      URL.revokeObjectURL(url);
      resolve(null);
    };

    img.src = url;
  });
}

/**
 * Cek apakah halaman sudah tersedia secara sinkron di L1 RAM Cache (0ms)
 */
export function getMemoryCachedPageImage(bookKey: string, pageNumber: number): HTMLImageElement | null {
  return memoryImageCache.get(makePageCacheKey(bookKey, pageNumber)) || null;
}

/**
 * Ambil halaman yang sudah di-cache dari L1 RAM atau L2 IndexedDB
 */
export async function getCachedPageImage(bookKey: string, pageNumber: number): Promise<HTMLImageElement | null> {
  const pageKey = makePageCacheKey(bookKey, pageNumber);

  // 1. Cek L1 Memory Cache (0ms)
  const memImg = memoryImageCache.get(pageKey);
  if (memImg) return memImg;

  // 2. Cek L2 IndexedDB Cache
  const db = await openCacheDb();
  if (!db) return null;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(STORE_PAGES, 'readonly');
      const store = tx.objectStore(STORE_PAGES);
      const req = store.get(pageKey);

      req.onsuccess = async () => {
        const record = req.result as CachedPageRecord | undefined;
        if (!record || !record.blob) {
          resolve(null);
          return;
        }
        const img = await decodeBlobToImage(pageKey, record.blob);
        resolve(img);
      };

      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

/**
 * Cek daftar nomor halaman yang sudah tersimpan di L1 RAM atau L2 IndexedDB untuk suatu buku
 */
export async function getCachedPageNumbers(bookKey: string): Promise<Set<number>> {
  const cachedSet = new Set<number>();

  // Masukkan yang sudah ada di L1 RAM
  const prefix = `${bookKey}:p:`;
  for (const key of memoryImageCache.keys()) {
    if (key.startsWith(prefix)) {
      const num = Number(key.slice(prefix.length));
      if (!isNaN(num) && num >= 1) cachedSet.add(num);
    }
  }

  const db = await openCacheDb();
  if (!db) return cachedSet;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(STORE_PAGES, 'readonly');
      const store = tx.objectStore(STORE_PAGES);
      const index = store.index('by_bookKey');
      const req = index.getAll(IDBKeyRange.only(bookKey));

      req.onsuccess = () => {
        const rows = (req.result as CachedPageRecord[]) || [];
        for (const r of rows) {
          if (r.pageNumber >= 1) {
            cachedSet.add(r.pageNumber);
          }
        }
        resolve(cachedSet);
      };
      req.onerror = () => resolve(cachedSet);
    } catch {
      resolve(cachedSet);
    }
  });
}

/**
 * Susun urutan prioritas halaman untuk background pre-fetching:
 * Memprioritaskan halaman aktif & tetangga terdekat terlebih dahulu, lalu sisa halaman 1..totalPages.
 */
export function buildPreloadPagePriorityQueue(
  totalPages: number,
  startPage: number,
  alreadyCached: Set<number>
): number[] {
  const priorityOrder: number[] = [];
  const seen = new Set<number>(alreadyCached);

  const pushUnique = (p: number) => {
    if (p >= 1 && p <= totalPages && !seen.has(p)) {
      seen.add(p);
      priorityOrder.push(p);
    }
  };

  // Prioritas 1: Halaman di sekitar posisi baca saat ini (radius 6 halaman maju & mundur)
  for (let offset = 0; offset <= 6; offset++) {
    pushUnique(startPage + offset);
    pushUnique(startPage - offset);
  }

  // Prioritas 2: Seluruh halaman dari posisi baca ke depan hingga akhir buku
  for (let p = startPage + 7; p <= totalPages; p++) {
    pushUnique(p);
  }

  // Prioritas 3: Halaman awal buku yang mungkin dilewati saat lompat halaman
  for (let p = 1; p < startPage; p++) {
    pushUnique(p);
  }

  return priorityOrder;
}

/**
 * Render satu halaman PDF menjadi gambar WebP ringan (0.82 quality),
 * simpan ke IndexedDB & decode ke L1 RAM agar siap ditampilkan 0ms.
 */
export async function renderAndCachePdfPage(
  pdfDoc: any,
  bookKey: string,
  pageNumber: number,
  targetRenderWidth = 1080
): Promise<HTMLImageElement | null> {
  const pageKey = makePageCacheKey(bookKey, pageNumber);

  // Jika sudah ada di L1 atau L2, langsung kembalikan tanpa render PDF ulang
  const existing = await getCachedPageImage(bookKey, pageNumber);
  if (existing) return existing;

  if (typeof document === 'undefined') return null;

  try {
    const page = await pdfDoc.getPage(pageNumber);
    const baseViewport = page.getViewport({ scale: 1.0 });

    // Tentukan skala optimal agar huruf PDF tajam di layar HP & Desktop tetapi hemat memori
    const renderScale = Math.min(2.2, Math.max(1.35, targetRenderWidth / Math.max(1, baseViewport.width)));
    const viewport = page.getViewport({ scale: renderScale });

    const offCanvas = document.createElement('canvas');
    offCanvas.width = Math.floor(viewport.width);
    offCanvas.height = Math.floor(viewport.height);

    const ctx = offCanvas.getContext('2d', { alpha: false });
    if (!ctx) return null;

    ctx.fillStyle = '#FFFFFF';
    ctx.fillRect(0, 0, offCanvas.width, offCanvas.height);

    await page.render({
      canvasContext: ctx,
      canvas: offCanvas,
      viewport,
      background: '#ffffff'
    }).promise;

    const renderedWidth = offCanvas.width;
    const renderedHeight = offCanvas.height;

    // Konversi kanvas ke Blob WebP (dengan fallback ke JPEG jika browser lama tidak mendukung encode WebP)
    const blob: Blob | null = await new Promise((resolve) => {
      offCanvas.toBlob(
        (b) => {
          if (b) {
            resolve(b);
          } else {
            offCanvas.toBlob((fallbackBlob) => resolve(fallbackBlob), 'image/jpeg', 0.85);
          }
        },
        'image/webp',
        0.82
      );
    });

    // Bebaskan memori kanvas sementara segera
    offCanvas.width = 0;
    offCanvas.height = 0;

    if (!blob) return null;

    // Simpan ke IndexedDB secara asinkron
    const db = await openCacheDb();
    if (db) {
      try {
        const tx = db.transaction(STORE_PAGES, 'readwrite');
        const record: CachedPageRecord = {
          id: pageKey,
          bookKey,
          pageNumber,
          blob,
          width: renderedWidth,
          height: renderedHeight,
          createdAt: Date.now()
        };
        tx.objectStore(STORE_PAGES).put(record);
      } catch {
        // Abaikan jika kuota penyimpanan penuh
      }
    }

    // Decode ke HTMLImageElement di L1 RAM agar siap di-draw 0ms
    return await decodeBlobToImage(pageKey, blob);
  } catch (err) {
    console.warn(`Gagal melakukan pre-render halaman ${pageNumber}:`, err);
    return null;
  }
}

/**
 * Pre-warm halaman awal buku ke IndexedDB pada saat Pustakawan baru saja mengunggah berkas PDF
 */
export async function prewarmUploadedPdfPages(
  bookId: string,
  pdfPath: string,
  pdfFile: File,
  maxInitialPages = 6
): Promise<void> {
  if (typeof window === 'undefined') return;

  try {
    const bookKey = buildBookCacheKey(bookId, pdfPath);
    const arrayBuffer = await pdfFile.arrayBuffer();
    if (!arrayBuffer || arrayBuffer.byteLength === 0) return;

    const loadingTask = pdfjsLib.getDocument({
      data: new Uint8Array(arrayBuffer),
      cMapUrl: `https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/cmaps/`,
      cMapPacked: true,
      standardFontDataUrl: `https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/standard_fonts/`,
      isImageDecoderSupported: false,
      isOffscreenCanvasSupported: false,
    });

    const doc = await loadingTask.promise;
    let pageWidth = 595;
    let pageHeight = 842;

    try {
      const firstPage = await doc.getPage(1);
      const vp = firstPage.getViewport({ scale: 1.0 });
      if (vp.width > 0 && vp.height > 0) {
        pageWidth = vp.width;
        pageHeight = vp.height;
      }
    } catch {
      // Gunakan dimensi standar A4 jika gagal
    }

    await saveCachedBookMeta({
      bookKey,
      bookId,
      pdfPath,
      totalPages: doc.numPages,
      pageWidth,
      pageHeight,
      updatedAt: Date.now()
    });

    const pagesToWarm = Math.min(doc.numPages, maxInitialPages);
    for (let p = 1; p <= pagesToWarm; p++) {
      await renderAndCachePdfPage(doc, bookKey, p, 1080);
    }

    await (doc as unknown as { destroy?: () => Promise<void> }).destroy?.();
  } catch {
    // Jangan gagalkan alur upload utama jika pre-warm gagal
  }
}

/**
 * Hapus cache untuk satu buku tertentu (dipanggil saat buku dihapus atau PDF diperbarui)
 */
export async function invalidateBookFlipbookCache(bookId: string): Promise<void> {
  const prefix = `${bookId}::`;

  for (const [key, url] of memoryObjectUrls.entries()) {
    if (key.startsWith(prefix)) {
      if (typeof URL !== 'undefined' && URL.revokeObjectURL) {
        URL.revokeObjectURL(url);
      }
      memoryObjectUrls.delete(key);
    }
  }
  for (const key of memoryImageCache.keys()) {
    if (key.startsWith(prefix)) {
      memoryImageCache.delete(key);
    }
  }
  for (const key of memoryMetaCache.keys()) {
    if (key.startsWith(prefix)) {
      memoryMetaCache.delete(key);
    }
  }

  const db = await openCacheDb();
  if (!db) return;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction([STORE_META, STORE_PAGES], 'readwrite');
      const metaStore = tx.objectStore(STORE_META);
      const pageStore = tx.objectStore(STORE_PAGES);

      const metaReq = metaStore.getAllKeys();
      metaReq.onsuccess = () => {
        for (const k of metaReq.result || []) {
          if (String(k).startsWith(prefix)) {
            metaStore.delete(k);
          }
        }
      };

      const pageReq = pageStore.getAllKeys();
      pageReq.onsuccess = () => {
        for (const k of pageReq.result || []) {
          if (String(k).startsWith(prefix)) {
            pageStore.delete(k);
          }
        }
      };

      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

/**
 * Bersihkan seluruh cache lokal saat pengguna Logout (keamanan katalog privat sesuai PRD)
 */
export async function clearAllFlipbookCache(): Promise<void> {
  if (typeof URL !== 'undefined' && URL.revokeObjectURL) {
    for (const url of memoryObjectUrls.values()) {
      URL.revokeObjectURL(url);
    }
  }
  memoryObjectUrls.clear();
  memoryImageCache.clear();
  memoryMetaCache.clear();

  const db = await openCacheDb();
  if (!db) return;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction([STORE_META, STORE_PAGES], 'readwrite');
      tx.objectStore(STORE_META).clear();
      tx.objectStore(STORE_PAGES).clear();
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}
