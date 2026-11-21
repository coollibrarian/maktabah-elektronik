import { getSupabaseClient, supabaseAnonKey, supabaseUrl } from '../lib/supabase';
import {
  BOOK_LANGUAGE_OPTIONS,
  CatalogHealthBookRow,
  CatalogHealthFilter,
  CatalogHealthSummary,
  compareDdcCodes,
  computeCatalogHealthSummary,
  DiscoverSortOption,
  extractSafeImageExtension,
  getLanguageFilterAliases,
  normalizeBookLanguageCode,
  rankRelatedBooks,
  RelatedBookMatch,
  sanitizePostgrestSearchTerm
} from '../lib/catalog-helpers';
import { DDC_MAIN_CLASSES } from './ddcReaderService';

// Fallback staging loader untuk lingkungan pengujian Node.js (npm test) sahaja.
// Pada bundel PRODUKSI (Vite Build), staging import dinonaktifkan penuh agar
// file JavaScript staging (~13.3 MB) tidak masuk ke dist/assets/ dan tidak dapat diakses publik.
export async function getStagingEntriesForClass(classKey: string): Promise<Partial<DdcReference>[]> {
  if (typeof process !== 'undefined' && process.env && (process.env.NODE_TEST_CONTEXT || process.env.NODE_ENV === 'test' || process.execArgv?.some(a => a.includes('test')))) {
    const normalizedKey = classKey.startsWith('2X') ? '2' : classKey.charAt(0);
    const rangeMap: Record<string, string> = {
      '0': '000_099', '1': '100_199', '2': '200_299', '3': '300_399', '4': '400_499',
      '5': '500_599', '6': '600_699', '7': '700_799', '8': '800_899', '9': '900_999'
    };
    const sub = rangeMap[normalizedKey];
    if (!sub) return [];
    try {
      const mod = await import(/* @vite-ignore */ `../data/ddcStagingEntries${sub}.ts`);
      const exportName = `DDC_STAGING_ENTRIES_${normalizedKey}00_${normalizedKey}99`;
      return (mod as Record<string, Partial<DdcReference>[] | undefined>)[exportName] || [];
    } catch {
      return [];
    }
  }
  return [];
}

export async function getAllStagingEntries(): Promise<Partial<DdcReference>[]> {
  if (typeof process !== 'undefined' && process.env && (process.env.NODE_TEST_CONTEXT || process.env.NODE_ENV === 'test' || process.execArgv?.some(a => a.includes('test')))) {
    const keys = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const results = await Promise.all(keys.map(k => getStagingEntriesForClass(k)));
    return results.flat();
  }
  return [];
}

export const COMBINED_DDC_STAGING_ENTRIES: Partial<DdcReference>[] = [];

import { 
  Book, 
  Category, 
  Profile, 
  BookActivity, 
  DdcChangeHistory,
  DdcSource,
  DdcReference,
  DdcMainClass,
  DdcSummaryLabel,
  BookStatus,
  DdcStatus
} from '../types/database';

export interface BookFilterParams {
  categoryId?: string;
  searchQuery?: string;
  status?: BookStatus | 'all';
  healthFilter?: CatalogHealthFilter;
  language?: string;
  ddcMainClass?: string;
  sortBy?: DiscoverSortOption;
  includeBookIds?: string[];
  excludeBookIds?: string[];
  page?: number;
  pageSize?: number;
  slim?: boolean;
}

const BOOK_LIST_SELECT_COLUMNS =
  'id, title, subtitle, original_title, author, translator, publisher, publication_year, isbn, language, page_count, category_id, cover_path, pdf_path, ddc_reference_id, ddc_number, ddc_subject_label, ddc_status, ddc_source_name, status, deleted_at, created_at, updated_at, category:categories(id, name, slug, ddc_class_code, parent_id)';

const BOOK_LIST_SELECT_COLUMNS_BASE =
  'id, title, author, publisher, publication_year, isbn, language, page_count, category_id, cover_path, pdf_path, ddc_reference_id, ddc_number, ddc_subject_label, ddc_status, ddc_source_name, status, deleted_at, created_at, updated_at, category:categories(id, name, slug, ddc_class_code, parent_id)';

const PROFILE_SAFE_SELECT_COLUMNS =
  'id, email, display_name, avatar_path, role, last_seen_at, created_at, updated_at';

export interface FastDdcReference extends DdcReference {
  _searchKey?: string;
  _pageInfo?: { pdfPage?: string; wordPage?: string } | null;
}

// ============================================================================
// L1 (RAM) + L2 (IndexedDB) ZERO-DELAY CACHE UNTUK DDC MASTER REFERENCE (000-900)
// ============================================================================
const DDC_IDB_NAME = 'maktabah_ddc_master_cache_v1';
const DDC_IDB_STORE = 'class_refs';
const DDC_CACHE_TTL_MS = 1000 * 60 * 60 * 24; // 24 Jam

let ddcMainClassesL1Cache: DdcMainClass[] | null = null;
const ddcClassFullRefsL1Cache = new Map<string, FastDdcReference[]>();
const ddcClassInFlightPromises = new Map<
  string,
  Promise<{ references: DdcReference[]; count: number; error?: string }>
>();
let ddcPrewarmStarted = false;

export function extractDdcSourcePagesFast(
  notes?: string | null
): { pdfPage?: string; wordPage?: string } | null {
  if (!notes) return null;
  const pdfMatch = notes.match(/PDF\s*(?:Hal(?:aman)?\.?|p\.)\s*(\d+)/i);
  const wordMatch = notes.match(/Word\s*(?:Hal(?:aman)?\.?|p\.)\s*(\d+)/i);
  if (!pdfMatch && !wordMatch) return null;
  return {
    pdfPage: pdfMatch ? pdfMatch[1] : undefined,
    wordPage: wordMatch ? wordMatch[1] : undefined
  };
}

function enrichDdcReferences(refs: DdcReference[]): FastDdcReference[] {
  return refs.map((item) => {
    const fast = item as FastDdcReference;
    if (fast._searchKey === undefined) {
      fast._searchKey = `${item.ddc_code || ''} ${item.canonical_heading_id || ''} ${
        item.canonical_heading_en || ''
      } ${item.notes || ''}`.toLowerCase();
    }
    if (fast._pageInfo === undefined) {
      fast._pageInfo = extractDdcSourcePagesFast(item.notes);
    }
    return fast;
  });
}

function buildDdcClassCacheKey(
  prefix: string,
  options?: {
    authorityScope?: string;
    editionVersion?: string;
    referenceStatus?: string;
  }
): string {
  const scope = options?.authorityScope && options.authorityScope !== 'all' ? options.authorityScope : 'all';
  const edition = options?.editionVersion && options.editionVersion !== 'all' ? options.editionVersion : 'all';
  const status = options?.referenceStatus && options.referenceStatus !== 'all' ? options.referenceStatus : 'all';
  return `${prefix}|${scope}|${edition}|${status}`;
}

function buildFallbackMainClasses(): DdcMainClass[] {
  return DDC_MAIN_CLASSES.map((mc, idx) => ({
    reference_id: `main-${mc.code}`,
    created_at: '2026-01-01T00:00:00.000Z',
    updated_at: '2026-01-01T00:00:00.000Z',
    class_number: mc.code,
    class_range: mc.range,
    title_id: mc.titleId,
    title_en: mc.titleEn,
    description: mc.description,
    display_order: idx + 1,
    reference: {
      id: `main-${mc.code}`,
      ddc_code: mc.code,
      canonical_heading_id: mc.titleId,
      canonical_heading_en: mc.titleEn,
      raw_heading_pdf: `${mc.code} ${mc.titleId}`,
      notation_level: 1,
      parent_id: null,
      authority_scope: 'international_standard',
      edition_version: '23',
      bibliographic_authority: 'oclc_international',
      source_schema: 'oclc_ddc23_summary',
      record_type: 'main_class',
      reference_status: 'verified',
      content_review_status: 'approved',
      is_active: true,
      is_classifiable: true,
      notes: mc.description,
      source: {
        id: 'oclc-source',
        source_code: 'OCLC_DDC23',
        source_name: 'Dewey Decimal Classification Edition 23',
        authority_scope: 'international_standard',
        edition_version: '23',
        is_active: true
      }
    } as unknown as DdcReference
  }));
}

function openDdcCacheIndexedDB(): Promise<IDBDatabase | null> {
  if (typeof window === 'undefined' || typeof indexedDB === 'undefined') {
    return Promise.resolve(null);
  }
  return new Promise((resolve) => {
    try {
      const req = indexedDB.open(DDC_IDB_NAME, 1);
      req.onupgradeneeded = () => {
        const db = req.result;
        if (!db.objectStoreNames.contains(DDC_IDB_STORE)) {
          db.createObjectStore(DDC_IDB_STORE);
        }
      };
      req.onsuccess = () => resolve(req.result);
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

async function readDdcClassFromIndexedDB(key: string): Promise<FastDdcReference[] | null> {
  const db = await openDdcCacheIndexedDB();
  if (!db) return null;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(DDC_IDB_STORE, 'readonly');
      const store = tx.objectStore(DDC_IDB_STORE);
      const req = store.get(key);
      req.onsuccess = () => {
        const entry = req.result as { timestamp: number; data: DdcReference[] } | undefined;
        if (entry && Array.isArray(entry.data) && entry.data.length > 0) {
          if (Date.now() - entry.timestamp < DDC_CACHE_TTL_MS) {
            resolve(enrichDdcReferences(entry.data));
            return;
          }
        }
        resolve(null);
      };
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

async function writeDdcClassToIndexedDB(key: string, data: DdcReference[]): Promise<void> {
  const db = await openDdcCacheIndexedDB();
  if (!db || data.length === 0) return;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(DDC_IDB_STORE, 'readwrite');
      const store = tx.objectStore(DDC_IDB_STORE);
      store.put({ timestamp: Date.now(), data }, key);
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

async function clearDdcClassIndexedDB(): Promise<void> {
  const db = await openDdcCacheIndexedDB();
  if (!db) return;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(DDC_IDB_STORE, 'readwrite');
      tx.objectStore(DDC_IDB_STORE).clear();
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

const EXTENDED_BOOK_META_STORAGE_KEY = 'maktabah_book_extended_meta_v1';
const fallbackExtendedMetaMemory = new Map<
  string,
  { subtitle?: string | null; original_title?: string | null; translator?: string | null }
>();

function readExtendedMetaMap(): Record<
  string,
  { subtitle?: string | null; original_title?: string | null; translator?: string | null }
> {
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      const raw = window.localStorage.getItem(EXTENDED_BOOK_META_STORAGE_KEY);
      if (raw) {
        const parsed = JSON.parse(raw);
        if (parsed && typeof parsed === 'object') return parsed;
      }
    }
  } catch {
    // Abaikan kesalahan akses localStorage
  }
  const obj: Record<string, { subtitle?: string | null; original_title?: string | null; translator?: string | null }> = {};
  fallbackExtendedMetaMemory.forEach((v, k) => {
    obj[k] = v;
  });
  return obj;
}

function saveLocalBookExtendedMetadata(
  bookId: string,
  meta: { subtitle?: string | null; original_title?: string | null; translator?: string | null }
): void {
  if (!bookId) return;
  const cleaned = {
    subtitle: meta.subtitle?.trim() || null,
    original_title: meta.original_title?.trim() || null,
    translator: meta.translator?.trim() || null
  };
  fallbackExtendedMetaMemory.set(bookId, cleaned);
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      const map = readExtendedMetaMap();
      map[bookId] = cleaned;
      window.localStorage.setItem(EXTENDED_BOOK_META_STORAGE_KEY, JSON.stringify(map));
    }
  } catch {
    // Abaikan jika storage penuh
  }
}

function removeLocalBookExtendedMetadata(bookId: string): void {
  if (!bookId) return;
  fallbackExtendedMetaMemory.delete(bookId);
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      const map = readExtendedMetaMap();
      if (bookId in map) {
        delete map[bookId];
        window.localStorage.setItem(EXTENDED_BOOK_META_STORAGE_KEY, JSON.stringify(map));
      }
    }
  } catch {
    // Abaikan
  }
}

export function clearLocalBookExtendedMetadataCache(): void {
  fallbackExtendedMetaMemory.clear();
  try {
    if (typeof window !== 'undefined' && window.localStorage) {
      window.localStorage.removeItem(EXTENDED_BOOK_META_STORAGE_KEY);
    }
  } catch {
    // Abaikan
  }
}

function enrichBookWithExtendedMetadata(book: Book): Book {
  if (!book || !book.id) return book;
  const map = readExtendedMetaMap();
  const cached = map[book.id];
  return {
    ...book,
    subtitle: book.subtitle !== undefined && book.subtitle !== null ? book.subtitle : cached?.subtitle ?? null,
    original_title:
      book.original_title !== undefined && book.original_title !== null
        ? book.original_title
        : cached?.original_title ?? null,
    translator:
      book.translator !== undefined && book.translator !== null ? book.translator : cached?.translator ?? null
  };
}

function enrichBooksWithExtendedMetadata(books: Book[]): Book[] {
  if (!Array.isArray(books) || books.length === 0) return [];
  return books.map(enrichBookWithExtendedMetadata);
}

function isMissingExtendedColumnError(message?: string | null): boolean {
  if (!message) return false;
  const lower = message.toLowerCase();
  return (
    (lower.includes('subtitle') || lower.includes('original_title') || lower.includes('translator')) &&
    (lower.includes('column') || lower.includes('schema cache') || lower.includes('does not exist') || lower.includes('pgrst204'))
  );
}

export const catalogService = {
  // ==========================================
  // BUKU (BOOKS)
  // ==========================================

  async getBooks(params: BookFilterParams = {}): Promise<{ books: Book[]; count: number; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { books: [], count: 0, error: 'Klien Supabase tidak tersedia' };

    const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

    if (params.includeBookIds !== undefined) {
      const validIncludeIds = params.includeBookIds.filter((id) => uuidRegex.test(id));
      if (validIncludeIds.length === 0) {
        return { books: [], count: 0 };
      }
    }

    const page = Math.max(1, params.page || 1);
    const pageSize = Math.max(1, params.pageSize || 12);
    const from = (page - 1) * pageSize;
    const to = from + pageSize - 1;

    try {
      const executeBooksQuery = async (useExtendedSearchColumns: boolean) => {
        const selectExpr = params.slim
          ? (useExtendedSearchColumns ? BOOK_LIST_SELECT_COLUMNS : BOOK_LIST_SELECT_COLUMNS_BASE)
          : '*, category:categories(*)';
        let query = supabase
          .from('books')
          .select(selectExpr as '*', { count: 'exact' });

        // Filter status
        if (params.status && params.status !== 'all') {
          query = query.eq('status', params.status);
        }

        // Filter Kesehatan Katalog (QA Pustakawan)
        if (params.healthFilter && params.healthFilter !== 'all') {
          if (params.healthFilter === 'draft_missing_pdf') {
            query = query.eq('status', 'draft').is('deleted_at', null).is('pdf_path', null);
          } else if (params.healthFilter === 'draft_missing_cover') {
            query = query.eq('status', 'draft').is('deleted_at', null).is('cover_path', null);
          } else if (params.healthFilter === 'missing_category') {
            query = query.neq('status', 'archived').is('deleted_at', null).is('category_id', null);
          } else if (params.healthFilter === 'ddc_needs_review') {
            query = query
              .neq('status', 'archived')
              .is('deleted_at', null)
              .in('ddc_status', ['unverified', 'rejected']);
          } else if (params.healthFilter === 'duplicate_candidates') {
            query = query.neq('status', 'archived').is('deleted_at', null);
          }
        }

        // Filter kategori
        if (params.categoryId && params.categoryId !== 'all') {
          query = query.eq('category_id', params.categoryId);
        }

        // Filter bahasa naskah (mendukung 3 opsi standar id, en, ar beserta alias historisnya)
        if (params.language && params.language !== 'all') {
          const langAliases = getLanguageFilterAliases(params.language);
          if (langAliases.length > 1) {
            query = query.in('language', langAliases);
          } else {
            query = query.eq('language', params.language);
          }
        }

        // Filter kelas DDC utama (000-900; digit awal termasuk notasi 2X pada kelas 2)
        if (params.ddcMainClass && params.ddcMainClass !== 'all') {
          const digit = params.ddcMainClass.trim().charAt(0);
          if (digit >= '0' && digit <= '9') {
            query = query.ilike('ddc_number', `${digit}%`);
          }
        }

        // Filter ID buku inklusif / eksklusif (untuk filter Status Baca pada Discover)
        if (params.includeBookIds !== undefined) {
          const validIncludeIds = params.includeBookIds.filter((id) => uuidRegex.test(id));
          query = query.in('id', validIncludeIds);
        }
        if (params.excludeBookIds && params.excludeBookIds.length > 0) {
          const validExcludeIds = params.excludeBookIds.filter((id) => uuidRegex.test(id));
          if (validExcludeIds.length > 0) {
            query = query.not('id', 'in', `(${validExcludeIds.join(',')})`);
          }
        }

        // Pencarian kata kunci (Judul, Subjudul, Judul Asli, Penulis, Penerjemah, ISBN)
        if (params.searchQuery?.trim()) {
          const q = sanitizePostgrestSearchTerm(params.searchQuery);
          if (q) {
            if (useExtendedSearchColumns) {
              query = query.or(
                `title.ilike.%${q}%,subtitle.ilike.%${q}%,original_title.ilike.%${q}%,author.ilike.%${q}%,translator.ilike.%${q}%,isbn.ilike.%${q}%`
              );
            } else {
              query = query.or(`title.ilike.%${q}%,author.ilike.%${q}%,isbn.ilike.%${q}%`);
            }
          }
        }

        // Pengurutan
        switch (params.sortBy) {
          case 'title_asc':
            query = query.order('title', { ascending: true }).order('created_at', { ascending: false });
            break;
          case 'title_desc':
            query = query.order('title', { ascending: false }).order('created_at', { ascending: false });
            break;
          case 'year_desc':
            query = query
              .order('publication_year', { ascending: false, nullsFirst: false })
              .order('created_at', { ascending: false });
            break;
          case 'year_asc':
            query = query
              .order('publication_year', { ascending: true, nullsFirst: false })
              .order('created_at', { ascending: false });
            break;
          case 'ddc_asc':
            query = query
              .order('ddc_number', { ascending: true, nullsFirst: false })
              .order('title', { ascending: true });
            break;
          case 'newest':
          default:
            query = query.order('created_at', { ascending: false });
            break;
        }

        query = query.range(from, to);
        return await query;
      };

      let { data, count, error } = await executeBooksQuery(true);
      if (error && isMissingExtendedColumnError(error.message)) {
        const retryRes = await executeBooksQuery(false);
        data = retryRes.data;
        count = retryRes.count;
        error = retryRes.error;
      }

      if (error) {
        return { books: [], count: 0, error: error.message };
      }

      return {
        books: enrichBooksWithExtendedMetadata((data as unknown as Book[]) || []),
        count: count || 0
      };
    } catch (err) {
      return { books: [], count: 0, error: err instanceof Error ? err.message : 'Gagal memuat buku' };
    }
  },

  async getCatalogHealthSummary(): Promise<{ summary: CatalogHealthSummary; error?: string }> {
    const supabase = getSupabaseClient();
    const emptySummary = computeCatalogHealthSummary([]);
    if (!supabase) {
      return { summary: emptySummary, error: 'Klien Supabase tidak tersedia' };
    }

    try {
      const { data, error } = await supabase
        .from('books')
        .select('id, title, author, isbn, status, category_id, cover_path, pdf_path, ddc_status, deleted_at')
        .is('deleted_at', null)
        .neq('status', 'archived');

      if (error) {
        return { summary: emptySummary, error: error.message };
      }

      return {
        summary: computeCatalogHealthSummary((data as CatalogHealthBookRow[]) || [])
      };
    } catch (err) {
      return {
        summary: emptySummary,
        error: err instanceof Error ? err.message : 'Gagal menghitung ringkasan kesehatan katalog'
      };
    }
  },

  async getPublishedLanguages(): Promise<string[]> {
    // Selalu sediakan tiga opsi bahasa standar perpustakaan: Indonesia (id), Inggris (en), dan Arab (ar)
    return BOOK_LANGUAGE_OPTIONS.map((opt) => opt.code);
  },

  async getBooksByIds(ids: string[], options?: { slim?: boolean }): Promise<Book[]> {
    const supabase = getSupabaseClient();
    if (!supabase || ids.length === 0) return [];

    const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
    const validIds = Array.from(new Set(ids)).filter((id) => uuidRegex.test(id));
    if (validIds.length === 0) return [];

    try {
      const selectExpr = options?.slim ? BOOK_LIST_SELECT_COLUMNS : '*, category:categories(*)';
      let { data, error } = await supabase
        .from('books')
        .select(selectExpr as '*')
        .in('id', validIds)
        .eq('status', 'published')
        .is('deleted_at', null);

      if (error && options?.slim && isMissingExtendedColumnError(error.message)) {
        const retry = await supabase
          .from('books')
          .select(BOOK_LIST_SELECT_COLUMNS_BASE as '*')
          .in('id', validIds)
          .eq('status', 'published')
          .is('deleted_at', null);
        data = retry.data;
        error = retry.error;
      }

      if (error || !data) return [];
      return enrichBooksWithExtendedMetadata(data as unknown as Book[]);
    } catch {
      return [];
    }
  },

  async getBookById(id: string): Promise<{ book: Book | null; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { book: null, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data, error } = await supabase
        .from('books')
        .select('*, category:categories(*)')
        .eq('id', id)
        .single();

      if (error) return { book: null, error: error.message };
      return { book: enrichBookWithExtendedMetadata(data as Book) };
    } catch (err) {
      return { book: null, error: err instanceof Error ? err.message : 'Gagal mengambil detail buku' };
    }
  },

  async getRelatedBooks(targetBook: Book, limit = 4): Promise<RelatedBookMatch<Book>[]> {
    const supabase = getSupabaseClient();
    if (!supabase || !targetBook?.id) return [];

    try {
      let { data, error } = await supabase
        .from('books')
        .select(BOOK_LIST_SELECT_COLUMNS as '*')
        .eq('status', 'published')
        .is('deleted_at', null)
        .neq('id', targetBook.id)
        .limit(24);

      if (error && isMissingExtendedColumnError(error.message)) {
        const retry = await supabase
          .from('books')
          .select(BOOK_LIST_SELECT_COLUMNS_BASE as '*')
          .eq('status', 'published')
          .is('deleted_at', null)
          .neq('id', targetBook.id)
          .limit(24);
        data = retry.data;
        error = retry.error;
      }

      if (error || !data || data.length === 0) return [];

      const candidates = enrichBooksWithExtendedMetadata(data as unknown as Book[]);
      const ranked = rankRelatedBooks(targetBook, candidates, limit);
      if (ranked.length > 0) {
        return ranked;
      }

      // Fallback ke buku terbit terbaru lain jika belum ada kecocokan DDC/kategori langsung
      return candidates.slice(0, Math.max(1, limit)).map((b) => ({
        book: b,
        score: 1,
        matchReasonId: b.category?.name || (b.ddc_number ? `DDC ${b.ddc_number}` : 'Koleksi Pilihan'),
        matchReasonEn: b.category?.name || (b.ddc_number ? `DDC ${b.ddc_number}` : 'Featured Collection')
      }));
    } catch {
      return [];
    }
  },

  async getPublishedBookIds(): Promise<{ ids: string[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { ids: [], error: 'Klien Supabase tidak tersedia' };

    try {
      const { data, error } = await supabase
        .from('books')
        .select('id')
        .eq('status', 'published')
        .is('deleted_at', null);

      if (error || !Array.isArray(data)) {
        return { ids: [], error: error?.message || 'Gagal memuat daftar ID buku aktif' };
      }
      return { ids: data.map((row: any) => row.id).filter(Boolean) };
    } catch (err) {
      return {
        ids: [],
        error: err instanceof Error ? err.message : 'Gagal memuat daftar ID buku aktif'
      };
    }
  },

  async createBook(
    bookData: Partial<Book>,
    coverFile?: File | null,
    pdfFile?: File | null
  ): Promise<{ success: boolean; book?: Book; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      // 1. Dapatkan user ID saat ini
      const { data: { user } } = await supabase.auth.getUser();
      if (!user) return { success: false, error: 'Autentikasi diperlukan' };

      // Generate UUID baru untuk buku agar path file konsisten
      const bookId = crypto.randomUUID();

      let coverPath: string | null = null;
      let pdfPath: string | null = null;

      // 2. Upload cover jika ada
      if (coverFile) {
        const fileExt = extractSafeImageExtension(coverFile);
        const coverFileName = `cover_${Date.now()}.${fileExt}`;
        coverPath = `${bookId}/${coverFileName}`;

        const { error: coverErr } = await supabase.storage
          .from('book-covers')
          .upload(coverPath, coverFile, { upsert: true, cacheControl: '31536000' });

        if (coverErr) {
          return { success: false, error: `Gagal mengunggah sampul: ${coverErr.message}` };
        }
      }

      // 3. Upload PDF jika ada
      if (pdfFile) {
        const pdfFileName = `book_${Date.now()}.pdf`;
        pdfPath = `${bookId}/${pdfFileName}`;

        const { error: pdfErr } = await supabase.storage
          .from('ebooks-private')
          .upload(pdfPath, pdfFile, {
            upsert: true,
            contentType: 'application/pdf',
            cacheControl: '31536000'
          });

        if (pdfErr) {
          // Kompensasi hapus cover jika pdf gagal
          if (coverPath) {
            await supabase.storage.from('book-covers').remove([coverPath]);
          }
          return { success: false, error: `Gagal mengunggah naskah PDF: ${pdfErr.message}` };
        }
      }

      // 4. Simpan ke database
      const cleanSubtitle = bookData.subtitle?.trim() || null;
      const cleanOriginalTitle = bookData.original_title?.trim() || null;
      const cleanTranslator = bookData.translator?.trim() || null;
      const normalizedLang = normalizeBookLanguageCode(bookData.language);

      const baseInsertPayload: Record<string, unknown> = {
        id: bookId,
        title: bookData.title?.trim(),
        author: bookData.author?.trim(),
        publisher: bookData.publisher?.trim() || null,
        publication_year: bookData.publication_year ? Number(bookData.publication_year) : null,
        isbn: bookData.isbn?.trim() || null,
        description: bookData.description?.trim() || null,
        language: normalizedLang,
        page_count: bookData.page_count ? Number(bookData.page_count) : null,
        category_id: bookData.category_id || null,
        cover_path: coverPath,
        pdf_path: pdfPath,
        ddc_reference_id: bookData.ddc_reference_id || null,
        ddc_number: bookData.ddc_number?.trim() || null,
        ddc_subject_label: bookData.ddc_subject_label?.trim() || null,
        ddc_status: bookData.ddc_status || 'unverified',
        ddc_source_name: bookData.ddc_source_name?.trim() || null,
        status: bookData.status || 'draft',
        created_by: user.id,
        updated_by: user.id
      };

      const insertPayload: Record<string, unknown> = {
        ...baseInsertPayload,
        subtitle: cleanSubtitle,
        original_title: cleanOriginalTitle,
        translator: cleanTranslator
      };

      let { data, error } = await supabase
        .from('books')
        .insert(insertPayload)
        .select()
        .single();

      // Fallback otomatis jika migrasi kolom baru (subtitle/original_title/translator) belum dieksekusi di Supabase SQL Editor
      if (error && isMissingExtendedColumnError(error.message)) {
        const retryInsert = await supabase
          .from('books')
          .insert(baseInsertPayload)
          .select()
          .single();
        data = retryInsert.data;
        error = retryInsert.error;
      }

      if (error) {
        // Kompensasi penghapusan file orphan jika insert database gagal
        if (coverPath) await supabase.storage.from('book-covers').remove([coverPath]);
        if (pdfPath) await supabase.storage.from('ebooks-private').remove([pdfPath]);
        return { success: false, error: error.message };
      }

      saveLocalBookExtendedMetadata(bookId, {
        subtitle: cleanSubtitle,
        original_title: cleanOriginalTitle,
        translator: cleanTranslator
      });

      // Catat peristiwa ke book_activity
      try {
        await supabase.from('book_activity').insert({
          book_id: bookId,
          actor_id: user.id,
          action: 'book_created',
          summary: `Buku baru "${insertPayload.title}" ditambahkan ke katalog (${insertPayload.status})`,
          changed_fields: { 
            title: insertPayload.title,
            subtitle: cleanSubtitle,
            original_title: cleanOriginalTitle,
            author: insertPayload.author,
            translator: cleanTranslator,
            language: normalizedLang,
            category_id: insertPayload.category_id,
            status: insertPayload.status 
          }
        });
      } catch (logErr) {
        console.warn('Gagal mencatat book_activity:', logErr);
      }

      // Pre-warm halaman awal ke cache lokal IndexedDB di latar belakang jika ada berkas PDF
      if (pdfFile && pdfPath) {
        import('../lib/flipbookPageCache')
          .then(({ prewarmUploadedPdfPages }) => prewarmUploadedPdfPages(bookId, pdfPath!, pdfFile))
          .catch(() => {});
      }

      return { success: true, book: enrichBookWithExtendedMetadata(data as Book) };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal menambahkan buku' };
    }
  },

  async updateBook(
    bookId: string,
    bookData: Partial<Book>,
    coverFile?: File | null,
    pdfFile?: File | null
  ): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    let uploadedCoverPath: string | null = null;
    let uploadedPdfPath: string | null = null;

    const cleanupUploadedOrphans = async () => {
      if (uploadedCoverPath) {
        await supabase.storage.from('book-covers').remove([uploadedCoverPath]).catch(() => {});
      }
      if (uploadedPdfPath) {
        await supabase.storage.from('ebooks-private').remove([uploadedPdfPath]).catch(() => {});
      }
    };

    try {
      const { data: { user } } = await supabase.auth.getUser();

      // Ambil path lama agar berkas terganti dapat dibersihkan setelah update DB berhasil
      const { data: existingBook } = await supabase
        .from('books')
        .select('cover_path, pdf_path')
        .eq('id', bookId)
        .maybeSingle();

      const cleanSubtitle = bookData.subtitle !== undefined ? (bookData.subtitle?.trim() || null) : undefined;
      const cleanOriginalTitle =
        bookData.original_title !== undefined ? (bookData.original_title?.trim() || null) : undefined;
      const cleanTranslator = bookData.translator !== undefined ? (bookData.translator?.trim() || null) : undefined;
      const normalizedLang = normalizeBookLanguageCode(bookData.language);

      const baseUpdates: Record<string, unknown> = {
        title: bookData.title?.trim(),
        author: bookData.author?.trim(),
        publisher: bookData.publisher?.trim() || null,
        publication_year: bookData.publication_year ? Number(bookData.publication_year) : null,
        isbn: bookData.isbn?.trim() || null,
        description: bookData.description?.trim() || null,
        language: normalizedLang,
        page_count: bookData.page_count ? Number(bookData.page_count) : null,
        category_id: bookData.category_id || null,
        ddc_reference_id: bookData.ddc_reference_id !== undefined ? (bookData.ddc_reference_id || null) : undefined,
        ddc_number: bookData.ddc_number?.trim() || null,
        ddc_subject_label: bookData.ddc_subject_label?.trim() || null,
        ddc_status: bookData.ddc_status,
        ddc_source_name: bookData.ddc_source_name?.trim() || null,
        status: bookData.status,
        updated_by: user?.id,
        updated_at: new Date().toISOString()
      };

      if (bookData.status === 'archived') {
        baseUpdates.deleted_at = new Date().toISOString();
      } else if (bookData.status === 'published' || bookData.status === 'draft') {
        baseUpdates.deleted_at = null;
      }

      // Upload cover baru jika disediakan
      if (coverFile) {
        const fileExt = extractSafeImageExtension(coverFile);
        const coverFileName = `cover_${Date.now()}.${fileExt}`;
        const newCoverPath = `${bookId}/${coverFileName}`;

        const { error: coverErr } = await supabase.storage
          .from('book-covers')
          .upload(newCoverPath, coverFile, { upsert: true, cacheControl: '31536000' });

        if (coverErr) {
          return { success: false, error: `Gagal mengunggah sampul: ${coverErr.message}` };
        }
        uploadedCoverPath = newCoverPath;
        baseUpdates.cover_path = newCoverPath;
      }

      // Upload PDF baru jika disediakan
      if (pdfFile) {
        const pdfFileName = `book_${Date.now()}.pdf`;
        const newPdfPath = `${bookId}/${pdfFileName}`;

        const { error: pdfErr } = await supabase.storage
          .from('ebooks-private')
          .upload(newPdfPath, pdfFile, {
            upsert: true,
            contentType: 'application/pdf',
            cacheControl: '31536000'
          });

        if (pdfErr) {
          await cleanupUploadedOrphans();
          return { success: false, error: `Gagal mengunggah naskah PDF: ${pdfErr.message}` };
        }
        uploadedPdfPath = newPdfPath;
        baseUpdates.pdf_path = newPdfPath;
      }

      const updates: Record<string, unknown> = { ...baseUpdates };
      if (cleanSubtitle !== undefined) updates.subtitle = cleanSubtitle;
      if (cleanOriginalTitle !== undefined) updates.original_title = cleanOriginalTitle;
      if (cleanTranslator !== undefined) updates.translator = cleanTranslator;

      let { error } = await supabase
        .from('books')
        .update(updates)
        .eq('id', bookId);

      // Fallback otomatis jika migrasi kolom baru belum dieksekusi di Supabase SQL Editor
      if (error && isMissingExtendedColumnError(error.message)) {
        const retryUpdate = await supabase
          .from('books')
          .update(baseUpdates)
          .eq('id', bookId);
        error = retryUpdate.error;
      }

      if (error) {
        await cleanupUploadedOrphans();
        return { success: false, error: error.message };
      }

      saveLocalBookExtendedMetadata(bookId, {
        subtitle: cleanSubtitle ?? null,
        original_title: cleanOriginalTitle ?? null,
        translator: cleanTranslator ?? null
      });

      // Hapus file lama setelah path baru berhasil disimpan di database
      const prevCover = existingBook?.cover_path as string | null | undefined;
      if (uploadedCoverPath && prevCover && prevCover !== uploadedCoverPath && !prevCover.startsWith('http')) {
        const cleanPrevCover = prevCover.replace(/^\/?(book-covers\/)?/, '');
        if (cleanPrevCover) {
          supabase.storage.from('book-covers').remove([cleanPrevCover]).catch(() => {});
        }
      }

      const prevPdf = existingBook?.pdf_path as string | null | undefined;
      if (uploadedPdfPath && prevPdf && prevPdf !== uploadedPdfPath && !prevPdf.startsWith('http')) {
        const cleanPrevPdf = prevPdf.replace(/^\/?(ebooks-private\/)?/, '');
        if (cleanPrevPdf) {
          supabase.storage.from('ebooks-private').remove([cleanPrevPdf]).catch(() => {});
        }
      }

      // Bersihkan cache lama dan pre-warm berkas PDF baru ke IndexedDB lokal di latar belakang
      if (pdfFile && uploadedPdfPath) {
        const nextPdfPath = uploadedPdfPath;
        import('../lib/flipbookPageCache')
          .then(async ({ invalidateBookFlipbookCache, prewarmUploadedPdfPages }) => {
            await invalidateBookFlipbookCache(bookId);
            await prewarmUploadedPdfPages(bookId, nextPdfPath, pdfFile);
          })
          .catch(() => {});
      }

      // Catat ke book_activity
      try {
        const summaryText = updates.status
          ? `Status buku diubah menjadi "${updates.status}"`
          : `Metadata buku diperbarui: "${updates.title || bookId}"`;
        await supabase.from('book_activity').insert({
          book_id: bookId,
          actor_id: user?.id || null,
          action: 'book_updated',
          summary: summaryText,
          changed_fields: updates
        });
      } catch (logErr) {
        console.warn('Gagal mencatat update book_activity:', logErr);
      }

      return { success: true };
    } catch (err) {
      await cleanupUploadedOrphans();
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui buku' };
    }
  },

  async archiveBook(bookId: string): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data: { user } } = await supabase.auth.getUser();
      const { error } = await supabase
        .from('books')
        .update({
          status: 'archived',
          deleted_at: new Date().toISOString(),
          updated_at: new Date().toISOString()
        })
        .eq('id', bookId);

      if (error) return { success: false, error: error.message };

      // Catat ke book_activity
      try {
        await supabase.from('book_activity').insert({
          book_id: bookId,
          actor_id: user?.id || null,
          action: 'book_archived',
          summary: 'Buku diarsipkan (soft-deleted) dari katalog aktif',
          changed_fields: { status: 'archived' }
        });
      } catch (logErr) {
        console.warn('Gagal mencatat archive book_activity:', logErr);
      }

      // Copot otomatis dari Rak Katalog 3D Dashboard & bersihkan riwayat lokal jika buku diarsipkan
      try {
        const [{ featuredBooksService }, { readingStreakService }] = await Promise.all([
          import('./featuredBooksService'),
          import('./readingStreakService')
        ]);
        featuredBooksService.removeBookFromFeatured(bookId);
        readingStreakService.removeBookFromAllLocalHistories(bookId);
      } catch {}

      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal mengarsipkan buku' };
    }
  },

  async restoreBook(bookId: string): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data: { user } } = await supabase.auth.getUser();
      const { error } = await supabase
        .from('books')
        .update({
          status: 'published',
          deleted_at: null,
          updated_at: new Date().toISOString()
        })
        .eq('id', bookId);

      if (error) return { success: false, error: error.message };

      // Catat ke book_activity
      try {
        await supabase.from('book_activity').insert({
          book_id: bookId,
          actor_id: user?.id || null,
          action: 'book_restored',
          summary: 'Buku dipulihkan kembali ke katalog aktif',
          changed_fields: { status: 'published' }
        });
      } catch (logErr) {
        console.warn('Gagal mencatat restore book_activity:', logErr);
      }

      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memulihkan buku' };
    }
  },

  /**
   * Hapus permanen buku dari database (public.books) beserta berkas fisiknya
   * (sampul di 'book-covers' dan naskah di 'ebooks-private').
   * Menghormati foreign key cascades (my_library, favourites, ddc_change_history)
   * dan mencatat jejak audit sebelum penghapusan.
   */
  async deleteBookPermanently(
    bookId: string,
    bookDetails?: {
      title?: string;
      isbn?: string | null;
      cover_path?: string | null;
      pdf_path?: string | null;
    }
  ): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data: { user } } = await supabase.auth.getUser();

      // 1. Ambil detail buku jika belum diteruskan dari UI
      let bookInfo = bookDetails;
      if (!bookInfo || (!bookInfo.cover_path && !bookInfo.pdf_path)) {
        const { data: bData } = await supabase
          .from('books')
          .select('title, isbn, cover_path, pdf_path')
          .eq('id', bookId)
          .maybeSingle();
        if (bData) {
          bookInfo = bData;
        }
      }

      // 2. Catat audit log penghapusan permanen ke book_activity sebelum baris dihapus
      // (Foreign key book_activity.book_id memiliki ON DELETE SET NULL, sehingga
      // catatan jejak audit tetap utuh dan tersimpan di database).
      try {
        await supabase.from('book_activity').insert({
          book_id: bookId,
          actor_id: user?.id || null,
          action: 'book_deleted',
          summary: `Buku "${bookInfo?.title || 'Koleksi'}" dihapus permanen beserta berkasnya dari database`,
          changed_fields: {
            title: bookInfo?.title,
            isbn: bookInfo?.isbn,
            cover_path: bookInfo?.cover_path,
            pdf_path: bookInfo?.pdf_path,
            deleted_permanently: true,
            deleted_at: new Date().toISOString()
          }
        });
      } catch (logErr) {
        console.warn('Gagal mencatat audit log book_deleted:', logErr);
      }

      // 3. Hapus berkas fisik dari Supabase Storage
      // A. Hapus Cover jika ada
      if (bookInfo?.cover_path) {
        const cleanCoverPath = bookInfo.cover_path.replace(/^\/?(book-covers\/)?/, '');
        try {
          await supabase.storage.from('book-covers').remove([cleanCoverPath]);
        } catch (coverErr) {
          console.warn('Gagal menghapus berkas cover saat delete buku:', coverErr);
        }
      }

      // B. Hapus Naskah PDF jika ada
      if (bookInfo?.pdf_path) {
        const cleanPdfPath = bookInfo.pdf_path.replace(/^\/?(ebooks-private\/)?/, '');
        try {
          await supabase.storage.from('ebooks-private').remove([cleanPdfPath]);
        } catch (pdfErr) {
          console.warn('Gagal menghapus berkas PDF saat delete buku:', pdfErr);
        }
      }

      // 4. Hapus keterkaitan baris dari tabel relasional pengguna secara eksplisit
      // untuk mencegah kegagalan RLS / FK constraint (my_library, favourites, reading_sessions)
      await Promise.allSettled([
        supabase.from('my_library').delete().eq('book_id', bookId),
        supabase.from('favourites').delete().eq('book_id', bookId),
        supabase.from('reading_sessions').delete().eq('book_id', bookId)
      ]);

      // 5. Hapus rekaman buku dari tabel basis data public.books
      const { error: dbError } = await supabase
        .from('books')
        .delete()
        .eq('id', bookId);

      if (dbError) {
        return { success: false, error: dbError.message };
      }

      // 6. Bersihkan progres pembacaan lokal, riwayat streak buku, cache halaman Flipbook, dan status tampil di Rak 3D Dashboard
      try {
        const [{ readingStreakService }, { invalidateBookFlipbookCache }, { featuredBooksService }] = await Promise.all([
          import('./readingStreakService'),
          import('../lib/flipbookPageCache'),
          import('./featuredBooksService')
        ]);
        readingStreakService.removeBookFromAllLocalHistories(bookId);
        featuredBooksService.removeBookFromFeatured(bookId);
        removeLocalBookExtendedMetadata(bookId);
        await invalidateBookFlipbookCache(bookId);
      } catch (e) {
        console.warn('Gagal membersihkan local reading progress / flipbook cache:', e);
      }

      return { success: true };
    } catch (err) {
      return { 
        success: false, 
        error: err instanceof Error ? err.message : 'Gagal menghapus buku secara permanen' 
      };
    }
  },

  // ==========================================
  // KATEGORI (CATEGORIES)
  // ==========================================

  async getCategories(): Promise<{ categories: Category[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { categories: [], error: 'Klien Supabase tidak tersedia' };

    try {
      const { data, error } = await supabase
        .from('categories')
        .select('*')
        .order('name');

      if (error) return { categories: [], error: error.message };
      return { categories: (data as Category[]) || [] };
    } catch (err) {
      return { categories: [], error: err instanceof Error ? err.message : 'Gagal memuat kategori' };
    }
  },

  async getCategoriesWithBookCounts(statusFilter?: BookStatus | 'all'): Promise<{
    categories: (Category & { book_count: number })[];
    error?: string;
  }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { categories: [], error: 'Klien Supabase tidak tersedia' };

    try {
      // 1. Ambil seluruh kategori
      const { data: catData, error: catErr } = await supabase
        .from('categories')
        .select('*')
        .order('name');

      if (catErr) return { categories: [], error: catErr.message };

      // 2. Query buku untuk menghitung jumlah per kategori
      let query = supabase
        .from('books')
        .select('id, category_id, status, deleted_at');

      if (statusFilter && statusFilter !== 'all') {
        query = query.eq('status', statusFilter).is('deleted_at', null);
      } else {
        query = query.is('deleted_at', null);
      }

      const { data: booksData } = await query;

      const counts: Record<string, number> = {};
      if (booksData) {
        for (const b of booksData) {
          if (b.category_id) {
            counts[b.category_id] = (counts[b.category_id] || 0) + 1;
          }
        }
      }

      const result = ((catData as Category[]) || []).map(c => ({
        ...c,
        book_count: counts[c.id] || 0
      }));

      return { categories: result };
    } catch (err) {
      return { categories: [], error: err instanceof Error ? err.message : 'Gagal memuat kategori' };
    }
  },

  async createCategory(category: {
    name: string;
    slug: string;
    description?: string | null;
    ddc_class_code?: string | null;
    parent_id?: string | null;
  }): Promise<{ success: boolean; category?: Category; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    const cleanName = category.name?.trim();
    const cleanSlug = category.slug?.trim();

    if (!cleanName) return { success: false, error: 'Nama kategori wajib diisi.' };
    if (!cleanSlug) return { success: false, error: 'Slug kategori wajib diisi.' };

    try {
      const { data, error } = await supabase
        .from('categories')
        .insert({
          name: cleanName,
          slug: cleanSlug,
          description: category.description?.trim() || null,
          ddc_class_code: category.ddc_class_code?.trim() || null,
          parent_id: category.parent_id || null
        })
        .select()
        .single();

      if (error) {
        if (error.code === '23505' || error.message.includes('categories_slug_key') || error.message.includes('duplicate key')) {
          return { success: false, error: `Slug "${cleanSlug}" sudah digunakan oleh kategori lain. Silakan ubah slug.` };
        }
        return { success: false, error: error.message };
      }

      // Catat audit activity jika ada session
      try {
        const { data: { user } } = await supabase.auth.getUser();
        if (user) {
          await supabase.from('book_activity').insert({
            actor_id: user.id,
            action: 'category_created',
            summary: `Kategori baru "${cleanName}" (${cleanSlug}) ditambahkan`,
            changed_fields: { name: cleanName, slug: cleanSlug, ddc_class_code: category.ddc_class_code }
          });
        }
      } catch (logErr) {
        console.warn('Gagal mencatat audit log category_created:', logErr);
      }

      return { success: true, category: data as Category };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal membuat kategori' };
    }
  },

  async updateCategory(
    id: string,
    category: {
      name: string;
      slug: string;
      description?: string | null;
      ddc_class_code?: string | null;
      parent_id?: string | null;
    }
  ): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    const cleanName = category.name?.trim();
    const cleanSlug = category.slug?.trim();

    if (!cleanName) return { success: false, error: 'Nama kategori wajib diisi.' };
    if (!cleanSlug) return { success: false, error: 'Slug kategori wajib diisi.' };
    if (category.parent_id && category.parent_id === id) {
      return { success: false, error: 'Kategori tidak dapat menjadikan dirinya sendiri sebagai induk.' };
    }

    try {
      const { error } = await supabase
        .from('categories')
        .update({
          name: cleanName,
          slug: cleanSlug,
          description: category.description?.trim() || null,
          ddc_class_code: category.ddc_class_code?.trim() || null,
          parent_id: category.parent_id || null,
          updated_at: new Date().toISOString()
        })
        .eq('id', id);

      if (error) {
        if (error.code === '23505' || error.message.includes('categories_slug_key') || error.message.includes('duplicate key')) {
          return { success: false, error: `Slug "${cleanSlug}" sudah digunakan oleh kategori lain. Silakan ubah slug.` };
        }
        return { success: false, error: error.message };
      }

      // Catat audit activity jika ada session
      try {
        const { data: { user } } = await supabase.auth.getUser();
        if (user) {
          await supabase.from('book_activity').insert({
            actor_id: user.id,
            action: 'category_updated',
            summary: `Kategori "${cleanName}" diperbarui`,
            changed_fields: { name: cleanName, slug: cleanSlug, ddc_class_code: category.ddc_class_code }
          });
        }
      } catch (logErr) {
        console.warn('Gagal mencatat audit log category_updated:', logErr);
      }

      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui kategori' };
    }
  },

  async deleteCategory(id: string): Promise<{ success: boolean; error?: string; affectedBooksCount?: number }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      // 1. Ambil info kategori & hitung jumlah buku terkait sebelum menghapus
      const [catRes, booksRes] = await Promise.all([
        supabase.from('categories').select('name').eq('id', id).maybeSingle(),
        supabase.from('books').select('id', { count: 'exact', head: true }).eq('category_id', id)
      ]);

      const catName = catRes.data?.name || 'Kategori';
      const affectedBooksCount = booksRes.count || 0;

      // 2. Hapus kategori (Foreign key public.books.category_id ON DELETE SET NULL akan otomatis mengosongkan category_id buku terkait secara aman)
      const { error } = await supabase.from('categories').delete().eq('id', id);
      if (error) return { success: false, error: error.message };

      // 3. Catat audit activity jika ada session
      try {
        const { data: { user } } = await supabase.auth.getUser();
        if (user) {
          await supabase.from('book_activity').insert({
            actor_id: user.id,
            action: 'category_deleted',
            summary: `Kategori "${catName}" dihapus (${affectedBooksCount} buku dialihkan ke 'Tanpa Kategori')`,
            changed_fields: { category_name: catName, affected_books_count: affectedBooksCount }
          });
        }
      } catch (logErr) {
        console.warn('Gagal mencatat audit log category_deleted:', logErr);
      }

      return { success: true, affectedBooksCount };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal menghapus kategori' };
    }
  },

  // ==========================================
  // PEMUSTAKA & ANGGOTA (MEMBERS)
  // ==========================================

  async getMembers(params: { page?: number; pageSize?: number; searchQuery?: string } = {}): Promise<{
    members: Profile[];
    count: number;
    error?: string;
  }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { members: [], count: 0, error: 'Klien Supabase tidak tersedia' };

    const page = Math.max(1, params.page || 1);
    const pageSize = Math.max(1, params.pageSize || 15);
    const from = (page - 1) * pageSize;
    const to = from + pageSize - 1;

    try {
      let query = supabase
        .from('profiles')
        .select(PROFILE_SAFE_SELECT_COLUMNS, { count: 'exact' })
        .eq('role', 'member');

      if (params.searchQuery?.trim()) {
        const q = sanitizePostgrestSearchTerm(params.searchQuery);
        if (q) {
          query = query.or(`display_name.ilike.%${q}%,email.ilike.%${q}%`);
        }
      }

      query = query.order('created_at', { ascending: false }).range(from, to);

      const { data, count, error } = await query;
      if (error) return { members: [], count: 0, error: error.message };
      return { members: (data as Profile[]) || [], count: count || 0 };
    } catch (err) {
      return { members: [], count: 0, error: err instanceof Error ? err.message : 'Gagal memuat pemustaka' };
    }
  },

  async createMemberByLibrarian(data: { fullName: string; email: string; password: string }): Promise<{
    success: boolean;
    member?: Profile;
    error?: string;
  }> {
    const mainSupabase = getSupabaseClient();
    if (!mainSupabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      // Buat klien sekunder terisolasi tanpa persistSession agar sesi Pustakawan yang aktif tidak terputus
      const { createClient } = await import('@supabase/supabase-js');

      if (!supabaseUrl || !supabaseAnonKey) {
        return { success: false, error: 'Konfigurasi VITE_SUPABASE_URL atau key tidak ditemukan.' };
      }

      const tempAuthClient = createClient(supabaseUrl, supabaseAnonKey, {
        auth: {
          persistSession: false,
          autoRefreshToken: false
        }
      });

      // Pendaftaran melalui Supabase Auth pada instance terisolasi
      const { data: authData, error: authErr } = await tempAuthClient.auth.signUp({
        email: data.email.trim(),
        password: data.password,
        options: {
          data: {
            full_name: data.fullName.trim(),
            display_name: data.fullName.trim(),
            role: 'member'
          }
        }
      });

      if (authErr) return { success: false, error: authErr.message };

      if (authData.user) {
        const now = new Date().toISOString();
        const newProfile: Profile = {
          id: authData.user.id,
          email: data.email.trim(),
          display_name: data.fullName.trim(),
          avatar_path: null,
          role: 'member',
          created_at: now,
          updated_at: now
        };

        const { error: profileErr } = await mainSupabase
          .from('profiles')
          .upsert(newProfile);

        if (profileErr) {
          console.warn('Catatan profil insert:', profileErr.message);
        }

        return { success: true, member: newProfile };
      }

      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal membuat akun pemustaka' };
    }
  },

  async updateMemberProfile(memberId: string, displayName: string, email?: string | null): Promise<{
    success: boolean;
    error?: string;
  }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const trimmed = displayName.trim();
      const now = new Date().toISOString();

      // 1. Jalankan update langsung pada tabel profiles
      const { error } = await supabase
        .from('profiles')
        .update({
          display_name: trimmed,
          updated_at: now
        })
        .eq('id', memberId);

      if (!error) {
        return { success: true };
      }

      // 2. Fallback upsert jika baris belum pernah dibuat sebelumnya di public.profiles
      const upsertPayload: Record<string, unknown> = {
        id: memberId,
        display_name: trimmed,
        role: 'member',
        updated_at: now
      };
      if (email) {
        upsertPayload.email = email;
      }

      const { error: upsertErr } = await supabase
        .from('profiles')
        .upsert(upsertPayload, { onConflict: 'id' });

      if (upsertErr) {
        return { success: false, error: upsertErr.message };
      }

      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui profil pemustaka' };
    }
  },

  async deleteMemberProfile(memberId: string): Promise<{
    success: boolean;
    error?: string;
  }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { error } = await supabase
        .from('profiles')
        .delete()
        .eq('id', memberId)
        .eq('role', 'member');

      if (error) return { success: false, error: error.message };
      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal menghapus pemustaka' };
    }
  },

  // ==========================================
  // RIWAYAT AKTIVITAS & AUDIT DDC
  // ==========================================

  async getActivities(params: { page?: number; pageSize?: number; action?: string } = {}): Promise<{
    activities: BookActivity[];
    count: number;
    error?: string;
  }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { activities: [], count: 0, error: 'Klien Supabase tidak tersedia' };

    const page = Math.max(1, params.page || 1);
    const pageSize = Math.max(1, params.pageSize || 15);
    const from = (page - 1) * pageSize;
    const to = from + pageSize - 1;

    try {
      // Helper untuk menerapkan filter aksi
      const applyFilter = (q: any) => {
        if (!params.action || params.action === 'all') return q;
        if (params.action === 'book_created') {
          return q.in('action', ['book_created', 'created']);
        }
        if (params.action === 'book_updated') {
          return q.in('action', ['book_updated', 'metadata_updated', 'status_changed']);
        }
        if (params.action === 'book_archived') {
          return q.in('action', ['book_archived', 'archived']);
        }
        if (params.action === 'book_restored') {
          return q.in('action', ['book_restored', 'restored']);
        }
        if (params.action === 'ddc_verified') {
          return q.in('action', ['ddc_verified', 'DDC verified', 'DDC verified', 'DDC rejected']);
        }
        return q.eq('action', params.action);
      };

      // 1. Coba query relasional dengan data buku & aktor
      try {
        let joinedQuery = supabase
          .from('book_activity')
          .select('*, book:books(id, title, author, cover_path, status), actor:profiles(id, display_name, email)', { count: 'exact' });

        joinedQuery = applyFilter(joinedQuery);
        joinedQuery = joinedQuery.order('created_at', { ascending: false }).range(from, to);

        const res = await joinedQuery;
        if (!res.error && res.data) {
          return {
            activities: res.data as BookActivity[],
            count: res.count || 0
          };
        }
      } catch {
        // Fallback ke query sederhana jika join terkendala
      }

      // 2. Fallback query standar jika join ditolak
      let simpleQuery = supabase
        .from('book_activity')
        .select('*', { count: 'exact' });

      simpleQuery = applyFilter(simpleQuery);
      simpleQuery = simpleQuery.order('created_at', { ascending: false }).range(from, to);

      const { data, count, error } = await simpleQuery;
      if (error) return { activities: [], count: 0, error: error.message };

      return { activities: (data as BookActivity[]) || [], count: count || 0 };
    } catch (err) {
      return { activities: [], count: 0, error: err instanceof Error ? err.message : 'Gagal memuat riwayat aktivitas' };
    }
  },

  async syncExistingBooksToActivity(): Promise<{ synced: number; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { synced: 0, error: 'Klien Supabase tidak tersedia' };

    try {
      // Periksa apakah tabel book_activity kosong
      const { count } = await supabase.from('book_activity').select('*', { count: 'exact', head: true });
      if (count && count > 0) {
        return { synced: 0 };
      }

      // Ambil buku yang ada di database
      const { data: books, error: bookErr } = await supabase.from('books').select('*');
      if (bookErr || !books || books.length === 0) return { synced: 0 };

      const { data: { user } } = await supabase.auth.getUser();

      const rows = books.map((b) => ({
        book_id: b.id,
        actor_id: user?.id || b.created_by,
        action: 'book_created',
        summary: `Buku "${b.title}" tercatat di katalog perpustakaan (${b.status})`,
        changed_fields: { title: b.title, author: b.author, status: b.status, ddc_number: b.ddc_number },
        created_at: b.created_at || new Date().toISOString()
      }));

      const { error: insErr } = await supabase.from('book_activity').insert(rows);
      if (insErr) return { synced: 0, error: insErr.message };

      return { synced: rows.length };
    } catch (err) {
      return { synced: 0, error: err instanceof Error ? err.message : 'Gagal sinkronisasi aktivitas' };
    }
  },

  async getDdcChangeHistory(bookId?: string): Promise<{ history: DdcChangeHistory[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { history: [], error: 'Klien Supabase tidak tersedia' };

    try {
      let query = supabase
        .from('ddc_change_history')
        .select('*')
        .order('created_at', { ascending: false });

      if (bookId) {
        query = query.eq('book_id', bookId);
      }

      const { data, error } = await query.limit(50);
      if (error) return { history: [], error: error.message };
      return { history: (data as DdcChangeHistory[]) || [] };
    } catch (err) {
      return { history: [], error: err instanceof Error ? err.message : 'Gagal memuat riwayat audit DDC' };
    }
  },

  // ==========================================
  // MASTER REFERENSI DDC & OTORITAS
  // ==========================================

  async getDdcSources(): Promise<{ sources: DdcSource[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { sources: [], error: 'Klien Supabase tidak tersedia' };

    try {
      const { data, error } = await supabase
        .from('ddc_sources')
        .select('*')
        .order('source_code');

      if (error) return { sources: [], error: error.message };
      return { sources: (data as DdcSource[]) || [] };
    } catch (err) {
      return { sources: [], error: err instanceof Error ? err.message : 'Gagal memuat sumber DDC' };
    }
  },

  async createDdcSource(sourceData: Partial<DdcSource>): Promise<{ success: boolean; source?: DdcSource; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data, error } = await supabase
        .from('ddc_sources')
        .insert({
          source_code: sourceData.source_code?.trim(),
          source_name: sourceData.source_name?.trim(),
          document_title: sourceData.document_title?.trim(),
          edition_or_version: sourceData.edition_or_version?.trim(),
          authority_scope: sourceData.authority_scope || 'international_standard',
          document_url: sourceData.document_url?.trim() || null,
          location_info: sourceData.location_info?.trim() || null,
          is_verified: sourceData.is_verified || false
        })
        .select()
        .single();

      if (error) return { success: false, error: error.message };
      return { success: true, source: data as DdcSource };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal menambahkan sumber DDC' };
    }
  },

  async updateDdcSource(id: string, updates: Partial<DdcSource>): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const payload: Record<string, unknown> = {
        updated_at: new Date().toISOString()
      };
      if (updates.source_name !== undefined) payload.source_name = updates.source_name.trim();
      if (updates.document_title !== undefined) payload.document_title = updates.document_title.trim();
      if (updates.edition_or_version !== undefined) payload.edition_or_version = updates.edition_or_version.trim();
      if (updates.authority_scope !== undefined) payload.authority_scope = updates.authority_scope;
      if (updates.document_url !== undefined) payload.document_url = updates.document_url?.trim() || null;
      if (updates.location_info !== undefined) payload.location_info = updates.location_info?.trim() || null;
      if (updates.is_verified !== undefined) payload.is_verified = updates.is_verified;

      const { error } = await supabase
        .from('ddc_sources')
        .update(payload)
        .eq('id', id);

      if (error) return { success: false, error: error.message };
      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui sumber DDC' };
    }
  },

  getInitialDdcMainClasses(): DdcMainClass[] {
    if (ddcMainClassesL1Cache && ddcMainClassesL1Cache.length > 0) {
      return ddcMainClassesL1Cache;
    }
    return buildFallbackMainClasses();
  },

  async getDdcMainClasses(): Promise<{ mainClasses: DdcMainClass[]; error?: string }> {
    if (ddcMainClassesL1Cache && ddcMainClassesL1Cache.length > 0) {
      return { mainClasses: ddcMainClassesL1Cache };
    }

    const supabase = getSupabaseClient();
    if (supabase) {
      try {
        const { data, error } = await supabase
          .from('ddc_main_classes')
          .select('*, reference:ddc_references(*)')
          .order('display_order');

        if (!error && data && data.length > 0) {
          const sorted = ((data as DdcMainClass[]) || []).sort((a, b) =>
            compareDdcCodes(a.class_number, b.class_number)
          );
          ddcMainClassesL1Cache = sorted;
          return { mainClasses: sorted };
        }
      } catch {
        // Fall back to static
      }
    }

    const fallbackClasses = buildFallbackMainClasses();
    ddcMainClassesL1Cache = fallbackClasses;
    return { mainClasses: fallbackClasses };
  },

  async getDdcReferences(params: {
    searchQuery?: string;
    authorityScope?: string;
    editionVersion?: string;
    referenceStatus?: string;
    isActive?: boolean;
    parentId?: string | null;
    notationLevel?: number;
    classNumber?: string;
    page?: number;
    pageSize?: number;
  } = {}): Promise<{ references: DdcReference[]; count: number; error?: string }> {
    const page = Math.max(1, params.page || 1);
    const pageSize = Math.max(1, params.pageSize || 100);
    const from = (page - 1) * pageSize;
    const to = from + pageSize - 1;

    const supabase = getSupabaseClient();
    if (supabase) {
      try {
        let query = supabase
          .from('ddc_references')
          .select('*, source:ddc_sources(*)', { count: 'exact' });

        if (params.classNumber) {
          const cNum = params.classNumber.trim();
          if (cNum.startsWith('2X')) {
            query = query.ilike('ddc_code', '2X%');
          } else {
            const firstChar = cNum.charAt(0);
            query = query.ilike('ddc_code', `${firstChar}%`);
          }
        }

        if (params.authorityScope && params.authorityScope !== 'all') {
          query = query.eq('authority_scope', params.authorityScope);
        }
        if (params.editionVersion && params.editionVersion !== 'all') {
          query = query.eq('edition_version', params.editionVersion);
        }
        if (params.referenceStatus && params.referenceStatus !== 'all') {
          query = query.eq('reference_status', params.referenceStatus);
        }
        if (params.isActive !== undefined) {
          query = query.eq('is_active', params.isActive);
        }
        if (params.notationLevel) {
          query = query.eq('notation_level', params.notationLevel);
        }
        if (params.parentId !== undefined) {
          if (params.parentId === null) {
            query = query.is('parent_id', null);
          } else {
            query = query.eq('parent_id', params.parentId);
          }
        }
        if (params.searchQuery?.trim()) {
          const q = sanitizePostgrestSearchTerm(params.searchQuery);
          if (q) {
            query = query.or(`ddc_code.ilike.%${q}%,canonical_heading_id.ilike.%${q}%,canonical_heading_en.ilike.%${q}%,raw_heading_pdf.ilike.%${q}%`);
          }
        }

        query = query.order('ddc_code', { ascending: true }).range(from, to);

        const { data, count, error } = await query;
        if (!error && data && data.length > 0) {
          return { references: (data as DdcReference[]) || [], count: count || 0 };
        }
      } catch {
        // Fall back to staging
      }
    }

    // Fallback ke staging entries dinamis per kelas
    try {
      let stagingList: DdcReference[] = [];
      if (params.classNumber) {
        const cNum = params.classNumber.trim();
        const prefix = cNum.startsWith('2X') ? '2X' : cNum.charAt(0);
        const entries = await getStagingEntriesForClass(prefix);
        stagingList = (entries as DdcReference[]).filter(item => item.ddc_code && item.ddc_code.startsWith(prefix));
      } else if (params.searchQuery?.trim()) {
        const q = params.searchQuery.trim();
        const firstChar = q.charAt(0);
        if (/^[0-9]$/.test(firstChar)) {
          const entries = await getStagingEntriesForClass(firstChar);
          stagingList = entries as DdcReference[];
        } else if (/^2[Xx]/i.test(q)) {
          const entries = await getStagingEntriesForClass('2');
          stagingList = entries as DdcReference[];
        } else {
          // Pencarian teks global lintas seluruh kelas saat Supabase offline
          const allEntries = await getAllStagingEntries();
          stagingList = allEntries as DdcReference[];
        }
      } else {
        const entries = await getStagingEntriesForClass('0');
        stagingList = entries as DdcReference[];
      }

      if (params.parentId !== undefined) {
        if (params.parentId === null) {
          stagingList = stagingList.filter(item => item.parent_id === null);
        } else {
          stagingList = stagingList.filter(item => item.parent_id === params.parentId || (item.parent_id && params.parentId && item.parent_id.endsWith(params.parentId)));
        }
      }
      if (params.notationLevel) {
        stagingList = stagingList.filter(item => item.notation_level === params.notationLevel);
      }
      if (params.authorityScope && params.authorityScope !== 'all') {
        stagingList = stagingList.filter(item => item.authority_scope === params.authorityScope);
      }
      if (params.editionVersion && params.editionVersion !== 'all') {
        stagingList = stagingList.filter(item => item.edition_version === params.editionVersion);
      }
      if (params.referenceStatus && params.referenceStatus !== 'all') {
        stagingList = stagingList.filter(item => item.reference_status === params.referenceStatus);
      }
      if (params.searchQuery?.trim()) {
        const q = params.searchQuery.trim().toLowerCase();
        stagingList = stagingList.filter(item =>
          item.ddc_code?.toLowerCase().includes(q) ||
          item.canonical_heading_id?.toLowerCase().includes(q) ||
          item.canonical_heading_en?.toLowerCase().includes(q) ||
          item.raw_heading_pdf?.toLowerCase().includes(q) ||
          item.notes?.toLowerCase().includes(q)
        );
      }
      stagingList = [...stagingList].sort((a, b) => compareDdcCodes(a.ddc_code || '', b.ddc_code || ''));
      const sliced = stagingList.slice(from, to + 1);
      return { references: sliced, count: stagingList.length };
    } catch (err) {
      return { references: [], count: 0, error: err instanceof Error ? err.message : 'Gagal memuat referensi DDC' };
    }
  },

  /**
   * Mengambil secara SINKRON (0ms) dari L1 RAM Cache jika kelas sudah pernah dimuat / di-prewarm.
   */
  getInstantDdcClassReferences(
    classNumber: string,
    options?: {
      authorityScope?: string;
      editionVersion?: string;
      referenceStatus?: string;
    }
  ): FastDdcReference[] | null {
    const cNum = classNumber.trim();
    const prefix = cNum.startsWith('2X') ? '2X' : cNum.charAt(0);
    const cacheKey = buildDdcClassCacheKey(prefix, options);
    return ddcClassFullRefsL1Cache.get(cacheKey) || null;
  },

  /**
   * Menghapus cache L1 & L2 saat pustakawan menambah atau memperbarui notasi DDC.
   */
  async invalidateDdcMasterCache(): Promise<void> {
    ddcClassFullRefsL1Cache.clear();
    ddcMainClassesL1Cache = null;
    await clearDdcClassIndexedDB();
  },

  /**
   * Silent background pre-warming untuk ke-10 kelas utama DDC (000 s/d 900)
   * agar ketika pustakawan mengklik laci mana pun, ribuan nomor klasifikasi muncul dalam 0ms.
   */
  prewarmDdcMasterCache(): void {
    if (ddcPrewarmStarted) return;
    ddcPrewarmStarted = true;

    const classesToWarm = ['000', '100', '200', '300', '400', '500', '600', '700', '800', '900'];
    const runWarmup = async () => {
      // Prioritaskan Kelas 000 terlebih dahulu karena laci default yang terbuka
      await this.getDdcClassFullReferences('000');
      // Lanjutkan sisa kelas secara bertahap (2 kelas paralel) agar tidak membebani jaringan
      for (let i = 1; i < classesToWarm.length; i += 2) {
        const batch = classesToWarm.slice(i, i + 2);
        await Promise.all(batch.map((c) => this.getDdcClassFullReferences(c)));
      }
    };

    if (typeof window !== 'undefined' && 'requestIdleCallback' in window) {
      (window as unknown as { requestIdleCallback: (cb: () => void) => void }).requestIdleCallback(() => {
        void runWarmup();
      });
    } else {
      setTimeout(() => {
        void runWarmup();
      }, 40);
    }
  },

  /**
   * Mengambil SELURUH referensi dan subdivisi untuk satu kelas utama tertentu
   * Menggunakan arsitektur L1 RAM Cache (0ms) -> L2 IndexedDB Cache (~2ms) -> Parallel Chunked Fetch.
   */
  async getDdcClassFullReferences(
    classNumber: string,
    options?: {
      searchQuery?: string;
      authorityScope?: string;
      editionVersion?: string;
      referenceStatus?: string;
    }
  ): Promise<{ references: DdcReference[]; count: number; error?: string }> {
    const cNum = classNumber.trim();
    const prefix = cNum.startsWith('2X') ? '2X' : cNum.charAt(0);
    const hasCustomSearch = Boolean(options?.searchQuery?.trim());
    const cacheKey = buildDdcClassCacheKey(prefix, options);

    // 1. Cek L1 RAM Cache (0ms instan)
    if (!hasCustomSearch) {
      const l1Hit = ddcClassFullRefsL1Cache.get(cacheKey);
      if (l1Hit && l1Hit.length > 0) {
        return { references: l1Hit, count: l1Hit.length };
      }

      // Deduplikasi request yang sedang berjalan untuk kelas yang sama
      const inFlight = ddcClassInFlightPromises.get(cacheKey);
      if (inFlight) {
        return inFlight;
      }
    }

    const fetchTask = (async (): Promise<{ references: DdcReference[]; count: number; error?: string }> => {
      // 2. Cek L2 IndexedDB Cache (~2ms lokal tanpa jaringan)
      if (!hasCustomSearch) {
        const l2Hit = await readDdcClassFromIndexedDB(cacheKey);
        if (l2Hit && l2Hit.length > 0) {
          ddcClassFullRefsL1Cache.set(cacheKey, l2Hit);
          return { references: l2Hit, count: l2Hit.length };
        }
      }

      const supabase = getSupabaseClient();
      if (supabase) {
        try {
          const CHUNK_SIZE = 1000;

          const buildChunkQuery = (fromIdx: number, includeCount: boolean) => {
            let pageQuery = supabase
              .from('ddc_references')
              .select('*, source:ddc_sources(*)', { count: includeCount ? 'exact' : undefined });

            if (cNum.startsWith('2X')) {
              pageQuery = pageQuery.ilike('ddc_code', '2X%');
            } else {
              pageQuery = pageQuery.ilike('ddc_code', `${prefix}%`);
            }

            if (options?.authorityScope && options.authorityScope !== 'all') {
              pageQuery = pageQuery.eq('authority_scope', options.authorityScope);
            }
            if (options?.editionVersion && options.editionVersion !== 'all') {
              pageQuery = pageQuery.eq('edition_version', options.editionVersion);
            }
            if (options?.referenceStatus && options.referenceStatus !== 'all') {
              pageQuery = pageQuery.eq('reference_status', options.referenceStatus);
            }
            if (options?.searchQuery?.trim()) {
              const q = sanitizePostgrestSearchTerm(options.searchQuery);
              if (q) {
                pageQuery = pageQuery.or(
                  `ddc_code.ilike.%${q}%,canonical_heading_id.ilike.%${q}%,canonical_heading_en.ilike.%${q}%,raw_heading_pdf.ilike.%${q}%,notes.ilike.%${q}%`
                );
              }
            }

            return pageQuery
              .order('ddc_code', { ascending: true })
              .range(fromIdx, fromIdx + CHUNK_SIZE - 1);
          };

          // Ambil chunk pertama + totalCount
          const firstRes = await buildChunkQuery(0, true);
          if (firstRes.error) {
            throw firstRes.error;
          }

          const firstChunk = (firstRes.data as DdcReference[]) || [];
          const totalCount = firstRes.count ?? firstChunk.length;
          const allData: DdcReference[] = [...firstChunk];

          // Jika masih ada chunk berikutnya, ambil secara PARALEL (bukan sekuensial satu per satu)
          if (firstChunk.length === CHUNK_SIZE && totalCount > CHUNK_SIZE) {
            const remainingOffsets: number[] = [];
            for (let offset = CHUNK_SIZE; offset < totalCount; offset += CHUNK_SIZE) {
              remainingOffsets.push(offset);
            }
            const chunkResponses = await Promise.all(
              remainingOffsets.map((offset) => buildChunkQuery(offset, false))
            );
            for (const res of chunkResponses) {
              if (!res.error && res.data && res.data.length > 0) {
                allData.push(...(res.data as DdcReference[]));
              }
            }
          }

          if (allData.length > 0) {
            const sorted = allData.sort((a, b) => compareDdcCodes(a.ddc_code, b.ddc_code));
            const enriched = enrichDdcReferences(sorted);
            if (!hasCustomSearch) {
              ddcClassFullRefsL1Cache.set(cacheKey, enriched);
              void writeDdcClassToIndexedDB(cacheKey, sorted);
            }
            return { references: enriched, count: totalCount || enriched.length };
          }
        } catch {
          // Fall back to dynamic staging
        }
      }

      // Dynamic staging fallback: HANYA muat data kelas yang diminta
      try {
        const classStaging = await getStagingEntriesForClass(prefix);
        let stagingList = (classStaging as DdcReference[]).filter(
          (item) => item.ddc_code && item.ddc_code.startsWith(prefix)
        );

        if (options?.authorityScope && options.authorityScope !== 'all') {
          stagingList = stagingList.filter((item) => item.authority_scope === options.authorityScope);
        }
        if (options?.editionVersion && options.editionVersion !== 'all') {
          stagingList = stagingList.filter((item) => item.edition_version === options.editionVersion);
        }
        if (options?.referenceStatus && options.referenceStatus !== 'all') {
          stagingList = stagingList.filter((item) => item.reference_status === options.referenceStatus);
        }
        if (options?.searchQuery?.trim()) {
          const q = options.searchQuery.trim().toLowerCase();
          stagingList = stagingList.filter(
            (item) =>
              item.ddc_code?.toLowerCase().includes(q) ||
              item.canonical_heading_id?.toLowerCase().includes(q) ||
              item.canonical_heading_en?.toLowerCase().includes(q) ||
              item.raw_heading_pdf?.toLowerCase().includes(q) ||
              item.notes?.toLowerCase().includes(q)
          );
        }
        const sorted = [...stagingList].sort((a, b) => compareDdcCodes(a.ddc_code, b.ddc_code));
        const enriched = enrichDdcReferences(sorted);
        if (!hasCustomSearch && enriched.length > 0) {
          ddcClassFullRefsL1Cache.set(cacheKey, enriched);
          void writeDdcClassToIndexedDB(cacheKey, sorted);
        }
        return { references: enriched, count: enriched.length };
      } catch (err) {
        return {
          references: [],
          count: 0,
          error: err instanceof Error ? err.message : 'Gagal memuat seluruh referensi kelas DDC'
        };
      }
    })();

    if (!hasCustomSearch) {
      ddcClassInFlightPromises.set(cacheKey, fetchTask);
      try {
        return await fetchTask;
      } finally {
        ddcClassInFlightPromises.delete(cacheKey);
      }
    }

    return fetchTask;
  },

  async createDdcReference(refData: {
    source_id?: string | null;
    authority_scope: 'international_standard' | 'national_adaptation' | 'local_library';
    edition_version: string;
    ddc_code: string;
    canonical_heading_id: string;
    canonical_heading_en?: string | null;
    notation_level: number;
    parent_id?: string | null;
    reference_status?: 'verified' | 'pending_human_verification' | 'deprecated';
    is_active?: boolean;
    notes?: string | null;
  }): Promise<{ success: boolean; reference?: DdcReference; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data: { user } } = await supabase.auth.getUser();

      const insertPayload: Record<string, unknown> = {
        source_id: refData.source_id || null,
        authority_scope: refData.authority_scope,
        edition_version: refData.edition_version.trim(),
        ddc_code: refData.ddc_code.trim(),
        canonical_heading_id: refData.canonical_heading_id.trim(),
        canonical_heading_en: refData.canonical_heading_en?.trim() || null,
        notation_level: refData.notation_level,
        parent_id: refData.parent_id || null,
        reference_status: refData.reference_status || 'pending_human_verification',
        is_active: refData.is_active !== undefined ? refData.is_active : true,
        notes: refData.notes?.trim() || null
      };

      if (insertPayload.reference_status === 'verified' && user) {
        insertPayload.verified_by = user.id;
        insertPayload.verified_at = new Date().toISOString();
      }

      const { data, error } = await supabase
        .from('ddc_references')
        .insert(insertPayload)
        .select('*, source:ddc_sources(*)')
        .single();

      if (error) return { success: false, error: error.message };
      await this.invalidateDdcMasterCache();
      return { success: true, reference: data as DdcReference };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal menambahkan referensi DDC' };
    }
  },

  async updateDdcReference(
    id: string,
    refData: Partial<DdcReference>
  ): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data: { user } } = await supabase.auth.getUser();
      const updates: Record<string, unknown> = {
        updated_at: new Date().toISOString()
      };

      if (refData.canonical_heading_id !== undefined) updates.canonical_heading_id = refData.canonical_heading_id.trim();
      if (refData.canonical_heading_en !== undefined) updates.canonical_heading_en = refData.canonical_heading_en?.trim() || null;
      if (refData.reference_status !== undefined) updates.reference_status = refData.reference_status;
      if (refData.is_active !== undefined) updates.is_active = refData.is_active;
      if (refData.notes !== undefined) updates.notes = refData.notes?.trim() || null;
      if (refData.parent_id !== undefined) updates.parent_id = refData.parent_id || null;

      if (refData.reference_status === 'verified') {
        updates.verified_by = user?.id || null;
        updates.verified_at = new Date().toISOString();
      }

      const { error } = await supabase
        .from('ddc_references')
        .update(updates)
        .eq('id', id);

      if (error) return { success: false, error: error.message };
      await this.invalidateDdcMasterCache();
      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui referensi DDC' };
    }
  },

  async getDdcChildren(
    parentId: string,
    options?: {
      parentDdcCode?: string;
      authorityScope?: string;
      editionVersion?: string;
      referenceStatus?: string;
      isActive?: boolean;
    }
  ): Promise<{ children: DdcReference[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (supabase) {
      try {
        let resolvedParentId = parentId;
        const isUuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(parentId);

        if (!isUuid || options?.parentDdcCode) {
          const codeToLookup = (options?.parentDdcCode || parentId).replace(/^(main-|ref-pdf-|oclc-ddc23-)/, '').trim();
          const { data: parentRecord } = await supabase
            .from('ddc_references')
            .select('id')
            .eq('ddc_code', codeToLookup)
            .limit(1)
            .maybeSingle();
          if (parentRecord?.id) {
            resolvedParentId = parentRecord.id;
          }
        }

        let query = supabase
          .from('ddc_references')
          .select('*, source:ddc_sources(*)')
          .eq('parent_id', resolvedParentId);

        if (options?.authorityScope && options.authorityScope !== 'all') {
          query = query.eq('authority_scope', options.authorityScope);
        }
        if (options?.editionVersion && options.editionVersion !== 'all') {
          query = query.eq('edition_version', options.editionVersion);
        }
        if (options?.referenceStatus && options.referenceStatus !== 'all') {
          query = query.eq('reference_status', options.referenceStatus);
        }
        if (options?.isActive !== undefined) {
          query = query.eq('is_active', options.isActive);
        }

        query = query.order('ddc_code', { ascending: true });

        const { data, error } = await query;
        if (!error && data && data.length > 0) {
          const list = ((data as DdcReference[]) || []).sort((a, b) => compareDdcCodes(a.ddc_code, b.ddc_code));
          return { children: list };
        }
      } catch {
        // Fall back to staging
      }
    }

    // Fallback: cari di data staging dinamis per kelas
    try {
      const targetCode = (options?.parentDdcCode || parentId).replace(/^(main-|ref-pdf-|oclc-ddc23-)/, '').trim();
      const normalizedParentId = parentId.trim();
      const classKey = targetCode.startsWith('2X') ? '2' : targetCode.charAt(0);
      const stagingSource = /^[0-9]$/.test(classKey)
        ? await getStagingEntriesForClass(classKey)
        : await getAllStagingEntries();

      let list = (stagingSource as DdcReference[]).filter(item => {
        const itemRecord = item as unknown as { parent_ddc_code?: string; parent_id?: string | null };
        if (itemRecord.parent_ddc_code && itemRecord.parent_ddc_code.trim() === targetCode) return true;
        if (item.parent_id) {
          if (item.parent_id === normalizedParentId || item.parent_id === targetCode) return true;
          const stripped = item.parent_id.replace(/^(ref-pdf-|oclc-ddc23-)/, '');
          if (stripped === targetCode) return true;
        }
        return false;
      });

      if (options?.authorityScope && options.authorityScope !== 'all') {
        list = list.filter(item => item.authority_scope === options.authorityScope);
      }
      if (options?.editionVersion && options.editionVersion !== 'all') {
        list = list.filter(item => item.edition_version === options.editionVersion);
      }
      if (options?.referenceStatus && options.referenceStatus !== 'all') {
        list = list.filter(item => item.reference_status === options.referenceStatus);
      }
      if (options?.isActive !== undefined) {
        list = list.filter(item => item.is_active === options.isActive);
      }

      list = [...list].sort((a, b) => compareDdcCodes(a.ddc_code, b.ddc_code));
      return { children: list };
    } catch (err) {
      return { children: [], error: err instanceof Error ? err.message : 'Gagal memuat referensi turunan' };
    }
  },

  async getDdcReferenceById(id: string): Promise<{ reference?: DdcReference; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { error: 'Klien Supabase tidak tersedia' };

    try {
      const { data, error } = await supabase
        .from('ddc_references')
        .select('*, source:ddc_sources(*), parent:ddc_references(*)')
        .eq('id', id)
        .single();

      if (error) return { error: error.message };
      return { reference: data as DdcReference };
    } catch (err) {
      return { error: err instanceof Error ? err.message : 'Gagal memuat detail referensi DDC' };
    }
  },

  async getDdcBreadcrumbs(leafRef: DdcReference): Promise<DdcReference[]> {
    const supabase = getSupabaseClient();
    if (!supabase || !leafRef) return leafRef ? [leafRef] : [];

    const breadcrumbs: DdcReference[] = [leafRef];
    let current = leafRef;
    let depth = 0;

    try {
      while (current.parent_id && depth < 10) {
        depth++;
        const { data } = await supabase
          .from('ddc_references')
          .select('*, source:ddc_sources(*)')
          .eq('id', current.parent_id)
          .single();

        if (!data) break;
        current = data as DdcReference;
        breadcrumbs.unshift(current);
      }
    } catch {
      // Abaikan error jaringan sekunder
    }

    return breadcrumbs;
  },

  async updateDdcVerification(
    bookId: string,
    ddcData: {
      ddc_reference_id?: string | null;
      ddc_number: string;
      ddc_subject_label: string;
      ddc_status: DdcStatus;
      ddc_source_name: string;
    }
  ): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase) return { success: false, error: 'Klien Supabase tidak tersedia' };

    try {
      const { data: { user } } = await supabase.auth.getUser();
      const updates: Record<string, unknown> = {
        ddc_number: ddcData.ddc_number.trim(),
        ddc_subject_label: ddcData.ddc_subject_label.trim(),
        ddc_status: ddcData.ddc_status,
        ddc_source_name: ddcData.ddc_source_name.trim(),
        updated_at: new Date().toISOString()
      };

      if (ddcData.ddc_reference_id !== undefined) {
        updates.ddc_reference_id = ddcData.ddc_reference_id || null;
      }

      const { error } = await supabase.from('books').update(updates).eq('id', bookId);
      if (error) return { success: false, error: error.message };

      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memverifikasi DDC' };
    }
  },

  // ==========================================
  // MY LIBRARY & FAVOURITES (PEMUSTAKA)
  // ==========================================

  async getUserCollections(userId: string): Promise<{
    libraryBookIds: string[];
    favouriteBookIds: string[];
  }> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId) return { libraryBookIds: [], favouriteBookIds: [] };

    try {
      const [libRes, favRes] = await Promise.all([
        supabase.from('my_library').select('book_id').eq('user_id', userId),
        supabase.from('favourites').select('book_id').eq('user_id', userId)
      ]);

      const libraryBookIds = (libRes.data || []).map((row: { book_id: string }) => row.book_id);
      const favouriteBookIds = (favRes.data || []).map((row: { book_id: string }) => row.book_id);

      return { libraryBookIds, favouriteBookIds };
    } catch {
      return { libraryBookIds: [], favouriteBookIds: [] };
    }
  },

  async getSavedLibraryBooks(userId: string, options?: { slim?: boolean }): Promise<{ books: Book[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId) return { books: [] };

    try {
      // 1. Ambil daftar book_id dari my_library milik user
      const { data: rows, error: libErr } = await supabase
        .from('my_library')
        .select('book_id')
        .eq('user_id', userId);

      if (libErr) return { books: [], error: libErr.message };
      if (!rows || rows.length === 0) return { books: [] };

      const bookIds = rows.map((r: { book_id: string }) => r.book_id);

      // 2. Ambil detail buku dari tabel books
      const selectExpr = options?.slim ? BOOK_LIST_SELECT_COLUMNS : '*, category:categories(*)';
      let { data: books, error: bookErr } = await supabase
        .from('books')
        .select(selectExpr as '*')
        .in('id', bookIds)
        .eq('status', 'published')
        .is('deleted_at', null);

      if (bookErr && options?.slim && isMissingExtendedColumnError(bookErr.message)) {
        const retry = await supabase
          .from('books')
          .select(BOOK_LIST_SELECT_COLUMNS_BASE as '*')
          .in('id', bookIds)
          .eq('status', 'published')
          .is('deleted_at', null);
        books = retry.data;
        bookErr = retry.error;
      }

      if (bookErr) return { books: [], error: bookErr.message };

      return { books: enrichBooksWithExtendedMetadata((books as unknown as Book[]) || []) };
    } catch (err) {
      return { books: [], error: err instanceof Error ? err.message : 'Gagal memuat My Library' };
    }
  },

  async getFavouriteBooks(userId: string, options?: { slim?: boolean }): Promise<{ books: Book[]; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId) return { books: [] };

    try {
      // 1. Ambil daftar book_id dari favourites milik user
      const { data: rows, error: favErr } = await supabase
        .from('favourites')
        .select('book_id')
        .eq('user_id', userId);

      if (favErr) return { books: [], error: favErr.message };
      if (!rows || rows.length === 0) return { books: [] };

      const bookIds = rows.map((r: { book_id: string }) => r.book_id);

      // 2. Ambil detail buku dari tabel books
      const selectExpr = options?.slim ? BOOK_LIST_SELECT_COLUMNS : '*, category:categories(*)';
      let { data: books, error: bookErr } = await supabase
        .from('books')
        .select(selectExpr as '*')
        .in('id', bookIds)
        .eq('status', 'published')
        .is('deleted_at', null);

      if (bookErr && options?.slim && isMissingExtendedColumnError(bookErr.message)) {
        const retry = await supabase
          .from('books')
          .select(BOOK_LIST_SELECT_COLUMNS_BASE as '*')
          .in('id', bookIds)
          .eq('status', 'published')
          .is('deleted_at', null);
        books = retry.data;
        bookErr = retry.error;
      }

      if (bookErr) return { books: [], error: bookErr.message };

      return { books: enrichBooksWithExtendedMetadata((books as unknown as Book[]) || []) };
    } catch (err) {
      return { books: [], error: err instanceof Error ? err.message : 'Gagal memuat Favourites' };
    }
  },

  async toggleMyLibrary(userId: string, bookId: string, isCurrentlyIn: boolean): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId) return { success: false, error: 'User ID tidak valid' };

    try {
      // Pastikan baris profil pengguna tersedia di public.profiles untuk memenuhi Foreign Key tanpa menimpa display_name
      const { data: { user } } = await supabase.auth.getUser();
      const currentUserId = user?.id || userId;

      if (user) {
        const { data: existingProf } = await supabase
          .from('profiles')
          .select('id')
          .eq('id', currentUserId)
          .maybeSingle();

        if (!existingProf) {
          await supabase.from('profiles').insert({
            id: user.id,
            email: user.email,
            display_name: user.user_metadata?.full_name || user.user_metadata?.display_name || user.email?.split('@')[0] || 'Pemustaka',
            role: 'member'
          });
        }
      }

      if (isCurrentlyIn) {
        const { error } = await supabase
          .from('my_library')
          .delete()
          .eq('user_id', currentUserId)
          .eq('book_id', bookId);

        if (error) return { success: false, error: error.message };
        return { success: true };
      } else {
        // Coba insert terlebih dahulu
        const { error: insErr } = await supabase
          .from('my_library')
          .insert({ user_id: currentUserId, book_id: bookId });

        if (!insErr) return { success: true };

        // Jika duplikasi (23505), sudah tersimpan
        if (insErr.code === '23505') return { success: true };

        // Fallback ke upsert
        const { error: upErr } = await supabase
          .from('my_library')
          .upsert({ user_id: currentUserId, book_id: bookId }, { onConflict: 'user_id,book_id' });

        if (upErr) return { success: false, error: upErr.message };
        return { success: true };
      }
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui My Library' };
    }
  },

  async toggleFavourite(userId: string, bookId: string, isCurrentlyFav: boolean): Promise<{ success: boolean; error?: string }> {
    const supabase = getSupabaseClient();
    if (!supabase || !userId) return { success: false, error: 'User ID tidak valid' };

    try {
      // Pastikan baris profil pengguna tersedia di public.profiles untuk memenuhi Foreign Key tanpa menimpa display_name
      const { data: { user } } = await supabase.auth.getUser();
      const currentUserId = user?.id || userId;

      if (user) {
        const { data: existingProf } = await supabase
          .from('profiles')
          .select('id')
          .eq('id', currentUserId)
          .maybeSingle();

        if (!existingProf) {
          await supabase.from('profiles').insert({
            id: user.id,
            email: user.email,
            display_name: user.user_metadata?.full_name || user.user_metadata?.display_name || user.email?.split('@')[0] || 'Pemustaka',
            role: 'member'
          });
        }
      }

      if (isCurrentlyFav) {
        const { error } = await supabase
          .from('favourites')
          .delete()
          .eq('user_id', currentUserId)
          .eq('book_id', bookId);

        if (error) return { success: false, error: error.message };
        return { success: true };
      } else {
        // Coba insert terlebih dahulu
        const { error: insErr } = await supabase
          .from('favourites')
          .insert({ user_id: currentUserId, book_id: bookId });

        if (!insErr) return { success: true };

        // Jika duplikasi (23505), sudah tersimpan
        if (insErr.code === '23505') return { success: true };

        // Fallback ke upsert
        const { error: upErr } = await supabase
          .from('favourites')
          .upsert({ user_id: currentUserId, book_id: bookId }, { onConflict: 'user_id,book_id' });

        if (upErr) return { success: false, error: upErr.message };
        return { success: true };
      }
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Gagal memperbarui Favourites' };
    }
  },

  // ==========================================
  // MEDIA ACCESS (SIGNED URL TEMPORER)
  // ==========================================

  normalizeStorageMediaPath(bucket: 'book-covers' | 'ebooks-private' | 'avatars', path?: string | null): string | null {
    if (!path) return null;
    const trimmed = path.trim();
    if (!trimmed) return null;
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://') || trimmed.startsWith('blob:') || trimmed.startsWith('data:')) {
      return trimmed;
    }

    const bucketPrefix = `${bucket}/`;
    let cleanPath = trimmed.replace(/^\/+/, '');
    if (cleanPath.startsWith(bucketPrefix)) {
      cleanPath = cleanPath.slice(bucketPrefix.length);
    }
    return cleanPath || null;
  },

  async getSignedMediaUrl(bucket: 'book-covers' | 'ebooks-private' | 'avatars', path: string, expiresIn = 3600): Promise<string | null> {
    const supabase = getSupabaseClient();
    const cleanPath = this.normalizeStorageMediaPath(bucket, path);
    if (!supabase || !cleanPath) return null;

    if (cleanPath.startsWith('http://') || cleanPath.startsWith('https://') || cleanPath.startsWith('blob:') || cleanPath.startsWith('data:')) {
      return cleanPath;
    }

    try {
      const { data, error } = await supabase.storage
        .from(bucket)
        .createSignedUrl(cleanPath, expiresIn);

      if (error || !data) return null;
      return data.signedUrl;
    } catch {
      return null;
    }
  },

  async getBatchSignedMediaUrls(
    bucket: 'book-covers' | 'ebooks-private' | 'avatars',
    paths: (string | null | undefined)[],
    expiresIn = 3600
  ): Promise<Record<string, string>> {
    const result: Record<string, string> = {};
    if (!Array.isArray(paths) || paths.length === 0) return result;

    const cleanToOriginals = new Map<string, string[]>();
    const storagePaths: string[] = [];

    for (const raw of paths) {
      if (!raw) continue;
      const trimmed = raw.trim();
      const clean = this.normalizeStorageMediaPath(bucket, trimmed);
      if (!clean) continue;

      if (clean.startsWith('http://') || clean.startsWith('https://') || clean.startsWith('blob:') || clean.startsWith('data:')) {
        result[trimmed] = clean;
        result[clean] = clean;
        continue;
      }

      const list = cleanToOriginals.get(clean) || [];
      if (!list.includes(trimmed)) {
        list.push(trimmed);
      }
      cleanToOriginals.set(clean, list);
      if (list.length === 1) {
        storagePaths.push(clean);
      }
    }

    if (storagePaths.length === 0) return result;

    const supabase = getSupabaseClient();
    if (!supabase) return result;

    const CHUNK_SIZE = 50;
    for (let i = 0; i < storagePaths.length; i += CHUNK_SIZE) {
      const chunk = storagePaths.slice(i, i + CHUNK_SIZE);
      try {
        const { data, error } = await supabase.storage
          .from(bucket)
          .createSignedUrls(chunk, expiresIn);

        if (!error && Array.isArray(data)) {
          data.forEach((entry, idx) => {
            const targetPath = entry.path || chunk[idx];
            const signedUrl = entry.signedUrl;
            if (targetPath && signedUrl && !entry.error) {
              result[targetPath] = signedUrl;
              const originals = cleanToOriginals.get(targetPath);
              if (originals) {
                originals.forEach((orig) => {
                  result[orig] = signedUrl;
                });
              }
            }
          });
        } else {
          // Fallback ke pemanggilan tunggal paralel jika batch gagal pada salah satu entri
          const singleResults = await Promise.all(
            chunk.map(async (p) => [p, await this.getSignedMediaUrl(bucket, p, expiresIn)] as const)
          );
          for (const [p, signedUrl] of singleResults) {
            if (signedUrl) {
              result[p] = signedUrl;
              const originals = cleanToOriginals.get(p);
              if (originals) {
                originals.forEach((orig) => {
                  result[orig] = signedUrl;
                });
              }
            }
          }
        }
      } catch {
        // Lewati chunk gagal tanpa mematahkan alur lainnya
      }
    }

    return result;
  },

  async optimizeExistingBookCover(book: {
    id: string;
    cover_path?: string | null;
  }): Promise<{
    success: boolean;
    skipped?: boolean;
    newCoverPath?: string;
    savedBytes?: number;
    error?: string;
  }> {
    const supabase = getSupabaseClient();
    if (!supabase || !book?.id || !book.cover_path) {
      return { success: false, skipped: true };
    }

    const cleanOldPath = this.normalizeStorageMediaPath('book-covers', book.cover_path);
    if (
      !cleanOldPath ||
      cleanOldPath.startsWith('http://') ||
      cleanOldPath.startsWith('https://') ||
      cleanOldPath.startsWith('blob:') ||
      cleanOldPath.startsWith('data:')
    ) {
      return { success: true, skipped: true };
    }

    if (cleanOldPath.toLowerCase().endsWith('.webp')) {
      return { success: true, skipped: true };
    }

    try {
      const { data: blob, error: dlErr } = await supabase.storage
        .from('book-covers')
        .download(cleanOldPath);

      if (dlErr || !blob) {
        return { success: false, error: dlErr?.message || 'Gagal mengunduh sampul lama' };
      }

      const sourceFile = new File([blob], cleanOldPath.split('/').pop() || 'cover.jpg', {
        type: blob.type || 'image/jpeg'
      });

      const { compressImageForUpload } = await import('../lib/imageCompression');
      const compressed = await compressImageForUpload(sourceFile, 'book-cover');

      if (!compressed.wasCompressed || compressed.compressedSize >= compressed.originalSize) {
        return { success: true, skipped: true };
      }

      const ext = extractSafeImageExtension(compressed.file);
      const newCoverPath = `${book.id}/cover_${Date.now()}.${ext}`;

      const { error: upErr } = await supabase.storage
        .from('book-covers')
        .upload(newCoverPath, compressed.file, {
          upsert: true,
          cacheControl: '31536000'
        });

      if (upErr) {
        return { success: false, error: upErr.message };
      }

      const { error: dbErr } = await supabase
        .from('books')
        .update({
          cover_path: newCoverPath,
          updated_at: new Date().toISOString()
        })
        .eq('id', book.id);

      if (dbErr) {
        await supabase.storage.from('book-covers').remove([newCoverPath]).catch(() => {});
        return { success: false, error: dbErr.message };
      }

      try {
        const { invalidateCoverUrl } = await import('../lib/mediaPreloadCache');
        invalidateCoverUrl(book.cover_path);
      } catch {}

      await supabase.storage.from('book-covers').remove([cleanOldPath]).catch(() => {});

      return {
        success: true,
        skipped: false,
        newCoverPath,
        savedBytes: compressed.savedBytes
      };
    } catch (err) {
      return {
        success: false,
        error: err instanceof Error ? err.message : 'Gagal mengoptimasi sampul buku'
      };
    }
  }
};

