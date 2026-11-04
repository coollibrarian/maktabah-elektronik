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
  fs.readFileSync('scripts/extracted-raw-900-999.json', 'utf-8')
);

// Collect all records and deduplicate exact duplicate codes while capturing all occurrences
const codeMap = new Map<string, ExtractedRecord & { sourceOccurrences: any[] }>();
const duplicateConflicts: { code: string; titles: string[]; occurrences: any[] }[] = [];

for (const file in rawData) {
  for (const rec of rawData[file]) {
    const occ = { file: rec.pdfFileName, page: rec.pdfPage, raw_title: rec.rawLine };
    if (codeMap.has(rec.ddcCode)) {
      const existing = codeMap.get(rec.ddcCode)!;
      // Record conflict if titles differ significantly
      if (existing.titleId !== rec.titleId) {
        duplicateConflicts.push({
          code: rec.ddcCode,
          titles: [existing.titleId, rec.titleId],
          occurrences: [
            ...existing.sourceOccurrences,
            occ
          ]
        });
      }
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
allCodes.add('900'); // Root main class in DB

interface ResolvedItem extends ExtractedRecord {
  parentCode: string | null;
  level: number;
  sourceOccurrences: any[];
}

const resolved: ResolvedItem[] = [];
const missingParents: { code: string; title: string; file: string; suggestedParent: string | null; reason: string }[] = [];

for (const rec of uniqueRecords) {
  const code = rec.ddcCode;

  // 900 is root main class
  if (code === '900') {
    resolved.push({
      ...rec,
      parentCode: null,
      level: 1
    });
    continue;
  }

  // Ranges e.g. "901 - 909", "914 - 919", "959.8001 - 959.8009"
  if (code.includes('-')) {
    const start = code.split('-')[0].trim();
    if (start.includes('.')) {
      const base = start.split('.')[0];
      const parent = allCodes.has(base) ? base : '900';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '900' ? 2 : 3
      });
    } else {
      const prefix = start.slice(0, 2) + '0';
      const parent = allCodes.has(prefix) ? prefix : '900';
      resolved.push({
        ...rec,
        parentCode: parent,
        level: parent === '900' ? 2 : 3
      });
    }
    continue;
  }

  // 3-digit divisions of 900: 910, 920, 930, 940, 950, 960, 970, 980, 990 -> parent is 900, level 2
  // Also 901..909 are subdivisions directly under 900 -> parent is 900, level 2
  if (/^90[1-9]$/.test(code) || /^9[1-9]0$/.test(code)) {
    resolved.push({
      ...rec,
      parentCode: '900',
      level: 2
    });
    continue;
  }

  // Other 3-digit sections e.g. 911..919, 921..929, 931..939, etc. -> parent is division code e.g. 910, 920, 930...
  if (/^9[1-9][1-9]$/.test(code)) {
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
        parentCode: '900',
        level: 2
      });
    }
    continue;
  }

  // Decimal notations: e.g. 907.2, 912.598, 912.5981112, 959.8, 959.801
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
        const divCode = baseCode.slice(0, 2) + '0';
        foundParent = allCodes.has(divCode) ? divCode : '900';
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
    parentCode: '900',
    level: 2
  });
}

// Compute accurate levels based on parent tree
const codeToItemMap = new Map<string, ResolvedItem>();
for (const item of resolved) {
  codeToItemMap.set(item.ddcCode, item);
}

for (const item of resolved) {
  if (item.ddcCode === '900') {
    item.level = 1;
    continue;
  }

  let curr: string | null = item.ddcCode;
  let depth = 1;
  const visited = new Set<string>();

  while (curr && curr !== '900' && depth < 10) {
    visited.add(curr);
    const parent = codeToItemMap.get(curr)?.parentCode || null;
    if (!parent || parent === '900') {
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

console.log('=== HASIL RESOLUSI HIERARKI DDC 900-999 ===');
console.log(`Total unik: ${resolved.length}`);
console.log(`Duplikasi / Multi-kemunculan antar-file/halaman: ${codeMap.size < 4730 ? 4730 - codeMap.size : 0}`);
console.log(`Konflik judul berbeda pada kode sama: ${duplicateConflicts.length}`);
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

// Content blocks count
let totalBlocks = 0;
const blockTypeCounts: Record<string, number> = {};
for (const item of resolved) {
  totalBlocks += item.contentBlocks.length;
  for (const b of item.contentBlocks) {
    blockTypeCounts[b.type] = (blockTypeCounts[b.type] || 0) + 1;
  }
}
console.log(`Total Content Blocks: ${totalBlocks}`);
console.log('Distribusi Tipe Blok:', blockTypeCounts);

fs.writeFileSync('scripts/resolved-900-999.json', JSON.stringify(resolved, null, 2));
fs.writeFileSync('scripts/conflicts-900-999.json', JSON.stringify(duplicateConflicts, null, 2));
console.log('Disimpan di scripts/resolved-900-999.json dan scripts/conflicts-900-999.json');
