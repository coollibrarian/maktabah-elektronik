import * as fs from 'node:fs';
import * as path from 'node:path';

interface ExtractedBlock {
  type: 'scope_note' | 'inclusion_note' | 'exclusion_note' | 'example' | 'see_also' | 'note' | 'group_header';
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

// 1. Existing manual entries up to 001.4 in DB that MUST BE EXCLUDED from Class 000-009
const EXCLUDED_000_PRE_001_4 = new Set([
  '000',
  '001',
  '001.01',
  '001.0601',
  '001.1',
  '001.2',
  '001.3',
  '001.4'
]);

export interface FileAnalysisReport {
  pdfFileName: string;
  totalFoundInPdf: number;
  existingSkippedCount: number;
  candidateNewCount: number;
  deprecatedCount: number;
  numberRangeCount: number;
  entriesWithExplanationCount: number;
  conflictsOrUnclearParentsCount: number;
  sampleCandidates: {
    ddcCode: string;
    titleId: string;
    titleEn?: string | null;
    parentCode: string | null;
    notationLevel: number;
    recordType: string;
    isClassifiable: boolean;
    referenceStatus: string;
    pdfPage: number;
    explanationCount: number;
  }[];
}

// Helper to determine parent code based on DDC code and PDF context
function determineParentCode(code: string, allCodesInFile: string[]): { parentCode: string | null; level: number } {
  // Range notations e.g. 004.01-004.09
  if (code.includes('-') || code.includes('–')) {
    const startCode = code.split(/[-–]/)[0].trim();
    // E.g., 004.01-004.09 -> parent is 004
    if (startCode.includes('.')) {
      const base = startCode.split('.')[0];
      return { parentCode: base, level: 3 };
    } else {
      const baseClass = startCode.charAt(0) + '00';
      return { parentCode: baseClass, level: 2 };
    }
  }

  // Pure 3-digit main class root (000, 010, 020, 030, 050, 060, 070, 080, 090)
  if (/^[0-9]00$/.test(code)) {
    return { parentCode: null, level: 1 };
  }

  // 3-digit division / section under main class (e.g., 001, 002, 003, 004, 005, 006, 007, 008, 009 under 000; 011, 012... under 010)
  if (/^[0-9]{3}$/.test(code)) {
    const mainClass = code.charAt(0) + '00';
    return { parentCode: mainClass, level: 2 };
  }

  // Subdivisions with dot e.g., 001.43, 001.433, 001.942, 004.0151, 011.299221, 020.622598
  if (code.includes('.')) {
    const parts = code.split('.');
    const base3Digit = parts[0];
    const decimalPart = parts[1];

    // Try finding longest prefix among existing candidates in file
    let bestParent: string | null = null;
    let longestPrefixLen = 0;

    for (const otherCode of allCodesInFile) {
      if (otherCode === code) continue;
      // Is otherCode a strict prefix of code?
      if (code.startsWith(otherCode) && otherCode.length > longestPrefixLen) {
        // Also check that it's a valid structural parent (e.g. 001.4 is prefix of 001.43, 001.43 is prefix of 001.433)
        bestParent = otherCode;
        longestPrefixLen = otherCode.length;
      }
    }

    // Fallback logic if explicit prefix not found in file
    if (!bestParent) {
      if (decimalPart.length === 1 || decimalPart.length === 2) {
        bestParent = base3Digit; // e.g. 001.4 -> 001, 001.43 -> 001
      } else if (decimalPart.length === 3) {
        bestParent = `${base3Digit}.${decimalPart.slice(0, 2)}`; // e.g. 001.433 -> 001.43
        if (!allCodesInFile.includes(bestParent)) {
          bestParent = `${base3Digit}.${decimalPart.slice(0, 1)}`; // e.g. 001.4
          if (!allCodesInFile.includes(bestParent)) {
            bestParent = base3Digit;
          }
        }
      } else if (decimalPart.length >= 4) {
        // Long notations e.g. 011.299221 -> try 011.29922, 011.2992, 011.299, 011.29, 011.2, 011
        for (let len = decimalPart.length - 1; len >= 1; len--) {
          const candidate = `${base3Digit}.${decimalPart.slice(0, len)}`;
          if (allCodesInFile.includes(candidate)) {
            bestParent = candidate;
            break;
          }
        }
        if (!bestParent) {
          bestParent = base3Digit;
        }
      }
    }

    // Determine level
    let level = 3;
    if (decimalPart.length === 1 || decimalPart.length === 2) level = 3;
    else if (decimalPart.length === 3) level = 4;
    else if (decimalPart.length >= 4) level = 5;

    return { parentCode: bestParent || base3Digit, level };
  }

  return { parentCode: code.charAt(0) + '00', level: 2 };
}

function processAllFiles() {
  const rawData: Record<string, ExtractedRecord[]> = JSON.parse(
    fs.readFileSync('scripts/extracted-raw-pdf-entries.json', 'utf-8')
  );

  const fileReports: FileAnalysisReport[] = [];
  const processedStagingByFile: Record<string, ExtractedRecord[]> = {};

  let globalTotalFound = 0;
  let globalSkipped = 0;
  let globalCandidates = 0;
  let globalDeprecated = 0;
  let globalRanges = 0;
  let globalWithExplanation = 0;
  let globalUnclearParents = 0;

  for (const [pdfFileName, records] of Object.entries(rawData)) {
    const isClass000File = pdfFileName.includes('000-009');

    // Deduplicate records in file by ddcCode
    const uniqueMap = new Map<string, ExtractedRecord>();
    for (const r of records) {
      if (!uniqueMap.has(r.ddcCode)) {
        uniqueMap.set(r.ddcCode, r);
      } else {
        // Merge content blocks if duplicate found
        const existing = uniqueMap.get(r.ddcCode)!;
        existing.contentBlocks.push(...r.contentBlocks);
      }
    }

    const uniqueRecords = Array.from(uniqueMap.values());
    const allCodesInFile = uniqueRecords.map(r => r.ddcCode);

    let skippedInFile = 0;
    const candidateList: ExtractedRecord[] = [];

    for (const rec of uniqueRecords) {
      const code = rec.ddcCode;

      // Special rule B for Class 000-009:
      // Skip 000, 001, 001.01, 001.0601, 001.1, 001.2, 001.3, 001.4 or anything <= 001.4
      if (isClass000File) {
        if (EXCLUDED_000_PRE_001_4.has(code)) {
          skippedInFile++;
          continue;
        }
        // Check if code is pre-001.4 e.g. 001.01, 001.1, 001.2, 001.3, 001.4
        if (code.startsWith('000') || (code.startsWith('001') && !code.startsWith('001.43') && !code.startsWith('001.9') && !code.startsWith('001.433') && !code.startsWith('001.434'))) {
          // Check if it's strictly before 001.43
          if (code === '000' || code === '001' || code < '001.43') {
            skippedInFile++;
            continue;
          }
        }
      }

      // Determine parent & level
      const { parentCode, level } = determineParentCode(code, allCodesInFile);
      rec.parentCodeGuess = parentCode;
      rec.notationLevel = level;

      candidateList.push(rec);
    }

    // Counts for this file
    const fileTotalFound = records.length;
    const candidateNewCount = candidateList.length;
    const deprecatedCount = candidateList.filter(r => r.referenceStatus === 'deprecated').length;
    const numberRangeCount = candidateList.filter(r => r.recordType === 'number_range').length;
    const entriesWithExplanationCount = candidateList.filter(r => r.contentBlocks.some(b => b.type !== 'group_header')).length;
    const conflictsOrUnclearParentsCount = candidateList.filter(r => !r.parentCodeGuess && r.notationLevel > 1).length;

    processedStagingByFile[pdfFileName] = candidateList;

    fileReports.push({
      pdfFileName,
      totalFoundInPdf: fileTotalFound,
      existingSkippedCount: skippedInFile,
      candidateNewCount,
      deprecatedCount,
      numberRangeCount,
      entriesWithExplanationCount,
      conflictsOrUnclearParentsCount,
      sampleCandidates: candidateList.slice(0, 10).map(c => ({
        ddcCode: c.ddcCode,
        titleId: c.titleId,
        titleEn: c.titleEn,
        parentCode: c.parentCodeGuess,
        notationLevel: c.notationLevel,
        recordType: c.recordType,
        isClassifiable: c.isClassifiable,
        referenceStatus: c.referenceStatus,
        pdfPage: c.pdfPage,
        explanationCount: c.contentBlocks.length
      }))
    });

    globalTotalFound += fileTotalFound;
    globalSkipped += skippedInFile;
    globalCandidates += candidateNewCount;
    globalDeprecated += deprecatedCount;
    globalRanges += numberRangeCount;
    globalWithExplanation += entriesWithExplanationCount;
    globalUnclearParents += conflictsOrUnclearParentsCount;
  }

  const summary = {
    globalTotalFound,
    globalSkipped,
    globalCandidates,
    globalDeprecated,
    globalRanges,
    globalWithExplanation,
    globalUnclearParents,
    fileReports
  };

  fs.writeFileSync('scripts/staging-report-summary.json', JSON.stringify(summary, null, 2));
  fs.writeFileSync('scripts/processed-staging-entries.json', JSON.stringify(processedStagingByFile, null, 2));

  console.log('=== RINGKASAN STAGING SELESAI ===');
  console.log(`Total entri terekstrak dari PDF: ${globalTotalFound}`);
  console.log(`Total entri dilewati (karena sudah ada <= 001.4): ${globalSkipped}`);
  console.log(`Total calon entri baru untuk diimpor: ${globalCandidates}`);
  console.log(`Total entri deprecated ('Tidak digunakan'): ${globalDeprecated}`);
  console.log(`Total notasi rentang ('number_range'): ${globalRanges}`);
  console.log(`Total entri yang memiliki penjelasan/catatan: ${globalWithExplanation}`);
  console.log(`Total konflik/induk tidak jelas: ${globalUnclearParents}`);
}

processAllFiles();
