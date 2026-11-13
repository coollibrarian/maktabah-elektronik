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

export function formatBookLanguageLabel(rawLanguage: string, isIndonesian: boolean): string {
  const clean = (rawLanguage || '').trim();
  const normalized = clean.toLowerCase();
  if (normalized === 'id' || normalized === 'ind' || normalized === 'indonesia' || normalized === 'indonesian') {
    return isIndonesian ? 'Bahasa Indonesia' : 'Indonesian';
  }
  if (normalized === 'ar' || normalized === 'ara' || normalized === 'arab' || normalized === 'arabic') {
    return isIndonesian ? 'Bahasa Arab' : 'Arabic';
  }
  if (normalized === 'en' || normalized === 'eng' || normalized === 'english' || normalized === 'inggris') {
    return isIndonesian ? 'Bahasa Inggris' : 'English';
  }
  if (normalized === 'ms' || normalized === 'may' || normalized === 'melayu' || normalized === 'malay') {
    return isIndonesian ? 'Bahasa Melayu' : 'Malay';
  }
  return clean || (isIndonesian ? 'Lainnya' : 'Other');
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

