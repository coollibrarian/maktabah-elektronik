import test from 'node:test';
import assert from 'node:assert/strict';
import { translations, LANGUAGE_OPTIONS } from './translations.js';

test('Language options contain Indonesian (default) and English with flag emojis', () => {
  assert.equal(LANGUAGE_OPTIONS.length, 2);

  const idOpt = LANGUAGE_OPTIONS.find(o => o.code === 'id');
  assert.ok(idOpt);
  assert.equal(idOpt.label, 'Bahasa Indonesia');
  assert.equal(idOpt.flag, '🇮🇩');

  const enOpt = LANGUAGE_OPTIONS.find(o => o.code === 'en');
  assert.ok(enOpt);
  assert.equal(enOpt.label, 'English');
  assert.equal(enOpt.flag, '🇺🇸');
});

test('Translations dictionary has matching keys for id and en', () => {
  const idKeys = Object.keys(translations.id).sort();
  const enKeys = Object.keys(translations.en).sort();

  assert.deepEqual(idKeys, enKeys, 'Both Indonesian and English must have identical translation keys');

  // Verify crucial terms
  assert.equal(translations.id.appName, 'Maktabah Elektronik');
  assert.equal(translations.en.appName, 'Maktabah Elektronik');

  assert.equal(translations.id.memberRole, 'Pemustaka');
  assert.equal(translations.en.memberRole, 'Member');

  assert.equal(translations.id.librarianRole, 'Pustakawan');
  assert.equal(translations.en.librarianRole, 'Librarian');

  assert.equal(translations.id.navDiscover, 'Discover');
  assert.equal(translations.en.navDiscover, 'Discover');

  assert.equal(translations.id.navSettings, 'Settings');
  assert.equal(translations.en.navSettings, 'Settings');

  assert.equal(translations.id.languageTitle, 'Pengaturan Bahasa (Language)');
  assert.equal(translations.en.languageTitle, 'Language Settings');
});
