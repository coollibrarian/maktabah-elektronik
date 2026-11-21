/**
 * Helper fungsi untuk navigasi, kalkulasi zoom, kalkulasi progress pembaca PDF,
 * serta kalkulasi halaman mode Flipbook HTML5 interaktif.
 */

export interface FlipbookSpread {
  leftPage: number | null;
  rightPage: number | null;
}

export function calculateNextPage(currentPage: number, totalPages: number, step: number = 1): number {
  if (totalPages <= 0) return 1;
  return Math.min(totalPages, currentPage + step);
}

export function calculatePrevPage(currentPage: number, step: number = 1): number {
  return Math.max(1, currentPage - step);
}

export function calculateZoom(currentScale: number, delta: number, min: number = 0.6, max: number = 2.5): number {
  const next = currentScale + delta;
  const clamped = Math.max(min, Math.min(max, next));
  return Number(clamped.toFixed(2));
}

export interface PanOffset {
  x: number;
  y: number;
}

/**
 * Membatasi pergeseran (pan) teks saat mode Zoom In aktif di dalam wadah buku berukuran tetap,
 * sehingga konten terfokus jelas tanpa mengubah ukuran/bentuk luar buku atau keluar dari frame.
 */
export function clampPanOffset(
  panX: number,
  panY: number,
  viewportWidth: number,
  viewportHeight: number,
  zoom: number
): PanOffset {
  if (zoom <= 1 || viewportWidth <= 0 || viewportHeight <= 0) {
    return { x: 0, y: 0 };
  }
  const maxX = Math.max(0, (viewportWidth * (zoom - 1)) / 2);
  const maxY = Math.max(0, (viewportHeight * (zoom - 1)) / 2);
  return {
    x: Math.max(-maxX, Math.min(maxX, panX)),
    y: Math.max(-maxY, Math.min(maxY, panY)),
  };
}

/**
 * Menghitung level zoom fokus teks baru dari rasio jarak dua jari (Pinch-to-Zoom Mobile).
 */
export function calculatePinchZoom(
  startZoom: number,
  startDistance: number,
  currentDistance: number,
  min: number = 1.0,
  max: number = 3.0
): number {
  if (startDistance <= 0 || currentDistance <= 0) {
    return Math.max(min, Math.min(max, Number(startZoom.toFixed(2))));
  }
  const raw = startZoom * (currentDistance / startDistance);
  const clamped = Math.max(min, Math.min(max, raw));
  return Number(clamped.toFixed(3));
}

/**
 * Menjaga titik fokus di bawah dua jari / ketukan ganda tetap berada di posisi yang sama
 * saat skala fokus teks berubah di dalam wadah buku berukuran tetap.
 */
export function calculateFocalPanOffset(
  oldPanX: number,
  oldPanY: number,
  oldZoom: number,
  newZoom: number,
  focalOffsetX: number,
  focalOffsetY: number,
  viewportWidth: number,
  viewportHeight: number
): PanOffset {
  if (newZoom <= 1 || oldZoom <= 0) {
    return { x: 0, y: 0 };
  }
  const ratio = newZoom / oldZoom;
  const nextX = focalOffsetX * (1 - ratio) + oldPanX * ratio;
  const nextY = focalOffsetY * (1 - ratio) + oldPanY * ratio;
  return clampPanOffset(nextX, nextY, viewportWidth, viewportHeight, newZoom);
}

export interface PdfOutlineNode {
  id: string;
  title: string;
  pageNumber: number | null;
  level: number;
}

/**
 * Menentukan ID item Daftar Isi yang sedang aktif berdasarkan nomor halaman saat ini.
 */
export function findActiveOutlineItemId(
  items: PdfOutlineNode[],
  currentPage: number
): string | null {
  let activeId: string | null = null;
  for (const item of items) {
    if (item.pageNumber !== null && item.pageNumber <= currentPage) {
      activeId = item.id;
    }
  }
  return activeId;
}

export interface InBookSearchMatch {
  id: string;
  pageNumber: number;
  matchIndex: number;
  before: string;
  match: string;
  after: string;
}

const ARABIC_DIACRITIC_REGEX = /[\u064B-\u065F\u0670\u0640]/;

export function normalizeSearchText(text: string, ignoreArabicDiacritics: boolean = true): string {
  const collapsed = text.replace(/\s+/g, ' ').trim().toLowerCase();
  if (!ignoreArabicDiacritics) return collapsed;
  return collapsed.replace(/[\u064B-\u065F\u0670\u0640]/g, '');
}

/**
 * Mengekstrak cuplikan konteks kalimat untuk setiap kata kunci yang ditemukan pada suatu halaman PDF.
 * Mendukung pencarian teks Latin maupun Arab (dengan toleransi harakat).
 */
export function extractSearchSnippets(
  pageText: string,
  query: string,
  pageNumber: number,
  maxMatchesPerPage: number = 5,
  contextRadius: number = 38
): InBookSearchMatch[] {
  const cleanOriginal = pageText.replace(/\s+/g, ' ').trim();
  const normalizedQuery = normalizeSearchText(query, true);
  if (!cleanOriginal || normalizedQuery.length < 2) return [];

  const normalizedChars: string[] = [];
  const origIdxMap: number[] = [];

  for (let i = 0; i < cleanOriginal.length; i++) {
    const ch = cleanOriginal[i];
    if (ARABIC_DIACRITIC_REGEX.test(ch)) {
      continue;
    }
    normalizedChars.push(ch.toLowerCase());
    origIdxMap.push(i);
  }

  const normalizedPage = normalizedChars.join('');
  const results: InBookSearchMatch[] = [];
  let cursor = 0;
  let matchCount = 0;

  while (cursor <= normalizedPage.length - normalizedQuery.length && matchCount < maxMatchesPerPage) {
    const foundIdx = normalizedPage.indexOf(normalizedQuery, cursor);
    if (foundIdx === -1) break;

    const origStart = origIdxMap[foundIdx];
    let origEnd = origIdxMap[foundIdx + normalizedQuery.length - 1] + 1;
    while (origEnd < cleanOriginal.length && ARABIC_DIACRITIC_REGEX.test(cleanOriginal[origEnd])) {
      origEnd++;
    }

    const sliceStart = Math.max(0, origStart - contextRadius);
    const sliceEnd = Math.min(cleanOriginal.length, origEnd + contextRadius);

    const beforePrefix = sliceStart > 0 ? '…' : '';
    const afterSuffix = sliceEnd < cleanOriginal.length ? '…' : '';

    results.push({
      id: `p${pageNumber}-m${matchCount}-${foundIdx}`,
      pageNumber,
      matchIndex: matchCount,
      before: `${beforePrefix}${cleanOriginal.slice(sliceStart, origStart)}`,
      match: cleanOriginal.slice(origStart, origEnd),
      after: `${cleanOriginal.slice(origEnd, sliceEnd)}${afterSuffix}`,
    });

    matchCount++;
    cursor = foundIdx + normalizedQuery.length;
  }

  return results;
}

export function calculateReadingProgress(currentPage: number, totalPages: number): number {
  if (totalPages <= 0) return 0;
  const percent = Math.round((currentPage / totalPages) * 100);
  return Math.max(0, Math.min(100, percent));
}

/**
 * Menghitung bentangan dua halaman (spread) untuk mode Flipbook:
 * - Halaman 1 (Cover / Sampul Depan): tampil di sisi kanan sendirian.
 * - Halaman genap berada di kiri, halaman ganjil berada di kanan (format standar buku cetak).
 */
export function getFlipbookSpread(currentPage: number, totalPages: number): FlipbookSpread {
  if (totalPages <= 0) {
    return { leftPage: null, rightPage: null };
  }
  if (currentPage <= 1) {
    return { leftPage: null, rightPage: 1 };
  }

  // Jika currentPage ganjil, bentangan dimulai dari nomor genap sebelumnya
  const left = currentPage % 2 === 1 ? currentPage - 1 : currentPage;
  const right = left + 1 <= totalPages ? left + 1 : null;
  return { leftPage: left, rightPage: right };
}

/**
 * Menghitung nomor halaman tujuan saat membalik ke bentangan berikutnya di Flipbook
 */
export function getNextFlipbookPage(currentPage: number, totalPages: number): number {
  if (totalPages <= 0) return 1;
  if (currentPage <= 1) {
    return totalPages >= 2 ? 2 : 1;
  }
  const currentLeft = currentPage % 2 === 1 ? currentPage - 1 : currentPage;
  const nextLeft = currentLeft + 2;
  return Math.min(totalPages, nextLeft);
}

/**
 * Menghitung nomor halaman tujuan saat membalik ke bentangan sebelumnya di Flipbook
 */
export function getPrevFlipbookPage(currentPage: number): number {
  if (currentPage <= 2) {
    return 1;
  }
  const currentLeft = currentPage % 2 === 1 ? currentPage - 1 : currentPage;
  const prevLeft = currentLeft - 2;
  return Math.max(1, prevLeft);
}

/**
 * Memainkan efek suara desiran kertas lembut (paper turn rustle) menggunakan Web Audio API.
 * Berjalan murni di browser tanpa aset berkas eksternal dan bebas latensi.
 */
export function playPaperRustleSound(volume: number = 0.25): void {
  try {
    const AudioContextClass = typeof window !== 'undefined' 
      ? (window.AudioContext || (window as any).webkitAudioContext) 
      : null;
    if (!AudioContextClass) return;

    const ctx = new AudioContextClass();
    const duration = 0.25;
    const sampleRate = ctx.sampleRate;
    const buffer = ctx.createBuffer(1, Math.floor(sampleRate * duration), sampleRate);
    const data = buffer.getChannelData(0);

    for (let i = 0; i < data.length; i++) {
      const progress = i / data.length;
      const envelope = Math.pow(1 - progress, 2.2) * Math.sin(progress * Math.PI);
      data[i] = (Math.random() * 2 - 1) * envelope;
    }

    const source = ctx.createBufferSource();
    source.buffer = buffer;

    const filter = ctx.createBiquadFilter();
    filter.type = 'bandpass';
    filter.frequency.setValueAtTime(1400, ctx.currentTime);
    filter.Q.setValueAtTime(0.8, ctx.currentTime);

    const gainNode = ctx.createGain();
    gainNode.gain.setValueAtTime(volume, ctx.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + duration);

    source.connect(filter);
    filter.connect(gainNode);
    gainNode.connect(ctx.destination);

    source.start();
    source.onended = () => {
      ctx.close().catch(() => {});
    };
  } catch {
    // Abaikan jika browser belum menerima interaksi pengguna untuk audio
  }
}

/**
 * Menentukan mode tampilan awal pembaca PDF berdasarkan lebar layar:
 * - Smartphone (< 768px): default 1 halaman (`single`) agar teks besar & hemat RAM WebView Android.
 * - Tablet & Desktop (>= 768px): default Flipbook 2 halaman (`flipbook`).
 */
export function getInitialReaderViewMode(viewportWidth: number): 'single' | 'flipbook' {
  if (!Number.isFinite(viewportWidth)) return 'flipbook';
  return viewportWidth < 768 ? 'single' : 'flipbook';
}

export interface MobileSwipeInput {
  startX: number;
  startY: number;
  endX: number;
  endY: number;
  textZoom: number;
  isPinching: boolean;
  inPinchCooldown: boolean;
  minSwipeDistancePx?: number;
  maxTapMovementPx?: number;
}

export type MobileSwipeAction = 'next' | 'prev' | 'tap' | 'ignore';

/**
 * Menerjemahkan gestur sentuh satu jari di layar pembaca PDF mobile:
 * - Nonaktif saat sedang zoom (`textZoom > 1`), cubitan dua jari (`isPinching`), atau cooldown pinch.
 * - Swipe horizontal dominan (`|dx| >= minSwipeDistancePx` dan `|dx| > |dy| * 1.35`) membalik halaman.
 * - Sentuhan diam ringan (`jarak < maxTapMovementPx`) diidentifikasi sebagai `'tap'` untuk toggle mode imersif.
 */
export function resolveMobileSwipeAction(input: MobileSwipeInput): MobileSwipeAction {
  if (input.textZoom > 1.0 || input.isPinching || input.inPinchCooldown) {
    return 'ignore';
  }
  const dx = input.endX - input.startX;
  const dy = input.endY - input.startY;
  const absX = Math.abs(dx);
  const absY = Math.abs(dy);
  const minSwipe = input.minSwipeDistancePx ?? 46;
  const maxTap = input.maxTapMovementPx ?? 12;

  if (absX >= minSwipe && absX > absY * 1.35) {
    return dx < 0 ? 'next' : 'prev';
  }
  if (Math.hypot(dx, dy) <= maxTap) {
    return 'tap';
  }
  return 'ignore';
}

// ==========================================
// MODE FOKUS & PENGINGAT ISTIRAHAT MATA (20-20-20)
// ==========================================

export const EYE_REST_INTERVAL_OPTIONS_MINUTES = [20, 30, 45] as const;
export type EyeRestIntervalMinutes = (typeof EYE_REST_INTERVAL_OPTIONS_MINUTES)[number];
export const EYE_REST_DEFAULT_INTERVAL_MINUTES: EyeRestIntervalMinutes = 20;
export const EYE_REST_BREAK_SECONDS = 20;
export const EYE_REST_SNOOZE_SECONDS = 5 * 60;

export interface EyeRestPreference {
  enabled: boolean;
  intervalMinutes: EyeRestIntervalMinutes;
}

const EYE_REST_PREF_PREFIX = 'maktabah_eye_rest_pref_';
const fallbackEyeRestMemory = new Map<string, string>();

export function normalizeEyeRestInterval(value: unknown): EyeRestIntervalMinutes {
  const num = Number(value);
  if (num === 30) return 30;
  if (num === 45) return 45;
  return EYE_REST_DEFAULT_INTERVAL_MINUTES;
}

export function getEyeRestPreferenceStorageKey(userId?: string | null): string {
  const safeUser = userId && userId.trim() ? userId.trim() : 'guest';
  return `${EYE_REST_PREF_PREFIX}${safeUser}`;
}

export function readEyeRestPreference(userId?: string | null): EyeRestPreference {
  const key = getEyeRestPreferenceStorageKey(userId);
  try {
    const raw =
      typeof window !== 'undefined' && window.localStorage
        ? window.localStorage.getItem(key)
        : fallbackEyeRestMemory.get(key) ?? null;
    if (!raw) {
      return { enabled: true, intervalMinutes: EYE_REST_DEFAULT_INTERVAL_MINUTES };
    }
    const parsed = JSON.parse(raw) as Partial<EyeRestPreference>;
    return {
      enabled: typeof parsed.enabled === 'boolean' ? parsed.enabled : true,
      intervalMinutes: normalizeEyeRestInterval(parsed.intervalMinutes),
    };
  } catch {
    return { enabled: true, intervalMinutes: EYE_REST_DEFAULT_INTERVAL_MINUTES };
  }
}

export function writeEyeRestPreference(
  pref: EyeRestPreference,
  userId?: string | null
): EyeRestPreference {
  const sanitized: EyeRestPreference = {
    enabled: Boolean(pref.enabled),
    intervalMinutes: normalizeEyeRestInterval(pref.intervalMinutes),
  };
  const key = getEyeRestPreferenceStorageKey(userId);
  const serialized = JSON.stringify(sanitized);
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      window.localStorage.setItem(key, serialized);
    } else {
      fallbackEyeRestMemory.set(key, serialized);
    }
  } catch {
    fallbackEyeRestMemory.set(key, serialized);
  }
  return sanitized;
}

/**
 * Menentukan apakah pengingat istirahat mata (20-20-20) sudah waktunya muncul
 * berdasarkan detik baca aktif dan target detik pengingat berikutnya.
 */
export function shouldTriggerEyeRestReminder(
  elapsedActiveSeconds: number,
  nextReminderAtSeconds: number,
  enabled: boolean
): boolean {
  if (!enabled) return false;
  if (!Number.isFinite(elapsedActiveSeconds) || !Number.isFinite(nextReminderAtSeconds)) {
    return false;
  }
  if (nextReminderAtSeconds <= 0) return false;
  return elapsedActiveSeconds >= nextReminderAtSeconds;
}

/**
 * Menghitung sisa detik hingga pengingat istirahat mata berikutnya.
 */
export function calculateEyeRestRemainingSeconds(
  elapsedActiveSeconds: number,
  nextReminderAtSeconds: number
): number {
  if (!Number.isFinite(elapsedActiveSeconds) || !Number.isFinite(nextReminderAtSeconds)) {
    return 0;
  }
  return Math.max(0, Math.floor(nextReminderAtSeconds - elapsedActiveSeconds));
}

/**
 * Memformat detik menjadi mm:ss untuk indikator hitung mundur istirahat mata.
 */
export function formatCountdownSeconds(totalSeconds: number): string {
  const safe = Math.max(0, Math.floor(Number.isFinite(totalSeconds) ? totalSeconds : 0));
  const mins = Math.floor(safe / 60);
  const secs = safe % 60;
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
}
