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
