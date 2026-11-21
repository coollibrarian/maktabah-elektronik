import test from 'node:test';
import assert from 'node:assert/strict';
import { 
  calculatePagination, 
  generateSlug, 
  validateDdcNumber, 
  validateBookPublishRequirements,
  validateCategoryInput,
  compareDdcCodes,
  extractSafeImageExtension,
  sanitizePostgrestSearchTerm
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

test('classifyBookReadStatus, filterBooksByReadStatus & countBooksByReadStatus: mengklasifikasikan Belum Dibaca, Sedang Dibaca, dan Selesai dengan akurat', async () => {
  const {
    classifyBookReadStatus,
    filterBooksByReadStatus,
    countBooksByReadStatus,
    getBookIdsByReadStatus
  } = await import('./catalog-helpers');

  const sampleBooks = [
    { id: 'book-unread-1' },
    { id: 'book-unread-reset' },
    { id: 'book-progress-1' },
    { id: 'book-completed-1' }
  ];

  const progressMap = {
    'book-unread-reset': { page: 1, totalPages: 100, progressPercent: 0, isCompleted: false },
    'book-progress-1': { page: 24, totalPages: 100, progressPercent: 24, isCompleted: false },
    'book-completed-1': { page: 100, totalPages: 100, progressPercent: 100, isCompleted: true }
  };

  assert.equal(classifyBookReadStatus(undefined), 'unread');
  assert.equal(classifyBookReadStatus(progressMap['book-unread-reset']), 'unread');
  assert.equal(classifyBookReadStatus(progressMap['book-progress-1']), 'in_progress');
  assert.equal(classifyBookReadStatus(progressMap['book-completed-1']), 'completed');

  const counts = countBooksByReadStatus(sampleBooks, progressMap);
  assert.deepEqual(counts, {
    all: 4,
    unread: 2,
    in_progress: 1,
    completed: 1
  });

  assert.deepEqual(
    filterBooksByReadStatus(sampleBooks, progressMap, 'unread').map((b) => b.id),
    ['book-unread-1', 'book-unread-reset']
  );
  assert.deepEqual(
    filterBooksByReadStatus(sampleBooks, progressMap, 'in_progress').map((b) => b.id),
    ['book-progress-1']
  );
  assert.deepEqual(
    filterBooksByReadStatus(sampleBooks, progressMap, 'completed').map((b) => b.id),
    ['book-completed-1']
  );

  assert.deepEqual(getBookIdsByReadStatus(progressMap, 'in_progress'), {
    includeBookIds: ['book-progress-1']
  });
  assert.deepEqual(getBookIdsByReadStatus(progressMap, 'completed'), {
    includeBookIds: ['book-completed-1']
  });
  assert.deepEqual(getBookIdsByReadStatus(progressMap, 'unread'), {
    excludeBookIds: ['book-progress-1', 'book-completed-1']
  });
});

test('getContinueReadingStripItems: membatasi maks 4 buku aktif dan mengurutkan berdasarkan waktu baca terbaru', async () => {
  const { getContinueReadingStripItems } = await import('./catalog-helpers');

  const books = [
    { id: 'b1' },
    { id: 'b2' },
    { id: 'b3' },
    { id: 'b4' },
    { id: 'b5' },
    { id: 'b6-done' },
    { id: 'b7-unread' }
  ];

  const progressMap = {
    b1: { page: 10, progressPercent: 10, updatedAt: '2026-11-01T10:00:00Z' },
    b2: { page: 20, progressPercent: 20, updatedAt: '2026-11-05T10:00:00Z' },
    b3: { page: 30, progressPercent: 30, updatedAt: '2026-11-03T10:00:00Z' },
    b4: { page: 40, progressPercent: 40, updatedAt: '2026-11-04T10:00:00Z' },
    b5: { page: 50, progressPercent: 50, updatedAt: '2026-11-02T10:00:00Z' },
    'b6-done': { page: 100, progressPercent: 100, isCompleted: true, updatedAt: '2026-11-06T10:00:00Z' },
    'b7-unread': { page: 1, progressPercent: 0, updatedAt: '2026-11-07T10:00:00Z' }
  };

  const strip = getContinueReadingStripItems(books, progressMap, 4);
  assert.equal(strip.length, 4);
  assert.deepEqual(
    strip.map((item) => item.book.id),
    ['b2', 'b4', 'b3', 'b5']
  );
});

test('hasActiveDiscoverFilters, formatBookLanguageLabel & getVisiblePaginationPages: bekerja konsisten untuk Discover desktop 12 buku/halaman', async () => {
  const {
    hasActiveDiscoverFilters,
    formatBookLanguageLabel,
    getVisiblePaginationPages,
    calculatePagination
  } = await import('./catalog-helpers');

  assert.equal(
    hasActiveDiscoverFilters({
      searchQuery: '',
      selectedCategory: 'all',
      selectedLanguage: 'all',
      selectedDdcClass: 'all',
      selectedReadStatus: 'all',
      sortBy: 'newest'
    }),
    false
  );

  assert.equal(
    hasActiveDiscoverFilters({
      searchQuery: '',
      selectedCategory: 'all',
      selectedLanguage: 'ar',
      selectedDdcClass: 'all',
      selectedReadStatus: 'all',
      sortBy: 'newest'
    }),
    true
  );

  assert.equal(formatBookLanguageLabel('id', true), 'Bahasa Indonesia');
  assert.equal(formatBookLanguageLabel('ar', true), 'Bahasa Arab');
  assert.equal(formatBookLanguageLabel('en', false), 'English');

  const desktopPageCalc = calculatePagination({ totalItems: 30, currentPage: 2, pageSize: 12 });
  assert.equal(desktopPageCalc.totalPages, 3);
  assert.equal(desktopPageCalc.startIndex, 12);
  assert.equal(desktopPageCalc.endIndex, 24);

  assert.deepEqual(getVisiblePaginationPages(1, 5), [1, 2, 3, 4, 5]);
  assert.deepEqual(getVisiblePaginationPages(5, 10), [1, 'ellipsis', 4, 5, 6, 'ellipsis', 10]);
  assert.deepEqual(getVisiblePaginationPages(1, 10), [1, 2, 'ellipsis', 10]);
});

test('rankRelatedBooks: mengurutkan Naskah Serumpun berdasarkan kedekatan DDC, kategori, dan penulis serta mengecualikan buku target/draft', async () => {
  const { extractDdcBase3Digits, rankRelatedBooks } = await import('./catalog-helpers');

  assert.equal(extractDdcBase3Digits('297.122'), '297');
  assert.equal(extractDdcBase3Digits('005.1'), '005');
  assert.equal(extractDdcBase3Digits(null), null);

  const targetBook = {
    id: 'target-1',
    title: 'Tafsir Al-Azhar Jilid 1',
    author: 'Buya Hamka',
    category_id: 'cat-tafsir',
    ddc_code: '297.122',
    language: 'id',
    status: 'published',
    deleted_at: null
  };

  const candidates = [
    targetBook, // harus dikecualikan karena id sama
    {
      id: 'cand-exact-ddc',
      title: 'Tafsir Al-Misbah',
      author: 'M. Quraish Shihab',
      category_id: 'cat-tafsir',
      ddc_code: '297.122',
      language: 'id',
      status: 'published',
      deleted_at: null
    },
    {
      id: 'cand-base3-ddc',
      title: 'Fiqih Sunnah',
      author: 'Sayyid Sabiq',
      category_id: 'cat-fiqih',
      ddc_code: '297.14',
      language: 'id',
      status: 'published',
      deleted_at: null
    },
    {
      id: 'cand-same-author',
      title: 'Tasawuf Modern',
      author: 'Buya Hamka',
      category_id: 'cat-akhlak',
      ddc_code: '297.4',
      language: 'id',
      status: 'published',
      deleted_at: null
    },
    {
      id: 'cand-draft',
      title: 'Naskah Draft Internal',
      author: 'Buya Hamka',
      category_id: 'cat-tafsir',
      ddc_code: '297.122',
      language: 'id',
      status: 'draft',
      deleted_at: null
    },
    {
      id: 'cand-unrelated',
      title: 'Algoritma Pemrograman',
      author: 'Rinaldi Munir',
      category_id: 'cat-komputer',
      ddc_code: '005.1',
      language: 'en',
      status: 'published',
      deleted_at: null
    }
  ];

  const ranked = rankRelatedBooks(targetBook, candidates, 4);
  assert.equal(ranked.length, 3);
  assert.equal(ranked[0].book.id, 'cand-exact-ddc');
  assert.equal(ranked[0].matchReasonId, 'DDC 297.122');
  assert.ok(ranked.some((r) => r.book.id === 'cand-same-author'));
  assert.ok(ranked.some((r) => r.book.id === 'cand-base3-ddc'));
  assert.equal(ranked.some((r) => r.book.id === 'cand-draft'), false);
  assert.equal(ranked.some((r) => r.book.id === 'target-1'), false);
});

test('recentSearchService: menyimpan, mendeduplikasi, membatasi maks 6 kata kunci, dan mengisolasi riwayat pencarian per user', async () => {
  const { addRecentSearchTerm, removeRecentSearchTerm, recentSearchService } = await import('./catalog-helpers');

  let list: string[] = [];
  list = addRecentSearchTerm(list, '  Tafsir   Al-Misbah ');
  assert.deepEqual(list, ['Tafsir Al-Misbah']);

  // Deduplikasi case-insensitive memindahkan kata kunci ke urutan paling awal
  list = addRecentSearchTerm(list, 'Fiqih Sunnah');
  list = addRecentSearchTerm(list, 'tafsir al-misbah');
  assert.deepEqual(list, ['tafsir al-misbah', 'Fiqih Sunnah']);

  // Batas maksimal 6 item
  for (let i = 1; i <= 7; i++) {
    list = addRecentSearchTerm(list, `Kata Kunci ${i}`);
  }
  assert.equal(list.length, 6);
  assert.equal(list[0], 'Kata Kunci 7');

  list = removeRecentSearchTerm(list, 'kata kunci 7');
  assert.equal(list.length, 5);

  // Uji penyimpanan terisolasi per userId via recentSearchService
  const userA = 'member-search-a';
  const userB = 'member-search-b';
  recentSearchService.clearRecentSearches(userA);
  recentSearchService.clearRecentSearches(userB);

  recentSearchService.saveSearchTerm('Naskah Turats', userA);
  recentSearchService.saveSearchTerm('297', userA);
  recentSearchService.saveSearchTerm('Kecerdasan Buatan', userB);

  assert.deepEqual(recentSearchService.getRecentSearches(userA), ['297', 'Naskah Turats']);
  assert.deepEqual(recentSearchService.getRecentSearches(userB), ['Kecerdasan Buatan']);

  recentSearchService.removeSearchTerm('297', userA);
  assert.deepEqual(recentSearchService.getRecentSearches(userA), ['Naskah Turats']);

  recentSearchService.clearRecentSearches(userA);
  assert.deepEqual(recentSearchService.getRecentSearches(userA), []);
});

test('BOOK_LANGUAGE_OPTIONS, normalizeBookLanguageCode, getLanguageFilterAliases & matchesBookExtendedSearch: standarisasi 3 bahasa (id, en, ar) dan pencarian subjudul/judul asli/penerjemah', async () => {
  const {
    BOOK_LANGUAGE_OPTIONS,
    normalizeBookLanguageCode,
    getLanguageFilterAliases,
    formatBookLanguageLabel,
    matchesBookExtendedSearch,
    validateBookPublishRequirements
  } = await import('./catalog-helpers');
  const { citationService } = await import('../services/citationService');

  // 1. Tiga opsi bahasa tetap: id, en, ar
  assert.deepEqual(
    BOOK_LANGUAGE_OPTIONS.map((o) => o.code),
    ['id', 'en', 'ar']
  );

  // 2. Normalisasi berbagai variasi penulisan bahasa ke kode kanonik
  assert.equal(normalizeBookLanguageCode('id'), 'id');
  assert.equal(normalizeBookLanguageCode('Bahasa Indonesia'), 'id');
  assert.equal(normalizeBookLanguageCode('en'), 'en');
  assert.equal(normalizeBookLanguageCode('Bahasa Inggris'), 'en');
  assert.equal(normalizeBookLanguageCode('English'), 'en');
  assert.equal(normalizeBookLanguageCode('ar'), 'ar');
  assert.equal(normalizeBookLanguageCode('Bahasa Arab'), 'ar');
  assert.equal(normalizeBookLanguageCode('Arabic'), 'ar');
  assert.equal(normalizeBookLanguageCode(null), 'id');

  // 3. Alias filter bahasa mencakup nilai kanonik dan historis
  assert.ok(getLanguageFilterAliases('id').includes('id'));
  assert.ok(getLanguageFilterAliases('id').includes('Bahasa Indonesia'));
  assert.ok(getLanguageFilterAliases('en').includes('en'));
  assert.ok(getLanguageFilterAliases('en').includes('English'));
  assert.ok(getLanguageFilterAliases('ar').includes('ar'));
  assert.ok(getLanguageFilterAliases('ar').includes('Arab'));

  assert.equal(formatBookLanguageLabel('Bahasa Inggris', true), 'Bahasa Inggris');
  assert.equal(formatBookLanguageLabel('Bahasa Arab', false), 'Arabic');

  // 4. Pencarian mencakup judul, subjudul, judul asli, penulis, penerjemah, dan ISBN
  const translatedBook = {
    title: 'Riyadhus Shalihin',
    subtitle: 'Taman Orang-Orang Shalih',
    original_title: 'رياض الصالحين من كلام سيد المرسلين',
    author: 'Imam An-Nawawi',
    translator: 'Ust. Ahmad Fulan, Lc.',
    isbn: '978-602-1234-56-7'
  };

  assert.equal(matchesBookExtendedSearch(translatedBook, 'Taman Orang'), true);
  assert.equal(matchesBookExtendedSearch(translatedBook, 'رياض الصالحين'), true);
  assert.equal(matchesBookExtendedSearch(translatedBook, 'Ahmad Fulan'), true);
  assert.equal(matchesBookExtendedSearch(translatedBook, 'Imam An-Nawawi'), true);
  assert.equal(matchesBookExtendedSearch(translatedBook, 'KataTidakAda'), false);

  // 5. Metadata baru bersifat opsional (buku lama tanpa subjudul/judul asli/penerjemah tetap lolos validasi publish)
  const legacyBookCheck = validateBookPublishRequirements({
    title: 'Buku Lama Tanpa Subjudul',
    author: 'Penulis Klasik',
    category_id: 'cat-1',
    cover_path: 'book-covers/1/cover.jpg',
    pdf_path: 'ebooks-private/1/book.pdf'
  });
  assert.equal(legacyBookCheck.canPublish, true);

  // 6. Sitasi akademik menyertakan subjudul dan penerjemah bila tersedia
  const apaWithMeta = citationService.generateApa({
    id: 'b-meta-1',
    title: 'Riyadhus Shalihin',
    subtitle: 'Taman Orang-Orang Shalih',
    original_title: 'رياض الصالحين',
    author: 'Imam An-Nawawi',
    translator: 'Ahmad Fulan',
    publisher: 'Darul Haq',
    publication_year: 2024,
    isbn: '978-602',
    description: null,
    language: 'id',
    page_count: 500,
    category_id: null,
    cover_path: null,
    pdf_path: null,
    ddc_number: '297.124',
    ddc_subject_label: 'Hadits',
    ddc_status: 'verified',
    ddc_source_name: null,
    ddc_verified_by: null,
    ddc_verified_at: null,
    status: 'published',
    created_by: null,
    updated_by: null,
    created_at: '',
    updated_at: '',
    deleted_at: null
  });
  assert.ok(apaWithMeta.includes('Riyadhus Shalihin: Taman Orang-Orang Shalih'));
  assert.ok(apaWithMeta.includes('Ahmad Fulan, Penerj.'));
});

test('extractSafeImageExtension mengekstrak ekstensi aman untuk upload avatar dan sampul', () => {
  assert.equal(extractSafeImageExtension({ name: 'cover.png', type: 'image/png' }), 'png');
  assert.equal(extractSafeImageExtension({ name: 'COVER.WEBP', type: 'image/webp' }), 'webp');
  assert.equal(extractSafeImageExtension({ name: 'photo.jpeg', type: 'image/jpeg' }), 'jpeg');
  // File tanpa titik/ekstensi (mis. blob kamera mobile) harus fallback ke MIME type
  assert.equal(extractSafeImageExtension({ name: 'blob', type: 'image/png' }), 'png');
  assert.equal(extractSafeImageExtension({ name: 'avatar', type: 'image/webp' }), 'webp');
  // Ekstensi berbahaya/aneh ditolak dan fallback ke MIME/jpg
  assert.equal(extractSafeImageExtension({ name: 'payload.html', type: 'image/jpeg' }), 'jpg');
  assert.equal(extractSafeImageExtension({ name: 'unknown', type: '' }), 'jpg');
});

test('sanitizePostgrestSearchTerm membersihkan karakter kontrol PostgREST .or() tanpa merusak teks Latin maupun Arab', () => {
  assert.equal(sanitizePostgrestSearchTerm('Tafsir (Jilid 1), Al-Ghazali'), 'Tafsir Jilid 1 Al-Ghazali');
  assert.equal(sanitizePostgrestSearchTerm('a,status.eq.draft),title.ilike.%*'), 'a status.eq.draft title.ilike.');
  assert.equal(sanitizePostgrestSearchTerm('  "Riyadhus"  \'Shalihin\' \\ _ %  '), 'Riyadhus Shalihin');
  assert.equal(sanitizePostgrestSearchTerm('رياض الصالحين (الجزء ١)'), 'رياض الصالحين الجزء ١');
  assert.equal(sanitizePostgrestSearchTerm('   ,,,((()))   '), '');
  assert.equal(sanitizePostgrestSearchTerm(null), '');
  assert.equal(sanitizePostgrestSearchTerm(undefined), '');
});

test('recentSearchService.clearAllRecentSearches menghapus seluruh riwayat pencarian lintas akun saat logout/ganti akun', async () => {
  const { recentSearchService } = await import('./catalog-helpers');
  recentSearchService.saveSearchTerm('Fiqih Muamalah', 'user-purge-1');
  recentSearchService.saveSearchTerm('Tafsir Ibnu Katsir', 'user-purge-2');
  assert.deepEqual(recentSearchService.getRecentSearches('user-purge-1'), ['Fiqih Muamalah']);
  assert.deepEqual(recentSearchService.getRecentSearches('user-purge-2'), ['Tafsir Ibnu Katsir']);

  recentSearchService.clearAllRecentSearches();
  assert.deepEqual(recentSearchService.getRecentSearches('user-purge-1'), []);
  assert.deepEqual(recentSearchService.getRecentSearches('user-purge-2'), []);
});

test('findDuplicateCatalogBookIds & computeCatalogHealthSummary: mendeteksi duplikat ISBN/judul-penulis serta menghitung skor kesehatan katalog nyata', async () => {
  const { findDuplicateCatalogBookIds, computeCatalogHealthSummary } = await import('./catalog-helpers');

  // 1. Katalog kosong mengembalikan nol semua (tanpa angka dummy)
  const emptySummary = computeCatalogHealthSummary([]);
  assert.equal(emptySummary.totalActiveBooks, 0);
  assert.equal(emptySummary.healthyBooksCount, 0);
  assert.equal(emptySummary.totalIssuesCount, 0);
  assert.equal(emptySummary.healthScorePercent, 0);
  assert.deepEqual(emptySummary.duplicateCandidateIds, []);

  // 2. Dataset campuran: buku sehat, draft tanpa PDF/cover, tanpa kategori, DDC belum terverifikasi/ditolak, duplikat ISBN & judul+penulis, serta buku arsip (harus diabaikan)
  const sampleCatalog = [
    {
      id: 'book-healthy',
      title: 'Tafsir Al-Azhar',
      author: 'Buya Hamka',
      isbn: '978-602-1000-01-1',
      status: 'published' as const,
      category_id: 'cat-tafsir',
      cover_path: 'book-covers/book-healthy/cover.jpg',
      pdf_path: 'ebooks-private/book-healthy/book.pdf',
      ddc_status: 'verified' as const,
      deleted_at: null
    },
    {
      id: 'book-draft-incomplete',
      title: 'Fiqih Muamalah Kontemporer',
      author: 'Dr. Ahmad',
      isbn: '978-602-2000-02-2',
      status: 'draft' as const,
      category_id: null,
      cover_path: null,
      pdf_path: null,
      ddc_status: 'unverified' as const,
      deleted_at: null
    },
    {
      id: 'book-dup-isbn-1',
      title: 'Riyadhus Shalihin Edisi 1',
      author: 'Imam An-Nawawi',
      isbn: '978-602-3000-03-3',
      status: 'published' as const,
      category_id: 'cat-hadits',
      cover_path: 'book-covers/d1/c.jpg',
      pdf_path: 'ebooks-private/d1/b.pdf',
      ddc_status: 'verified' as const,
      deleted_at: null
    },
    {
      id: 'book-dup-isbn-2',
      title: 'Riyadhus Shalihin Edisi 2',
      author: 'Imam An-Nawawi',
      isbn: '9786023000033', // sama setelah normalisasi tanpa tanda hubung
      status: 'published' as const,
      category_id: 'cat-hadits',
      cover_path: 'book-covers/d2/c.jpg',
      pdf_path: 'ebooks-private/d2/b.pdf',
      ddc_status: 'rejected' as const,
      deleted_at: null
    },
    {
      id: 'book-dup-title-1',
      title: '  Sirah   Nabawiyah ',
      author: 'Syaikh Shafiyyurrahman',
      isbn: '123', // terlalu pendek (<6 char), dicek lewat judul+penulis
      status: 'published' as const,
      category_id: 'cat-sejarah',
      cover_path: 'book-covers/t1/c.jpg',
      pdf_path: 'ebooks-private/t1/b.pdf',
      ddc_status: 'verified' as const,
      deleted_at: null
    },
    {
      id: 'book-dup-title-2',
      title: 'sirah nabawiyah',
      author: 'SYAIKH SHAFIYYURRAHMAN',
      isbn: null,
      status: 'draft' as const,
      category_id: 'cat-sejarah',
      cover_path: 'book-covers/t2/c.jpg',
      pdf_path: null,
      ddc_status: 'verified' as const,
      deleted_at: null
    },
    {
      id: 'book-archived-ignored',
      title: 'Tafsir Al-Azhar',
      author: 'Buya Hamka',
      isbn: '978-602-1000-01-1',
      status: 'archived' as const,
      category_id: null,
      cover_path: null,
      pdf_path: null,
      ddc_status: 'unverified' as const,
      deleted_at: '2026-10-01T00:00:00Z'
    }
  ];

  const dupIds = findDuplicateCatalogBookIds(sampleCatalog);
  assert.deepEqual(dupIds.sort(), ['book-dup-isbn-1', 'book-dup-isbn-2', 'book-dup-title-1', 'book-dup-title-2']);

  const summary = computeCatalogHealthSummary(sampleCatalog);
  assert.equal(summary.totalActiveBooks, 6);
  assert.equal(summary.publishedBooksCount, 4);
  assert.equal(summary.draftBooksCount, 2);
  assert.equal(summary.draftMissingPdfCount, 2);
  assert.equal(summary.draftMissingCoverCount, 1);
  assert.equal(summary.missingCategoryCount, 1);
  assert.equal(summary.ddcNeedsReviewCount, 2); // unverified + rejected
  assert.equal(summary.duplicateCandidateCount, 4);
  // Hanya book-healthy yang tidak punya masalah sama sekali (1 dari 6 = 17%)
  assert.equal(summary.healthyBooksCount, 1);
  assert.equal(summary.healthScorePercent, 17);
  assert.equal(summary.totalIssuesCount, 2 + 1 + 1 + 2 + 4);
});

