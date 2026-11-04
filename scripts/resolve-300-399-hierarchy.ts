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
  fs.readFileSync('scripts/extracted-raw-300-399.json', 'utf-8')
);

// Collect all records and deduplicate exact duplicate codes while capturing all occurrences
const codeMap = new Map<string, ExtractedRecord & { sourceOccurrences: any[] }>();
const duplicateConflicts: { code: string; titles: string[]; occurrences: any[] }[] = [];

for (const file in rawData) {
  for (const rec of rawData[file]) {
    const occ = { file: rec.pdfFileName, page: rec.pdfPage, raw_title: rec.rawLine };
    if (codeMap.has(rec.ddcCode)) {
      const existing = codeMap.get(rec.ddcCode)!;
      // Record conflict or repeat
      duplicateConflicts.push({
        code: rec.ddcCode,
        titles: [existing.titleId, rec.titleId],
        occurrences: [
          ...existing.sourceOccurrences,
          occ
        ]
      });
      existing.sourceOccurrences.push(occ);
      // Append any unique content blocks
      for (const cb of rec.contentBlocks) {
        if (!existing.contentBlocks.some(b => b.text === cb.text)) {
          existing.contentBlocks.push(cb);
        }
      }
    } else {
      codeMap.set(rec.ddcCode, {
        ...rec,
        sourceOccurrences: [occ]
      });
    }
  }
}

const uniqueRecords = Array.from(codeMap.values());
const allCodes = new Set(uniqueRecords.map(r => r.ddcCode));
allCodes.add('300'); // Root main class in DB

interface ResolvedItem extends ExtractedRecord {
  parentCode: string | null;
  level: number;
  sourceOccurrences: any[];
}

const resolved: ResolvedItem[] = [];
const missingParents: { code: string; title: string; file: string; suggestedParent: string | null; reason: string }[] = [];

for (const rec of uniqueRecords) {
  const code = rec.ddcCode;

  // 300 is root main class
  if (code === '300') {
    resolved.push({
      ...rec,
      parentCode: null,
      level: 1
    });
    continue;
  }

  // Ranges e.g. "300.1 - 300.9", "314 - 319", "340.02 - 340.09"
  if (code.includes('-')) {
    const start = code.split('-')[0].trim();
    if (start.includes('.')) {
      const base = start.split('.')[0];
      const parent = allCodes.has(base) ? base : '300';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '300' ? 2 : 3
      });
    } else {
      // e.g. "314 - 319"
      const prefix = start.slice(0, 2) + '0';
      const parent = allCodes.has(prefix) ? prefix : '300';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '300' ? 2 : 3
      });
    }
    continue;
  }

  // 3-digit divisions of 300: 310, 320, 330, 340, 350, 360, 370, 380, 390 -> parent is 300, level 2
  // Also 301..309 are sections directly under 300 -> parent is 300, level 2
  if (/^30[1-9]$/.test(code) || /^3[1-9]0$/.test(code)) {
    resolved.push({
      ...rec,
      parentCode: '300',
      level: 2
    });
    continue;
  }

  // Other 3-digit sections e.g. 311..319, 321..329, 391..399 -> parent is division code e.g. 310, 320...
  if (/^3[1-9][1-9]$/.test(code)) {
    const divCode = code.slice(0, 2) + '0';
    if (allCodes.has(divCode)) {
      resolved.push({
        ...rec,
        parentCode: divCode,
        level: 3
      });
    } else {
      resolved.push({
        ...rec,
        parentCode: '300',
        level: 2
      });
    }
    continue;
  }

  // Decimal notations: e.g. 300.1, 301.2, 330.0151, 341.23, etc.
  if (code.includes('.')) {
    const parts = code.split('.');
    const baseCode = parts[0];
    const decimals = parts[1];

    let foundParent: string | null = null;
    let foundLevel = 3;

    // Try shortening decimal portion from right to left
    for (let len = decimals.length - 1; len >= 1; len--) {
      const candidate = `${baseCode}.${decimals.slice(0, len)}`;
      if (allCodes.has(candidate)) {
        foundParent = candidate;
        break;
      }
    }

    if (!foundParent) {
      if (allCodes.has(baseCode)) {
        foundParent = baseCode;
      } else {
        foundParent = '300';
      }
    }

    // Determine level:
    // If baseCode is 300 or 3X0, and decimals length 1: Level 3 or 4
    // Calculate level based on parent level
    resolved.push({
      ...rec,
      parentCode: foundParent,
      level: 0 // Will be calculated dynamically after initial parent resolution
    });
    continue;
  }

  // Fallback for any other pattern
  resolved.push({
    ...rec,
    parentCode: '300',
    level: 2
  });
}

// Compute accurate levels based on parent tree
const codeToItemMap = new Map<string, ResolvedItem>();
for (const item of resolved) {
  codeToItemMap.set(item.ddcCode, item);
}

for (const item of resolved) {
  if (item.ddcCode === '300') {
    item.level = 1;
    continue;
  }

  let curr: string | null = item.ddcCode;
  let depth = 1;
  const visited = new Set<string>();

  while (curr && curr !== '300' && depth < 10) {
    visited.add(curr);
    const parent = codeToItemMap.get(curr)?.parentCode || null;
    if (!parent || parent === '300') {
      depth++;
      break;
    }
    if (visited.has(parent)) {
      // Loop detected
      break;
    }
    curr = parent;
    depth++;
  }
  item.level = Math.min(depth, 5); // Bound to max level 5 (or level 1-5 hierarchy)
}

// Verify that all parent codes actually exist
for (const item of resolved) {
  if (item.parentCode && !allCodes.has(item.parentCode)) {
    missingParents.push({
      code: item.ddcCode,
      title: item.titleId,
      file: item.pdfFileName,
      suggestedParent: item.parentCode,
      reason: `Induk ${item.parentCode} tidak ada dalam daftar kode DDC!`
    });
  }
}

console.log('=== HASIL RESOLUSI HIERARKI DDC 300-399 ===');
console.log(`Total unik: ${resolved.length}`);
console.log(`Duplikasi antar-file/halaman: ${duplicateConflicts.length}`);
console.log(`Missing parents: ${missingParents.length}`);

// Level breakdown
const levelCounts: Record<number, number> = {};
for (const item of resolved) {
  levelCounts[item.level] = (levelCounts[item.level] || 0) + 1;
}
console.log('Distribusi Level:', levelCounts);

// Status breakdown
const statusCounts: Record<string, number> = {};
for (const item of resolved) {
  statusCounts[item.referenceStatus] = (statusCounts[item.referenceStatus] || 0) + 1;
}
console.log('Distribusi Status:', statusCounts);

// Record type breakdown
const typeCounts: Record<string, number> = {};
for (const item of resolved) {
  typeCounts[item.recordType] = (typeCounts[item.recordType] || 0) + 1;
}
console.log('Distribusi Tipe Record:', typeCounts);

fs.writeFileSync('scripts/resolved-300-399.json', JSON.stringify(resolved, null, 2));
fs.writeFileSync('scripts/conflicts-300-399.json', JSON.stringify(duplicateConflicts, null, 2));
console.log('Disimpan di scripts/resolved-300-399.json dan scripts/conflicts-300-399.json');
