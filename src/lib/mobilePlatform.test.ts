import assert from 'node:assert/strict';
import test from 'node:test';
import {
  detectPlatformKind,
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
