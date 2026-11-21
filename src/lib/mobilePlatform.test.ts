import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import test from 'node:test';
import {
  APP_VERSION,
  detectPlatformKind,
  getPasswordResetRedirectUrl,
  getPlatformDisplayLabel,
  isMobileViewport
} from './platform/runtime';
import {
  DEFAULT_MOBILE_VAULT_QUOTA_BYTES,
  DEFAULT_VAULT_QUOTA_BYTES,
  GB,
  MB,
  getDefaultVaultQuotaBytes
} from './platform/localFileVault';
import {
  getInitialReaderViewMode,
  resolveMobileSwipeAction
} from './reader-helpers';
import { MobileBackStack } from './mobileBackStack';
import { createMobileBackCoordinator } from '../hooks/useMobileBackHandler';

test('detectPlatformKind membedakan Android Tauri, Desktop Tauri, dan Web Browser secara akurat', () => {
  const androidUa =
    'Mozilla/5.0 (Linux; Android 14; Pixel 8 Build/UQ1A) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/126.0.0.0 Mobile Safari/537.36';
  const windowsUa =
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36';

  assert.equal(
    detectPlatformKind({ hasTauriBridge: true, userAgent: androidUa }),
    'android_tauri'
  );
  assert.equal(
    detectPlatformKind({ hasTauriBridge: true, userAgent: windowsUa }),
    'desktop_tauri'
  );
  assert.equal(
    detectPlatformKind({ hasTauriBridge: false, userAgent: androidUa }),
    'web'
  );
  assert.equal(
    detectPlatformKind({ hasTauriBridge: false, userAgent: windowsUa }),
    'web'
  );
});

test('getPlatformDisplayLabel menampilkan label yang jelas untuk Android, Desktop, dan Web', () => {
  assert.equal(getPlatformDisplayLabel(true, 'android_tauri'), 'Android Native (Tauri)');
  assert.equal(getPlatformDisplayLabel(false, 'android_tauri'), 'Native Android (Tauri)');
  assert.equal(getPlatformDisplayLabel(true, 'desktop_tauri'), 'Desktop Native (Tauri)');
  assert.equal(getPlatformDisplayLabel(true, 'web'), 'Web Browser (PWA)');
});

test('getDefaultVaultQuotaBytes menetapkan default 500 MB di Android Mobile dan 1 GB di Desktop/Web', () => {
  assert.equal(DEFAULT_MOBILE_VAULT_QUOTA_BYTES, 500 * MB);
  assert.equal(DEFAULT_VAULT_QUOTA_BYTES, 1 * GB);
  assert.equal(getDefaultVaultQuotaBytes('android_tauri'), 500 * MB);
  assert.equal(getDefaultVaultQuotaBytes('desktop_tauri'), 1 * GB);
  assert.equal(getDefaultVaultQuotaBytes('web'), 1 * GB);
});

test('getInitialReaderViewMode & isMobileViewport memilih mode 1 halaman otomatis di smartphone', () => {
  assert.equal(isMobileViewport(360), true);
  assert.equal(isMobileViewport(430), true);
  assert.equal(isMobileViewport(767), true);
  assert.equal(isMobileViewport(768), false);

  assert.equal(getInitialReaderViewMode(360), 'single');
  assert.equal(getInitialReaderViewMode(412), 'single');
  assert.equal(getInitialReaderViewMode(767), 'single');
  assert.equal(getInitialReaderViewMode(768), 'flipbook');
  assert.equal(getInitialReaderViewMode(1440), 'flipbook');
});

test('resolveMobileSwipeAction mendeteksi swipe kiri/kanan, tap imersif, dan menolak gestur saat zoom/pinch', () => {
  // Swipe ke kiri -> halaman berikutnya
  assert.equal(
    resolveMobileSwipeAction({
      startX: 280,
      startY: 300,
      endX: 180,
      endY: 312,
      textZoom: 1.0,
      isPinching: false,
      inPinchCooldown: false
    }),
    'next'
  );

  // Swipe ke kanan -> halaman sebelumnya
  assert.equal(
    resolveMobileSwipeAction({
      startX: 120,
      startY: 300,
      endX: 230,
      endY: 295,
      textZoom: 1.0,
      isPinching: false,
      inPinchCooldown: false
    }),
    'prev'
  );

  // Scroll vertikal dominan -> diabaikan (tidak membalik halaman)
  assert.equal(
    resolveMobileSwipeAction({
      startX: 200,
      startY: 200,
      endX: 250,
      endY: 320,
      textZoom: 1.0,
      isPinching: false,
      inPinchCooldown: false
    }),
    'ignore'
  );

  // Tap ringan -> toggle mode imersif
  assert.equal(
    resolveMobileSwipeAction({
      startX: 190,
      startY: 340,
      endX: 193,
      endY: 344,
      textZoom: 1.0,
      isPinching: false,
      inPinchCooldown: false
    }),
    'tap'
  );

  // Saat sedang zoom > 1.0x -> diabaikan agar panning mulus
  assert.equal(
    resolveMobileSwipeAction({
      startX: 280,
      startY: 300,
      endX: 120,
      endY: 300,
      textZoom: 1.75,
      isPinching: false,
      inPinchCooldown: false
    }),
    'ignore'
  );

  // Saat pinch dua jari atau cooldown aktif -> diabaikan
  assert.equal(
    resolveMobileSwipeAction({
      startX: 280,
      startY: 300,
      endX: 120,
      endY: 300,
      textZoom: 1.0,
      isPinching: true,
      inPinchCooldown: false
    }),
    'ignore'
  );
  assert.equal(
    resolveMobileSwipeAction({
      startX: 190,
      startY: 340,
      endX: 191,
      endY: 341,
      textZoom: 1.0,
      isPinching: false,
      inPinchCooldown: true
    }),
    'ignore'
  );
});

test('MobileBackStack menutup lapisan Android sesuai urutan prioritas tertinggi terlebih dahulu', () => {
  const stack = new MobileBackStack();
  const closedOrder: string[] = [];

  stack.register('drawer', 10, () => closedOrder.push('drawer'));
  stack.register('book-detail', 25, () => closedOrder.push('book-detail'));
  stack.register('pdf-reader', 30, () => closedOrder.push('pdf-reader'));
  stack.register('citation-modal', 40, () => closedOrder.push('citation-modal'));
  stack.register('reader-nav-drawer', 45, () => closedOrder.push('reader-nav-drawer'));

  assert.equal(stack.size(), 5);
  assert.equal(stack.handleBack(), true);
  assert.equal(stack.handleBack(), true);
  assert.equal(stack.handleBack(), true);

  // Tutup book-detail lewat tombol X (unregister) sebelum tombol Back berikutnya
  stack.unregister('book-detail');

  assert.equal(stack.handleBack(), true);
  assert.equal(stack.handleBack(), false);

  assert.deepEqual(closedOrder, [
    'reader-nav-drawer',
    'citation-modal',
    'pdf-reader',
    'drawer'
  ]);
});

test('MobileBackStack menggunakan urutan LIFO saat dua lapisan memiliki prioritas sama', () => {
  const stack = new MobileBackStack();
  const closed: string[] = [];

  stack.register('modal-a', 20, () => closed.push('modal-a'));
  stack.register('modal-b', 20, () => closed.push('modal-b'));

  assert.equal(stack.handleBack(), true);
  assert.equal(stack.handleBack(), true);
  assert.deepEqual(closed, ['modal-b', 'modal-a']);
});

test('createMobileBackCoordinator mencegah popstate drawer menutup pdf-reader di bawahnya', () => {
  const stack = new MobileBackStack();
  const coordinator = createMobileBackCoordinator(stack);
  const closed: string[] = [];
  let historyBackCalls = 0;

  stack.register('pdf-reader', 30, () => closed.push('pdf-reader'));
  stack.register('reader-nav-drawer', 40, () => closed.push('reader-nav-drawer'));

  // Simulasikan penutupan drawer lewat tombol (X) atau klik hasil pencarian kata:
  // layer teratas di-unregister, lalu programmatic history.back() dipanggil.
  stack.unregister('reader-nav-drawer');
  coordinator.scheduleProgrammaticBack(
    'drawer-layer-id',
    () => {
      historyBackCalls += 1;
    },
    'drawer-layer-id'
  );

  assert.equal(historyBackCalls, 1);
  assert.equal(coordinator.getPendingProgrammaticBackCount(), 1);

  // Event popstate asinkron dari history.back() harus diserap dan TIDAK menutup pdf-reader
  assert.equal(coordinator.handlePopState(), false);
  assert.equal(coordinator.getPendingProgrammaticBackCount(), 0);
  assert.equal(closed.length, 0);

  // Saat pengguna menekan tombol Back hardware berikutnya, pdf-reader baru ikut tertutup
  assert.equal(coordinator.handlePopState(), true);
  assert.deepEqual([...closed], ['pdf-reader']);

  // Layer ID yang tidak cocok tidak boleh memicu backFn atau menelan popstate berikutnya
  stack.register('book-detail', 25, () => closed.push('book-detail'));
  coordinator.scheduleProgrammaticBack(
    'drawer-layer-id',
    () => {
      historyBackCalls += 1;
    },
    'other-layer-id'
  );
  assert.equal(historyBackCalls, 1);
  assert.equal(coordinator.getPendingProgrammaticBackCount(), 0);
  assert.equal(coordinator.handlePopState(), true);
  assert.deepEqual([...closed], ['pdf-reader', 'book-detail']);

  coordinator.reset();
});

test('getPasswordResetRedirectUrl mengembalikan URL pemulihan kata sandi yang sesuai platform', () => {
  // Di lingkungan SSR/Node tanpa window -> aman mengembalikan string kosong
  assert.equal(getPasswordResetRedirectUrl(), '');

  const originalWindow = (globalThis as Record<string, unknown>).window;
  try {
    (globalThis as Record<string, unknown>).window = {
      location: { origin: 'https://maktabah.vercel.app' }
    };
    assert.equal(
      getPasswordResetRedirectUrl(),
      'https://maktabah.vercel.app/?type=recovery'
    );

    (globalThis as Record<string, unknown>).window = {
      __TAURI_INTERNALS__: { invoke: async () => undefined },
      location: { origin: 'http://localhost:3000' }
    };
    assert.equal(
      getPasswordResetRedirectUrl(),
      'maktabah://auth-callback?type=recovery'
    );
  } finally {
    if (originalWindow === undefined) {
      delete (globalThis as Record<string, unknown>).window;
    } else {
      (globalThis as Record<string, unknown>).window = originalWindow;
    }
  }
});

test('APP_VERSION (v4.0.0) sinkron di seluruh target Web (package.json), Desktop, & Mobile (Tauri)', () => {
  const rootDir = process.cwd();
  const pkg = JSON.parse(fs.readFileSync(path.join(rootDir, 'package.json'), 'utf8')) as { version: string };
  const tauriConf = JSON.parse(
    fs.readFileSync(path.join(rootDir, 'src-tauri', 'tauri.conf.json'), 'utf8')
  ) as { version: string };
  const cargoToml = fs.readFileSync(path.join(rootDir, 'src-tauri', 'Cargo.toml'), 'utf8');
  const cargoMatch = cargoToml.match(/^version\s*=\s*"([^"]+)"/m);

  assert.equal(APP_VERSION, '4.0.0');
  assert.equal(pkg.version, APP_VERSION);
  assert.equal(tauriConf.version, APP_VERSION);
  assert.equal(cargoMatch?.[1], APP_VERSION);
});

test('tauriSwCleanup menonaktifkan PWA Service Worker di Tauri Desktop/Android dan hanya menargetkan cache Workbox', async () => {
  const { shouldRegisterPwaServiceWorker, isWorkboxPrecacheName } = await import(
    './platform/tauriSwCleanup'
  );

  // Web browser tetap mendaftarkan PWA SW; Desktop & Android Tauri tidak
  assert.equal(shouldRegisterPwaServiceWorker(false), true);
  assert.equal(shouldRegisterPwaServiceWorker(true), false);

  // Hanya menghapus cache precache Workbox/VitePWA, tidak menyentuh cache lain
  assert.equal(isWorkboxPrecacheName('workbox-precache-v2-http://tauri.localhost/'), true);
  assert.equal(isWorkboxPrecacheName('vite-pwa-assets'), true);
  assert.equal(isWorkboxPrecacheName('maktabah-user-vault'), false);
  assert.equal(isWorkboxPrecacheName('google-fonts-cache'), false);
});


