import { describe, it, beforeEach } from 'node:test';
import assert from 'node:assert/strict';
import {
  decryptVaultBytes,
  encryptVaultBytes,
  generateVaultKeyBase64
} from './platform/vaultCrypto';
import {
  MB,
  OFFLINE_GRACE_WINDOW_MS,
  VaultBookEntry,
  formatBytesLabel,
  getOfflineGraceDaysRemaining,
  isOfflineGraceWindowValid,
  localFileVault,
  planLruEvictions,
  vaultEntryToBook
} from './platform/localFileVault';
import {
  reconcilePersistentCacheOwner,
  writePersistentCacheOwner
} from './persistentCacheOwner';
import { Book } from '../types/database';

function makeSampleBook(overrides?: Partial<Book>): Book {
  const nowIso = new Date().toISOString();
  return {
    id: overrides?.id || 'book-001',
    title: overrides?.title || 'Kitab Al-Ilm',
    subtitle: null,
    original_title: null,
    author: overrides?.author || 'Imam Al-Ghazali',
    translator: null,
    publisher: null,
    publication_year: null,
    isbn: null,
    description: null,
    language: 'id',
    page_count: overrides?.page_count ?? 120,
    category_id: null,
    cover_path: overrides?.cover_path ?? 'book-001/cover.webp',
    pdf_path: overrides?.pdf_path || 'book-001/v1.pdf',
    ddc_number: '297.1',
    ddc_subject_label: 'Ilmu Islam',
    ddc_status: 'verified',
    ddc_source_name: null,
    ddc_verified_by: null,
    ddc_verified_at: null,
    status: 'published',
    created_by: null,
    updated_by: null,
    created_at: nowIso,
    updated_at: nowIso,
    deleted_at: null,
    ...overrides
  };
}

describe('Vault Crypto (AES-256-GCM)', () => {
  it('mengenkripsi dan mendekripsi byte PDF secara persis dengan kunci AES-256-GCM', async () => {
    const key = generateVaultKeyBase64();
    const plaintext = new TextEncoder().encode('%PDF-1.7 Maktabah Elektronik Private Manuscript Content');

    const encrypted = await encryptVaultBytes(plaintext, key);
    assert.ok(encrypted.byteLength > plaintext.byteLength + 16);
    // Pastikan header magic 'MKB1' terpasang dan isi tidak terbaca mentah
    assert.equal(String.fromCharCode(...encrypted.subarray(0, 4)), 'MKB1');
    assert.notDeepEqual(encrypted.subarray(16, 16 + plaintext.byteLength), plaintext);

    const decrypted = await decryptVaultBytes(encrypted, key);
    assert.deepEqual(decrypted, plaintext);
  });

  it('menolak dekripsi apabila kunci salah atau berkas dimodifikasi (GCM auth tag)', async () => {
    const keyA = generateVaultKeyBase64();
    const keyB = generateVaultKeyBase64();
    const plaintext = new TextEncoder().encode('%PDF-1.7 Rahasia');
    const encrypted = await encryptVaultBytes(plaintext, keyA);

    await assert.rejects(() => decryptVaultBytes(encrypted, keyB));

    // Tamper 1 byte ciphertext
    const tampered = new Uint8Array(encrypted);
    tampered[tampered.length - 1] ^= 0xff;
    await assert.rejects(() => decryptVaultBytes(tampered, keyA));
  });
});

describe('Local PDF Vault — LRU Quota, Grace Window, & Lifecycle', () => {
  beforeEach(async () => {
    await localFileVault.clearAllLocalVaults();
    writePersistentCacheOwner(null);
  });

  it('planLruEvictions memilih buku auto terlama lebih dulu sebelum manual_offline dan melindungi buku aktif', () => {
    const entries: VaultBookEntry[] = [
      {
        bookId: 'manual-old',
        pdfPath: 'manual-old/a.pdf',
        title: 'Manual Old',
        author: 'A',
        sizeBytes: 300 * MB,
        encryptedSizeBytes: 300 * MB,
        savedAt: 1000,
        lastAccessedAt: 1000,
        savedMode: 'manual_offline',
        bookSnapshot: { id: 'manual-old', title: 'Manual Old', author: 'A', pdf_path: 'manual-old/a.pdf', status: 'published' }
      },
      {
        bookId: 'auto-old',
        pdfPath: 'auto-old/a.pdf',
        title: 'Auto Old',
        author: 'B',
        sizeBytes: 300 * MB,
        encryptedSizeBytes: 300 * MB,
        savedAt: 2000,
        lastAccessedAt: 2000,
        savedMode: 'auto',
        bookSnapshot: { id: 'auto-old', title: 'Auto Old', author: 'B', pdf_path: 'auto-old/a.pdf', status: 'published' }
      },
      {
        bookId: 'auto-recent',
        pdfPath: 'auto-recent/a.pdf',
        title: 'Auto Recent',
        author: 'C',
        sizeBytes: 300 * MB,
        encryptedSizeBytes: 300 * MB,
        savedAt: 5000,
        lastAccessedAt: 5000,
        savedMode: 'auto',
        bookSnapshot: { id: 'auto-recent', title: 'Auto Recent', author: 'C', pdf_path: 'auto-recent/a.pdf', status: 'published' }
      }
    ];

    const plan = planLruEvictions(entries, 1000 * MB, 250 * MB, 'auto-recent');
    assert.equal(plan.fits, true);
    assert.deepEqual(plan.evictBookIds, ['auto-old']);
  });

  it('planLruEvictions menolak berkas tunggal yang lebih besar dari total kuota brankas', () => {
    const plan = planLruEvictions([], 500 * MB, 600 * MB, 'huge-book');
    assert.equal(plan.fits, false);
    assert.equal(plan.reason, 'exceeds_total_quota');
  });

  it('memvalidasi masa tenggang offline 7 hari dengan benar', () => {
    const now = Date.now();
    assert.equal(isOfflineGraceWindowValid(now - 2 * 24 * 60 * 60 * 1000, now), true);
    assert.equal(getOfflineGraceDaysRemaining(now - 2 * 24 * 60 * 60 * 1000, now), 5);
    assert.equal(isOfflineGraceWindowValid(now - OFFLINE_GRACE_WINDOW_MS - 1000, now), false);
    assert.equal(getOfflineGraceDaysRemaining(now - OFFLINE_GRACE_WINDOW_MS - 1000, now), 0);
    assert.equal(formatBytesLabel(5 * MB), '5.0 MB');
  });

  it('menyimpan PDF terenkripsi, membaca balik, dan menginvalidasi otomatis saat pdf_path berubah', async () => {
    const userId = 'user-member-1';
    const book = makeSampleBook({ id: 'b-100', pdf_path: 'b-100/v1.pdf' });
    const rawPdf = new TextEncoder().encode('%PDF-1.7 Konten Naskah Versi 1');

    const saveRes = await localFileVault.saveBookPdfToVault(userId, book, rawPdf, 'manual_offline');
    assert.equal(saveRes.saved, true);
    assert.equal(localFileVault.hasBookInVault(userId, book.id, 'b-100/v1.pdf'), true);

    const decrypted = await localFileVault.readDecryptedBookPdf(userId, book.id, 'b-100/v1.pdf');
    assert.ok(decrypted);
    assert.deepEqual(decrypted, rawPdf);

    // Rekonstruksi Book untuk tampilan katalog offline
    const entry = localFileVault.getVaultEntry(userId, book.id);
    assert.ok(entry);
    const offlineBook = vaultEntryToBook(entry);
    assert.equal(offlineBook.title, book.title);
    assert.equal(offlineBook.pdf_path, 'b-100/v1.pdf');

    // Simulasi pustakawan mengganti file PDF -> pdf_path berubah menjadi v2.pdf
    const staleCheck = await localFileVault.readDecryptedBookPdf(userId, book.id, 'b-100/v2.pdf');
    assert.equal(staleCheck, null);
    assert.equal(localFileVault.getVaultEntry(userId, book.id), null);
  });

  it('memusnahkan seluruh brankas dan kunci AES saat Logout manual atau pergantian akun berbeda', async () => {
    const userA = 'user-alpha';
    const userB = 'user-beta';
    const book = makeSampleBook({ id: 'b-secret', pdf_path: 'b-secret/file.pdf' });
    const rawPdf = new TextEncoder().encode('%PDF-1.7 Naskah Milik Alpha');

    await reconcilePersistentCacheOwner(userA, {
      clearLocalPdfVault: () => localFileVault.clearAllLocalVaults()
    });
    await localFileVault.saveBookPdfToVault(userA, book, rawPdf, 'auto');
    assert.equal(localFileVault.listVaultEntries(userA).length, 1);

    // Pergantian akun ke userB wajib membersihkan seluruh brankas milik userA
    const rec = await reconcilePersistentCacheOwner(userB, {
      clearLocalPdfVault: () => localFileVault.clearAllLocalVaults()
    });
    assert.equal(rec.switchedAccount, true);
    assert.equal(localFileVault.listVaultEntries(userA).length, 0);
    assert.equal(await localFileVault.readDecryptedBookPdf(userA, book.id), null);
  });
});
