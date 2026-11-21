const OWNER_STORAGE_KEY = 'maktabah_persistent_cache_owner_v1';

let fallbackMemoryOwnerId: string | null = null;

export function readPersistentCacheOwner(): string | null {
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      return window.localStorage.getItem(OWNER_STORAGE_KEY);
    }
  } catch {
    // Abaikan jika localStorage tidak tersedia
  }
  return fallbackMemoryOwnerId;
}

export function writePersistentCacheOwner(userId: string | null): void {
  fallbackMemoryOwnerId = userId;
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      if (userId) {
        window.localStorage.setItem(OWNER_STORAGE_KEY, userId);
      } else {
        window.localStorage.removeItem(OWNER_STORAGE_KEY);
      }
    }
  } catch {
    // Abaikan jika localStorage tidak tersedia
  }
}

export interface PersistentCachePurgeHooks {
  clearVolatileCaches?: () => void;
  clearFlipbookCache?: () => Promise<void>;
  clearMediaBlobCache?: () => Promise<void>;
  clearDdcTextCache?: () => Promise<void>;
  clearLocalPdfVault?: () => Promise<void>;
  clearOfflineSyncQueue?: () => void;
  clearRecentSearches?: () => void;
}

/**
 * Menghapus seluruh cache lokal persisten lintas IndexedDB, Brankas PDF Terenkripsi, dan RAM.
 * Dipanggil HANYA saat Logout manual, pencabutan sesi keamanan (intrusi/ganti password),
 * atau saat terdeteksi pergantian akun berbeda pada perangkat yang sama.
 */
export async function clearAllPersistentPrivateCaches(
  hooks?: PersistentCachePurgeHooks
): Promise<void> {
  writePersistentCacheOwner(null);

  try {
    hooks?.clearVolatileCaches?.();
  } catch {
    // Abaikan error sinkron
  }

  try {
    hooks?.clearOfflineSyncQueue?.();
  } catch {
    // Abaikan error sinkron
  }

  try {
    hooks?.clearRecentSearches?.();
  } catch {
    // Abaikan error sinkron
  }

  await Promise.allSettled([
    hooks?.clearFlipbookCache ? hooks.clearFlipbookCache() : Promise.resolve(),
    hooks?.clearMediaBlobCache ? hooks.clearMediaBlobCache() : Promise.resolve(),
    hooks?.clearDdcTextCache ? hooks.clearDdcTextCache() : Promise.resolve(),
    hooks?.clearLocalPdfVault ? hooks.clearLocalPdfVault() : Promise.resolve()
  ]);
}

/**
 * Memastikan kepemilikan cache persisten tetap terisolasi per akun pengguna.
 * - Jika akun sama login kembali setelah auto-lock 2 menit / tutup browser:
 *   cache IndexedDB (halaman PDF & sampul WebP terkompresi) DIPERTAHANKAN agar 0 KB egress ulang.
 * - Jika akun berbeda login di browser yang sama:
 *   seluruh cache persisten milik akun sebelumnya langsung dibersihkan sebelum UI privat dirender.
 */
export async function reconcilePersistentCacheOwner(
  currentUserId: string,
  hooks?: PersistentCachePurgeHooks
): Promise<{ switchedAccount: boolean; ownerId: string }> {
  const cleanUserId = (currentUserId || '').trim();
  if (!cleanUserId) {
    return { switchedAccount: false, ownerId: '' };
  }

  const previousOwner = readPersistentCacheOwner();
  if (previousOwner && previousOwner !== cleanUserId) {
    await clearAllPersistentPrivateCaches(hooks);
    writePersistentCacheOwner(cleanUserId);
    return { switchedAccount: true, ownerId: cleanUserId };
  }

  if (previousOwner !== cleanUserId) {
    writePersistentCacheOwner(cleanUserId);
  }
  return { switchedAccount: false, ownerId: cleanUserId };
}
