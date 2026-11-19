/**
 * Maktabah Elektronik — Encrypted Local PDF Vault (Model B Hybrid Local-First)
 *
 * Menyimpan naskah PDF secara terenkripsi AES-256-GCM di perangkat pemustaka:
 * - Desktop Tauri v2: file terenkripsi (.mkb) pada AppLocalData/vault/{userId}/{bookId}.mkb
 * - Web Browser (Vercel): IndexedDB `maktabah_encrypted_pdf_vault_v1`
 *
 * Manfaat utama:
 * 1. Menghemat Supabase Storage Egress hingga ~90% (unduh 1x, baca ulang = 0 Egress).
 * 2. Mendukung baca offline penuh (semua halaman, Daftar Isi, Pencarian Teks, Mode Standar)
 *    dalam masa tenggang sesi offline 7 hari.
 * 3. Keamanan penuh: terenkripsi lokal, bertahan saat Auto-Lock 2 menit, dimusnahkan total
 *    (file + manifest + kunci AES) saat Logout manual, ganti akun, atau deteksi penyusupan perangkat.
 */

import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { getSupabaseClient } from '../supabase';
import {
  AppPlatformKind,
  getPlatformKind,
  invokeTauriCommand,
  isNetworkOnline,
  isTauriRuntime
} from './runtime';
import {
  base64ToUint8Array,
  decryptVaultBytes,
  deleteAllLocalVaultKeys,
  deleteUserVaultKey,
  encryptVaultBytes,
  getOrCreateUserVaultKey,
  uint8ArrayToBase64
} from './vaultCrypto';

export const VAULT_UPDATED_EVENT = 'maktabah:vault_updated';

export const MB = 1024 * 1024;
export const GB = 1024 * MB;

export const DEFAULT_VAULT_QUOTA_BYTES = 1 * GB; // 1 GB default (Desktop & Web)
export const DEFAULT_MOBILE_VAULT_QUOTA_BYTES = 500 * MB; // 500 MB default (Android Mobile)
export const VAULT_QUOTA_PRESETS: ReadonlyArray<{ label: string; bytes: number }> = [
  { label: '500 MB', bytes: 500 * MB },
  { label: '1 GB', bytes: 1 * GB },
  { label: '2 GB', bytes: 2 * GB },
  { label: '5 GB', bytes: 5 * GB }
];

export function getDefaultVaultQuotaBytes(platform?: AppPlatformKind): number {
  const resolved = platform || getPlatformKind();
  return resolved === 'android_tauri' ? DEFAULT_MOBILE_VAULT_QUOTA_BYTES : DEFAULT_VAULT_QUOTA_BYTES;
}

export const OFFLINE_GRACE_WINDOW_MS = 7 * 24 * 60 * 60 * 1000; // 7 hari

const MANIFEST_STORAGE_PREFIX = 'maktabah_local_pdf_vault_manifest_v1_';
const IDB_NAME = 'maktabah_encrypted_pdf_vault_v1';
const IDB_VERSION = 1;
const IDB_STORE_FILES = 'encrypted_pdfs';

export type VaultSavedMode = 'auto' | 'manual_offline';

export interface VaultBookSnapshot {
  id: string;
  title: string;
  subtitle?: string | null;
  author: string;
  translator?: string | null;
  original_title?: string | null;
  publisher?: string | null;
  publication_year?: number | null;
  isbn?: string | null;
  page_count?: number | null;
  language?: string | null;
  description?: string | null;
  ddc_number?: string | null;
  ddc_subject_label?: string | null;
  ddc_status?: Book['ddc_status'];
  cover_path?: string | null;
  pdf_path: string;
  category_id?: string | null;
  categoryName?: string | null;
  status: Book['status'];
}

export interface VaultBookEntry {
  bookId: string;
  pdfPath: string;
  title: string;
  author: string;
  categoryName?: string | null;
  coverPath?: string | null;
  pageCount?: number | null;
  sizeBytes: number;
  encryptedSizeBytes: number;
  savedAt: number;
  lastAccessedAt: number;
  savedMode: VaultSavedMode;
  bookSnapshot: VaultBookSnapshot;
}

export interface VaultManifest {
  version: 1;
  userId: string;
  quotaLimitBytes: number;
  lastOnlineVerifiedAt: number | null;
  entries: Record<string, VaultBookEntry>;
}

export interface VaultStats {
  userId: string;
  totalUsedBytes: number;
  quotaLimitBytes: number;
  usagePercent: number;
  bookCount: number;
  lastOnlineVerifiedAt: number | null;
  graceValid: boolean;
  graceDaysRemaining: number;
  entries: VaultBookEntry[];
}

export interface LruEvictionPlan {
  fits: boolean;
  evictBookIds: string[];
  projectedUsageBytes: number;
  reason?: 'exceeds_total_quota';
}

export interface VaultDownloadProgress {
  loaded: number;
  total: number | null;
  percent: number;
}

export interface VaultDownloadResult {
  saved: boolean;
  bytes?: Uint8Array;
  entry?: VaultBookEntry;
  reason?: 'exceeds_total_quota' | 'aborted' | 'offline' | 'no_pdf_path' | 'error';
  error?: string;
}

// --- Pure Testable Helpers ---

export function formatBytesLabel(bytes: number): string {
  if (!Number.isFinite(bytes) || bytes <= 0) return '0 B';
  if (bytes < 1024) return `${Math.round(bytes)} B`;
  if (bytes < MB) return `${(bytes / 1024).toFixed(1)} KB`;
  if (bytes < GB) return `${(bytes / MB).toFixed(1)} MB`;
  return `${(bytes / GB).toFixed(2)} GB`;
}

export function isOfflineGraceWindowValid(
  lastOnlineVerifiedAt: number | null | undefined,
  now = Date.now()
): boolean {
  if (!lastOnlineVerifiedAt || !Number.isFinite(lastOnlineVerifiedAt)) return false;
  const elapsed = now - lastOnlineVerifiedAt;
  return elapsed >= 0 && elapsed <= OFFLINE_GRACE_WINDOW_MS;
}

export function getOfflineGraceDaysRemaining(
  lastOnlineVerifiedAt: number | null | undefined,
  now = Date.now()
): number {
  if (!lastOnlineVerifiedAt || !Number.isFinite(lastOnlineVerifiedAt)) return 0;
  const remainingMs = OFFLINE_GRACE_WINDOW_MS - (now - lastOnlineVerifiedAt);
  if (remainingMs <= 0) return 0;
  return Math.ceil(remainingMs / (24 * 60 * 60 * 1000));
}

/**
 * Merencanakan penghapusan otomatis (LRU) ketika buku baru akan disimpan ke brankas.
 * Prioritas pembersihan:
 * 1. Buku yang disimpan otomatis (`auto`) dengan `lastAccessedAt` paling lama.
 * 2. Jika masih belum cukup, buku `manual_offline` paling lama tidak dibuka.
 * 3. Buku yang sedang dibuka (`protectedBookId`) tidak pernah ikut dihapus.
 */
export function planLruEvictions(
  entries: VaultBookEntry[],
  quotaLimitBytes: number,
  incomingBytes: number,
  protectedBookId?: string,
  replacingBookId?: string
): LruEvictionPlan {
  const safeQuota = Math.max(1, quotaLimitBytes);
  const safeIncoming = Math.max(0, incomingBytes);

  if (safeIncoming > safeQuota) {
    return {
      fits: false,
      evictBookIds: [],
      projectedUsageBytes: safeIncoming,
      reason: 'exceeds_total_quota'
    };
  }

  // Hitung total byte saat ini (kecuali buku yang memang sedang ditimpa oleh versi baru)
  const retainedEntries = entries.filter((e) => e.bookId !== replacingBookId);
  let currentBytes = retainedEntries.reduce(
    (sum, e) => sum + Math.max(0, e.encryptedSizeBytes || e.sizeBytes),
    0
  );

  if (currentBytes + safeIncoming <= safeQuota) {
    return {
      fits: true,
      evictBookIds: [],
      projectedUsageBytes: currentBytes + safeIncoming
    };
  }

  // Kandidat yang boleh dihapus: selain protectedBookId dan replacingBookId.
  // Urutan prioritas: 'auto' lebih dulu daripada 'manual_offline', lalu lastAccessedAt terlama.
  const candidates = retainedEntries
    .filter((e) => e.bookId !== protectedBookId)
    .sort((a, b) => {
      if (a.savedMode !== b.savedMode) {
        return a.savedMode === 'auto' ? -1 : 1;
      }
      return (a.lastAccessedAt || a.savedAt) - (b.lastAccessedAt || b.savedAt);
    });

  const evictBookIds: string[] = [];
  for (const candidate of candidates) {
    if (currentBytes + safeIncoming <= safeQuota) break;
    evictBookIds.push(candidate.bookId);
    currentBytes -= Math.max(0, candidate.encryptedSizeBytes || candidate.sizeBytes);
  }

  const projectedUsageBytes = Math.max(0, currentBytes) + safeIncoming;
  return {
    fits: projectedUsageBytes <= safeQuota,
    evictBookIds,
    projectedUsageBytes,
    reason: projectedUsageBytes <= safeQuota ? undefined : 'exceeds_total_quota'
  };
}

export function buildVaultBookSnapshot(book: Book): VaultBookSnapshot {
  return {
    id: book.id,
    title: book.title,
    subtitle: book.subtitle ?? null,
    author: book.author,
    translator: book.translator ?? null,
    original_title: book.original_title ?? null,
    publisher: book.publisher ?? null,
    publication_year: book.publication_year ?? null,
    isbn: book.isbn ?? null,
    page_count: book.page_count ?? null,
    language: book.language ?? null,
    description: book.description ?? null,
    ddc_number: book.ddc_number ?? null,
    ddc_subject_label: book.ddc_subject_label ?? null,
    ddc_status: book.ddc_status,
    cover_path: book.cover_path ?? null,
    pdf_path: book.pdf_path || '',
    category_id: book.category_id ?? null,
    categoryName: book.category?.name ?? null,
    status: book.status
  };
}

export function vaultEntryToBook(entry: VaultBookEntry): Book {
  const s = entry.bookSnapshot;
  const savedIso = new Date(entry.savedAt).toISOString();
  const updatedIso = new Date(entry.lastAccessedAt || entry.savedAt).toISOString();
  return {
    id: s.id || entry.bookId,
    title: s.title || entry.title,
    subtitle: s.subtitle ?? null,
    original_title: s.original_title ?? null,
    author: s.author || entry.author,
    translator: s.translator ?? null,
    publisher: s.publisher ?? null,
    publication_year: s.publication_year ?? null,
    isbn: s.isbn ?? null,
    description: s.description ?? null,
    language: s.language ?? 'id',
    page_count: s.page_count ?? entry.pageCount ?? null,
    category_id: s.category_id ?? null,
    cover_path: s.cover_path ?? entry.coverPath ?? null,
    pdf_path: s.pdf_path || entry.pdfPath,
    ddc_number: s.ddc_number ?? null,
    ddc_subject_label: s.ddc_subject_label ?? null,
    ddc_status: s.ddc_status ?? 'unverified',
    ddc_source_name: null,
    ddc_verified_by: null,
    ddc_verified_at: null,
    status: s.status || 'published',
    created_by: null,
    updated_by: null,
    created_at: savedIso,
    updated_at: updatedIso,
    deleted_at: null,
    category: s.categoryName
      ? {
          id: s.category_id || 'offline',
          name: s.categoryName,
          slug: s.categoryName.toLowerCase().replace(/\s+/g, '-'),
          description: null,
          ddc_class_code: null,
          parent_id: null,
          created_at: savedIso,
          updated_at: updatedIso
        }
      : undefined
  };
}

// --- Storage Adapters (Web IndexedDB / Node Memory Fallback / Desktop Tauri FS) ---

interface VaultBlobAdapter {
  writeEncrypted(userId: string, bookId: string, data: Uint8Array): Promise<void>;
  readEncrypted(userId: string, bookId: string): Promise<Uint8Array | null>;
  deleteEncrypted(userId: string, bookId: string): Promise<void>;
  clearUserEncrypted(userId: string): Promise<void>;
  clearAllEncrypted(): Promise<void>;
}

const memoryBlobStore = new Map<string, Uint8Array>();
const memoryManifestStore = new Map<string, string>();
let idbPromise: Promise<IDBDatabase | null> | null = null;

function openVaultIdb(): Promise<IDBDatabase | null> {
  if (typeof indexedDB === 'undefined') return Promise.resolve(null);
  if (idbPromise) return idbPromise;

  idbPromise = new Promise((resolve) => {
    try {
      const req = indexedDB.open(IDB_NAME, IDB_VERSION);
      req.onupgradeneeded = () => {
        const db = req.result;
        if (!db.objectStoreNames.contains(IDB_STORE_FILES)) {
          db.createObjectStore(IDB_STORE_FILES);
        }
      };
      req.onsuccess = () => resolve(req.result);
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
  return idbPromise;
}

const webIndexedDbAdapter: VaultBlobAdapter = {
  async writeEncrypted(userId, bookId, data) {
    const key = `${userId}::${bookId}`;
    const db = await openVaultIdb();
    if (!db) {
      memoryBlobStore.set(key, new Uint8Array(data));
      return;
    }
    await new Promise<void>((resolve, reject) => {
      const tx = db.transaction(IDB_STORE_FILES, 'readwrite');
      const store = tx.objectStore(IDB_STORE_FILES);
      const req = store.put(new Uint8Array(data), key);
      req.onsuccess = () => resolve();
      req.onerror = () => reject(req.error || new Error('Gagal menulis ke IndexedDB Vault.'));
    });
  },

  async readEncrypted(userId, bookId) {
    const key = `${userId}::${bookId}`;
    const db = await openVaultIdb();
    if (!db) {
      return memoryBlobStore.get(key) || null;
    }
    return new Promise<Uint8Array | null>((resolve) => {
      const tx = db.transaction(IDB_STORE_FILES, 'readonly');
      const store = tx.objectStore(IDB_STORE_FILES);
      const req = store.get(key);
      req.onsuccess = () => {
        const val = req.result;
        if (val instanceof Uint8Array) resolve(val);
        else if (val instanceof ArrayBuffer) resolve(new Uint8Array(val));
        else resolve(null);
      };
      req.onerror = () => resolve(null);
    });
  },

  async deleteEncrypted(userId, bookId) {
    const key = `${userId}::${bookId}`;
    memoryBlobStore.delete(key);
    const db = await openVaultIdb();
    if (!db) return;
    await new Promise<void>((resolve) => {
      const tx = db.transaction(IDB_STORE_FILES, 'readwrite');
      const store = tx.objectStore(IDB_STORE_FILES);
      const req = store.delete(key);
      req.onsuccess = () => resolve();
      req.onerror = () => resolve();
    });
  },

  async clearUserEncrypted(userId) {
    const prefix = `${userId}::`;
    for (const key of Array.from(memoryBlobStore.keys())) {
      if (key.startsWith(prefix)) memoryBlobStore.delete(key);
    }
    const db = await openVaultIdb();
    if (!db) return;
    await new Promise<void>((resolve) => {
      const tx = db.transaction(IDB_STORE_FILES, 'readwrite');
      const store = tx.objectStore(IDB_STORE_FILES);
      const req = store.openCursor();
      req.onsuccess = () => {
        const cursor = req.result;
        if (!cursor) {
          resolve();
          return;
        }
        if (typeof cursor.key === 'string' && cursor.key.startsWith(prefix)) {
          cursor.delete();
        }
        cursor.continue();
      };
      req.onerror = () => resolve();
    });
  },

  async clearAllEncrypted() {
    memoryBlobStore.clear();
    const db = await openVaultIdb();
    if (!db) return;
    await new Promise<void>((resolve) => {
      const tx = db.transaction(IDB_STORE_FILES, 'readwrite');
      const store = tx.objectStore(IDB_STORE_FILES);
      const req = store.clear();
      req.onsuccess = () => resolve();
      req.onerror = () => resolve();
    });
  }
};

const tauriNativeAdapter: VaultBlobAdapter = {
  async writeEncrypted(userId, bookId, data) {
    const payloadBase64 = uint8ArrayToBase64(data);
    await invokeTauriCommand('vault_write_encrypted_book', {
      userId,
      bookId,
      payloadBase64
    });
  },

  async readEncrypted(userId, bookId) {
    const payloadBase64 = await invokeTauriCommand<string | null>('vault_read_encrypted_book', {
      userId,
      bookId
    });
    if (!payloadBase64) return null;
    return base64ToUint8Array(payloadBase64);
  },

  async deleteEncrypted(userId, bookId) {
    await invokeTauriCommand('vault_delete_encrypted_book', { userId, bookId });
  },

  async clearUserEncrypted(userId) {
    await invokeTauriCommand('vault_clear_user_vault', { userId });
  },

  async clearAllEncrypted() {
    await invokeTauriCommand('vault_clear_all_vaults', {});
  }
};

function getActiveAdapter(): VaultBlobAdapter {
  return isTauriRuntime() ? tauriNativeAdapter : webIndexedDbAdapter;
}

// --- Manifest Persistence ---

function createEmptyManifest(userId: string): VaultManifest {
  return {
    version: 1,
    userId,
    quotaLimitBytes: getDefaultVaultQuotaBytes(),
    lastOnlineVerifiedAt: isNetworkOnline() ? Date.now() : null,
    entries: {}
  };
}

function readManifest(userId: string): VaultManifest {
  const safeUser = userId.trim();
  if (!safeUser) return createEmptyManifest('');
  const key = `${MANIFEST_STORAGE_PREFIX}${safeUser}`;

  let raw: string | null = null;
  try {
    if (typeof localStorage !== 'undefined') {
      raw = localStorage.getItem(key);
    } else {
      raw = memoryManifestStore.get(key) ?? null;
    }
  } catch {
    raw = memoryManifestStore.get(key) ?? null;
  }

  if (!raw) return createEmptyManifest(safeUser);
  try {
    const parsed = JSON.parse(raw) as Partial<VaultManifest>;
    return {
      version: 1,
      userId: safeUser,
      quotaLimitBytes:
        typeof parsed.quotaLimitBytes === 'number' && parsed.quotaLimitBytes > 0
          ? parsed.quotaLimitBytes
          : getDefaultVaultQuotaBytes(),
      lastOnlineVerifiedAt:
        typeof parsed.lastOnlineVerifiedAt === 'number' ? parsed.lastOnlineVerifiedAt : null,
      entries: parsed.entries && typeof parsed.entries === 'object' ? parsed.entries : {}
    };
  } catch {
    return createEmptyManifest(safeUser);
  }
}

function writeManifest(manifest: VaultManifest): void {
  if (!manifest.userId) return;
  const key = `${MANIFEST_STORAGE_PREFIX}${manifest.userId}`;
  const serialized = JSON.stringify(manifest);
  memoryManifestStore.set(key, serialized);
  try {
    if (typeof localStorage !== 'undefined') {
      localStorage.setItem(key, serialized);
    }
  } catch {}
  emitVaultUpdated(manifest.userId);
}

function removeManifest(userId: string): void {
  const key = `${MANIFEST_STORAGE_PREFIX}${userId.trim()}`;
  memoryManifestStore.delete(key);
  try {
    if (typeof localStorage !== 'undefined') {
      localStorage.removeItem(key);
    }
  } catch {}
  emitVaultUpdated(userId);
}

function emitVaultUpdated(userId?: string): void {
  if (typeof window !== 'undefined') {
    window.dispatchEvent(
      new CustomEvent(VAULT_UPDATED_EVENT, {
        detail: { userId: userId || null, timestamp: Date.now() }
      })
    );
  }
}

// Deduplikasi unduhan buku yang sedang berlangsung agar tidak mengunduh ganda bersamaan
const inFlightDownloads = new Map<string, Promise<VaultDownloadResult>>();

// --- Public Local File Vault API ---

export const localFileVault = {
  /**
   * Memperbarui timestamp verifikasi online (memperpanjang masa tenggang offline 7 hari).
   */
  recordOnlineVerification(userId: string): void {
    if (!userId || userId === 'guest') return;
    const manifest = readManifest(userId);
    manifest.lastOnlineVerifiedAt = Date.now();
    writeManifest(manifest);
  },

  isOfflineAccessAllowed(userId: string, now = Date.now()): boolean {
    if (!userId || userId === 'guest') return false;
    const manifest = readManifest(userId);
    return isOfflineGraceWindowValid(manifest.lastOnlineVerifiedAt, now);
  },

  getVaultEntry(userId: string, bookId: string): VaultBookEntry | null {
    if (!userId || !bookId) return null;
    const manifest = readManifest(userId);
    return manifest.entries[bookId] || null;
  },

  hasBookInVault(userId: string, bookId: string, expectedPdfPath?: string | null): boolean {
    const entry = this.getVaultEntry(userId, bookId);
    if (!entry) return false;
    if (expectedPdfPath && entry.pdfPath !== expectedPdfPath) {
      return false;
    }
    return true;
  },

  listVaultEntries(userId: string): VaultBookEntry[] {
    if (!userId || userId === 'guest') return [];
    const manifest = readManifest(userId);
    return Object.values(manifest.entries).sort(
      (a, b) => (b.lastAccessedAt || b.savedAt) - (a.lastAccessedAt || a.savedAt)
    );
  },

  getVaultStats(userId: string, now = Date.now()): VaultStats {
    const manifest = readManifest(userId);
    const entries = Object.values(manifest.entries).sort(
      (a, b) => (b.lastAccessedAt || b.savedAt) - (a.lastAccessedAt || a.savedAt)
    );
    const totalUsedBytes = entries.reduce(
      (sum, e) => sum + Math.max(0, e.encryptedSizeBytes || e.sizeBytes),
      0
    );
    const quotaLimitBytes = manifest.quotaLimitBytes || getDefaultVaultQuotaBytes();
    const usagePercent = Math.min(100, Math.round((totalUsedBytes / quotaLimitBytes) * 100));

    return {
      userId: manifest.userId,
      totalUsedBytes,
      quotaLimitBytes,
      usagePercent,
      bookCount: entries.length,
      lastOnlineVerifiedAt: manifest.lastOnlineVerifiedAt,
      graceValid: isOfflineGraceWindowValid(manifest.lastOnlineVerifiedAt, now),
      graceDaysRemaining: getOfflineGraceDaysRemaining(manifest.lastOnlineVerifiedAt, now),
      entries
    };
  },

  /**
   * Mengubah batas kuota brankas lokal (500 MB / 1 GB / 2 GB / 5 GB).
   * Jika penggunaan saat ini melebihi batas baru, jalankan pembersihan LRU otomatis.
   */
  async setVaultQuotaLimit(userId: string, nextQuotaBytes: number): Promise<VaultStats> {
    if (!userId || userId === 'guest') {
      return this.getVaultStats(userId);
    }
    const manifest = readManifest(userId);
    manifest.quotaLimitBytes = Math.max(100 * MB, nextQuotaBytes);

    const entries = Object.values(manifest.entries);
    const plan = planLruEvictions(entries, manifest.quotaLimitBytes, 0);
    if (plan.evictBookIds.length > 0) {
      const adapter = getActiveAdapter();
      for (const evictId of plan.evictBookIds) {
        await adapter.deleteEncrypted(userId, evictId).catch(() => {});
        delete manifest.entries[evictId];
      }
    }

    writeManifest(manifest);
    return this.getVaultStats(userId);
  },

  /**
   * Mengenkripsi dan menyimpan byte PDF ke brankas lokal dengan penegakan kuota & LRU eviction.
   */
  async saveBookPdfToVault(
    userId: string,
    book: Book,
    pdfBytes: Uint8Array,
    savedMode: VaultSavedMode = 'auto'
  ): Promise<VaultDownloadResult> {
    if (!userId || userId === 'guest') {
      return { saved: false, reason: 'error', error: 'Pengguna belum terautentikasi.' };
    }
    if (!book.pdf_path) {
      return { saved: false, reason: 'no_pdf_path', error: 'Naskah PDF belum tersedia.' };
    }
    if (!pdfBytes || pdfBytes.byteLength === 0) {
      return { saved: false, reason: 'error', error: 'Berkas PDF kosong.' };
    }

    const manifest = readManifest(userId);
    const existing = manifest.entries[book.id];
    const estimatedEncryptedBytes = pdfBytes.byteLength + 32; // magic + IV + GCM tag

    const plan = planLruEvictions(
      Object.values(manifest.entries),
      manifest.quotaLimitBytes,
      estimatedEncryptedBytes,
      book.id,
      book.id
    );

    if (!plan.fits) {
      return {
        saved: false,
        bytes: pdfBytes,
        reason: 'exceeds_total_quota',
        error: `Ukuran naskah (${formatBytesLabel(pdfBytes.byteLength)}) melebihi batas kuota brankas (${formatBytesLabel(manifest.quotaLimitBytes)}). Naikkan kuota di Pengaturan.`
      };
    }

    const adapter = getActiveAdapter();

    try {
      // 1. Bersihkan entri LRU yang terpilih sebelum menulis berkas baru
      for (const evictId of plan.evictBookIds) {
        await adapter.deleteEncrypted(userId, evictId).catch(() => {});
        delete manifest.entries[evictId];
      }

      // 2. Enkripsi menggunakan kunci AES-256-GCM milik akun ini
      const keyBase64 = await getOrCreateUserVaultKey(userId);
      const encryptedBytes = await encryptVaultBytes(pdfBytes, keyBase64);

      // 3. Tulis paket terenkripsi ke adapter (Desktop FS atau Web IndexedDB)
      await adapter.writeEncrypted(userId, book.id, encryptedBytes);

      const now = Date.now();
      const resolvedMode: VaultSavedMode =
        savedMode === 'manual_offline' || existing?.savedMode === 'manual_offline'
          ? 'manual_offline'
          : 'auto';

      const entry: VaultBookEntry = {
        bookId: book.id,
        pdfPath: book.pdf_path,
        title: book.title,
        author: book.author,
        categoryName: book.category?.name ?? existing?.categoryName ?? null,
        coverPath: book.cover_path ?? existing?.coverPath ?? null,
        pageCount: book.page_count ?? existing?.pageCount ?? null,
        sizeBytes: pdfBytes.byteLength,
        encryptedSizeBytes: encryptedBytes.byteLength,
        savedAt: existing?.savedAt || now,
        lastAccessedAt: now,
        savedMode: resolvedMode,
        bookSnapshot: buildVaultBookSnapshot(book)
      };

      manifest.entries[book.id] = entry;
      if (isNetworkOnline()) {
        manifest.lastOnlineVerifiedAt = now;
      }
      writeManifest(manifest);

      return { saved: true, bytes: pdfBytes, entry };
    } catch (err) {
      return {
        saved: false,
        bytes: pdfBytes,
        reason: 'error',
        error: err instanceof Error ? err.message : 'Gagal mengenkripsi naskah ke brankas lokal.'
      };
    }
  },

  /**
   * Membaca dan mendekripsi PDF dari brankas lokal (0 Supabase Egress, 100% offline-ready).
   * - Memvalidasi kesesuaian `pdf_path` (otomatis menghapus versi lama jika pustakawan mengganti file PDF).
   * - Memverifikasi masa tenggang offline 7 hari jika perangkat sedang offline.
   */
  async readDecryptedBookPdf(
    userId: string,
    bookId: string,
    expectedPdfPath?: string | null,
    options?: { enforceOfflineGrace?: boolean; now?: number }
  ): Promise<Uint8Array | null> {
    if (!userId || userId === 'guest' || !bookId) return null;

    const manifest = readManifest(userId);
    const entry = manifest.entries[bookId];
    if (!entry) return null;

    // Invalidasi otomatis bila pustakawan telah mengganti file PDF di Supabase Storage
    if (expectedPdfPath && entry.pdfPath !== expectedPdfPath) {
      await this.removeBookFromVault(userId, bookId);
      return null;
    }

    const shouldCheckGrace = options?.enforceOfflineGrace !== false && !isNetworkOnline();
    if (shouldCheckGrace && !isOfflineGraceWindowValid(manifest.lastOnlineVerifiedAt, options?.now)) {
      return null;
    }

    try {
      const adapter = getActiveAdapter();
      const encryptedBytes = await adapter.readEncrypted(userId, bookId);
      if (!encryptedBytes || encryptedBytes.byteLength === 0) {
        delete manifest.entries[bookId];
        writeManifest(manifest);
        return null;
      }

      const keyBase64 = await getOrCreateUserVaultKey(userId);
      const decrypted = await decryptVaultBytes(encryptedBytes, keyBase64);

      entry.lastAccessedAt = Date.now();
      manifest.entries[bookId] = entry;
      writeManifest(manifest);
      return decrypted;
    } catch (err) {
      console.warn('Gagal mendekripsi berkas brankas lokal, menghapus entri korup:', err);
      await this.removeBookFromVault(userId, bookId);
      return null;
    }
  },

  /**
   * Mengunduh PDF terautentikasi dari Supabase Storage (`ebooks-private`) 1x saja,
   * memantau progres secara real-time, lalu mengenkripsi & menyimpannya ke brankas lokal.
   */
  async downloadAndSaveBookToVault(
    userId: string,
    book: Book,
    options?: {
      savedMode?: VaultSavedMode;
      onProgress?: (progress: VaultDownloadProgress) => void;
      signal?: AbortSignal;
    }
  ): Promise<VaultDownloadResult> {
    if (!userId || userId === 'guest') {
      return { saved: false, reason: 'error', error: 'Pengguna belum terautentikasi.' };
    }
    if (!book.pdf_path) {
      return { saved: false, reason: 'no_pdf_path', error: 'Naskah PDF belum tersedia.' };
    }
    if (!isNetworkOnline()) {
      return {
        saved: false,
        reason: 'offline',
        error: 'Perangkat sedang offline. Hubungkan internet untuk mengunduh naskah ini.'
      };
    }

    const dedupKey = `${userId}::${book.id}::${book.pdf_path}`;
    const existingFlight = inFlightDownloads.get(dedupKey);
    if (existingFlight && !options?.onProgress && !options?.signal) {
      return existingFlight;
    }

    const task = (async (): Promise<VaultDownloadResult> => {
      try {
        const rawPath = book.pdf_path!.trim();
        const isExternalUrl =
          rawPath.startsWith('http://') ||
          rawPath.startsWith('https://') ||
          rawPath.startsWith('blob:') ||
          rawPath.startsWith('data:');

        let downloadUrl: string | null = null;
        if (isExternalUrl) {
          downloadUrl = rawPath;
        } else {
          const cleanStoragePath = rawPath.replace(/^\/?(ebooks-private\/)?/, '');
          downloadUrl = await catalogService.getSignedMediaUrl('ebooks-private', cleanStoragePath, 3600);
        }

        let pdfBytes: Uint8Array | null = null;

        if (downloadUrl) {
          const response = await fetch(downloadUrl, { signal: options?.signal });
          if (!response.ok) {
            throw new Error(`Gagal mengunduh naskah (HTTP ${response.status}).`);
          }

          const contentLengthHeader = response.headers.get('content-length');
          const totalBytes = contentLengthHeader ? Number(contentLengthHeader) : null;
          const safeTotal = totalBytes && Number.isFinite(totalBytes) && totalBytes > 0 ? totalBytes : null;

          // Tolak dini sebelum menyedot bandwidth penuh jika ukuran Content-Length > batas kuota brankas
          const manifest = readManifest(userId);
          if (safeTotal && safeTotal > manifest.quotaLimitBytes) {
            try {
              await response.body?.cancel();
            } catch {}
            return {
              saved: false,
              reason: 'exceeds_total_quota',
              error: `Ukuran naskah (${formatBytesLabel(safeTotal)}) melebihi batas kuota brankas (${formatBytesLabel(manifest.quotaLimitBytes)}).`
            };
          }

          if (response.body && typeof response.body.getReader === 'function') {
            const reader = response.body.getReader();
            const chunks: Uint8Array[] = [];
            let loaded = 0;

            while (true) {
              const { done, value } = await reader.read();
              if (done) break;
              if (value) {
                chunks.push(value);
                loaded += value.byteLength;
                const percent = safeTotal
                  ? Math.min(99, Math.round((loaded / safeTotal) * 100))
                  : Math.min(95, Math.round(loaded / (512 * 1024)) * 5);
                options?.onProgress?.({ loaded, total: safeTotal, percent });
              }
            }

            const merged = new Uint8Array(loaded);
            let offset = 0;
            for (const chunk of chunks) {
              merged.set(chunk, offset);
              offset += chunk.byteLength;
            }
            pdfBytes = merged;
          } else {
            const ab = await response.arrayBuffer();
            pdfBytes = new Uint8Array(ab);
            options?.onProgress?.({
              loaded: pdfBytes.byteLength,
              total: pdfBytes.byteLength,
              percent: 95
            });
          }
        } else if (!isExternalUrl) {
          // Fallback resmi via supabase.storage.download
          const supabase = getSupabaseClient();
          if (!supabase) {
            return { saved: false, reason: 'error', error: 'Klien Supabase tidak tersedia.' };
          }
          const cleanStoragePath = rawPath.replace(/^\/?(ebooks-private\/)?/, '');
          const { data: blobData, error: dlErr } = await supabase.storage
            .from('ebooks-private')
            .download(cleanStoragePath);
          if (dlErr || !blobData) {
            return {
              saved: false,
              reason: 'error',
              error: dlErr?.message || 'Akses ditolak atau berkas tidak ditemukan.'
            };
          }
          const ab = await blobData.arrayBuffer();
          pdfBytes = new Uint8Array(ab);
        }

        if (!pdfBytes || pdfBytes.byteLength === 0) {
          return { saved: false, reason: 'error', error: 'Berkas PDF kosong.' };
        }

        const saveResult = await this.saveBookPdfToVault(
          userId,
          book,
          pdfBytes,
          options?.savedMode || 'manual_offline'
        );
        if (saveResult.saved) {
          options?.onProgress?.({
            loaded: pdfBytes.byteLength,
            total: pdfBytes.byteLength,
            percent: 100
          });
        }
        return saveResult;
      } catch (err) {
        if (err instanceof Error && err.name === 'AbortError') {
          return { saved: false, reason: 'aborted', error: 'Unduhan dibatalkan.' };
        }
        return {
          saved: false,
          reason: 'error',
          error: err instanceof Error ? err.message : 'Gagal mengunduh naskah untuk mode offline.'
        };
      }
    })();

    inFlightDownloads.set(dedupKey, task);
    try {
      return await task;
    } finally {
      inFlightDownloads.delete(dedupKey);
    }
  },

  async removeBookFromVault(userId: string, bookId: string): Promise<void> {
    if (!userId || !bookId) return;
    const adapter = getActiveAdapter();
    await adapter.deleteEncrypted(userId, bookId).catch(() => {});
    const manifest = readManifest(userId);
    if (manifest.entries[bookId]) {
      delete manifest.entries[bookId];
      writeManifest(manifest);
    }
  },

  /**
   * Menghapus seluruh brankas terenkripsi milik seorang pengguna:
   * - Seluruh file PDF terenkripsi
   * - Manifest lokal
   * - Kunci AES-256-GCM (crypto-shredding)
   * Dipanggil saat Logout manual, Ganti Akun, atau Pengusiran Penyusupan Perangkat.
   */
  async clearUserVault(userId: string): Promise<void> {
    if (!userId) return;
    const adapter = getActiveAdapter();
    await adapter.clearUserEncrypted(userId).catch(() => {});
    removeManifest(userId);
    await deleteUserVaultKey(userId).catch(() => {});
  },

  async clearAllLocalVaults(): Promise<void> {
    const adapter = getActiveAdapter();
    await adapter.clearAllEncrypted().catch(() => {});
    memoryManifestStore.clear();
    try {
      if (typeof localStorage !== 'undefined') {
        const keysToRemove: string[] = [];
        for (let i = 0; i < localStorage.length; i++) {
          const k = localStorage.key(i);
          if (k && k.startsWith(MANIFEST_STORAGE_PREFIX)) {
            keysToRemove.push(k);
          }
        }
        keysToRemove.forEach((k) => localStorage.removeItem(k));
      }
    } catch {}
    await deleteAllLocalVaultKeys().catch(() => {});
    emitVaultUpdated();
  }
};
