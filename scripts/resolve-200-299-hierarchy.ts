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
  referenceStatus: 'verified' | 'deprecated';
  contentBlocks: ExtractedBlock[];
  parentCodeGuess: string | null;
  notationLevel: number;
}

const rawData: Record<string, ExtractedRecord[]> = JSON.parse(
  fs.readFileSync('scripts/extracted-raw-200-299.json', 'utf-8')
);

// Collect all records and deduplicate exact duplicate codes while capturing all occurrences
const codeMap = new Map<string, ExtractedRecord>();
const duplicateConflicts: { code: string; titles: string[]; occurrences: any[] }[] = [];

for (const file in rawData) {
  for (const rec of rawData[file]) {
    if (codeMap.has(rec.ddcCode)) {
      const existing = codeMap.get(rec.ddcCode)!;
      // Record conflict
      duplicateConflicts.push({
        code: rec.ddcCode,
        titles: [existing.titleId, rec.titleId],
        occurrences: [
          { file: existing.pdfFileName, page: existing.pdfPage, title: existing.titleId },
          { file: rec.pdfFileName, page: rec.pdfPage, title: rec.titleId }
        ]
      });
      // Append content blocks from second occurrence
      existing.contentBlocks.push(...rec.contentBlocks);
    } else {
      codeMap.set(rec.ddcCode, { ...rec });
    }
  }
}

const uniqueRecords = Array.from(codeMap.values());
const allCodes = new Set(uniqueRecords.map(r => r.ddcCode));
allCodes.add('200'); // Root main class in DB

interface ResolvedItem extends ExtractedRecord {
  parentCode: string | null;
  level: number;
}

const resolved: ResolvedItem[] = [];
const missingParents: { code: string; title: string; file: string; suggestedParent: string | null; reason: string }[] = [];

for (const rec of uniqueRecords) {
  const code = rec.ddcCode;

  // 200 is root main class
  if (code === '200') {
    resolved.push({
      ...rec,
      parentCode: null,
      level: 1
    });
    continue;
  }

  // Ranges e.g. "200.1 - 200.9", "220.01 - 220.08", "241.041 - 241.049"
  if (code.includes('-')) {
    const start = code.split('-')[0].trim();
    if (start.includes('.')) {
      const base = start.split('.')[0];
      const parent = allCodes.has(base) ? base : '200';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '200' ? 2 : 3
      });
    } else {
      resolved.push({
        ...rec,
        parentCode: '200',
        level: 2
      });
    }
    continue;
  }

  // 3-digit divisions of 200: 210, 220, 230, 240, 250, 260, 270, 280, 290 -> parent is 200, level 2
  // Also 201..209 are sections directly under 200 -> parent is 200, level 2
  if (/^20[1-9]$/.test(code) || /^2[1-9]0$/.test(code)) {
    resolved.push({
      ...rec,
      parentCode: '200',
      level: 2
    });
    continue;
  }

  // Other 3-digit sections e.g. 211, 221, 231... 291, 292, 299 -> parent is division code e.g. 210, 220, 290
  if (/^2[1-9][1-9]$/.test(code)) {
    const divCode = code.slice(0, 2) + '0'; // e.g. 210, 220, 290
    if (allCodes.has(divCode)) {
      resolved.push({
        ...rec,
        parentCode: divCode,
        level: 3
      });
    } else {
      resolved.push({
        ...rec,
        parentCode: '200',
        level: 2
      });
    }
    continue;
  }

  // Decimal notation e.g. 200.1, 220.01, 220.599221, 294.382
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
      // Fallback: check if base3 exists
      if (allCodes.has(base3)) {
        bestParent = base3;
      } else {
        const divCode = base3.slice(0, 2) + '0';
        bestParent = allCodes.has(divCode) ? divCode : '200';
      }
    }

    resolved.push({
      ...rec,
      parentCode: bestParent,
      level: 3 // Adjusted below based on depth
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
  if (item.ddcCode === '200') {
    item.level = 1;
    continue;
  }
  let depth = 1;
  let curr = item.parentCode;
  while (curr && curr !== '200' && depth < 6) {
    depth++;
    const pItem = codeToItem.get(curr);
    if (!pItem) break;
    curr = pItem.parentCode;
  }
  item.level = Math.min(depth + 1, 5);
}

// Check unparented items
let unparentedCount = 0;
for (const item of resolved) {
  if (item.ddcCode !== '200' && (!item.parentCode || !allCodes.has(item.parentCode))) {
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

console.log('=== HASIL RESOLUSI HIERARKI KELAS 200-299 ===');
console.log('Total record unik:', resolved.length);
console.log('Duplicate conflicts detected in PDFs:', duplicateConflicts.length);
console.log('Unparented count:', unparentedCount);
console.log('Missing parents:', missingParents);

// Hierarchy levels breakdown
const levelCounts: Record<number, number> = {};
for (const item of resolved) {
  levelCounts[item.level] = (levelCounts[item.level] || 0) + 1;
}
console.log('Jumlah entri berdasarkan Level:', levelCounts);

// Status breakdown
const statusCounts: Record<string, number> = {};
for (const item of resolved) {
  statusCounts[item.referenceStatus] = (statusCounts[item.referenceStatus] || 0) + 1;
}
console.log('Jumlah entri berdasarkan reference_status:', statusCounts);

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
console.log('\nBreakdown per File (Unik):');
console.table(fileBreakdown);

fs.writeFileSync('scripts/resolved-200-299.json', JSON.stringify(resolved, null, 2));
fs.writeFileSync('scripts/conflicts-200-299.json', JSON.stringify(duplicateConflicts, null, 2));
console.log('Disimpan di scripts/resolved-200-299.json dan scripts/conflicts-200-299.json');
