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
