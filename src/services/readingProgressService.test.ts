import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readingProgressService } from './readingProgressService';

// Polyfill minimal localStorage untuk lingkungan Node.js test runner
const storageMap = new Map<string, string>();
if (typeof globalThis.localStorage === 'undefined') {
  (globalThis as any).localStorage = {
    getItem: (key: string) => storageMap.get(key) ?? null,
    setItem: (key: string, val: string) => storageMap.set(key, val),
    removeItem: (key: string) => storageMap.delete(key),
    clear: () => storageMap.clear()
  };
}

test('readingProgressService: generates correct storage keys', () => {
  const guestKey = readingProgressService.getStorageKey('book-1');
  assert.equal(guestKey, 'maktabah_reading_progress_guest_book-1');

  const userKey = readingProgressService.getStorageKey('book-1', 'user-abc');
  assert.equal(userKey, 'maktabah_reading_progress_user-abc_book-1');
});

test('readingProgressService: saves and retrieves reading progress correctly', () => {
  const result = readingProgressService.saveProgress('book-tafsir', 14, 200, 'member-1');
  assert.ok(result);
  assert.equal(result.bookId, 'book-tafsir');
  assert.equal(result.page, 14);
  assert.equal(result.totalPages, 200);
  assert.equal(result.progressPercent, 7); // 14 / 200 = 7%

  const retrieved = readingProgressService.getProgress('book-tafsir', 'member-1');
  assert.ok(retrieved);
  assert.equal(retrieved?.page, 14);
  assert.equal(retrieved?.progressPercent, 7);
});

test('readingProgressService: updates and calculates 100% cap properly', () => {
  const endResult = readingProgressService.saveProgress('book-tafsir', 200, 200, 'member-1');
  assert.equal(endResult?.progressPercent, 100);

  const overflowResult = readingProgressService.saveProgress('book-tafsir', 250, 200, 'member-1');
  assert.equal(overflowResult?.progressPercent, 100);
});

test('readingProgressService: clears progress cleanly', () => {
  readingProgressService.saveProgress('book-hadith', 45, 100, 'member-1');
  assert.ok(readingProgressService.getProgress('book-hadith', 'member-1'));

  readingProgressService.clearProgress('book-hadith', 'member-1');
  assert.equal(readingProgressService.getProgress('book-hadith', 'member-1'), null);
});

test('readingProgressService & manuscript_finisher: strictly requires 100% ratio to complete', () => {
  // 1. Kasus 90% (180 dari 200 hal): belum selesai 100%
  const prog90 = readingProgressService.saveProgress('book-partial', 180, 200, 'test-finisher-user', 'Kitab Nahwu');
  assert.equal(prog90?.progressPercent, 90);
  assert.equal(prog90?.isCompleted, false);

  // 2. Kasus 99% (99 dari 100 hal): belum selesai 100%
  const prog99 = readingProgressService.saveProgress('book-almost', 99, 100, 'test-finisher-user', 'Silsilah Hadits');
  assert.equal(prog99?.progressPercent, 99);
  assert.equal(prog99?.isCompleted, false);

  // 3. Kasus 100% (200 dari 200 hal): tuntas paripurna
  const prog100 = readingProgressService.saveProgress('book-finished', 200, 200, 'test-finisher-user', 'Riyadhus Shalihin');
  assert.equal(prog100?.progressPercent, 100);
  assert.equal(prog100?.isCompleted, true);
  assert.ok(prog100?.completedAt);
});

