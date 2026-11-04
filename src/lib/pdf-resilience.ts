/**
 * Utilitas Resiliensi & Manajemen Memori Pembaca PDF (Maktabah Elektronik)
 * 
 * Mengatur:
 * 1. Pelacakan masa berlaku Signed URL Supabase Storage & auto-renewal terjadwal
 * 2. Mekanisme Retry dengan Exponential Backoff saat unduh/muat naskah
 * 3. Deteksi status jaringan & penanganan offline/reconnect
 * 4. Pengendalian ambang batas pembersihan memori PDF.js (font/image cache)
 * 5. Format pesan galat berbahasa Indonesia yang informatif dan aman
 */

export interface RetryOptions {
  maxRetries?: number;
  initialDelayMs?: number;
  maxDelayMs?: number;
  backoffFactor?: number;
  isRetryable?: (err: unknown) => boolean;
}

/**
 * Memeriksa apakah Signed URL telah kedaluwarsa atau mendekati waktu kedaluwarsa.
 * @param issuedAtMs Waktu pembuatan signed URL dalam timestamp milidetik (Date.now())
 * @param expiresInSec Durasi masa berlaku dari Supabase Storage dalam detik (misal 3600)
 * @param marginSec Ambang batas toleransi pra-kedaluwarsa (default 300 detik / 5 menit)
 */
export function isSignedUrlExpired(
  issuedAtMs: number, 
  expiresInSec: number, 
  marginSec: number = 300
): boolean {
  if (!issuedAtMs || expiresInSec <= 0) return true;
  const now = Date.now();
  const expiryTimeMs = issuedAtMs + (expiresInSec * 1000);
  const marginMs = marginSec * 1000;
  return now >= (expiryTimeMs - marginMs);
}

/**
 * Menghitung waktu tunggu (delay dalam milidetik) sebelum pembaruan Signed URL berikutnya
 * agar URL diperbarui sebelum habis masa berlakunya tanpa menginterupsi pembaca.
 */
export function calculateNextRenewalDelay(
  issuedAtMs: number, 
  expiresInSec: number, 
  marginSec: number = 300
): number {
  if (!issuedAtMs || expiresInSec <= 0) return 1000;
  const now = Date.now();
  const targetRefreshTimeMs = issuedAtMs + ((expiresInSec - marginSec) * 1000);
  const delay = targetRefreshTimeMs - now;
  // Minimal delay 1 detik, maksimal 24 jam
  return Math.max(1000, Math.min(delay, 24 * 60 * 60 * 1000));
}

/**
 * Menjalankan fungsi asinkron dengan pengulangan otomatis (Exponential Backoff Retry)
 * Sangat berguna ketika terjadi fluktuasi koneksi saat mengambil potongan naskah atau tiket baca.
 */
export async function executeWithRetry<T>(
  operation: () => Promise<T>,
  options: RetryOptions = {}
): Promise<T> {
  const {
    maxRetries = 3,
    initialDelayMs = 400,
    maxDelayMs = 3000,
    backoffFactor = 2,
    isRetryable = () => true
  } = options;

  let attempt = 0;
  let delay = initialDelayMs;

  while (true) {
    try {
      return await operation();
    } catch (err) {
      attempt++;
      if (attempt > maxRetries || !isRetryable(err)) {
        throw err;
      }

      await new Promise(resolve => setTimeout(resolve, delay));
      delay = Math.min(delay * backoffFactor, maxDelayMs);
    }
  }
}

/**
 * Mengecek apakah peramban saat ini terhubung ke jaringan internet.
 */
export function isOnlineStatus(): boolean {
  if (typeof navigator !== 'undefined' && typeof navigator.onLine === 'boolean') {
    return navigator.onLine;
  }
  return true;
}

/**
 * Menentukan apakah pembersihan memori PDF.js (pdfDoc.cleanup()) perlu dipicu
 * setelah membuka sejumlah halaman untuk menjaga konsumsi RAM tetap rendah pada perangkat mobile.
 */
export function shouldTriggerPdfCleanup(
  pagesRenderedCount: number, 
  threshold: number = 12
): boolean {
  if (pagesRenderedCount <= 0 || threshold <= 0) return false;
  return pagesRenderedCount % threshold === 0;
}

/**
 * Memvalidasi apakah ekstensi berkas atau path adalah berkas PDF yang sah.
 */
export function validatePdfMimeOrExtension(filenameOrPath: string): boolean {
  if (!filenameOrPath || typeof filenameOrPath !== 'string') return false;
  const clean = filenameOrPath.split('?')[0].trim().toLowerCase();
  return clean.endsWith('.pdf');
}

/**
 * Memformat berbagai galat PDF.js, Supabase Storage, dan jaringan ke teks ramah pemustaka.
 */
export function formatReaderError(error: unknown): string {
  if (!error) return 'Terjadi kendala yang tidak diketahui saat membuka naskah.';

  const errStr = error instanceof Error ? error.message : String(error);
  const errName = error instanceof Error ? error.name : '';

  if (errName === 'RenderingCancelledException' || errStr.includes('RenderingCancelledException') || errStr.includes('Rendering cancelled')) {
    return 'Render halaman dibatalkan oleh navigasi.';
  }

  if (errStr.includes('startCleanup') || errStr.includes('currently rendering')) {
    return 'Halaman sedang dalam proses rendering.';
  }

  if (errName === 'MissingPDFException' || errStr.includes('Missing PDF')) {
    return 'Berkas naskah PDF tidak ditemukan di repositori privat.';
  }

  if (errName === 'InvalidPDFException' || errStr.includes('Invalid PDF structure')) {
    return 'Format naskah digital tidak valid atau berkas PDF mengalami kerusakan.';
  }

  if (errName === 'PasswordException' || errStr.includes('password')) {
    return 'Naskah ini terkunci dengan kata sandi dan tidak dapat dibaca langsung.';
  }

  if (errStr.includes('403') || errStr.includes('Akses ditolak') || errStr.includes('row-level security')) {
    return 'Akses ditolak: Tiket baca kedaluwarsa atau Anda tidak memiliki izin untuk membaca buku ini.';
  }

  if (errStr.includes('Failed to fetch') || errStr.includes('NetworkError') || !isOnlineStatus()) {
    return 'Koneksi jaringan terputus. Pastikan perangkat Anda terhubung ke internet untuk memuat halaman.';
  }

  return errStr.length > 120 ? `${errStr.substring(0, 120)}...` : errStr;
}
