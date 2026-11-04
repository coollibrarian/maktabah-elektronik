import * as fs from 'node:fs';

interface ExtractedBlock {
  type: string;
  text: string;
}

interface ExtractedRecord {
  ddcCode: string;
  rawLine: string;
  titleId: string;
  titleEn?: string | null;
  pdfFileName: string;
  pdfPage: number;
  recordType: 'single_notation' | 'number_range';
  isClassifiable: boolean;
  referenceStatus: 'pending_human_verification' | 'deprecated';
  contentBlocks: ExtractedBlock[];
  parentCodeGuess: string | null;
  notationLevel: number;
}

const rawData: Record<string, ExtractedRecord[]> = JSON.parse(
  fs.readFileSync('scripts/extracted-raw-100-199.json', 'utf-8')
);

const allRecords: ExtractedRecord[] = [];
for (const file in rawData) {
  allRecords.push(...rawData[file]);
}

const allCodes = new Set(allRecords.map(r => r.ddcCode));
allCodes.add('100'); // Root main class already in DB

// Check parent resolution
interface ResolvedItem extends ExtractedRecord {
  parentCode: string | null;
  level: number;
}

const resolved: ResolvedItem[] = [];
const missingParents: { code: string; title: string; file: string; suggestedParent: string | null; reason: string }[] = [];

for (const rec of allRecords) {
  const code = rec.ddcCode;

  // 100 is root
  if (code === '100') {
    resolved.push({
      ...rec,
      parentCode: null,
      level: 1
    });
    continue;
  }

  // Ranges e.g. "101 - 109 Subdivisi...", "130.1 - 130.9 Subdivisi..."
  if (code.includes('-') || code.includes('–')) {
    const start = code.split(/[-–]/)[0].trim();
    if (start.includes('.')) {
      const base = start.split('.')[0];
      const parent = allCodes.has(base) ? base : '100';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '100' ? 2 : 3
      });
    } else {
      // 101 - 109 -> parent is 100
      resolved.push({
        ...rec,
        parentCode: '100',
        level: 2
      });
    }
    continue;
  }

  // 3-digit divisions: 110, 120 (if any), 130, 140, 150, 160, 170, 180, 190 -> parent is 100, level 2
  // Also 101, 102, 103, 104, 105, 106, 107, 108, 109 -> parent is 100, level 2
  if (/^10[1-9]$/.test(code) || /^1[1-9]0$/.test(code)) {
    resolved.push({
      ...rec,
      parentCode: '100',
      level: 2
    });
    continue;
  }

  // Other 3-digit numbers e.g. 111, 112... -> parent is 110 (if 110 exists)
  // For 121..129: if 120 does NOT exist, parent is 100!
  if (/^1[1-9][1-9]$/.test(code)) {
    const divCode = code.slice(0, 2) + '0'; // e.g. 110, 120, 130...
    if (allCodes.has(divCode)) {
      resolved.push({
        ...rec,
        parentCode: divCode,
        level: 3
      });
    } else {
      // Division code not in PDF (like 120) -> parent is 100
      resolved.push({
        ...rec,
        parentCode: '100',
        level: 2
      });
    }
    continue;
  }

  // Decimal notation e.g. 111.1, 150.1943, 155.89598
  if (code.includes('.')) {
    const [base3, dec] = code.split('.');

    // Search longest existing prefix in allCodes
    let bestParent: string | null = null;
    let longestLen = 0;

    for (const other of allCodes) {
      if (other === code) continue;
      if (code.startsWith(other) && other.length > longestLen) {
        bestParent = other;
        longestLen = other.length;
      }
    }

    if (!bestParent) {
      // Fallback
      if (allCodes.has(base3)) {
        bestParent = base3;
      } else {
        const divCode = base3.slice(0, 2) + '0';
        bestParent = allCodes.has(divCode) ? divCode : '100';
      }
    }

    // Determine level:
    // Level 1: 100
    // Level 2: direct children of 100 (e.g. 110, 101..109, 121..129 if direct)
    // Level 3: direct children of level 2 (e.g. 111 under 110, 102.5 under 102)
    // Level 4: e.g. 111.1 under 111
    // Level 5: e.g. 111.82 under 111.8, or deeper
    resolved.push({
      ...rec,
      parentCode: bestParent,
      level: 3 // Will adjust below based on parent level
    });
    continue;
  }

  missingParents.push({
    code,
    title: rec.titleId,
    file: rec.pdfFileName,
    suggestedParent: null,
    reason: 'Format kode tidak dikenali'
  });
}

// Compute accurate level based on parent chain
const codeToItem = new Map<string, ResolvedItem>();
for (const item of resolved) {
  codeToItem.set(item.ddcCode, item);
}

for (const item of resolved) {
  if (item.ddcCode === '100') {
    item.level = 1;
    continue;
  }
  let depth = 1;
  let curr = item.parentCode;
  while (curr && curr !== '100' && depth < 6) {
    depth++;
    const pItem = codeToItem.get(curr);
    if (!pItem) break;
    curr = pItem.parentCode;
  }
  item.level = Math.min(depth + 1, 5);
}

// Check if any item has missing parent
let unparentedCount = 0;
for (const item of resolved) {
  if (item.ddcCode !== '100' && (!item.parentCode || !allCodes.has(item.parentCode))) {
    unparentedCount++;
    missingParents.push({
      code: item.ddcCode,
      title: item.titleId,
      file: item.pdfFileName,
      suggestedParent: item.parentCode,
      reason: `Parent ${item.parentCode} tidak ada di daftar kode`
    });
  }
}

console.log('=== HASIL RESOLUSI HIERARKI KELAS 100-199 ===');
console.log('Total record diproses:', resolved.length);
console.log('Unparented count:', unparentedCount);
console.log('Missing parents:', missingParents);

// Hierarchy levels breakdown
const levelCounts: Record<number, number> = {};
for (const item of resolved) {
  levelCounts[item.level] = (levelCounts[item.level] || 0) + 1;
}
console.log('Jumlah entri berdasarkan Level:', levelCounts);

// File breakdown
const fileBreakdown: Record<string, { total: number; deprecated: number; ranges: number; withNotes: number }> = {};
for (const item of resolved) {
  if (!fileBreakdown[item.pdfFileName]) {
    fileBreakdown[item.pdfFileName] = { total: 0, deprecated: 0, ranges: 0, withNotes: 0 };
  }
  const f = fileBreakdown[item.pdfFileName];
  f.total++;
  if (item.referenceStatus === 'deprecated') f.deprecated++;
  if (item.recordType === 'number_range') f.ranges++;
  if (item.contentBlocks.length > 0) f.withNotes++;
}
console.log('\nBreakdown per File:');
console.table(fileBreakdown);

fs.writeFileSync('scripts/resolved-100-199.json', JSON.stringify(resolved, null, 2));
console.log('Disimpan di scripts/resolved-100-199.json');
