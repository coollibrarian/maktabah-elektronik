import test from 'node:test';
import assert from 'node:assert';
import { 
  formatCsvCell, 
  generateCsvContent, 
  buildBooksCatalogCsv, 
  buildDdcAuditCsv, 
  buildActivitiesCsv,
  buildExecutiveSummaryCsv,
  formatIndonesianDate 
} from './export-helpers';
import { Book, Category, BookActivity } from '../types/database';

test('formatCsvCell: handles normal text, null/undefined, and special characters', () => {
  assert.strictEqual(formatCsvCell(null), '""');
  assert.strictEqual(formatCsvCell(undefined), '""');
  assert.strictEqual(formatCsvCell('Buku Fiksi'), '"Buku Fiksi"');
  // Character with comma
  assert.strictEqual(formatCsvCell('Jakarta, Indonesia'), '"Jakarta, Indonesia"');
  // Quotes escaped
  assert.strictEqual(formatCsvCell('Buku "Spesial"'), '"Buku ""Spesial"""');
  // Numbers
  assert.strictEqual(formatCsvCell(123), '"123"');
});

test('generateCsvContent: starts with UTF-8 BOM and joins rows with CRLF', () => {
  const headers = ['ID', 'Nama'];
  const rows = [
    [1, 'Tafsir Ibnu Katsir'],
    [2, 'Fiqh Sunnah']
  ];
  const csv = generateCsvContent(headers, rows);

  // Check UTF-8 BOM at the very beginning
  assert.strictEqual(csv.startsWith('\uFEFF'), true);
  
  // Verify row contents
  assert.strictEqual(csv.includes('"ID","Nama"'), true);
  assert.strictEqual(csv.includes('"1","Tafsir Ibnu Katsir"'), true);
  assert.strictEqual(csv.includes('"2","Fiqh Sunnah"'), true);
});

test('buildBooksCatalogCsv: formats complete book inventory with categories and DDC', () => {
  const mockCategories: Category[] = [
    { id: 'cat-1', name: 'Agama Islam', slug: 'agama-islam', description: 'Buku keagamaan', ddc_class_code: '297', parent_id: null, created_at: '2026-01-01', updated_at: '2026-01-01' }
  ];

  const mockBooks: Book[] = [
    {
      id: 'book-1',
      title: 'Tafsir Al-Azhar',
      author: 'Buya Hamka',
      publisher: 'Panji Masyarakat',
      publication_year: 1982,
      isbn: '978-979-1234',
      description: 'Tafsir 30 juz',
      category_id: 'cat-1',
      ddc_number: '297.122',
      ddc_subject_label: 'Tafsir Al-Qur\'an',
      ddc_status: 'verified',
      ddc_source_name: 'WebDewey',
      ddc_verified_by: 'pustakawan',
      ddc_verified_at: '2026-01-10T08:00:00Z',
      page_count: 500,
      language: 'id',
      status: 'published',
      cover_path: 'book-covers/book-1/cover.jpg',
      pdf_path: 'ebooks-private/book-1/naskah.pdf',
      created_by: 'user-1',
      updated_by: 'user-1',
      created_at: '2026-01-10T08:00:00Z',
      updated_at: '2026-01-10T08:00:00Z',
      deleted_at: null
    }
  ];

  const csv = buildBooksCatalogCsv(mockBooks, mockCategories);
  assert.strictEqual(csv.startsWith('\uFEFF'), true);
  assert.strictEqual(csv.includes('"Tafsir Al-Azhar"'), true);
  assert.strictEqual(csv.includes('"Buya Hamka"'), true);
  assert.strictEqual(csv.includes('"Agama Islam"'), true);
  assert.strictEqual(csv.includes('"297.122"'), true);
  assert.strictEqual(csv.includes('"published"'), true);
  assert.strictEqual(csv.includes('"Ya"'), true); // Cover & PDF available
});

test('buildDdcAuditCsv: correctly formats DDC verification audit data', () => {
  const mockBooks: Book[] = [
    {
      id: 'book-2',
      title: 'Fiqh Muamalah Kontemporer',
      author: 'Dr. Wahbah Zuhaili',
      publisher: 'Darul Fikr',
      publication_year: 2010,
      isbn: '978-602-0001',
      description: 'Kajian ekonomi Islam',
      category_id: null,
      cover_path: null,
      pdf_path: null,
      ddc_number: '297.27',
      ddc_subject_label: 'Hukum Ekonomi Islam',
      ddc_status: 'verified',
      ddc_source_name: 'Perpusnas Online',
      ddc_verified_by: 'pustakawan',
      ddc_verified_at: '2026-02-01T10:00:00Z',
      page_count: 320,
      language: 'id',
      status: 'published',
      created_by: 'user-1',
      updated_by: 'user-1',
      created_at: '2026-02-01T10:00:00Z',
      updated_at: '2026-02-01T10:00:00Z',
      deleted_at: null
    }
  ];

  const csv = buildDdcAuditCsv(mockBooks);
  assert.strictEqual(csv.startsWith('\uFEFF'), true);
  assert.strictEqual(csv.includes('"Fiqh Muamalah Kontemporer"'), true);
  assert.strictEqual(csv.includes('"297.27"'), true);
  assert.strictEqual(csv.includes('"Terverifikasi (Verified)"'), true);
  assert.strictEqual(csv.includes('"Perpusnas Online"'), true);
});

test('buildActivitiesCsv: formats log activities correctly', () => {
  const mockActivities: BookActivity[] = [
    {
      id: 1,
      book_id: 'book-1',
      actor_id: 'user-pustakawan-1',
      action: 'publish_book',
      changed_fields: null,
      summary: 'Buku berhasil dipublikasikan ke katalog umum',
      created_at: '2026-03-01T12:00:00Z',
      book: {
        id: 'book-1',
        title: 'Tafsir Al-Azhar',
        author: 'Buya Hamka',
        cover_path: null,
        status: 'published'
      }
    }
  ];

  const csv = buildActivitiesCsv(mockActivities);
  assert.strictEqual(csv.startsWith('\uFEFF'), true);
  assert.strictEqual(csv.includes('"Tafsir Al-Azhar"'), true);
  assert.strictEqual(csv.includes('"publish_book"'), true);
  assert.strictEqual(csv.includes('"Buku berhasil dipublikasikan ke katalog umum"'), true);
});

test('buildExecutiveSummaryCsv: formats official performance numbers', () => {
  const summaryCsv = buildExecutiveSummaryCsv({
    activeBooksCount: 25,
    draftBooksCount: 4,
    archivedBooksCount: 2,
    membersCount: 150,
    categories: [
      { id: 'c1', name: 'Hadits', slug: 'hadits', description: null, ddc_class_code: '297.125', parent_id: null, created_at: '2026-01-01', updated_at: '2026-01-01' }
    ],
    categoryDistribution: { c1: 12 },
    ddcStats: { verified: 20, unverified: 8, rejected: 3 },
    generatedAt: '30 Oktober 2026, 14:00 WIB',
    librarianName: 'Muhammad Dimas Alfathir',
    librarianEmail: 'pustakawanganteng.workspace@gmail.com'
  });

  assert.strictEqual(summaryCsv.startsWith('\uFEFF'), true);
  assert.strictEqual(summaryCsv.includes('Maktabah Elektronik'), true);
  assert.strictEqual(summaryCsv.includes('"31"'), true); // 25 + 4 + 2 = 31 total buku
  assert.strictEqual(summaryCsv.includes('"150"'), true); // 150 members
  assert.strictEqual(summaryCsv.includes('"20"'), true); // verified DDC
  assert.strictEqual(summaryCsv.includes('"Kategori: Hadits"'), true);
});
