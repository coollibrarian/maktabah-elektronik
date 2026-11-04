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
  fs.readFileSync('scripts/extracted-raw-800-899.json', 'utf-8')
);

// Collect all records and deduplicate exact duplicate codes while capturing all occurrences
const codeMap = new Map<string, ExtractedRecord & { sourceOccurrences: any[] }>();
const duplicateConflicts: { code: string; titles: string[]; occurrences: any[] }[] = [];

for (const file in rawData) {
  for (const rec of rawData[file]) {
    const occ = { file: rec.pdfFileName, page: rec.pdfPage, raw_title: rec.rawLine };
    if (codeMap.has(rec.ddcCode)) {
      const existing = codeMap.get(rec.ddcCode)!;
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
allCodes.add('800'); // Root main class in DB

interface ResolvedItem extends ExtractedRecord {
  parentCode: string | null;
  level: number;
  sourceOccurrences: any[];
}

const resolved: ResolvedItem[] = [];
const missingParents: { code: string; title: string; file: string; suggestedParent: string | null; reason: string }[] = [];

for (const rec of uniqueRecords) {
  const code = rec.ddcCode;

  // 800 is root main class
  if (code === '800') {
    resolved.push({
      ...rec,
      parentCode: null,
      level: 1
    });
    continue;
  }

  // Ranges e.g. "801 - 807", "891.4301 - 891.4309", "891.431 - 891.438"
  if (code.includes('-')) {
    const start = code.split('-')[0].trim();
    if (start.includes('.')) {
      const base = start.split('.')[0];
      const parent = allCodes.has(base) ? base : '800';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '800' ? 2 : 3
      });
    } else {
      const prefix = start.slice(0, 2) + '0';
      const parent = allCodes.has(prefix) ? prefix : '800';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '800' ? 2 : 3
      });
    }
    continue;
  }

  // 3-digit divisions of 800: 810, 820, 830, 840, 850, 860, 870, 880, 890 -> parent is 800, level 2
  // Also 801..809 are subdivisions directly under 800 -> parent is 800, level 2
  if (/^80[1-9]$/.test(code) || /^8[1-9]0$/.test(code)) {
    resolved.push({
      ...rec,
      parentCode: '800',
      level: 2
    });
    continue;
  }

  // Other 3-digit sections e.g. 811..819, 821..829, 831..839, etc. -> parent is division code e.g. 810, 820, 830...
  if (/^8[1-9][1-9]$/.test(code)) {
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
        parentCode: '800',
        level: 2
      });
    }
    continue;
  }

  // Decimal notations: e.g. 801.2, 808.02, 891.43, 899.221
  if (code.includes('.')) {
    const parts = code.split('.');
    const baseCode = parts[0];
    const decimals = parts[1];

    let foundParent: string | null = null;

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
        foundParent = '800';
      }
    }

    resolved.push({
      ...rec,
      parentCode: foundParent,
      level: 0 // Calculated dynamically below
    });
    continue;
  }

  // Fallback for any other pattern
  resolved.push({
    ...rec,
    parentCode: '800',
    level: 2
  });
}

// Compute accurate levels based on parent tree
const codeToItemMap = new Map<string, ResolvedItem>();
for (const item of resolved) {
  codeToItemMap.set(item.ddcCode, item);
}

for (const item of resolved) {
  if (item.ddcCode === '800') {
    item.level = 1;
    continue;
  }

  let curr: string | null = item.ddcCode;
  let depth = 1;
  const visited = new Set<string>();

  while (curr && curr !== '800' && depth < 10) {
    visited.add(curr);
    const parent = codeToItemMap.get(curr)?.parentCode || null;
    if (!parent || parent === '800') {
      depth++;
      break;
    }
    if (visited.has(parent)) {
      break;
    }
    curr = parent;
    depth++;
  }
  item.level = Math.min(depth, 5); // Bound to max level 5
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

console.log('=== HASIL RESOLUSI HIERARKI DDC 800-899 ===');
console.log(`Total unik: ${resolved.length}`);
console.log(`Duplikasi antar-file/halaman: ${duplicateConflicts.length}`);
console.log(`Missing parents: ${missingParents.length}`);

if (missingParents.length > 0) {
  console.log('Missing parent samples:', missingParents.slice(0, 5));
}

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

fs.writeFileSync('scripts/resolved-800-899.json', JSON.stringify(resolved, null, 2));
fs.writeFileSync('scripts/conflicts-800-899.json', JSON.stringify(duplicateConflicts, null, 2));
console.log('Disimpan di scripts/resolved-800-899.json dan scripts/conflicts-800-899.json');
