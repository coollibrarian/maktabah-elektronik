import { Book } from '../types/database';

const STORAGE_KEY = 'maktabah_dashboard_top10_books_v1';
export const MAX_FEATURED_BOOKS = 10;

function readStoredIds(): string[] | null {
  if (typeof window === 'undefined' || !window.localStorage) return null;
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return null;
    const parsed = JSON.parse(raw);
    if (Array.isArray(parsed)) {
      return parsed.filter((id): id is string => typeof id === 'string');
    }
    return null;
  } catch {
    return null;
  }
}

function writeStoredIds(ids: string[]): void {
  if (typeof window === 'undefined' || !window.localStorage) return;
  try {
    const capped = ids.slice(0, MAX_FEATURED_BOOKS);
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(capped));
    window.dispatchEvent(
      new CustomEvent('maktabah:featured_books_updated', {
        detail: { ids: capped }
      })
    );
  } catch {
    // Ignore storage quota errors
  }
}

/**
 * Mengambil daftar ID buku yang ditampilkan pada Rak Katalog 3D Aktif (Top 10) di Dashboard Pustakawan.
 * Jika pustakawan belum pernah memilih secara manual, otomatis menginisialisasi hingga 10 buku published pertama.
 */
export function getFeaturedBookIds(availableBooks: Book[] = []): string[] {
  const stored = readStoredIds();
  if (stored !== null) {
    return stored.slice(0, MAX_FEATURED_BOOKS);
  }

  if (availableBooks.length > 0) {
    const publishedFirst = [
      ...availableBooks.filter((b) => b.status === 'published' && !b.deleted_at),
      ...availableBooks.filter((b) => b.status !== 'published' && !b.deleted_at)
    ];
    const defaultIds = publishedFirst.slice(0, MAX_FEATURED_BOOKS).map((b) => b.id);
    if (defaultIds.length > 0) {
      writeStoredIds(defaultIds);
    }
    return defaultIds;
  }

  return [];
}

export function isBookFeaturedOnDashboard(bookId: string, availableBooks: Book[] = []): boolean {
  const ids = getFeaturedBookIds(availableBooks);
  return ids.includes(bookId);
}

export function toggleBookFeaturedOnDashboard(
  bookId: string,
  availableBooks: Book[] = []
): { featured: boolean; ids: string[]; limitReached: boolean } {
  const currentIds = getFeaturedBookIds(availableBooks);
  const exists = currentIds.includes(bookId);

  if (exists) {
    const nextIds = currentIds.filter((id) => id !== bookId);
    writeStoredIds(nextIds);
    return { featured: false, ids: nextIds, limitReached: false };
  }

  if (currentIds.length >= MAX_FEATURED_BOOKS) {
    return { featured: false, ids: currentIds, limitReached: true };
  }

  const nextIds = [...currentIds, bookId];
  writeStoredIds(nextIds);
  return { featured: true, ids: nextIds, limitReached: false };
}

export const featuredBooksService = {
  MAX_FEATURED_BOOKS,
  getFeaturedBookIds,
  isBookFeaturedOnDashboard,
  toggleBookFeaturedOnDashboard
};
