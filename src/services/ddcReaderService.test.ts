import test from 'node:test';
import assert from 'node:assert/strict';
import * as fs from 'node:fs';
import * as path from 'node:path';
import { DDC_MAIN_CLASSES, parseDdcClassText } from './ddcReaderService';

test('DDC_MAIN_CLASSES: contains exactly 10 main classes from 000 to 900', () => {
  assert.equal(DDC_MAIN_CLASSES.length, 10);
  assert.equal(DDC_MAIN_CLASSES[0].code, '000');
  assert.equal(DDC_MAIN_CLASSES[1].code, '100');
  assert.equal(DDC_MAIN_CLASSES[9].code, '900');
  assert.ok(DDC_MAIN_CLASSES.every(mc => mc.range.includes('–')));
  assert.ok(DDC_MAIN_CLASSES.every(mc => mc.titleId.length > 0));
  assert.ok(DDC_MAIN_CLASSES.every(mc => mc.divisionOverview.length > 0));
});

test('parseDdcClassText: correctly parses Class 100 Philosophy & Psychology according to PDF extraction', () => {
  const filePath = path.join(process.cwd(), 'archive/aistudio_source_docs/DDC_000-900_Ekstraksi_Teks_020e6bcc.txt');
  const content = fs.readFileSync(filePath, 'utf8');

  const groups = parseDdcClassText(content, '100');
  assert.ok(groups.length >= 10, 'Class 100 should have at least 10 groups (100-109 through 190-199)');

  // Verify Group 1: 100 - 109 Filsafat
  const group100 = groups[0];
  assert.ok(group100.range.includes('100'));
  assert.ok(group100.title.toLowerCase().includes('filsafat'));

  // Verify items in 100-109
  const item100 = group100.items.find(i => i.code === '100');
  assert.ok(item100, 'Notation 100 must exist');
  assert.ok(item100.title.toLowerCase().includes('filsafat'));
  assert.ok(item100.descriptions.length > 0, 'Notation 100 should have scope notes');

  // Verify item 104 "Tidak digunakan"
  const item104 = group100.items.find(i => i.code === '104');
  assert.ok(item104, 'Notation 104 must exist');
  assert.equal(item104.isNotUsed, true, 'Notation 104 must be marked isNotUsed');
  assert.ok(item104.title.toLowerCase().includes('tidak digunakan'));

  // Verify Group 2: 110 - 119 Metafisika
  const group110 = groups.find(g => g.range.includes('110'));
  assert.ok(group110, 'Group 110-119 Metafisika must exist');
  assert.ok(group110.title.toLowerCase().includes('metafisika'));

  // Verify item 112 "Tidak digunakan"
  const item112 = group110.items.find(i => i.code === '112');
  assert.ok(item112, 'Notation 112 must exist');
  assert.equal(item112.isNotUsed, true, 'Notation 112 must be marked isNotUsed');
});

test('parseDdcClassText: correctly parses Class 000 Computer Science, Info & General Works', () => {
  const filePath = path.join(process.cwd(), 'archive/aistudio_source_docs/DDC_000-900_Ekstraksi_Teks_020e6bcc.txt');
  const content = fs.readFileSync(filePath, 'utf8');

  const groups = parseDdcClassText(content, '000');
  assert.ok(groups.length >= 8, 'Class 000 should contain division groups');

  const group000 = groups[0];
  assert.ok(group000.items.some(i => i.code === '000'));
  assert.ok(group000.items.some(i => i.code === '004'));
  assert.ok(group000.items.some(i => i.code === '005'));
});
