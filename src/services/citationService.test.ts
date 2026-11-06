import test from 'node:test';
import assert from 'node:assert';
import { citationService, formatAuthorForCitation } from './citationService';
import { Book } from '../types/database';

const mockBook: Book = {
  id: 'book-jalalain-101',
  title: 'Tafsir Al-Jalalain',
  author: 'Jalaluddin al-Mahalli & Jalaluddin as-Suyuthi',
  publisher: 'Penerbit Pustaka Turats',
  publication_year: 1505,
  isbn: '978-602-1234',
  description: 'Kitab tafsir ringkas Al-Qur\'an',
  language: 'ar',
  page_count: 620,
  category_id: 'cat-tafsir',
  category: {
    id: 'cat-tafsir',
    name: 'Ilmu Al-Qur\'an & Tafsir',
    slug: 'tafsir',
    description: 'Koleksi tafsir Al-Qur\'an',
    ddc_class_code: '297.122',
    parent_id: null,
    created_at: new Date().toISOString(),
    updated_at: new Date().toISOString()
  },
  cover_path: null,
  pdf_path: 'ebooks-private/book-101/tafsir.pdf',
  ddc_number: '297.122',
  ddc_subject_label: 'Al-Qur\'an dan Tafsir',
  ddc_status: 'verified',
  ddc_source_name: 'DDC 23 Summary',
  ddc_verified_by: 'system',
  ddc_verified_at: new Date().toISOString(),
  status: 'published',
  created_by: 'system',
  updated_by: 'system',
  created_at: new Date().toISOString(),
  updated_at: new Date().toISOString(),
  deleted_at: null
};

test('formatAuthorForCitation: handles single name and multi-word names', () => {
  assert.strictEqual(formatAuthorForCitation('Ibn Khaldun'), 'Khaldun, Ibn');
  assert.strictEqual(formatAuthorForCitation('Hamka'), 'Hamka');
  assert.strictEqual(formatAuthorForCitation(''), 'Anonim');
  assert.strictEqual(formatAuthorForCitation(null), 'Anonim');
});

test('citationService: generates APA 7th style correctly with and without page', () => {
  const apaNoPage = citationService.generateApa(mockBook);
  assert.ok(apaNoPage.includes('(1505)'));
  assert.ok(apaNoPage.includes('Tafsir Al-Jalalain'));
  assert.ok(apaNoPage.includes('Penerbit Pustaka Turats'));
  assert.ok(apaNoPage.includes('[DDC: 297.122]'));

  const apaWithPage = citationService.generateApa(mockBook, 45);
  assert.ok(apaWithPage.includes('Hal. 45.'));
});

test('citationService: generates Chicago 17th style correctly', () => {
  const chicago = citationService.generateChicago(mockBook, 12);
  assert.ok(chicago.includes('*Tafsir Al-Jalalain*'));
  assert.ok(chicago.includes('Penerbit Pustaka Turats, 1505'));
  assert.ok(chicago.includes('hal. 12'));
});

test('citationService: generates MLA 9th and Harvard styles correctly', () => {
  const mla = citationService.generateMla(mockBook, 88);
  assert.ok(mla.includes('*Tafsir Al-Jalalain*'));
  assert.ok(mla.includes('hlm. 88.'));

  const harvard = citationService.generateHarvard(mockBook, 88);
  assert.ok(harvard.includes('1505. *Tafsir Al-Jalalain*'));
  assert.ok(harvard.includes('hlm. 88'));
});

test('citationService: generates Traditional Turats & Maktabah style', () => {
  const turats = citationService.generateTurats(mockBook, 33);
  assert.ok(turats.includes('Tafsir Al-Jalalain'));
  assert.ok(turats.includes('Penerbit: Penerbit Pustaka Turats (1505)'));
  assert.ok(turats.includes('Klasifikasi DDC: 297.122'));
  assert.ok(turats.includes('Halaman: 33'));
});

test('citationService: generates BibTeX formatted record', () => {
  const bibtex = citationService.generateBibtex(mockBook, 15);
  assert.ok(bibtex.startsWith('@book{'));
  assert.ok(bibtex.includes('title     = {Tafsir Al-Jalalain}'));
  assert.ok(bibtex.includes('year      = {1505}'));
  assert.ok(bibtex.includes('isbn      = {978-602-1234}'));
  assert.ok(bibtex.includes('Hal. 15'));
});

test('citationService: getAllCitations returns all 6 formats cleanly', () => {
  const list = citationService.getAllCitations(mockBook, 5);
  assert.strictEqual(list.length, 6);
  assert.ok(list.some(c => c.id === 'apa'));
  assert.ok(list.some(c => c.id === 'chicago'));
  assert.ok(list.some(c => c.id === 'mla'));
  assert.ok(list.some(c => c.id === 'harvard'));
  assert.ok(list.some(c => c.id === 'turats'));
  assert.ok(list.some(c => c.id === 'bibtex'));
});
