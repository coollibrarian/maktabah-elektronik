import * as pdfjsLib from 'pdfjs-dist';

const DB_NAME = 'maktabah_flipbook_cache_v1';
const DB_VERSION = 1;
const STORE_META = 'book_meta';
const STORE_PAGES = 'book_pages';

/**
 * Versi pipeline render kanvas.
 * Dinaikkan ke v2 agar halaman putih/kosong yang sempat tersimpan di IndexedDB
 * sebelum penambahan decoder WASM (JBIG2/JPEG2000) & validasi piksel otomatis dibersihkan.
 */
export const CACHE_RENDER_VERSION = 2;

export interface CachedBookMeta {
  bookKey: string;
  bookId: string;
  pdfPath: string;
  totalPages: number;
  pageWidth: number;
  pageHeight: number;
  updatedAt: number;
  renderVersion?: number;
}

export interface CachedPageRecord {
  id: string; // `${bookKey}:p:${pageNum}`
  bookKey: string;
  pageNumber: number;
  blob: Blob;
  width: number;
  height: number;
  createdAt: number;
  renderVersion?: number;
}

/**
 * L1 In-Memory Cache (RAM) untuk akses instan 0ms saat membalik halaman.
 * Menyimpan HTMLImageElement yang sudah ter-decode penuh di GPU/RAM.
 */
const memoryImageCache = new Map<string, HTMLImageElement>();
const memoryObjectUrls = new Map<string, string>();
const memoryMetaCache = new Map<string, CachedBookMeta>();

/**
 * Peta deduplikasi render yang sedang berjalan agar on-demand render dan background preload
 * tidak merender halaman yang sama secara bersamaan.
 */
const inFlightPageRenders = new Map<string, Promise<HTMLImageElement | null>>();

export const PDF_STREAM_CHUNK_SIZE_BYTES = 262144; // 256 KB per HTTP Range request
export const MAX_CACHED_FLIPBOOK_BOOKS = 12;
export const DEFAULT_BACKGROUND_PRELOAD_PAGES = 4;

/**
 * Menentukan apakah pembukaan awal buku dapat langsung dilayani 100% dari IndexedDB lokal
 * (0 KB Storage Egress) tanpa perlu meminta Signed URL atau membuka stream PDF ke Supabase.
 * Jika pengguna kelak membuka halaman yang belum ter-cache, Daftar Isi, Pencarian, atau Mode Standar,
 * PDF akan ditarik secara on-demand pada saat itu saja.
 */
export function shouldSkipInitialPdfNetworkFetch(params: {
  cachedMeta: CachedBookMeta | null;
  cachedPages: ReadonlySet<number>;
  targetInitialPage: number;
  viewMode: 'flipbook' | 'single' | 'standard';
}): boolean {
  const { cachedMeta, cachedPages, targetInitialPage, viewMode } = params;
  if (viewMode === 'standard') return false;
  if (!cachedMeta || cachedMeta.totalPages <= 0) return false;

  const clampedPage = Math.max(1, Math.min(cachedMeta.totalPages, Math.floor(targetInitialPage || 1)));
  if (!cachedPages.has(clampedPage)) return false;

  // Untuk Mode Flipbook di halaman isi (> 1), cek apakah pasangan halaman spread-nya juga sudah tersedia
  if (viewMode === 'flipbook' && clampedPage > 1) {
    const leftPage = clampedPage % 2 === 0 ? clampedPage : clampedPage - 1;
    const rightPage = leftPage + 1 <= cachedMeta.totalPages ? leftPage + 1 : null;
    if (leftPage >= 1 && !cachedPages.has(leftPage)) return false;
    if (rightPage !== null && !cachedPages.has(rightPage)) return false;
  }

  return true;
}

/**
 * Buat parameter standar pdfjsLib.getDocument lengkap dengan dukungan HTTP Range streaming
 * (rangeChunkSize + disableAutoFetch) maupun buffer lokal, serta decoder WASM/CMap/Standard Fonts.
 */
export function buildPdfDocumentInitParams(
  source: Uint8Array | { url: string; rangeChunkSize?: number }
): Record<string, any> {
  const version = pdfjsLib.version || '6.4.299';
  const baseParams: Record<string, any> = {
    cMapUrl: `https://unpkg.com/pdfjs-dist@${version}/cmaps/`,
    cMapPacked: true,
    standardFontDataUrl: `https://unpkg.com/pdfjs-dist@${version}/standard_fonts/`,
    wasmUrl: `https://unpkg.com/pdfjs-dist@${version}/wasm/`,
    useSystemFonts: true,
    disableFontFace: false,
    isImageDecoderSupported: false,
    isOffscreenCanvasSupported: false,
  };

  if (source instanceof Uint8Array) {
    return {
      ...baseParams,
      data: source,
    };
  }

  return {
    ...baseParams,
    url: source.url,
    rangeChunkSize: source.rangeChunkSize || PDF_STREAM_CHUNK_SIZE_BYTES,
    disableAutoFetch: true,
    disableStream: false,
    disableRange: false,
    withCredentials: false,
  };
}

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
 * Periksa apakah array piksel RGBA seluruhnya berwarna putih/transparan.
 * Diekspor sebagai fungsi murni untuk memudahkan pengujian unit.
 */
export function isCanvasPixelDataBlank(data: Uint8ClampedArray | number[]): boolean {
  const len = data.length;
  if (len < 4) return true;

  for (let i = 0; i < len; i += 4) {
    const r = data[i];
    const g = data[i + 1];
    const b = data[i + 2];
    const a = data[i + 3];
    // Jika transparan penuh, anggap kosong; jika ada piksel non-putih (< 248), berarti ada tinta/gambar
    if (a > 15 && (r < 248 || g < 248 || b < 248)) {
      return false;
    }
  }
  return true;
}

/**
 * Periksa apakah kanvas hasil render PDF tampak 100% putih kosong dengan mengambil sampel grid
 * di area isi halaman (menghindari tepi luar).
 */
export function isCanvasVisuallyBlank(
  ctx: CanvasRenderingContext2D,
  width: number,
  height: number
): boolean {
  if (width <= 0 || height <= 0) return true;
  try {
    const gridX = 18;
    const gridY = 24;
    const marginX = Math.max(2, Math.floor(width * 0.06));
    const marginY = Math.max(2, Math.floor(height * 0.06));
    const usableW = Math.max(1, width - marginX * 2);
    const usableH = Math.max(1, height - marginY * 2);

    const sampleBytes: number[] = [];
    for (let gy = 0; gy < gridY; gy++) {
      const y = Math.min(height - 1, marginY + Math.floor(((gy + 0.5) / gridY) * usableH));
      // Ambil strip horizontal tipis 1px tinggi pada baris sampel untuk efisiensi
      const rowData = ctx.getImageData(marginX, y, usableW, 1).data;
      const stepX = Math.max(1, Math.floor(usableW / gridX));
      for (let gx = 0; gx < usableW; gx += stepX) {
        const idx = gx * 4;
        sampleBytes.push(rowData[idx], rowData[idx + 1], rowData[idx + 2], rowData[idx + 3]);
      }
    }

    return isCanvasPixelDataBlank(sampleBytes);
  } catch {
    // Jika getImageData tidak didukung (mis. environment non-DOM), anggap tidak kosong
    return false;
  }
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
  if (mem && mem.renderVersion === CACHE_RENDER_VERSION) return mem;

  const db = await openCacheDb();
  if (!db) return null;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(STORE_META, 'readonly');
      const store = tx.objectStore(STORE_META);
      const req = store.get(bookKey);
      req.onsuccess = () => {
        const result = (req.result as CachedBookMeta) || null;
        if (result && result.renderVersion === CACHE_RENDER_VERSION) {
          memoryMetaCache.set(bookKey, result);
          resolve(result);
        } else {
          resolve(null);
        }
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
  const versionedMeta: CachedBookMeta = {
    ...meta,
    renderVersion: CACHE_RENDER_VERSION,
  };
  memoryMetaCache.set(versionedMeta.bookKey, versionedMeta);
  const db = await openCacheDb();
  if (!db) return;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction([STORE_META, STORE_PAGES], 'readwrite');
      const metaStore = tx.objectStore(STORE_META);
      const pageStore = tx.objectStore(STORE_PAGES);
      metaStore.put(versionedMeta);

      // LRU eviction agar penyimpanan perangkat pengguna tidak penuh jika membaca banyak buku
      const allMetaReq = metaStore.getAll();
      allMetaReq.onsuccess = () => {
        const list = (allMetaReq.result as CachedBookMeta[]) || [];
        if (list.length > MAX_CACHED_FLIPBOOK_BOOKS) {
          const sortedOldest = [...list]
            .filter((m) => m.bookKey !== versionedMeta.bookKey)
            .sort((a, b) => (a.updatedAt || 0) - (b.updatedAt || 0));
          const excessCount = list.length - MAX_CACHED_FLIPBOOK_BOOKS;
          const toEvict = sortedOldest.slice(0, excessCount);

          toEvict.forEach((evictMeta) => {
            metaStore.delete(evictMeta.bookKey);
            try {
              const idx = pageStore.index('by_bookKey');
              const keyReq = idx.getAllKeys(IDBKeyRange.only(evictMeta.bookKey));
              keyReq.onsuccess = () => {
                for (const pk of keyReq.result || []) {
                  pageStore.delete(pk);
                }
              };
            } catch {}
          });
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
 * Hapus satu halaman spesifik dari L1 RAM dan L2 IndexedDB (misal saat halaman kosong terdeteksi atau disegarkan)
 */
export async function evictCachedPage(bookKey: string, pageNumber: number): Promise<void> {
  const pageKey = makePageCacheKey(bookKey, pageNumber);

  const prevUrl = memoryObjectUrls.get(pageKey);
  if (prevUrl && typeof URL !== 'undefined' && URL.revokeObjectURL) {
    URL.revokeObjectURL(prevUrl);
  }
  memoryObjectUrls.delete(pageKey);
  memoryImageCache.delete(pageKey);

  const db = await openCacheDb();
  if (!db) return;

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(STORE_PAGES, 'readwrite');
      tx.objectStore(STORE_PAGES).delete(pageKey);
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

/**
 * Ambil halaman yang sudah di-cache dari L1 RAM atau L2 IndexedDB.
 * Otomatis membersihkan (auto-purge) record cache lama atau blob korup/kosong.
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

        // Auto-purge jika record berasal dari versi render lama atau ukuran blob terlalu kecil (indikasi kanvas putih polos)
        if (record.renderVersion !== CACHE_RENDER_VERSION || record.blob.size < 1800) {
          await evictCachedPage(bookKey, pageNumber);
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
 * Cek daftar nomor halaman yang sudah tersimpan valid di L1 RAM atau L2 IndexedDB untuk suatu buku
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
          if (
            r.pageNumber >= 1 &&
            r.renderVersion === CACHE_RENDER_VERSION &&
            r.blob &&
            r.blob.size >= 1800
          ) {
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
 * Memprioritaskan halaman aktif & tetangga terdekat terlebih dahulu, lalu halaman sekitar.
 * Parameter `maxCount` mencegah buku 600+ halaman memonopoli worker PDF.js sekaligus.
 */
export function buildPreloadPagePriorityQueue(
  totalPages: number,
  startPage: number,
  alreadyCached: Set<number>,
  maxCount = 24
): number[] {
  const priorityOrder: number[] = [];
  const seen = new Set<number>(alreadyCached);

  const pushUnique = (p: number) => {
    if (priorityOrder.length >= maxCount) return;
    if (p >= 1 && p <= totalPages && !seen.has(p)) {
      seen.add(p);
      priorityOrder.push(p);
    }
  };

  // Prioritas 1: Halaman di sekitar posisi baca saat ini (radius 8 halaman maju & 4 halaman mundur)
  for (let offset = 0; offset <= 8; offset++) {
    pushUnique(startPage + offset);
    if (offset <= 4) {
      pushUnique(startPage - offset);
    }
  }

  // Prioritas 2: Halaman lanjutan ke depan
  for (let p = startPage + 9; p <= totalPages && priorityOrder.length < maxCount; p++) {
    pushUnique(p);
  }

  // Prioritas 3: Halaman awal buku
  for (let p = 1; p < startPage && priorityOrder.length < maxCount; p++) {
    pushUnique(p);
  }

  return priorityOrder;
}

/**
 * Render satu halaman PDF menjadi gambar WebP ringan (0.82 quality),
 * periksa apakah hasilnya kosong/putih akibat kegagalan dekode,
 * simpan ke IndexedDB jika valid, & decode ke L1 RAM agar siap ditampilkan 0ms.
 */
export async function renderAndCachePdfPage(
  pdfDoc: any,
  bookKey: string,
  pageNumber: number,
  targetRenderWidth = 1080,
  forceRefresh = false
): Promise<HTMLImageElement | null> {
  const pageKey = makePageCacheKey(bookKey, pageNumber);

  if (forceRefresh) {
    await evictCachedPage(bookKey, pageNumber);
  } else {
    const existing = await getCachedPageImage(bookKey, pageNumber);
    if (existing) return existing;
  }

  // Deduplikasi jika halaman yang sama sedang dirender
  const existingTask = inFlightPageRenders.get(pageKey);
  if (existingTask && !forceRefresh) {
    return existingTask;
  }

  if (typeof document === 'undefined' || !pdfDoc) return null;

  const renderPromise = (async (): Promise<HTMLImageElement | null> => {
    try {
      const page = await pdfDoc.getPage(pageNumber);
      const baseViewport = page.getViewport({ scale: 1.0 });

      const renderScale = Math.min(2.2, Math.max(1.35, targetRenderWidth / Math.max(1, baseViewport.width)));
      const viewport = page.getViewport({ scale: renderScale });

      const offCanvas = document.createElement('canvas');
      offCanvas.width = Math.max(1, Math.floor(viewport.width));
      offCanvas.height = Math.max(1, Math.floor(viewport.height));

      const ctx = offCanvas.getContext('2d', { alpha: false, willReadFrequently: true });
      if (!ctx) return null;

      ctx.fillStyle = '#FFFFFF';
      ctx.fillRect(0, 0, offCanvas.width, offCanvas.height);

      await page.render({
        canvasContext: ctx,
        canvas: offCanvas,
        viewport,
        background: '#ffffff',
      }).promise;

      // Deteksi apakah hasil render tampak putih kosong
      let isBlank = isCanvasVisuallyBlank(ctx, offCanvas.width, offCanvas.height);

      if (isBlank) {
        // Periksa apakah halaman PDF sebenarnya memiliki operator grafis/gambar/teks
        let hasOperators = true;
        try {
          if (typeof page.getOperatorList === 'function') {
            const opList = await page.getOperatorList();
            hasOperators = Array.isArray(opList?.fnArray) && opList.fnArray.length > 4;
          }
        } catch {
          hasOperators = true;
        }

        if (hasOperators) {
          // Coba render ulang sekali lagi setelah jeda singkat (memberi waktu decoder WASM/font selesai)
          await new Promise((r) => setTimeout(r, 45));
          ctx.fillStyle = '#FFFFFF';
          ctx.fillRect(0, 0, offCanvas.width, offCanvas.height);
          await page.render({
            canvasContext: ctx,
            canvas: offCanvas,
            viewport,
            background: '#ffffff',
          }).promise;
          isBlank = isCanvasVisuallyBlank(ctx, offCanvas.width, offCanvas.height);
        }
      }

      const renderedWidth = offCanvas.width;
      const renderedHeight = offCanvas.height;

      // Konversi kanvas ke Blob WebP (dengan fallback ke JPEG jika browser lama tidak mendukung encode WebP)
      const blob: Blob | null = await new Promise((resolve) => {
        offCanvas.toBlob(
          (b) => {
            if (b && b.size >= 1800) {
              resolve(b);
            } else {
              offCanvas.toBlob((fallbackBlob) => resolve(fallbackBlob), 'image/jpeg', 0.88);
            }
          },
          'image/webp',
          0.84
        );
      });

      // Bebaskan memori kanvas sementara segera
      offCanvas.width = 0;
      offCanvas.height = 0;

      if (!blob) return null;

      // JANGAN simpan ke IndexedDB jika kanvas terdeteksi kosong/putih polos agar tidak mengotori cache secara permanen
      if (!isBlank && blob.size >= 1800) {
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
              createdAt: Date.now(),
              renderVersion: CACHE_RENDER_VERSION,
            };
            tx.objectStore(STORE_PAGES).put(record);
          } catch {
            // Abaikan jika kuota penyimpanan penuh
          }
        }
      }

      if (isBlank) {
        return null;
      }

      // Decode ke HTMLImageElement di L1 RAM agar siap di-draw 0ms
      return await decodeBlobToImage(pageKey, blob);
    } catch (err) {
      console.warn(`Gagal melakukan pre-render halaman ${pageNumber}:`, err);
      return null;
    }
  })();

  inFlightPageRenders.set(pageKey, renderPromise);
  try {
    return await renderPromise;
  } finally {
    inFlightPageRenders.delete(pageKey);
  }
}

/**
 * Render halaman PDF secara langsung ke elemen <canvas> di layar (Direct Fallback Render)
 * apabila cache offscreen gagal atau untuk pemulihan paksa.
 */
export async function renderPdfPageDirectlyToCanvas(
  pdfDoc: any,
  pageNumber: number,
  canvas: HTMLCanvasElement,
  cssWidth: number,
  cssHeight: number
): Promise<boolean> {
  if (!pdfDoc || !canvas || pageNumber < 1) return false;
  try {
    const page = await pdfDoc.getPage(pageNumber);
    const baseVp = page.getViewport({ scale: 1.0 });
    const dpr = typeof window !== 'undefined' ? Math.min(2, window.devicePixelRatio || 1) : 1;
    const desiredPixelWidth = Math.max(720, Math.ceil(cssWidth * dpr * 1.25));
    const renderScale = Math.min(2.4, Math.max(1.2, desiredPixelWidth / Math.max(1, baseVp.width)));
    const viewport = page.getViewport({ scale: renderScale });

    canvas.width = Math.max(1, Math.floor(viewport.width));
    canvas.height = Math.max(1, Math.floor(viewport.height));
    canvas.style.width = `${cssWidth}px`;
    canvas.style.height = `${cssHeight}px`;

    const ctx = canvas.getContext('2d', { alpha: false });
    if (!ctx) return false;

    ctx.fillStyle = '#FFFFFF';
    ctx.fillRect(0, 0, canvas.width, canvas.height);

    await page.render({
      canvasContext: ctx,
      canvas,
      viewport,
      background: '#ffffff',
    }).promise;

    return true;
  } catch (err) {
    console.warn(`Gagal melakukan direct render halaman ${pageNumber}:`, err);
    return false;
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

    const loadingTask = pdfjsLib.getDocument(
      buildPdfDocumentInitParams(new Uint8Array(arrayBuffer))
    );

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
      updatedAt: Date.now(),
      renderVersion: CACHE_RENDER_VERSION,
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
 * Hapus cache untuk satu buku tertentu (dipanggil saat buku dihapus, PDF diperbarui, atau pengguna menekan Reset Cache Buku)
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
 * Membebaskan RAM (ObjectURL & Image) saat Auto-Lock 2 menit tanpa menghapus cache halaman di IndexedDB.
 */
export function clearVolatileFlipbookRamCache(): void {
  if (typeof URL !== 'undefined' && URL.revokeObjectURL) {
    for (const url of memoryObjectUrls.values()) {
      URL.revokeObjectURL(url);
    }
  }
  memoryObjectUrls.clear();
  memoryImageCache.clear();
  memoryMetaCache.clear();
}

/**
 * Bersihkan seluruh cache lokal (RAM + IndexedDB) saat pengguna Logout manual atau berganti akun.
 */
export async function clearAllFlipbookCache(): Promise<void> {
  clearVolatileFlipbookRamCache();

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
