import { test } from 'node:test';
import assert from 'node:assert';
import { catalogService } from './catalogService';

test('DDC Reference Search: successfully searches by notation number, title, and keywords', async () => {
  // 1. Search by exact notation
  const res1 = await catalogService.getDdcReferences({ searchQuery: '912.598' });
  assert.ok(res1.references.length > 0, 'Should return results for 912.598');
  assert.ok(res1.references.some(r => r.ddc_code === '912.598'), 'Should include 912.598');

  // 2. Search by regional keyword
  const res2 = await catalogService.getDdcReferences({ searchQuery: 'Banda Aceh' });
  assert.ok(res2.references.length > 0, 'Should return results for Banda Aceh');
  assert.ok(
    res2.references.some(r => r.canonical_heading_id.includes('Banda Aceh')),
    'Should contain Banda Aceh heading'
  );

  // 3. Search by topical keyword
  const res3 = await catalogService.getDdcReferences({ searchQuery: 'Filsafat' });
  assert.ok(res3.references.length > 0, 'Should return results for Filsafat');
});

test('DDC Main Classes: returns 10 root classes from 000 to 900', async () => {
  const res = await catalogService.getDdcMainClasses();
  assert.strictEqual(res.mainClasses.length, 10, 'Should have exactly 10 main classes');
  const codes = res.mainClasses.map(m => m.class_number);
  assert.deepStrictEqual(
    codes,
    ['000', '100', '200', '300', '400', '500', '600', '700', '800', '900']
  );
});

test('DDC Hierarchical Drill-down: traverses from Class 900 down to specific subdivisions', async () => {
  // Level 1 -> Level 2: Children of 900
  const l2 = await catalogService.getDdcChildren('900', { parentDdcCode: '900' });
  assert.ok(l2.children.length > 0, 'Class 900 must have direct children');
  assert.ok(l2.children.some(c => c.ddc_code === '910'), 'Class 900 must have child 910');

  // Level 2 -> Level 3: Children of 910
  const l3 = await catalogService.getDdcChildren('910', { parentDdcCode: '910' });
  assert.ok(l3.children.length > 0, 'Class 910 must have direct children');

  // Level 3 -> Level 4: Children of 912
  const l4 = await catalogService.getDdcChildren('912', { parentDdcCode: '912' });
  assert.ok(l4.children.length > 0, 'Class 912 must have direct children');
  assert.ok(l4.children.some(c => c.ddc_code === '912.598'), 'Class 912 must have child 912.598');

  // Level 4 -> Level 5: Children of 912.598
  const l5 = await catalogService.getDdcChildren('912.598', { parentDdcCode: '912.598' });
  assert.ok(l5.children.length >= 8, '912.598 must have regional subdivisions (Sumatera, Jawa, etc.)');
  assert.ok(l5.children.some(c => c.ddc_code === '912.5981'), 'Must include 912.5981 (Sumatera)');

  // Level 5 -> Level 6: Children of 912.5981
  const l6 = await catalogService.getDdcChildren('912.5981', { parentDdcCode: '912.5981' });
  assert.ok(l6.children.length > 0, '912.5981 must have provincial subdivisions');
  assert.ok(l6.children.some(c => c.ddc_code === '912.59811'), 'Must include 912.59811 (Aceh)');
});
