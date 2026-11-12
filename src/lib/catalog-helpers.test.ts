import test from 'node:test';
import assert from 'node:assert/strict';
import { 
  calculatePagination, 
  generateSlug, 
  validateDdcNumber, 
  validateBookPublishRequirements,
  validateCategoryInput,
  compareDdcCodes
} from './catalog-helpers';

test('calculatePagination: handles standard ranges correctly', () => {
  const result = calculatePagination({ totalItems: 25, currentPage: 1, pageSize: 10 });
  assert.equal(result.totalPages, 3);
  assert.equal(result.startIndex, 0);
  assert.equal(result.endIndex, 10);
  assert.equal(result.hasPrev, false);
  assert.equal(result.hasNext, true);

  const page2 = calculatePagination({ totalItems: 25, currentPage: 2, pageSize: 10 });
  assert.equal(page2.startIndex, 10);
  assert.equal(page2.endIndex, 20);
  assert.equal(page2.hasPrev, true);
  assert.equal(page2.hasNext, true);

  const page3 = calculatePagination({ totalItems: 25, currentPage: 3, pageSize: 10 });
  assert.equal(page3.startIndex, 20);
  assert.equal(page3.endIndex, 25);
  assert.equal(page3.hasPrev, true);
  assert.equal(page3.hasNext, false);
});

test('generateSlug: creates clean URL slugs', () => {
  assert.equal(generateSlug('Hadits & Ulumul Quran'), 'hadits-ulumul-quran');
  assert.equal(generateSlug('Sejarah Islam Klasik 2026!'), 'sejarah-islam-klasik-2026');
});

test('validateDdcNumber: correctly validates Dewey Decimal Classification notation', () => {
  assert.equal(validateDdcNumber('297'), true);
  assert.equal(validateDdcNumber('297.1'), true);
  assert.equal(validateDdcNumber('297.122'), true);
  assert.equal(validateDdcNumber('005.133'), true);
  assert.equal(validateDdcNumber('abc'), false);
  assert.equal(validateDdcNumber('29'), false); // Must have at least 3 digits
  assert.equal(validateDdcNumber(''), false);
});

test('validateBookPublishRequirements: checks mandatory fields and storage paths before publishing', () => {
  const incomplete = validateBookPublishRequirements({
    title: 'Kitab Tauhid',
    author: 'Syaikh Muhammad',
    category_id: null,
    cover_path: null,
    pdf_path: null
  });
  assert.equal(incomplete.canPublish, false);
  assert.ok(incomplete.missingFields.includes('Kategori buku'));
  assert.ok(incomplete.missingFields.includes('File sampul/cover'));
  assert.ok(incomplete.missingFields.includes('File naskah e-book (PDF)'));

  const complete = validateBookPublishRequirements({
    title: 'Kitab Tauhid',
    author: 'Syaikh Muhammad',
    category_id: 'cat-uuid-123',
    cover_path: 'book-covers/uuid/cover.jpg',
    pdf_path: 'ebooks-private/uuid/book.pdf'
  });
  assert.equal(complete.canPublish, true);
  assert.equal(complete.missingFields.length, 0);
});

test('validateCategoryInput: validates category names, slugs, and self-parenting', () => {
  // Empty inputs
  const empty = validateCategoryInput({ name: '', slug: '' });
  assert.equal(empty.isValid, false);
  assert.ok(empty.errors.includes('Nama kategori wajib diisi.'));
  assert.ok(empty.errors.includes('Slug kategori wajib diisi.'));

  // Invalid slug formatting
  const invalidSlug = validateCategoryInput({ name: 'Tafsir', slug: 'Tafsir Al Quran!' });
  assert.equal(invalidSlug.isValid, false);
  assert.ok(invalidSlug.errors.some(e => e.includes('huruf kecil')));

  // Self parenting prevention
  const selfParent = validateCategoryInput({ 
    name: 'Hadits', 
    slug: 'hadits', 
    currentId: 'cat-123', 
    parent_id: 'cat-123' 
  });
  assert.equal(selfParent.isValid, false);
  assert.ok(selfParent.errors.some(e => e.includes('dirinya sendiri')));

  // Valid inputs
  const valid = validateCategoryInput({ 
    name: 'Fiqih & Muamalah', 
    slug: 'fiqih-muamalah', 
    currentId: 'cat-123', 
    parent_id: 'cat-parent-456' 
  });
  assert.equal(valid.isValid, true);
  assert.equal(valid.errors.length, 0);
});

test('compareDdcCodes: correctly orders DDC notations numerically', () => {
  const codes = ['297.2', '000', '100', '001', '010', '002', '297', '297.1', '297.12', '2X0', '300'];
  const sorted = [...codes].sort(compareDdcCodes);
  assert.deepEqual(sorted, [
    '000',
    '001',
    '002',
    '010',
    '100',
    '297',
    '297.1',
    '297.12',
    '297.2',
    '2X0',
    '300'
  ]);
});

test('featuredBooksService: otomatis mencopot status tampil buku yang dihapus/diarsipkan agar kuota Top 10 kembali terbuka untuk buku lain', async () => {
  const storageMap = new Map<string, string>();
  const mockStorage = {
    getItem: (key: string) => storageMap.get(key) ?? null,
    setItem: (key: string, val: string) => storageMap.set(key, val),
    removeItem: (key: string) => storageMap.delete(key),
    clear: () => storageMap.clear()
  };
  (globalThis as any).window = {
    localStorage: mockStorage,
    dispatchEvent: () => true
  };

  const { featuredBooksService } = await import('../services/featuredBooksService');

  const initial10Books = Array.from({ length: 10 }, (_, idx) => ({
    id: `book-top-${idx + 1}`,
    status: 'published' as const,
    deleted_at: null
  }));

  // 1. Inisialisasi 10 buku tampil di Rak 3D Dashboard (Top 10/10 penuh)
  const initialIds = featuredBooksService.syncValidFeaturedBooks(initial10Books);
  assert.equal(initialIds.length, 10);

  // Mencoba menambah buku ke-11 saat 10 buku masih aktif harus ditolak (limitReached: true)
  const tryAdd11 = featuredBooksService.toggleBookFeaturedOnDashboard('book-top-11', initial10Books as any);
  assert.equal(tryAdd11.limitReached, true);
  assert.equal(tryAdd11.featured, false);

  // 2. Simulasi 1 buku (book-top-5) dihapus dari database sehingga tersisa 9 buku aktif
  const remaining9Books = initial10Books.filter((b) => b.id !== 'book-top-5');
  const syncedAfterDelete = featuredBooksService.syncValidFeaturedBooks(remaining9Books);

  // Buku yang dihapus otomatis tercopot dari pilihan dashboard (tersisa 9/10)
  assert.equal(syncedAfterDelete.length, 9);
  assert.equal(syncedAfterDelete.includes('book-top-5'), false);

  // 3. Sekarang pustakawan dapat menambahkan buku baru (book-top-11) ke slot ke-10 tanpa terblokir!
  const addNewBook = featuredBooksService.toggleBookFeaturedOnDashboard('book-top-11', remaining9Books as any);
  assert.equal(addNewBook.limitReached, false);
  assert.equal(addNewBook.featured, true);
  assert.equal(addNewBook.ids.length, 10);
  assert.equal(addNewBook.ids.includes('book-top-11'), true);
});

test('catalogService DDC Master Reference L1 cache & pre-computed metadata memberikan akses sinkron 0ms untuk ribuan notasi', async () => {
  const { catalogService, extractDdcSourcePagesFast } = await import('../services/catalogService');

  // 1. Inisialisasi 10 kelas utama DDC secara sinkron (0ms)
  const initialClasses = catalogService.getInitialDdcMainClasses();
  assert.equal(initialClasses.length, 10);
  assert.equal(initialClasses[0].class_number, '000');
  assert.equal(initialClasses[9].class_number, '900');

  // 2. Muat referensi penuh Kelas 000 dan pastikan masuk ke L1 RAM Cache
  const class000Res = await catalogService.getDdcClassFullReferences('000');
  assert.ok(class000Res.references.length > 100);

  // 3. Akses berikutnya melalui getInstantDdcClassReferences harus sinkron (0ms) dan sudah memiliki _searchKey & _pageInfo
  const instantHit = catalogService.getInstantDdcClassReferences('000');
  assert.ok(instantHit !== null);
  assert.equal(instantHit?.length, class000Res.references.length);
  assert.ok(typeof instantHit?.[0]._searchKey === 'string');

  // 4. Uji ekstraksi nomor halaman sumber dari catatan
  const pageParsed = extractDdcSourcePagesFast('Sumber: OCLC DDC 23 PDF Hal. 42, Word Hal. 18');
  assert.deepEqual(pageParsed, { pdfPage: '42', wordPage: '18' });
});


