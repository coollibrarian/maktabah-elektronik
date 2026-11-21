/**
 * Helper murni untuk kalkulasi pagination, filter, dan validasi DDC buku.
 */

export interface PaginationParams {
  totalItems: number;
  currentPage: number;
  pageSize: number;
}

export interface PaginationResult {
  totalPages: number;
  startIndex: number;
  endIndex: number;
  hasPrev: boolean;
  hasNext: boolean;
}

export function calculatePagination({ totalItems, currentPage, pageSize }: PaginationParams): PaginationResult {
  const safePageSize = Math.max(1, pageSize);
  const totalPages = Math.max(1, Math.ceil(totalItems / safePageSize));
  const safeCurrentPage = Math.min(Math.max(1, currentPage), totalPages);
  const startIndex = (safeCurrentPage - 1) * safePageSize;
  const endIndex = Math.min(startIndex + safePageSize, totalItems);

  return {
    totalPages,
    startIndex,
    endIndex,
    hasPrev: safeCurrentPage > 1,
    hasNext: safeCurrentPage < totalPages
  };
}

export function generateSlug(text: string): string {
  return text
    .toLowerCase()
    .trim()
    .replace(/[^\w\s-]/g, '')
    .replace(/[\s_-]+/g, '-')
    .replace(/^-+|-+$/g, '');
}

export function validateDdcNumber(ddc: string): boolean {
  if (!ddc.trim()) return false;
  // Format DDC umum: 3 digit angka, opsional titik diikuti angka (contoh: 297, 297.1, 005.133)
  const ddcRegex = /^\d{3}(\.\d+)?$/;
  return ddcRegex.test(ddc.trim());
}

export function validateBookPublishRequirements(book: {
  title: string;
  author: string;
  category_id?: string | null;
  cover_path?: string | null;
  pdf_path?: string | null;
}): { canPublish: boolean; missingFields: string[] } {
  const missing: string[] = [];
  if (!book.title?.trim()) missing.push('Judul buku');
  if (!book.author?.trim()) missing.push('Penulis buku');
  if (!book.category_id) missing.push('Kategori buku');
  if (!book.cover_path) missing.push('File sampul/cover');
  if (!book.pdf_path) missing.push('File naskah e-book (PDF)');

  return {
    canPublish: missing.length === 0,
    missingFields: missing
  };
}

export function validateCategoryInput(category: {
  name?: string | null;
  slug?: string | null;
  parent_id?: string | null;
  currentId?: string | null;
}): { isValid: boolean; errors: string[] } {
  const errors: string[] = [];
  const cleanName = category.name?.trim();
  const cleanSlug = category.slug?.trim();

  if (!cleanName) {
    errors.push('Nama kategori wajib diisi.');
  } else if (cleanName.length < 2) {
    errors.push('Nama kategori minimal 2 karakter.');
  }

  if (!cleanSlug) {
    errors.push('Slug kategori wajib diisi.');
  } else if (!/^[a-z0-9]+(?:-[a-z0-9]+)*$/.test(cleanSlug)) {
    errors.push('Slug hanya boleh berisi huruf kecil, angka, dan tanda hubung (-).');
  }

  if (category.currentId && category.parent_id && category.currentId === category.parent_id) {
    errors.push('Kategori tidak dapat menjadikan dirinya sendiri sebagai induk.');
  }

  return {
    isValid: errors.length === 0,
    errors
  };
}

/**
 * Membandingkan dua nomor notasi DDC secara numerik Dewey Decimal:
 * - Bagian basis dibandingkan secara numerik (misal 001 < 010 < 100 < 200).
 * - Notasi khusus nasional seperti 2X0 ditempatkan terurut (di rumpun agama Islam 200 setelah 297).
 * - Bagian desimal setelah titik dibandingkan sebagai pecahan desimal Dewey (0.01 < 0.1 < 0.12 < 0.2).
 */
export function compareDdcCodes(a: string, b: string): number {
  const codeA = (a || '').trim();
  const codeB = (b || '').trim();
  if (codeA === codeB) return 0;
  if (!codeA) return -1;
  if (!codeB) return 1;

  const [baseA, ...decPartsA] = codeA.split('.');
  const [baseB, ...decPartsB] = codeB.split('.');
  const decA = decPartsA.join('.');
  const decB = decPartsB.join('.');

  const numBaseA = Number(baseA);
  const numBaseB = Number(baseB);
  const isBaseANum = !isNaN(numBaseA) && baseA !== '';
  const isBaseBNum = !isNaN(numBaseB) && baseB !== '';

  if (isBaseANum && isBaseBNum) {
    if (numBaseA !== numBaseB) {
      return numBaseA - numBaseB;
    }
  } else if (isBaseANum && !isBaseBNum) {
    if (baseB.toUpperCase().startsWith('2X')) {
      if (numBaseA < 297) return -1;
      if (numBaseA > 297) return 1;
      return -1;
    }
    return -1;
  } else if (!isBaseANum && isBaseBNum) {
    if (baseA.toUpperCase().startsWith('2X')) {
      if (numBaseB < 297) return 1;
      if (numBaseB > 297) return -1;
      return 1;
    }
    return 1;
  } else {
    const cmp = baseA.localeCompare(baseB, undefined, { numeric: true });
    if (cmp !== 0) return cmp;
  }

  if (decA && !decB) return 1;
  if (!decA && decB) return -1;
  if (decA && decB) {
    const isPureDigitsA = /^\d+$/.test(decA);
    const isPureDigitsB = /^\d+$/.test(decB);
    if (isPureDigitsA && isPureDigitsB) {
      const fracA = Number('0.' + decA);
      const fracB = Number('0.' + decB);
      if (fracA !== fracB) {
        return fracA - fracB;
      }
      return decA.length - decB.length;
    }
    return decA.localeCompare(decB, undefined, { numeric: true });
  }

  return codeA.localeCompare(codeB, undefined, { numeric: true });
}

export type BookReadStatus = 'unread' | 'in_progress' | 'completed';
export type BookReadStatusFilter = 'all' | BookReadStatus;
export type DiscoverSortOption =
  | 'newest'
  | 'title_asc'
  | 'title_desc'
  | 'year_desc'
  | 'year_asc'
  | 'ddc_asc';

export interface ReadingProgressLike {
  bookId?: string;
  page: number;
  totalPages?: number;
  progressPercent: number;
  isCompleted?: boolean;
  updatedAt?: string;
}

/**
 * Mengklasifikasikan status baca satu buku berdasarkan catatan progresnya.
 * - completed: selesai 100% atau isCompleted === true
 * - in_progress: sedang dibaca (progressPercent > 0 atau page > 1) dan belum selesai
 * - unread: belum pernah dibaca atau progres di-reset
 */
export function classifyBookReadStatus(
  progress?: ReadingProgressLike | null
): BookReadStatus {
  if (!progress) return 'unread';
  if (progress.isCompleted || progress.progressPercent >= 100) {
    return 'completed';
  }
  if (progress.progressPercent > 0 || progress.page > 1) {
    return 'in_progress';
  }
  return 'unread';
}

export function filterBooksByReadStatus<T extends { id: string }>(
  books: T[],
  progressMap: Record<string, ReadingProgressLike | undefined>,
  filter: BookReadStatusFilter
): T[] {
  if (filter === 'all') return books;
  return books.filter((book) => classifyBookReadStatus(progressMap[book.id]) === filter);
}

export function countBooksByReadStatus<T extends { id: string }>(
  books: T[],
  progressMap: Record<string, ReadingProgressLike | undefined>
): Record<BookReadStatusFilter, number> {
  const counts: Record<BookReadStatusFilter, number> = {
    all: books.length,
    unread: 0,
    in_progress: 0,
    completed: 0
  };
  for (const book of books) {
    const status = classifyBookReadStatus(progressMap[book.id]);
    counts[status] += 1;
  }
  return counts;
}

/**
 * Mengambil ID buku yang berstatus sedang dibaca atau selesai dari peta progres pengguna
 * untuk kebutuhan filter Status Baca server-side di Discover.
 */
export function getBookIdsByReadStatus(
  progressMap: Record<string, ReadingProgressLike | undefined>,
  status: BookReadStatus
): { includeBookIds?: string[]; excludeBookIds?: string[] } {
  const entries = Object.entries(progressMap);
  if (status === 'in_progress') {
    return {
      includeBookIds: entries
        .filter(([, p]) => classifyBookReadStatus(p) === 'in_progress')
        .map(([id]) => id)
    };
  }
  if (status === 'completed') {
    return {
      includeBookIds: entries
        .filter(([, p]) => classifyBookReadStatus(p) === 'completed')
        .map(([id]) => id)
    };
  }
  // unread: semua buku yang TIDAK sedang dibaca maupun selesai
  const startedOrDoneIds = entries
    .filter(([, p]) => classifyBookReadStatus(p) !== 'unread')
    .map(([id]) => id);
  return {
    excludeBookIds: startedOrDoneIds
  };
}

/**
 * Menyusun daftar maksimal N buku "Lanjutkan Membaca" untuk strip puncak Discover,
 * diurutkan dari waktu baca paling baru (updatedAt descending).
 */
export function getContinueReadingStripItems<
  T extends { id: string },
  P extends ReadingProgressLike = ReadingProgressLike
>(
  books: T[],
  progressMap: Record<string, P | undefined>,
  limit = 4
): Array<{ book: T; progress: P }> {
  const bookMap = new Map<string, T>();
  for (const b of books) {
    bookMap.set(b.id, b);
  }

  return Object.entries(progressMap)
    .filter(([bookId, prog]) => Boolean(prog && bookMap.has(bookId) && classifyBookReadStatus(prog) === 'in_progress'))
    .sort((a, b) => {
      const timeA = a[1]?.updatedAt ? new Date(a[1].updatedAt).getTime() : 0;
      const timeB = b[1]?.updatedAt ? new Date(b[1].updatedAt).getTime() : 0;
      return timeB - timeA;
    })
    .slice(0, Math.max(1, limit))
    .map(([bookId, prog]) => ({
      book: bookMap.get(bookId)!,
      progress: prog!
    }));
}

export function hasActiveDiscoverFilters(state: {
  searchQuery: string;
  selectedCategory: string;
  selectedLanguage: string;
  selectedDdcClass: string;
  selectedReadStatus: BookReadStatusFilter;
  sortBy: DiscoverSortOption;
}): boolean {
  return Boolean(
    state.searchQuery.trim() ||
      state.selectedCategory !== 'all' ||
      state.selectedLanguage !== 'all' ||
      state.selectedDdcClass !== 'all' ||
      state.selectedReadStatus !== 'all' ||
      state.sortBy !== 'newest'
  );
}

export type StandardBookLanguageCode = 'id' | 'en' | 'ar';

export interface BookLanguageOption {
  code: StandardBookLanguageCode;
  labelId: string;
  labelEn: string;
}

export const BOOK_LANGUAGE_OPTIONS: readonly BookLanguageOption[] = [
  { code: 'id', labelId: 'Bahasa Indonesia', labelEn: 'Indonesian' },
  { code: 'en', labelId: 'Bahasa Inggris', labelEn: 'English' },
  { code: 'ar', labelId: 'Bahasa Arab', labelEn: 'Arabic' }
] as const;

export function normalizeBookLanguageCode(rawLanguage?: string | null): StandardBookLanguageCode {
  const normalized = (rawLanguage || '').trim().toLowerCase();
  if (
    normalized === 'en' ||
    normalized === 'eng' ||
    normalized === 'english' ||
    normalized === 'inggris' ||
    normalized === 'bahasa inggris'
  ) {
    return 'en';
  }
  if (
    normalized === 'ar' ||
    normalized === 'ara' ||
    normalized === 'arab' ||
    normalized === 'arabic' ||
    normalized === 'bahasa arab'
  ) {
    return 'ar';
  }
  return 'id';
}

export function getLanguageFilterAliases(rawLanguage?: string | null): string[] {
  const clean = (rawLanguage || '').trim();
  if (!clean || clean === 'all') return [];
  const code = normalizeBookLanguageCode(clean);
  if (
    code === 'id' &&
    ['id', 'ind', 'indonesia', 'indonesian', 'bahasa indonesia'].includes(clean.toLowerCase())
  ) {
    return [
      'id',
      'ID',
      'ind',
      'IND',
      'Indonesia',
      'indonesia',
      'Indonesian',
      'indonesian',
      'Bahasa Indonesia',
      'bahasa indonesia'
    ];
  }
  if (code === 'en') {
    return [
      'en',
      'EN',
      'eng',
      'ENG',
      'English',
      'english',
      'Inggris',
      'inggris',
      'Bahasa Inggris',
      'bahasa inggris'
    ];
  }
  if (code === 'ar') {
    return [
      'ar',
      'AR',
      'ara',
      'ARA',
      'Arab',
      'arab',
      'Arabic',
      'arabic',
      'Bahasa Arab',
      'bahasa arab'
    ];
  }
  return [clean];
}

export function formatBookLanguageLabel(rawLanguage?: string | null, isIndonesian = true): string {
  const clean = (rawLanguage || '').trim();
  const normalized = clean.toLowerCase();
  if (
    !normalized ||
    normalized === 'id' ||
    normalized === 'ind' ||
    normalized === 'indonesia' ||
    normalized === 'indonesian' ||
    normalized === 'bahasa indonesia'
  ) {
    return isIndonesian ? 'Bahasa Indonesia' : 'Indonesian';
  }
  if (
    normalized === 'ar' ||
    normalized === 'ara' ||
    normalized === 'arab' ||
    normalized === 'arabic' ||
    normalized === 'bahasa arab'
  ) {
    return isIndonesian ? 'Bahasa Arab' : 'Arabic';
  }
  if (
    normalized === 'en' ||
    normalized === 'eng' ||
    normalized === 'english' ||
    normalized === 'inggris' ||
    normalized === 'bahasa inggris'
  ) {
    return isIndonesian ? 'Bahasa Inggris' : 'English';
  }
  if (normalized === 'ms' || normalized === 'may' || normalized === 'melayu' || normalized === 'malay') {
    return isIndonesian ? 'Bahasa Melayu' : 'Malay';
  }
  return clean || (isIndonesian ? 'Bahasa Indonesia' : 'Indonesian');
}

export function matchesBookExtendedSearch(
  book: {
    title?: string | null;
    subtitle?: string | null;
    original_title?: string | null;
    author?: string | null;
    translator?: string | null;
    isbn?: string | null;
  },
  searchQuery?: string | null
): boolean {
  const q = (searchQuery || '').trim().toLowerCase();
  if (!q) return true;
  const fields = [
    book.title,
    book.subtitle,
    book.original_title,
    book.author,
    book.translator,
    book.isbn
  ];
  return fields.some((val) => typeof val === 'string' && val.toLowerCase().includes(q));
}

/**
 * Membersihkan karakter kontrol sintaks PostgREST (.or / logic tree) agar pencarian
 * dengan koma, tanda kurung, tanda kutip, backslash, atau wildcard tidak memicu HTTP 400
 * maupun injeksi filter.
 */
export function sanitizePostgrestSearchTerm(rawQuery?: string | null): string {
  if (!rawQuery) return '';
  return rawQuery
    .replace(/[,()\\*"']/g, ' ')
    .replace(/[%_]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
}

export function extractDdcMainClassDigit(ddcCode?: string | null): string | null {
  const trimmed = (ddcCode || '').trim();
  if (!trimmed) return null;
  const firstChar = trimmed.charAt(0);
  if (firstChar >= '0' && firstChar <= '9') {
    return firstChar;
  }
  return null;
}

/**
 * Mengekstrak 3 karakter basis notasi DDC sebelum titik desimal (misal: "297.12" -> "297", "2X0.1" -> "2X0").
 */
export function extractDdcBase3Digits(ddcCode?: string | null): string | null {
  const trimmed = (ddcCode || '').trim().toUpperCase();
  if (!trimmed) return null;
  const base = trimmed.split('.')[0] || '';
  if (base.length >= 3) {
    return base.slice(0, 3);
  }
  return null;
}

export interface RelatedBookCandidate {
  id: string;
  title?: string;
  author?: string | null;
  category_id?: string | null;
  category?: { name?: string | null } | null;
  ddc_number?: string | null;
  ddc_code?: string | null;
  language?: string | null;
  status?: string | null;
  deleted_at?: string | null;
}

export interface RelatedBookMatch<T> {
  book: T;
  score: number;
  matchReasonId: string;
  matchReasonEn: string;
}

/**
 * Menyusun rekomendasi "Naskah Serumpun" berdasarkan kedekatan klasifikasi DDC (notasi penuh, 3 digit dasar, kelas utama),
 * kesamaan kategori koleksi, penulis, dan bahasa.
 */
export function rankRelatedBooks<T extends RelatedBookCandidate>(
  targetBook: T,
  candidates: T[],
  limit = 4
): RelatedBookMatch<T>[] {
  if (!targetBook?.id || !Array.isArray(candidates) || candidates.length === 0) {
    return [];
  }

  const targetRawDdc = targetBook.ddc_number || targetBook.ddc_code || '';
  const targetDdcFull = targetRawDdc.trim().toUpperCase();
  const targetDdcBase3 = extractDdcBase3Digits(targetRawDdc);
  const targetDdcClass = extractDdcMainClassDigit(targetRawDdc);
  const targetCatId = (targetBook.category_id || '').trim();
  const targetAuthor = (targetBook.author || '').trim().toLowerCase();
  const targetLang = (targetBook.language || '').trim().toLowerCase();

  const scored: RelatedBookMatch<T>[] = [];

  for (const cand of candidates) {
    if (!cand || !cand.id || cand.id === targetBook.id) continue;
    if (cand.status && cand.status !== 'published') continue;
    if (cand.deleted_at) continue;

    let score = 0;
    const reasonsId: string[] = [];
    const reasonsEn: string[] = [];

    const candRawDdc = cand.ddc_number || cand.ddc_code || '';
    const candDdcFull = candRawDdc.trim().toUpperCase();
    const candDdcBase3 = extractDdcBase3Digits(candRawDdc);
    const candDdcClass = extractDdcMainClassDigit(candRawDdc);
    const candCatId = (cand.category_id || '').trim();
    const candAuthor = (cand.author || '').trim().toLowerCase();
    const candLang = (cand.language || '').trim().toLowerCase();

    if (targetDdcFull && candDdcFull && targetDdcFull === candDdcFull) {
      score += 65;
      reasonsId.push(`DDC ${candRawDdc}`);
      reasonsEn.push(`DDC ${candRawDdc}`);
    } else if (targetDdcBase3 && candDdcBase3 && targetDdcBase3 === candDdcBase3) {
      score += 50;
      reasonsId.push(`Serumpun DDC ${targetDdcBase3}`);
      reasonsEn.push(`Related DDC ${targetDdcBase3}`);
    } else if (targetDdcClass && candDdcClass && targetDdcClass === candDdcClass) {
      score += 25;
      reasonsId.push(`Kelas DDC ${targetDdcClass}00`);
      reasonsEn.push(`DDC Class ${targetDdcClass}00`);
    }

    if (targetCatId && candCatId && targetCatId === candCatId) {
      score += 40;
      const catName = cand.category?.name || targetBook.category?.name;
      reasonsId.push(catName ? `Kategori ${catName}` : 'Satu Kategori');
      reasonsEn.push(catName ? `${catName}` : 'Same Category');
    }

    if (targetAuthor && candAuthor && targetAuthor.length >= 3 && targetAuthor === candAuthor) {
      score += 20;
      reasonsId.push('Penulis Sama');
      reasonsEn.push('Same Author');
    }

    if (targetLang && candLang && targetLang === candLang) {
      score += 5;
    }

    if (score > 0) {
      scored.push({
        book: cand,
        score,
        matchReasonId: reasonsId[0] || 'Koleksi Terkait',
        matchReasonEn: reasonsEn[0] || 'Related Manuscript'
      });
    }
  }

  scored.sort((a, b) => {
    if (b.score !== a.score) return b.score - a.score;
    const ddcA = a.book.ddc_number || a.book.ddc_code || '';
    const ddcB = b.book.ddc_number || b.book.ddc_code || '';
    const ddcCmp = compareDdcCodes(ddcA, ddcB);
    if (ddcCmp !== 0) return ddcCmp;
    return (a.book.title || '').localeCompare(b.book.title || '');
  });

  return scored.slice(0, Math.max(1, limit));
}

const RECENT_SEARCH_STORAGE_PREFIX = 'maktabah_recent_searches_';
const fallbackRecentSearchMemory = new Map<string, string>();
const knownRecentSearchKeys = new Set<string>();

function getRecentSearchStorage(): Pick<Storage, 'getItem' | 'setItem' | 'removeItem'> {
  if (typeof window !== 'undefined' && window.localStorage) {
    return window.localStorage;
  }
  if (typeof globalThis !== 'undefined' && (globalThis as any).localStorage) {
    return (globalThis as any).localStorage;
  }
  return {
    getItem: (key: string) => fallbackRecentSearchMemory.get(key) ?? null,
    setItem: (key: string, value: string) => {
      fallbackRecentSearchMemory.set(key, value);
    },
    removeItem: (key: string) => {
      fallbackRecentSearchMemory.delete(key);
    }
  };
}

export function normalizeRecentSearchTerm(term: string): string {
  return (term || '').replace(/\s+/g, ' ').trim();
}

export function addRecentSearchTerm(
  existing: string[],
  newTerm: string,
  maxItems = 6
): string[] {
  const clean = normalizeRecentSearchTerm(newTerm);
  if (clean.length < 2) {
    return Array.isArray(existing) ? existing.slice(0, Math.max(1, maxItems)) : [];
  }
  const lower = clean.toLowerCase();
  const filtered = (Array.isArray(existing) ? existing : []).filter(
    (item) => normalizeRecentSearchTerm(item).toLowerCase() !== lower && normalizeRecentSearchTerm(item).length >= 2
  );
  return [clean, ...filtered].slice(0, Math.max(1, maxItems));
}

export function removeRecentSearchTerm(
  existing: string[],
  termToRemove: string
): string[] {
  const lower = normalizeRecentSearchTerm(termToRemove).toLowerCase();
  return (Array.isArray(existing) ? existing : []).filter(
    (item) => normalizeRecentSearchTerm(item).toLowerCase() !== lower
  );
}

export const recentSearchService = {
  getStorageKey(userId?: string | null): string {
    const safeUser = userId && userId.trim() ? userId.trim() : 'guest';
    return `${RECENT_SEARCH_STORAGE_PREFIX}${safeUser}`;
  },

  getRecentSearches(userId?: string | null): string[] {
    try {
      const raw = getRecentSearchStorage().getItem(this.getStorageKey(userId));
      if (!raw) return [];
      const parsed = JSON.parse(raw);
      if (!Array.isArray(parsed)) return [];
      return parsed
        .map((s) => (typeof s === 'string' ? normalizeRecentSearchTerm(s) : ''))
        .filter((s) => s.length >= 2)
        .slice(0, 6);
    } catch {
      return [];
    }
  },

  saveSearchTerm(term: string, userId?: string | null, maxItems = 6): string[] {
    const current = this.getRecentSearches(userId);
    const updated = addRecentSearchTerm(current, term, maxItems);
    const storageKey = this.getStorageKey(userId);
    knownRecentSearchKeys.add(storageKey);
    try {
      getRecentSearchStorage().setItem(storageKey, JSON.stringify(updated));
    } catch {
      // Abaikan jika localStorage penuh
    }
    return updated;
  },

  removeSearchTerm(term: string, userId?: string | null): string[] {
    const current = this.getRecentSearches(userId);
    const updated = removeRecentSearchTerm(current, term);
    const storageKey = this.getStorageKey(userId);
    knownRecentSearchKeys.add(storageKey);
    try {
      getRecentSearchStorage().setItem(storageKey, JSON.stringify(updated));
    } catch {
      // Abaikan
    }
    return updated;
  },

  clearRecentSearches(userId?: string | null): void {
    const storageKey = this.getStorageKey(userId);
    knownRecentSearchKeys.delete(storageKey);
    try {
      getRecentSearchStorage().removeItem(storageKey);
    } catch {
      // Abaikan
    }
  },

  clearAllRecentSearches(): void {
    for (const key of Array.from(fallbackRecentSearchMemory.keys())) {
      if (key.startsWith(RECENT_SEARCH_STORAGE_PREFIX)) {
        fallbackRecentSearchMemory.delete(key);
      }
    }
    try {
      const storage =
        typeof window !== 'undefined' && window.localStorage
          ? window.localStorage
          : typeof globalThis !== 'undefined' && (globalThis as any).localStorage
            ? ((globalThis as any).localStorage as Storage)
            : null;
      const keysToRemove = new Set<string>(knownRecentSearchKeys);
      if (storage && typeof storage.length === 'number' && typeof storage.key === 'function') {
        for (let i = 0; i < storage.length; i += 1) {
          const k = storage.key(i);
          if (k && k.startsWith(RECENT_SEARCH_STORAGE_PREFIX)) {
            keysToRemove.add(k);
          }
        }
      }
      if (storage) {
        keysToRemove.forEach((k) => storage.removeItem(k));
      }
    } catch {
      // Abaikan
    } finally {
      knownRecentSearchKeys.clear();
    }
  }
};

/**
 * Menghasilkan daftar nomor halaman + elipsis untuk pagination desktop agar ringkas dan mudah diklik.
 */
export function getVisiblePaginationPages(
  currentPage: number,
  totalPages: number
): Array<number | 'ellipsis'> {
  if (totalPages <= 1) return [1];
  if (totalPages <= 7) {
    return Array.from({ length: totalPages }, (_, idx) => idx + 1);
  }

  const safeCurrent = Math.min(Math.max(1, currentPage), totalPages);
  const pages: Array<number | 'ellipsis'> = [1];

  const windowStart = Math.max(2, safeCurrent - 1);
  const windowEnd = Math.min(totalPages - 1, safeCurrent + 1);

  if (windowStart > 2) {
    pages.push('ellipsis');
  }

  for (let p = windowStart; p <= windowEnd; p += 1) {
    pages.push(p);
  }

  if (windowEnd < totalPages - 1) {
    pages.push('ellipsis');
  }

  pages.push(totalPages);
  return pages;
}

const ALLOWED_IMAGE_EXTENSIONS = new Set(['jpg', 'jpeg', 'png', 'webp', 'gif', 'svg']);
const MIME_TO_IMAGE_EXT: Record<string, string> = {
  'image/jpeg': 'jpg',
  'image/jpg': 'jpg',
  'image/png': 'png',
  'image/webp': 'webp',
  'image/gif': 'gif',
  'image/svg+xml': 'svg',
};

/**
 * Mengekstrak ekstensi gambar yang aman dari nama file atau MIME type.
 * Mencegah ekstensi tidak valid saat file unggahan berasal dari blob/clipboard tanpa ekstensi.
 */
export function extractSafeImageExtension(file: { name?: string | null; type?: string | null }): string {
  const rawName = (file.name || '').trim();
  const lastDotIdx = rawName.lastIndexOf('.');
  if (lastDotIdx > 0 && lastDotIdx < rawName.length - 1) {
    const ext = rawName
      .slice(lastDotIdx + 1)
      .toLowerCase()
      .replace(/[^a-z0-9]/g, '');
    if (ALLOWED_IMAGE_EXTENSIONS.has(ext)) {
      return ext;
    }
  }
  const mime = (file.type || '').trim().toLowerCase();
  return MIME_TO_IMAGE_EXT[mime] || 'jpg';
}

// ==========================================
// PANEL KESEHATAN KATALOG (QA PUSTAKAWAN)
// ==========================================

export type CatalogHealthFilter =
  | 'all'
  | 'draft_missing_pdf'
  | 'draft_missing_cover'
  | 'missing_category'
  | 'ddc_needs_review'
  | 'duplicate_candidates';

export interface CatalogHealthBookRow {
  id: string;
  title?: string | null;
  author?: string | null;
  isbn?: string | null;
  status?: string | null;
  category_id?: string | null;
  cover_path?: string | null;
  pdf_path?: string | null;
  ddc_status?: string | null;
  deleted_at?: string | null;
}

export interface CatalogHealthSummary {
  totalActiveBooks: number;
  publishedBooksCount: number;
  draftBooksCount: number;
  draftMissingPdfCount: number;
  draftMissingCoverCount: number;
  missingCategoryCount: number;
  ddcNeedsReviewCount: number;
  duplicateCandidateCount: number;
  duplicateCandidateIds: string[];
  healthyBooksCount: number;
  totalIssuesCount: number;
  healthScorePercent: number;
}

function normalizeIsbnKey(isbn?: string | null): string {
  const cleaned = (isbn || '').toUpperCase().replace(/[^0-9X]/g, '');
  return cleaned.length >= 6 ? cleaned : '';
}

function normalizeTitleAuthorKey(title?: string | null, author?: string | null): string {
  const normTitle = (title || '')
    .toLowerCase()
    .replace(/[^\p{L}\p{N}\s]/gu, ' ')
    .replace(/\s+/g, ' ')
    .trim();
  const normAuthor = (author || '')
    .toLowerCase()
    .replace(/[^\p{L}\p{N}\s]/gu, ' ')
    .replace(/\s+/g, ' ')
    .trim();
  if (normTitle.length < 3) return '';
  return `${normTitle}::${normAuthor}`;
}

/**
 * Mendeteksi ID buku non-arsip yang berpotensi duplikat berdasarkan:
 * 1) ISBN ternormalisasi yang sama (minimal 6 karakter alfanumerik ISBN), atau
 * 2) Kombinasi judul + penulis ternormalisasi yang identik.
 */
export function findDuplicateCatalogBookIds(books: CatalogHealthBookRow[]): string[] {
  if (!Array.isArray(books) || books.length < 2) return [];

  const isbnGroups = new Map<string, string[]>();
  const titleAuthorGroups = new Map<string, string[]>();

  for (const book of books) {
    if (!book?.id) continue;
    if (book.deleted_at || book.status === 'archived') continue;

    const isbnKey = normalizeIsbnKey(book.isbn);
    if (isbnKey) {
      const list = isbnGroups.get(isbnKey) || [];
      list.push(book.id);
      isbnGroups.set(isbnKey, list);
    }

    const taKey = normalizeTitleAuthorKey(book.title, book.author);
    if (taKey) {
      const list = titleAuthorGroups.get(taKey) || [];
      list.push(book.id);
      titleAuthorGroups.set(taKey, list);
    }
  }

  const duplicateIds = new Set<string>();
  for (const ids of isbnGroups.values()) {
    if (ids.length > 1) {
      ids.forEach((id) => duplicateIds.add(id));
    }
  }
  for (const ids of titleAuthorGroups.values()) {
    if (ids.length > 1) {
      ids.forEach((id) => duplicateIds.add(id));
    }
  }

  return Array.from(duplicateIds);
}

/**
 * Menghitung ringkasan kesehatan katalog dari seluruh buku aktif (non-arsip) di database.
 * Tidak ada data contoh atau angka statis; bila koleksi kosong seluruh metrik bernilai 0.
 */
export function computeCatalogHealthSummary(books: CatalogHealthBookRow[]): CatalogHealthSummary {
  const activeBooks = Array.isArray(books)
    ? books.filter((b) => Boolean(b?.id) && !b.deleted_at && b.status !== 'archived')
    : [];

  const duplicateCandidateIds = findDuplicateCatalogBookIds(activeBooks);
  const duplicateIdSet = new Set(duplicateCandidateIds);

  let publishedBooksCount = 0;
  let draftBooksCount = 0;
  let draftMissingPdfCount = 0;
  let draftMissingCoverCount = 0;
  let missingCategoryCount = 0;
  let ddcNeedsReviewCount = 0;
  let healthyBooksCount = 0;

  for (const book of activeBooks) {
    const isDraft = book.status === 'draft';
    const isPublished = book.status === 'published';
    const hasPdf = Boolean(book.pdf_path && book.pdf_path.trim().length > 0);
    const hasCover = Boolean(book.cover_path && book.cover_path.trim().length > 0);
    const hasCategory = Boolean(book.category_id && book.category_id.trim().length > 0);
    const isDdcVerified = book.ddc_status === 'verified';

    if (isPublished) publishedBooksCount += 1;
    if (isDraft) {
      draftBooksCount += 1;
      if (!hasPdf) draftMissingPdfCount += 1;
      if (!hasCover) draftMissingCoverCount += 1;
    }
    if (!hasCategory) {
      missingCategoryCount += 1;
    }
    if (!isDdcVerified) {
      ddcNeedsReviewCount += 1;
    }
    if (
      isPublished &&
      hasPdf &&
      hasCover &&
      hasCategory &&
      isDdcVerified &&
      !duplicateIdSet.has(book.id)
    ) {
      healthyBooksCount += 1;
    }
  }

  const duplicateCandidateCount = duplicateCandidateIds.length;
  const totalActiveBooks = activeBooks.length;
  const totalIssuesCount =
    draftMissingPdfCount +
    draftMissingCoverCount +
    missingCategoryCount +
    ddcNeedsReviewCount +
    duplicateCandidateCount;
  const healthScorePercent =
    totalActiveBooks > 0 ? Math.round((healthyBooksCount / totalActiveBooks) * 100) : 0;

  return {
    totalActiveBooks,
    publishedBooksCount,
    draftBooksCount,
    draftMissingPdfCount,
    draftMissingCoverCount,
    missingCategoryCount,
    ddcNeedsReviewCount,
    duplicateCandidateCount,
    duplicateCandidateIds,
    healthyBooksCount,
    totalIssuesCount,
    healthScorePercent,
  };
}

