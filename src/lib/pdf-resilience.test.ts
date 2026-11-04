import { test } from 'node:test';
import assert from 'node:assert';
import { 
  isSignedUrlExpired, 
  calculateNextRenewalDelay, 
  executeWithRetry, 
  isOnlineStatus, 
  shouldTriggerPdfCleanup, 
  validatePdfMimeOrExtension, 
  formatReaderError 
} from './pdf-resilience';

test('isSignedUrlExpired: accurately detects expired or near-expired tokens', () => {
  const now = Date.now();

  // URL baru saja dibuat, berlaku 3600s -> Belum kedaluwarsa
  assert.strictEqual(isSignedUrlExpired(now, 3600, 300), false);

  // URL dibuat 3400s lalu, sisa 200s (kurang dari margin 300s) -> Dianggap expired untuk memicu refresh
  const almostExpired = now - (3400 * 1000);
  assert.strictEqual(isSignedUrlExpired(almostExpired, 3600, 300), true);

  // URL dibuat 4000s lalu -> Sudah expired
  const expired = now - (4000 * 1000);
  assert.strictEqual(isSignedUrlExpired(expired, 3600, 300), true);

  // Nilai invalid
  assert.strictEqual(isSignedUrlExpired(0, 3600), true);
  assert.strictEqual(isSignedUrlExpired(now, 0), true);
});

test('calculateNextRenewalDelay: calculates safe background delay before expiration', () => {
  const now = Date.now();
  // Baru dibuat dengan masa berlaku 3600s dan margin 300s -> target renewal ~3300s (3,300,000 ms)
  const delay = calculateNextRenewalDelay(now, 3600, 300);
  assert.ok(delay >= 3290000 && delay <= 3300000, `Delay was ${delay}`);

  // Sudah lewat target renewal -> Mengembalikan minimal 1000ms
  const pastTarget = now - (3500 * 1000);
  const immediateDelay = calculateNextRenewalDelay(pastTarget, 3600, 300);
  assert.strictEqual(immediateDelay, 1000);
});

test('executeWithRetry: retries failed calls up to maxRetries with backoff', async () => {
  let attempts = 0;
  const flakyOperation = async () => {
    attempts++;
    if (attempts < 3) {
      throw new Error('Temporary network glitch');
    }
    return 'SUCCESS';
  };

  const result = await executeWithRetry(flakyOperation, {
    maxRetries: 3,
    initialDelayMs: 10,
    maxDelayMs: 50,
    backoffFactor: 2
  });

  assert.strictEqual(result, 'SUCCESS');
  assert.strictEqual(attempts, 3);
});

test('executeWithRetry: throws when maximum retries are exceeded', async () => {
  let attempts = 0;
  const failingOperation = async () => {
    attempts++;
    throw new Error('Permanent server error');
  };

  await assert.rejects(
    async () => {
      await executeWithRetry(failingOperation, {
        maxRetries: 2,
        initialDelayMs: 10,
        maxDelayMs: 30
      });
    },
    { message: 'Permanent server error' }
  );

  assert.strictEqual(attempts, 3); // 1 initial + 2 retries
});

test('shouldTriggerPdfCleanup: returns true every threshold pages for memory management', () => {
  assert.strictEqual(shouldTriggerPdfCleanup(0, 12), false);
  assert.strictEqual(shouldTriggerPdfCleanup(5, 12), false);
  assert.strictEqual(shouldTriggerPdfCleanup(12, 12), true);
  assert.strictEqual(shouldTriggerPdfCleanup(24, 12), true);
  assert.strictEqual(shouldTriggerPdfCleanup(25, 12), false);
});

test('validatePdfMimeOrExtension: checks valid .pdf file extension', () => {
  assert.strictEqual(validatePdfMimeOrExtension('buku-klasik.pdf'), true);
  assert.strictEqual(validatePdfMimeOrExtension('folder/sub/naskah.PDF'), true);
  assert.strictEqual(validatePdfMimeOrExtension('https://example.com/file.pdf?token=123'), true);
  assert.strictEqual(validatePdfMimeOrExtension('gambar.png'), false);
  assert.strictEqual(validatePdfMimeOrExtension('dokumen.docx'), false);
  assert.strictEqual(validatePdfMimeOrExtension(''), false);
});

test('formatReaderError: formats exceptions into informative Indonesian messages', () => {
  const missingError = new Error('Missing PDF "sample.pdf"');
  missingError.name = 'MissingPDFException';
  assert.ok(formatReaderError(missingError).includes('tidak ditemukan'));

  const invalidError = new Error('Invalid PDF structure');
  invalidError.name = 'InvalidPDFException';
  assert.ok(formatReaderError(invalidError).includes('Format naskah digital tidak valid'));

  const rlsError = new Error('new row violates row-level security policy');
  assert.ok(formatReaderError(rlsError).includes('Akses ditolak'));

  const cancelError = new Error('Rendering cancelled');
  cancelError.name = 'RenderingCancelledException';
  assert.ok(formatReaderError(cancelError).includes('dibatalkan'));
});
