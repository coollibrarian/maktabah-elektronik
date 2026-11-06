import { test } from 'node:test';
import assert from 'node:assert/strict';
import { 
  calculateNextPage, 
  calculatePrevPage, 
  calculateZoom, 
  calculateReadingProgress,
  getFlipbookSpread,
  getNextFlipbookPage,
  getPrevFlipbookPage
} from './reader-helpers';

test('calculateNextPage: handles single and dual page steps without exceeding total pages', () => {
  assert.equal(calculateNextPage(1, 10, 1), 2);
  assert.equal(calculateNextPage(1, 10, 2), 3);
  assert.equal(calculateNextPage(9, 10, 2), 10);
  assert.equal(calculateNextPage(10, 10, 1), 10);
  assert.equal(calculateNextPage(5, 0, 1), 1);
});

test('calculatePrevPage: handles single and dual page steps without dropping below 1', () => {
  assert.equal(calculatePrevPage(5, 1), 4);
  assert.equal(calculatePrevPage(5, 2), 3);
  assert.equal(calculatePrevPage(2, 2), 1);
  assert.equal(calculatePrevPage(1, 1), 1);
});

test('calculateZoom: clamps zoom between min and max bounds', () => {
  assert.equal(calculateZoom(1.0, 0.15), 1.15);
  assert.equal(calculateZoom(2.4, 0.2), 2.5); // max clamp
  assert.equal(calculateZoom(0.65, -0.2), 0.6); // min clamp
  assert.equal(calculateZoom(0.25, -0.15, 0.18), 0.18); // mobile min clamp
  assert.equal(calculateZoom(0.30, 0.15, 0.18), 0.45); // mobile scale increment
});

test('calculateReadingProgress: returns accurate integer percentage between 0 and 100', () => {
  assert.equal(calculateReadingProgress(1, 10), 10);
  assert.equal(calculateReadingProgress(5, 10), 50);
  assert.equal(calculateReadingProgress(10, 10), 100);
  assert.equal(calculateReadingProgress(0, 0), 0);
  assert.equal(calculateReadingProgress(736, 736), 100);
});

test('getFlipbookSpread: renders front cover alone on the right and pairs even/odd pages', () => {
  // Sampul buku: halaman 1 di kanan, kiri kosong (inside front cover)
  assert.deepEqual(getFlipbookSpread(1, 20), { leftPage: null, rightPage: 1 });
  
  // Bentangan halaman 2 & 3
  assert.deepEqual(getFlipbookSpread(2, 20), { leftPage: 2, rightPage: 3 });
  assert.deepEqual(getFlipbookSpread(3, 20), { leftPage: 2, rightPage: 3 });
  
  // Bentangan halaman 4 & 5
  assert.deepEqual(getFlipbookSpread(4, 20), { leftPage: 4, rightPage: 5 });

  // Batas akhir ganjil: halaman 19 & 20
  assert.deepEqual(getFlipbookSpread(20, 20), { leftPage: 20, rightPage: null });
  assert.deepEqual(getFlipbookSpread(0, 0), { leftPage: null, rightPage: null });
});

test('getNextFlipbookPage and getPrevFlipbookPage: navigates through spreads correctly', () => {
  // Dari sampul (1) ke bentangan 2 & 3
  assert.equal(getNextFlipbookPage(1, 20), 2);
  // Dari 2 atau 3 ke bentangan 4 & 5
  assert.equal(getNextFlipbookPage(2, 20), 4);
  assert.equal(getNextFlipbookPage(3, 20), 4);
  // Batas akhir
  assert.equal(getNextFlipbookPage(20, 20), 20);

  // Mundur dari 4 ke 2
  assert.equal(getPrevFlipbookPage(4), 2);
  assert.equal(getPrevFlipbookPage(5), 2);
  // Mundur dari 2 ke sampul (1)
  assert.equal(getPrevFlipbookPage(2), 1);
  assert.equal(getPrevFlipbookPage(1), 1);
});
