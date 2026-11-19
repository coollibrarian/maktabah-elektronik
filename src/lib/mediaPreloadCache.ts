import { catalogService } from '../services/catalogService';

export type MediaBucket = 'book-covers' | 'avatars';

interface CachedMediaEntry {
  url: string;
  expiresAt: number;
}

const SIGNED_URL_CACHE_TTL_MS = 50 * 60 * 1000; // 50 menit (buffer aman sebelum TTL 60 menit)
const MAX_CONCURRENT_IMAGE_PRELOADS = 4;
const IMAGE_PRELOAD_TIMEOUT_MS = 8000;

const MEDIA_IDB_NAME = 'maktabah_media_blob_cache_v1';
const MEDIA_IDB_VERSION = 1;
const MEDIA_IDB_STORE = 'media_blobs';
const MEDIA_IDB_TTL_MS = 7 * 24 * 60 * 60 * 1000; // 7 hari
const MEDIA_IDB_MAX_ENTRIES = 240;

interface PersistentMediaRecord {
  id: string; // `${bucket}:${cleanPath}`
  bucket: MediaBucket;
  cleanPath: string;
  blob: Blob;
  size: number;
  createdAt: number;
  lastAccessedAt: number;
}

const coverUrlCache = new Map<string, CachedMediaEntry>();
const inflightCoverRequests = new Map<string, Promise<string | null>>();

const avatarUrlCache = new Map<string, CachedMediaEntry>();
const inflightAvatarRequests = new Map<string, Promise<string | null>>();

const preloadedImageUrls = new Set<string>();
const preloadedBlobUrlMap = new Map<string, string>();
const persistentBlobUrlsByKey = new Map<string, string>();
const inflightImagePreloads = new Map<string, Promise<void>>();

function makePersistentKey(bucket: MediaBucket, cleanPath: string): string {
  return `${bucket}:${cleanPath}`;
}

function openMediaBlobDb(): Promise<IDBDatabase | null> {
  if (typeof window === 'undefined' || !('indexedDB' in window) || !window.indexedDB) {
    return Promise.resolve(null);
  }
  return new Promise((resolve) => {
    try {
      const req = window.indexedDB.open(MEDIA_IDB_NAME, MEDIA_IDB_VERSION);
      req.onupgradeneeded = () => {
        const db = req.result;
        if (!db.objectStoreNames.contains(MEDIA_IDB_STORE)) {
          const store = db.createObjectStore(MEDIA_IDB_STORE, { keyPath: 'id' });
          store.createIndex('by_lastAccessedAt', 'lastAccessedAt', { unique: false });
        }
      };
      req.onsuccess = () => resolve(req.result);
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

async function readPersistentMediaBlob(
  bucket: MediaBucket,
  cleanPath: string
): Promise<Blob | null> {
  const db = await openMediaBlobDb();
  if (!db) return null;
  const id = makePersistentKey(bucket, cleanPath);

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(MEDIA_IDB_STORE, 'readwrite');
      const store = tx.objectStore(MEDIA_IDB_STORE);
      const req = store.get(id);
      req.onsuccess = () => {
        const rec = req.result as PersistentMediaRecord | undefined;
        if (!rec || !rec.blob || rec.blob.size === 0) {
          resolve(null);
          return;
        }
        if (Date.now() - (rec.createdAt || 0) > MEDIA_IDB_TTL_MS) {
          try {
            store.delete(id);
          } catch {}
          resolve(null);
          return;
        }
        try {
          store.put({
            ...rec,
            lastAccessedAt: Date.now()
          });
        } catch {}
        resolve(rec.blob);
      };
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

async function writePersistentMediaBlob(
  bucket: MediaBucket,
  cleanPath: string,
  blob: Blob
): Promise<void> {
  if (!blob || blob.size === 0 || blob.size > 3 * 1024 * 1024) return;
  const db = await openMediaBlobDb();
  if (!db) return;
  const now = Date.now();
  const id = makePersistentKey(bucket, cleanPath);

  return new Promise((resolve) => {
    try {
      const tx = db.transaction(MEDIA_IDB_STORE, 'readwrite');
      const store = tx.objectStore(MEDIA_IDB_STORE);
      store.put({
        id,
        bucket,
        cleanPath,
        blob,
        size: blob.size,
        createdAt: now,
        lastAccessedAt: now
      } satisfies PersistentMediaRecord);

      const countReq = store.count();
      countReq.onsuccess = () => {
        const total = countReq.result || 0;
        if (total > MEDIA_IDB_MAX_ENTRIES) {
          const toDelete = total - MEDIA_IDB_MAX_ENTRIES;
          let deleted = 0;
          const idx = store.index('by_lastAccessedAt');
          const cursorReq = idx.openCursor();
          cursorReq.onsuccess = () => {
            const cursor = cursorReq.result;
            if (cursor && deleted < toDelete) {
              cursor.delete();
              deleted += 1;
              cursor.continue();
            }
          };
        }
      };

      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

async function deletePersistentMediaBlob(bucket: MediaBucket, cleanPath: string): Promise<void> {
  const key = makePersistentKey(bucket, cleanPath);
  const existingBlobUrl = persistentBlobUrlsByKey.get(key);
  if (existingBlobUrl && typeof URL !== 'undefined' && typeof URL.revokeObjectURL === 'function') {
    try {
      URL.revokeObjectURL(existingBlobUrl);
    } catch {}
  }
  persistentBlobUrlsByKey.delete(key);

  const db = await openMediaBlobDb();
  if (!db) return;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(MEDIA_IDB_STORE, 'readwrite');
      tx.objectStore(MEDIA_IDB_STORE).delete(key);
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

export async function clearPersistentMediaBlobCache(): Promise<void> {
  if (typeof URL !== 'undefined' && typeof URL.revokeObjectURL === 'function') {
    persistentBlobUrlsByKey.forEach((blobUrl) => {
      try {
        URL.revokeObjectURL(blobUrl);
      } catch {}
    });
  }
  persistentBlobUrlsByKey.clear();

  const db = await openMediaBlobDb();
  if (!db) return;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(MEDIA_IDB_STORE, 'readwrite');
      tx.objectStore(MEDIA_IDB_STORE).clear();
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

async function tryHydrateBlobFromPersistentStore(
  bucket: MediaBucket,
  cleanPath: string
): Promise<string | null> {
  const key = makePersistentKey(bucket, cleanPath);
  const memUrl = persistentBlobUrlsByKey.get(key);
  if (memUrl) {
    const { cache } = getBucketStores(bucket);
    cache.set(cleanPath, { url: memUrl, expiresAt: Date.now() + SIGNED_URL_CACHE_TTL_MS });
    preloadedImageUrls.add(memUrl);
    return memUrl;
  }

  if (typeof URL === 'undefined' || typeof URL.createObjectURL !== 'function') {
    return null;
  }

  const blob = await readPersistentMediaBlob(bucket, cleanPath);
  if (!blob) return null;

  const blobUrl = URL.createObjectURL(blob);
  const decoded = await decodeViaHtmlImage(blobUrl);
  if (!decoded) {
    URL.revokeObjectURL(blobUrl);
    void deletePersistentMediaBlob(bucket, cleanPath);
    return null;
  }

  persistentBlobUrlsByKey.set(key, blobUrl);
  const { cache } = getBucketStores(bucket);
  cache.set(cleanPath, { url: blobUrl, expiresAt: Date.now() + SIGNED_URL_CACHE_TTL_MS });
  preloadedImageUrls.add(blobUrl);
  return blobUrl;
}

function revokeBlobForUrl(signedOrDirectUrl?: string | null): void {
  if (!signedOrDirectUrl) return;
  const blobUrl = preloadedBlobUrlMap.get(signedOrDirectUrl);
  if (blobUrl) {
    if (typeof URL !== 'undefined' && typeof URL.revokeObjectURL === 'function') {
      try {
        URL.revokeObjectURL(blobUrl);
      } catch {}
    }
    preloadedBlobUrlMap.delete(signedOrDirectUrl);
  }
}

function revokeAllPreloadedBlobs(): void {
  if (typeof URL !== 'undefined' && typeof URL.revokeObjectURL === 'function') {
    preloadedBlobUrlMap.forEach((blobUrl) => {
      try {
        URL.revokeObjectURL(blobUrl);
      } catch {}
    });
    persistentBlobUrlsByKey.forEach((blobUrl) => {
      try {
        URL.revokeObjectURL(blobUrl);
      } catch {}
    });
  }
  preloadedBlobUrlMap.clear();
  persistentBlobUrlsByKey.clear();
}

export function normalizeMediaCachePath(bucket: MediaBucket, rawPath?: string | null): string | null {
  if (!rawPath) return null;
  const trimmed = rawPath.trim();
  if (!trimmed) return null;
  if (
    trimmed.startsWith('http://') ||
    trimmed.startsWith('https://') ||
    trimmed.startsWith('blob:') ||
    trimmed.startsWith('data:')
  ) {
    return trimmed;
  }

  const bucketPrefix = `${bucket}/`;
  let cleanPath = trimmed.replace(/^\/+/, '');
  if (cleanPath.startsWith(bucketPrefix)) {
    cleanPath = cleanPath.slice(bucketPrefix.length);
  }
  return cleanPath || null;
}

function getBucketStores(bucket: MediaBucket) {
  return bucket === 'book-covers'
    ? { cache: coverUrlCache, inflight: inflightCoverRequests }
    : { cache: avatarUrlCache, inflight: inflightAvatarRequests };
}

export function isDirectMediaUrl(path?: string | null): boolean {
  if (!path) return false;
  const trimmed = path.trim();
  return (
    trimmed.startsWith('http://') ||
    trimmed.startsWith('https://') ||
    trimmed.startsWith('blob:') ||
    trimmed.startsWith('data:')
  );
}

export function getSyncCachedMediaUrl(bucket: MediaBucket, rawPath?: string | null): string | null {
  const clean = normalizeMediaCachePath(bucket, rawPath);
  if (!clean) return null;
  if (isDirectMediaUrl(clean)) {
    return preloadedBlobUrlMap.get(clean) || clean;
  }

  const persistentUrl = persistentBlobUrlsByKey.get(makePersistentKey(bucket, clean));
  if (persistentUrl) {
    return persistentUrl;
  }

  const { cache } = getBucketStores(bucket);
  const cached = cache.get(clean);
  if (cached && cached.expiresAt > Date.now()) {
    return preloadedBlobUrlMap.get(cached.url) || cached.url;
  }
  return null;
}

export function primeMediaUrlCache(
  bucket: MediaBucket,
  entries: Record<string, string>,
  ttlMs = SIGNED_URL_CACHE_TTL_MS
): void {
  const { cache } = getBucketStores(bucket);
  const expiresAt = Date.now() + ttlMs;
  Object.entries(entries).forEach(([rawPath, url]) => {
    const clean = normalizeMediaCachePath(bucket, rawPath);
    if (clean && url && !isDirectMediaUrl(clean)) {
      cache.set(clean, { url, expiresAt });
    }
  });
}

export function invalidateMediaUrl(bucket: MediaBucket, rawPath?: string | null): void {
  const clean = normalizeMediaCachePath(bucket, rawPath);
  if (!clean) return;
  const { cache, inflight } = getBucketStores(bucket);
  const existing = cache.get(clean);
  if (existing?.url) {
    preloadedImageUrls.delete(existing.url);
    revokeBlobForUrl(existing.url);
  }
  cache.delete(clean);
  inflight.delete(clean);
  if (!isDirectMediaUrl(clean)) {
    void deletePersistentMediaBlob(bucket, clean);
  }
}

export function isImagePreloaded(url?: string | null): boolean {
  if (!url) return false;
  if (url.startsWith('blob:') || url.startsWith('data:')) return true;
  return preloadedImageUrls.has(url) || preloadedBlobUrlMap.has(url);
}

export function getPreferBlobUrl(url?: string | null): string | null {
  if (!url) return null;
  if (url.startsWith('blob:') || url.startsWith('data:')) return url;
  return preloadedBlobUrlMap.get(url) || url;
}

function decodeViaHtmlImage(targetUrl: string): Promise<boolean> {
  if (typeof window === 'undefined' || typeof Image === 'undefined') {
    return Promise.resolve(true);
  }

  return new Promise<boolean>((resolve) => {
    const img = new Image();
    img.decoding = 'async';
    let finished = false;

    const finish = (ok: boolean) => {
      if (finished) return;
      finished = true;
      window.clearTimeout(timerId);
      resolve(ok);
    };

    const timerId = window.setTimeout(() => finish(false), IMAGE_PRELOAD_TIMEOUT_MS);

    img.onload = () => {
      if (typeof img.decode === 'function') {
        img
          .decode()
          .catch(() => {})
          .finally(() => finish(true));
      } else {
        finish(true);
      }
    };

    img.onerror = () => finish(false);
    img.src = targetUrl;
  });
}

/**
 * Mengunduh & mendekode berkas gambar langsung ke Blob RAM + L2 IndexedDB (bila metadata bucket & path tersedia)
 * sehingga kunjungan ulang maupun pemulihan setelah auto-lock 2 menit memakai 0 KB Egress Supabase.
 */
export function preloadImageUrl(
  url?: string | null,
  persistTarget?: { bucket: MediaBucket; cleanPath: string }
): Promise<void> {
  if (!url) return Promise.resolve();
  if (url.startsWith('blob:') || url.startsWith('data:')) {
    preloadedImageUrls.add(url);
    return Promise.resolve();
  }
  if (preloadedImageUrls.has(url) || preloadedBlobUrlMap.has(url)) return Promise.resolve();

  const existing = inflightImagePreloads.get(url);
  if (existing) return existing;

  if (typeof window === 'undefined' || typeof Image === 'undefined') {
    preloadedImageUrls.add(url);
    return Promise.resolve();
  }

  const promise = (async () => {
    try {
      if (typeof fetch === 'function' && typeof URL !== 'undefined' && typeof URL.createObjectURL === 'function') {
        const controller = typeof AbortController !== 'undefined' ? new AbortController() : null;
        const timeoutId = controller
          ? window.setTimeout(() => controller.abort(), IMAGE_PRELOAD_TIMEOUT_MS)
          : null;

        try {
          const resp = await fetch(url, {
            mode: 'cors',
            credentials: 'omit',
            signal: controller?.signal
          });
          if (timeoutId !== null) window.clearTimeout(timeoutId);

          if (resp.ok) {
            const blob = await resp.blob();
            if (
              blob &&
              blob.size > 0 &&
              (!blob.type || blob.type.startsWith('image/') || blob.type === 'application/octet-stream')
            ) {
              if (persistTarget && !isDirectMediaUrl(persistTarget.cleanPath)) {
                void writePersistentMediaBlob(persistTarget.bucket, persistTarget.cleanPath, blob);
              }
              const blobUrl = URL.createObjectURL(blob);
              const decoded = await decodeViaHtmlImage(blobUrl);
              if (decoded) {
                preloadedBlobUrlMap.set(url, blobUrl);
                preloadedImageUrls.add(url);
                return;
              }
              URL.revokeObjectURL(blobUrl);
            }
          }
        } catch {
          if (timeoutId !== null) window.clearTimeout(timeoutId);
          // Lanjut ke fallback Image() standar jika fetch blob terkena CORS/network fallback
        }
      }

      const fallbackOk = await decodeViaHtmlImage(url);
      if (fallbackOk) {
        preloadedImageUrls.add(url);
      }
    } finally {
      inflightImagePreloads.delete(url);
    }
  })();

  inflightImagePreloads.set(url, promise);
  return promise;
}

export async function preloadImageUrls(
  urls: (string | null | undefined)[],
  persistTargetsByUrl?: Map<string, { bucket: MediaBucket; cleanPath: string }>
): Promise<void> {
  const uniqueUrls = Array.from(
    new Set(urls.filter((u): u is string => Boolean(u && !preloadedImageUrls.has(u) && !preloadedBlobUrlMap.has(u))))
  );
  if (uniqueUrls.length === 0) return;

  let cursor = 0;
  const workerCount = Math.min(MAX_CONCURRENT_IMAGE_PRELOADS, uniqueUrls.length);

  await Promise.all(
    Array.from({ length: workerCount }, async () => {
      while (cursor < uniqueUrls.length) {
        const idx = cursor;
        cursor += 1;
        const targetUrl = uniqueUrls[idx];
        await preloadImageUrl(targetUrl, persistTargetsByUrl?.get(targetUrl));
      }
    })
  );
}

export async function resolveMediaSignedUrl(
  bucket: MediaBucket,
  rawPath?: string | null,
  options?: { preloadPixels?: boolean }
): Promise<string | null> {
  const clean = normalizeMediaCachePath(bucket, rawPath);
  if (!clean) return null;

  if (isDirectMediaUrl(clean)) {
    if (options?.preloadPixels) {
      void preloadImageUrl(clean);
    }
    return clean;
  }

  const cached = getSyncCachedMediaUrl(bucket, clean);
  if (cached) {
    if (options?.preloadPixels) {
      void preloadImageUrl(cached);
    }
    return cached;
  }

  const { cache, inflight } = getBucketStores(bucket);
  const existingInflight = inflight.get(clean);
  if (existingInflight) {
    return existingInflight;
  }

  const requestPromise = (async (): Promise<string | null> => {
    // Cek L2 IndexedDB lokal terlebih dahulu sebelum meminta Signed URL baru dari Supabase
    const persistentBlobUrl = await tryHydrateBlobFromPersistentStore(bucket, clean);
    if (persistentBlobUrl) {
      return persistentBlobUrl;
    }

    return catalogService
      .getSignedMediaUrl(bucket, clean, 3600)
      .then((url) => {
        if (url) {
          cache.set(clean, {
            url,
            expiresAt: Date.now() + SIGNED_URL_CACHE_TTL_MS
          });
          if (options?.preloadPixels) {
            void preloadImageUrl(url, { bucket, cleanPath: clean });
          }
          return url;
        }
        return null;
      })
      .catch(() => null);
  })().finally(() => {
    inflight.delete(clean);
  });

  inflight.set(clean, requestPromise);
  return requestPromise;
}

export async function batchResolveMediaUrls(
  bucket: MediaBucket,
  paths: (string | null | undefined)[],
  options?: { waitForPixels?: boolean }
): Promise<Record<string, string>> {
  const result: Record<string, string> = {};
  if (!Array.isArray(paths) || paths.length === 0) return result;

  const missingCleanPaths: string[] = [];
  const rawByClean = new Map<string, string[]>();

  for (const raw of paths) {
    if (!raw) continue;
    const clean = normalizeMediaCachePath(bucket, raw);
    if (!clean) continue;

    if (isDirectMediaUrl(clean)) {
      result[raw] = clean;
      result[clean] = clean;
      continue;
    }

    const list = rawByClean.get(clean) || [];
    if (!list.includes(raw)) list.push(raw);
    rawByClean.set(clean, list);

    const cached = getSyncCachedMediaUrl(bucket, clean);
    if (cached) {
      result[clean] = cached;
      result[raw] = cached;
    } else if (!missingCleanPaths.includes(clean)) {
      missingCleanPaths.push(clean);
    }
  }

  // Hidrasi lebih dulu item yang tersedia di L2 IndexedDB lokal (0 KB network & tanpa createSignedUrls)
  const stillMissingCleanPaths: string[] = [];
  if (missingCleanPaths.length > 0) {
    const idbLookups = await Promise.all(
      missingCleanPaths.map(async (clean) => ({
        clean,
        blobUrl: await tryHydrateBlobFromPersistentStore(bucket, clean)
      }))
    );

    for (const item of idbLookups) {
      if (item.blobUrl) {
        result[item.clean] = item.blobUrl;
        const rawList = rawByClean.get(item.clean);
        if (rawList) {
          rawList.forEach((orig) => {
            result[orig] = item.blobUrl!;
          });
        }
      } else {
        stillMissingCleanPaths.push(item.clean);
      }
    }
  }

  const persistTargetsByUrl = new Map<string, { bucket: MediaBucket; cleanPath: string }>();

  if (stillMissingCleanPaths.length > 0) {
    const batchSigned = await catalogService.getBatchSignedMediaUrls(bucket, stillMissingCleanPaths, 3600);
    primeMediaUrlCache(bucket, batchSigned);

    Object.entries(batchSigned).forEach(([cleanOrRaw, url]) => {
      if (!url) return;
      const clean = normalizeMediaCachePath(bucket, cleanOrRaw) || cleanOrRaw;
      if (!isDirectMediaUrl(clean)) {
        persistTargetsByUrl.set(url, { bucket, cleanPath: clean });
      }
      result[clean] = url;
      const rawList = rawByClean.get(clean);
      if (rawList) {
        rawList.forEach((orig) => {
          result[orig] = url;
        });
      }
    });
  }

  const urlsToPreload = Object.values(result);
  if (urlsToPreload.length > 0) {
    if (options?.waitForPixels) {
      await preloadImageUrls(urlsToPreload, persistTargetsByUrl);
      Object.entries(result).forEach(([k, val]) => {
        const blobUrl = preloadedBlobUrlMap.get(val);
        if (blobUrl) {
          result[k] = blobUrl;
        }
      });
    } else if (options?.waitForPixels === undefined && stillMissingCleanPaths.length > 0) {
      // Hanya preload piksel secara asinkron untuk item yang baru di-sign & belum ada di cache lokal
      const newlySignedUrls = Object.entries(result)
        .filter(([, u]) => !u.startsWith('blob:') && !u.startsWith('data:'))
        .map(([, u]) => u);
      if (newlySignedUrls.length > 0) {
        void preloadImageUrls(newlySignedUrls, persistTargetsByUrl);
      }
    }
  }

  return result;
}

export async function ensurePreloadedMediaUrl(
  bucket: MediaBucket,
  rawPath?: string | null
): Promise<string | null> {
  const clean = normalizeMediaCachePath(bucket, rawPath);
  const url = await resolveMediaSignedUrl(bucket, rawPath);
  if (!url) return null;
  if (!isImagePreloaded(url)) {
    await preloadImageUrl(
      url,
      clean && !isDirectMediaUrl(clean) ? { bucket, cleanPath: clean } : undefined
    );
  }
  return getPreferBlobUrl(url);
}

// Helper khusus Book Covers (menjaga kompatibilitas penuh dengan seluruh pemanggil eksisting)
export function getSyncCachedCoverUrl(coverPath?: string | null): string | null {
  return getSyncCachedMediaUrl('book-covers', coverPath);
}

export function resolveBookCoverSignedUrl(
  coverPath?: string | null,
  options?: { preloadPixels?: boolean }
): Promise<string | null> {
  return resolveMediaSignedUrl('book-covers', coverPath, options);
}

export function ensurePreloadedCoverUrl(coverPath?: string | null): Promise<string | null> {
  return ensurePreloadedMediaUrl('book-covers', coverPath);
}

export function batchResolveBookCoverUrls(
  coverPaths: (string | null | undefined)[],
  options?: { waitForPixels?: boolean }
): Promise<Record<string, string>> {
  return batchResolveMediaUrls('book-covers', coverPaths, options);
}

export function invalidateCoverUrl(coverPath?: string | null): void {
  invalidateMediaUrl('book-covers', coverPath);
}

export function clearCoverUrlCache(): void {
  coverUrlCache.clear();
  inflightCoverRequests.clear();
}

// Helper khusus Member & Librarian Avatars
export function getSyncCachedAvatarUrl(avatarPath?: string | null): string | null {
  return getSyncCachedMediaUrl('avatars', avatarPath);
}

export function resolveAvatarSignedUrl(avatarPath?: string | null): Promise<string | null> {
  return resolveMediaSignedUrl('avatars', avatarPath);
}

export function ensurePreloadedAvatarUrl(avatarPath?: string | null): Promise<string | null> {
  return ensurePreloadedMediaUrl('avatars', avatarPath);
}

export function batchResolveAvatarUrls(
  avatarPaths: (string | null | undefined)[],
  options?: { waitForPixels?: boolean }
): Promise<Record<string, string>> {
  return batchResolveMediaUrls('avatars', avatarPaths, options);
}

export function invalidateAvatarUrl(avatarPath?: string | null): void {
  invalidateMediaUrl('avatars', avatarPath);
}

export function clearAvatarUrlCache(): void {
  avatarUrlCache.clear();
  inflightAvatarRequests.clear();
}

/**
 * Membersihkan cache RAM & Signed URL volatil saat Auto-Lock / pindah tab > 2 menit,
 * TANPA menghapus cache blob persisten di IndexedDB milik pengguna aktif.
 */
export function clearVolatileMediaCaches(): void {
  clearCoverUrlCache();
  clearAvatarUrlCache();
  revokeAllPreloadedBlobs();
  preloadedImageUrls.clear();
  inflightImagePreloads.clear();
}

export function clearAllMediaCaches(): void {
  clearVolatileMediaCaches();
}
