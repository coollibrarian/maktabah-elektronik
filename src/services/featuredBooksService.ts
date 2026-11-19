import { Book } from '../types/database';
import { getSupabaseClient } from '../lib/supabase';

const STORAGE_KEY = 'maktabah_dashboard_top10_books_v1';
export const MAX_FEATURED_BOOKS = 10;

function readStoredIds(): string[] | null {
  if (typeof window === 'undefined' || !window.localStorage) return null;
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return null;
    const parsed = JSON.parse(raw);
    if (Array.isArray(parsed)) {
      return Array.from(new Set(parsed.filter((id): id is string => typeof id === 'string' && id.trim().length > 0)));
    }
    return null;
  } catch {
    return null;
  }
}

function writeStoredIds(ids: string[]): void {
  if (typeof window === 'undefined' || !window.localStorage) return;
  try {
    const uniqueCapped = Array.from(new Set(ids)).slice(0, MAX_FEATURED_BOOKS);
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(uniqueCapped));
    window.dispatchEvent(
      new CustomEvent('maktabah:featured_books_updated', {
        detail: { ids: uniqueCapped }
      })
    );
  } catch {
    // Ignore storage quota errors
  }
}

/**
 * Mencopot (menghapus) satu buku dari daftar tampil Rak Katalog 3D Dashboard.
 * Dipanggil secara otomatis ketika buku dihapus permanen atau diarsipkan.
 */
export function removeBookFromFeatured(bookId: string): string[] {
  if (!bookId) return readStoredIds() || [];
  const stored = readStoredIds();
  if (!stored) return [];
  if (!stored.includes(bookId)) return stored.slice(0, MAX_FEATURED_BOOKS);

  const nextIds = stored.filter((id) => id !== bookId);
  writeStoredIds(nextIds);
  return nextIds;
}

/**
 * Menyinkronkan daftar ID buku pilihan Dashboard dengan seluruh buku aktif di database.
 * Jika ada buku yang sudah dihapus permanen atau diarsipkan, status tampilnya otomatis dicopot
 * sehingga kuota slot (Top 10) kembali terbuka untuk buku lain.
 */
export function syncValidFeaturedBooks(
  allActiveBooks: Array<Pick<Book, 'id' | 'status' | 'deleted_at'>>
): string[] {
  const stored = readStoredIds();
  const validBookSet = new Set(
    allActiveBooks
      .filter((b) => b && b.id && !b.deleted_at && b.status !== 'archived')
      .map((b) => b.id)
  );

  if (stored !== null) {
    const cleaned = stored.filter((id) => validBookSet.has(id)).slice(0, MAX_FEATURED_BOOKS);
    if (cleaned.length !== stored.length) {
      writeStoredIds(cleaned);
    }
    return cleaned;
  }

  if (allActiveBooks.length > 0) {
    const publishedFirst = [
      ...allActiveBooks.filter((b) => b.status === 'published' && !b.deleted_at),
      ...allActiveBooks.filter((b) => b.status !== 'published' && b.status !== 'archived' && !b.deleted_at)
    ];
    const defaultIds = publishedFirst.slice(0, MAX_FEATURED_BOOKS).map((b) => b.id);
    if (defaultIds.length > 0) {
      writeStoredIds(defaultIds);
    }
    return defaultIds;
  }

  return [];
}

/**
 * Memeriksa dan mencopot otomatis ID buku yang sudah tidak ada (terhapus/diarsipkan) di Supabase
 * agar slot Top 10 di halaman Manajemen Buku selalu akurat walaupun tabel sedang dipaginasi.
 */
export async function reconcileWithDatabase(): Promise<string[]> {
  const supabase = getSupabaseClient();
  if (!supabase) return getFeaturedBookIds();

  const stored = readStoredIds();
  if (stored !== null && stored.length === 0) {
    return [];
  }

  try {
    const query =
      stored !== null && stored.length > 0
        ? supabase
            .from('books')
            .select('id, status, deleted_at')
            .in('id', stored)
            .is('deleted_at', null)
        : supabase
            .from('books')
            .select('id, status, deleted_at')
            .is('deleted_at', null)
            .neq('status', 'archived')
            .order('created_at', { ascending: false })
            .limit(MAX_FEATURED_BOOKS);

    const { data, error } = await query;

    if (!error && Array.isArray(data)) {
      return syncValidFeaturedBooks(data as Array<Pick<Book, 'id' | 'status' | 'deleted_at'>>);
    }
  } catch {
    // Fallback ke state lokal jika gagal koneksi
  }

  return getFeaturedBookIds();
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
      ...availableBooks.filter((b) => b.status !== 'published' && b.status !== 'archived' && !b.deleted_at)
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
  toggleBookFeaturedOnDashboard,
  removeBookFromFeatured,
  syncValidFeaturedBooks,
  reconcileWithDatabase
};

