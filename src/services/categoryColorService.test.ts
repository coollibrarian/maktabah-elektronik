import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  resolveCategoryColorMap,
  validateUniqueCategoryColor,
  getFirstAvailableColorId,
  createCustomFolderTheme,
  resolveThemeByIdOrHex,
  chunkCategoriesIntoShelves,
  MAX_FOLDERS_PER_SHELF
} from './categoryColorService';

const sampleCategories = [
  { id: 'cat-1', name: 'Artificial Intelligence', slug: 'artificial-intelligence' },
  { id: 'cat-2', name: 'Fiksi', slug: 'fiksi' },
  { id: 'cat-3', name: 'Keuangan Pribadi', slug: 'keuangan-pribadi' },
  { id: 'cat-4', name: 'Large Language Model', slug: 'large-language-model' },
  { id: 'cat-5', name: 'Machine Learning System', slug: 'machine-learning-system' },
  { id: 'cat-6', name: 'Psikologi Terapan', slug: 'psikologi-terapan' }
];

test('categoryColorService: resolveCategoryColorMap assigns unique colors to all categories matching reference', () => {
  const map = resolveCategoryColorMap(sampleCategories, {});
  const assignedColors = Object.values(map);
  const uniqueColors = new Set(assignedColors);

  assert.equal(uniqueColors.size, sampleCategories.length);
  assert.equal(map['cat-1'], 'emerald');
  assert.equal(map['cat-2'], 'crimson');
  assert.equal(map['cat-3'], 'navy');
  assert.equal(map['cat-4'], 'umber');
  assert.equal(map['cat-5'], 'slate_pine');
  assert.equal(map['cat-6'], 'plum');
});

test('categoryColorService: validateUniqueCategoryColor strictly rejects duplicate folder color used by another category', () => {
  const customMap = {
    'cat-1': 'emerald',
    'cat-2': 'crimson'
  };

  // Mencoba memakai warna 'crimson' (milik Fiksi / cat-2) untuk Artificial Intelligence (cat-1) -> WAJIB DITOLAK
  const duplicateCheck = validateUniqueCategoryColor(
    'crimson',
    sampleCategories,
    'cat-1',
    customMap
  );

  assert.equal(duplicateCheck.valid, false);
  assert.equal(duplicateCheck.conflictingCategory?.id, 'cat-2');
  assert.ok(duplicateCheck.error?.includes('Fiksi'));
});

test('categoryColorService: validateUniqueCategoryColor allows category to keep its own color or pick an unused color', () => {
  const customMap = {
    'cat-1': 'emerald',
    'cat-2': 'crimson'
  };

  // Kategori cat-1 tetap menggunakan warnanya sendiri ('emerald') -> DIIZINKAN
  const ownColorCheck = validateUniqueCategoryColor(
    'emerald',
    sampleCategories,
    'cat-1',
    customMap
  );
  assert.equal(ownColorCheck.valid, true);

  // Kategori cat-1 memilih warna baru yang belum dipakai kategori mana pun ('teal_deep') -> DIIZINKAN
  const unusedColorCheck = validateUniqueCategoryColor(
    'teal_deep',
    sampleCategories,
    'cat-1',
    customMap
  );
  assert.equal(unusedColorCheck.valid, true);

  // getFirstAvailableColorId mengembalikan warna yang belum terpakai
  const nextFreeColor = getFirstAvailableColorId(sampleCategories, null);
  const usedValues = Object.values(resolveCategoryColorMap(sampleCategories, {}));
  assert.equal(usedValues.includes(nextFreeColor), false);
});

test('categoryColorService: supports custom librarian colors and strictly rejects duplicate custom HEX colors', () => {
  const customTheme = createCustomFolderTheme('#2B5B46', 'Hijau Andalusia');
  assert.equal(customTheme.id, 'custom:#2B5B46');
  assert.equal(customTheme.swatchHex, '#2B5B46');
  assert.equal(customTheme.name, 'Hijau Andalusia');
  assert.equal(customTheme.isCustom, true);

  const resolved = resolveThemeByIdOrHex('custom:#2B5B46', 'Hijau Andalusia');
  assert.equal(resolved.swatchHex, '#2B5B46');

  const customMap = {
    'cat-1': 'custom:#2B5B46',
    'cat-2': 'crimson'
  };

  // Kategori lain (cat-3) mencoba memakai warna custom HEX yang sama (#2b5b46) -> WAJIB DITOLAK
  const duplicateCustomHexCheck = validateUniqueCategoryColor(
    'custom:#2b5b46',
    sampleCategories,
    'cat-3',
    customMap
  );
  assert.equal(duplicateCustomHexCheck.valid, false);
  assert.equal(duplicateCustomHexCheck.conflictingCategory?.id, 'cat-1');

  // Kategori cat-3 memakai warna custom HEX baru yang belum dipakai (#4A2545) -> DIIZINKAN
  const uniqueCustomHexCheck = validateUniqueCategoryColor(
    'custom:#4A2545',
    sampleCategories,
    'cat-3',
    customMap
  );
  assert.equal(uniqueCustomHexCheck.valid, true);
});

test('categoryColorService: chunkCategoriesIntoShelves splits categories into tiers of max 6 folders per 3D shelf repeating indefinitely', () => {
  const manyCategories = Array.from({ length: 15 }, (_, idx) => ({
    id: `cat-${idx + 1}`,
    name: `Kategori ${idx + 1}`,
    slug: `kategori-${idx + 1}`
  }));

  const shelves = chunkCategoriesIntoShelves(manyCategories, MAX_FOLDERS_PER_SHELF);
  assert.equal(MAX_FOLDERS_PER_SHELF, 6);
  assert.equal(shelves.length, 3); // 15 kategori -> Tingkat 1 (6), Tingkat 2 (6), Tingkat 3 (3)
  assert.equal(shelves[0].length, 6);
  assert.equal(shelves[1].length, 6);
  assert.equal(shelves[2].length, 3);
  assert.equal(shelves[0][0].id, 'cat-1');
  assert.equal(shelves[1][0].id, 'cat-7');
  assert.equal(shelves[2][0].id, 'cat-13');
});
