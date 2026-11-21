import { test } from 'node:test';
import assert from 'node:assert/strict';
import { 
  calculateNextPage, 
  calculatePrevPage, 
  calculateZoom, 
  clampPanOffset,
  calculatePinchZoom,
  calculateFocalPanOffset,
  findActiveOutlineItemId,
  normalizeSearchText,
  extractSearchSnippets,
  calculateReadingProgress,
  getFlipbookSpread,
  getNextFlipbookPage,
  getPrevFlipbookPage,
  normalizeEyeRestInterval,
  readEyeRestPreference,
  writeEyeRestPreference,
  shouldTriggerEyeRestReminder,
  calculateEyeRestRemainingSeconds,
  formatCountdownSeconds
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
  assert.equal(calculateZoom(1.0, 0.25, 1.0, 3.0), 1.25); // text-focus zoom in
  assert.equal(calculateZoom(1.0, -0.25, 1.0, 3.0), 1.0); // text-focus zoom out floor
});

test('clampPanOffset: keeps zoomed text strictly within fixed frame bounds and resets at 1.0x', () => {
  assert.deepEqual(clampPanOffset(120, -80, 400, 300, 1.0), { x: 0, y: 0 });
  assert.deepEqual(clampPanOffset(50, -40, 400, 300, 2.0), { x: 50, y: -40 });
  assert.deepEqual(clampPanOffset(350, -300, 400, 300, 2.0), { x: 200, y: -150 });
});

test('calculatePinchZoom & calculateFocalPanOffset: scales proportionally by finger distance and anchors focal point', () => {
  assert.equal(calculatePinchZoom(1.0, 100, 150, 1.0, 3.0), 1.5);
  assert.equal(calculatePinchZoom(2.0, 100, 200, 1.0, 3.0), 3.0);
  assert.equal(calculatePinchZoom(1.5, 100, 40, 1.0, 3.0), 1.0);
  assert.equal(calculatePinchZoom(1.25, 0, 100, 1.0, 3.0), 1.25);

  // Membesar dari 1.0x ke 2.0x pada titik fokus x=+80, y=-50 di viewport 400x300
  const anchored = calculateFocalPanOffset(0, 0, 1.0, 2.0, 80, -50, 400, 300);
  assert.deepEqual(anchored, { x: -80, y: 50 });

  // Kembali ke 1.0x mereset pan ke pusat
  assert.deepEqual(calculateFocalPanOffset(-80, 50, 2.0, 1.0, 80, -50, 400, 300), { x: 0, y: 0 });
});

test('findActiveOutlineItemId: picks the deepest chapter at or before current page', () => {
  const items = [
    { id: 'c1', title: 'Bab 1 Pendahuluan', pageNumber: 1, level: 0 },
    { id: 'c1-1', title: '1.1 Latar Belakang', pageNumber: 4, level: 1 },
    { id: 'c2', title: 'Bab 2 Pembahasan', pageNumber: 12, level: 0 },
  ];
  assert.equal(findActiveOutlineItemId(items, 1), 'c1');
  assert.equal(findActiveOutlineItemId(items, 8), 'c1-1');
  assert.equal(findActiveOutlineItemId(items, 15), 'c2');
  assert.equal(findActiveOutlineItemId([], 3), null);
});

test('normalizeSearchText & extractSearchSnippets: matches Latin and Arabic text with diacritic tolerance', () => {
  assert.equal(normalizeSearchText('  Al-Qur’an   Al-Karim  '), 'al-qur’an al-karim');
  assert.equal(normalizeSearchText('تَفْسِيرُ القُرْآنِ', true), 'تفسير القرآن');

  const latinText = 'Sejarah peradaban Islam mencatat peran penting perpustakaan Baitul Hikmah di Baghdad pada masa klasik.';
  const latinMatches = extractSearchSnippets(latinText, 'baitul hikmah', 7);
  assert.equal(latinMatches.length, 1);
  assert.equal(latinMatches[0].pageNumber, 7);
  assert.equal(latinMatches[0].match, 'Baitul Hikmah');

  const arabicText = 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ كِتَابُ التَّفْسِيرِ الْمُيَسَّرِ لِطَلَبَةِ الْعِلْمِ';
  const arabicMatches = extractSearchSnippets(arabicText, 'التفسير', 3);
  assert.equal(arabicMatches.length, 1);
  assert.equal(arabicMatches[0].pageNumber, 3);
  assert.ok(arabicMatches[0].match.includes('التَّفْسِير'));

  // Abaikan query < 2 karakter
  assert.deepEqual(extractSearchSnippets(latinText, 'a', 1), []);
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

test('Eye Rest Reminder (20-20-20): normalisasi interval, penyimpanan preferensi per user, pemicu, dan format countdown', () => {
  assert.equal(normalizeEyeRestInterval(20), 20);
  assert.equal(normalizeEyeRestInterval(30), 30);
  assert.equal(normalizeEyeRestInterval(45), 45);
  assert.equal(normalizeEyeRestInterval(15), 20);
  assert.equal(normalizeEyeRestInterval('invalid'), 20);

  // Default & isolasi preferensi per pengguna
  const defaultPref = readEyeRestPreference('reader-user-new');
  assert.deepEqual(defaultPref, { enabled: true, intervalMinutes: 20 });

  writeEyeRestPreference({ enabled: false, intervalMinutes: 45 }, 'reader-user-a');
  writeEyeRestPreference({ enabled: true, intervalMinutes: 30 }, 'reader-user-b');
  assert.deepEqual(readEyeRestPreference('reader-user-a'), { enabled: false, intervalMinutes: 45 });
  assert.deepEqual(readEyeRestPreference('reader-user-b'), { enabled: true, intervalMinutes: 30 });

  // Evaluasi pemicu pengingat
  assert.equal(shouldTriggerEyeRestReminder(1199, 1200, true), false);
  assert.equal(shouldTriggerEyeRestReminder(1200, 1200, true), true);
  assert.equal(shouldTriggerEyeRestReminder(1500, 1200, false), false);
  assert.equal(shouldTriggerEyeRestReminder(100, 0, true), false);

  // Sisa waktu & format mm:ss
  assert.equal(calculateEyeRestRemainingSeconds(300, 1200), 900);
  assert.equal(calculateEyeRestRemainingSeconds(1500, 1200), 0);
  assert.equal(formatCountdownSeconds(1200), '20:00');
  assert.equal(formatCountdownSeconds(65), '01:05');
  assert.equal(formatCountdownSeconds(20), '00:20');
  assert.equal(formatCountdownSeconds(-5), '00:00');
});

