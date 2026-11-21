import { isTauriRuntime } from './runtime';

const TAURI_SW_RELOAD_GUARD_KEY = 'maktabah_tauri_sw_purged_v4';

/**
 * Menentukan apakah Service Worker PWA boleh didaftarkan pada runtime saat ini.
 * - Web Browser (PWA): true (mendukung caching aset statis PWA).
 * - Tauri Native (Desktop & Android): false — seluruh aset frontend sudah tertanam lokal
 *   di dalam biner aplikasi; Service Worker justru dapat menahan versi lama (mis. v3.0.0)
 *   di WebView2/WKWebView saat pengguna melakukan upgrade ke v4.0.0+.
 */
export function shouldRegisterPwaServiceWorker(isTauri: boolean): boolean {
  return !isTauri;
}

/**
 * Hanya mengenali cache milik Workbox / VitePWA agar pembersihan tidak pernah menyentuh
 * data brankas offline terenkripsi, IndexedDB, maupun localStorage pengguna.
 */
export function isWorkboxPrecacheName(cacheName: string): boolean {
  const lower = (cacheName || '').toLowerCase();
  return (
    lower.includes('workbox') ||
    lower.includes('precache') ||
    lower.includes('vite-pwa')
  );
}

/**
 * Membersihkan Service Worker & Workbox precache peninggalan versi lama (mis. v3.0.0)
 * yang tersisa di profil WebView2 Desktop / Android saat aplikasi Tauri diperbarui ke v4.0.0.
 */
export async function cleanupStaleTauriServiceWorkers(): Promise<{
  unregisteredCount: number;
  deletedCachesCount: number;
  reloaded: boolean;
}> {
  if (typeof window === 'undefined' || !isTauriRuntime()) {
    return { unregisteredCount: 0, deletedCachesCount: 0, reloaded: false };
  }

  let unregisteredCount = 0;
  let deletedCachesCount = 0;
  let hadController = false;

  try {
    if ('serviceWorker' in navigator) {
      hadController = Boolean(navigator.serviceWorker.controller);
      const registrations = await navigator.serviceWorker.getRegistrations();
      for (const reg of registrations) {
        try {
          const ok = await reg.unregister();
          if (ok) unregisteredCount += 1;
        } catch {
          // Abaikan error unregister individu
        }
      }
    }
  } catch {
    // Abaikan jika WebView membatasi ServiceWorker API
  }

  try {
    if ('caches' in window && typeof window.caches?.keys === 'function') {
      const names = await window.caches.keys();
      for (const name of names) {
        if (isWorkboxPrecacheName(name)) {
          try {
            const ok = await window.caches.delete(name);
            if (ok) deletedCachesCount += 1;
          } catch {
            // Abaikan error hapus cache individu
          }
        }
      }
    }
  } catch {
    // Abaikan jika CacheStorage tidak tersedia
  }

  // Jika halaman ini baru saja dilayani oleh Service Worker versi lama, muat ulang sekali
  // agar bundel lokal terbaru dari biner Tauri v4.0.0 langsung tampil.
  let reloaded = false;
  if ((hadController || unregisteredCount > 0) && typeof sessionStorage !== 'undefined') {
    try {
      if (!sessionStorage.getItem(TAURI_SW_RELOAD_GUARD_KEY)) {
        sessionStorage.setItem(TAURI_SW_RELOAD_GUARD_KEY, '1');
        reloaded = true;
        window.location.reload();
      }
    } catch {
      // Abaikan jika sessionStorage tidak tersedia
    }
  }

  return { unregisteredCount, deletedCachesCount, reloaded };
}
