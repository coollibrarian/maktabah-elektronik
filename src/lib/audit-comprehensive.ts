import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

interface NotationItem {
  code: string;
  cleanCode: string;
  title: string;
  notes?: string;
  level: number;
  pdfPage: number;
  wordPage: number;
  markerType: 'header' | 'bullet_dot' | 'bullet_circle' | 'bullet_square' | 'text';
  categoryType: 'main_class' | 'division' | 'section' | 'subdivision' | 'range' | 'islam_2x';
  authorityScope: 'oclc_standard' | 'national_adaptation' | 'kemenag_2x';
}

async function runComprehensiveAudit() {
  const filePath = path.join(process.cwd(), 'archive/aistudio_source_docs/DDC_000-900_Ekstraksi_Teks_9d64618f.pdf');
  const data = new Uint8Array(fs.readFileSync(filePath));
  const doc = await pdfjsLib.getDocument({ data }).promise;

  let currentPdfPage = 1;
  const allNotations: NotationItem[] = [];
  const rawAnomalies: { description: string; pdfPage: number; wordPage: number; context: string }[] = [];
  const pdfPageTracking: Set<number> = new Set();

  for (let pageNum = 1; pageNum <= doc.numPages; pageNum++) {
    const page = await doc.getPage(pageNum);
    const textContent = await page.getTextContent();
    const items = textContent.items as any[];

    // Reconstruct lines preserving positions
    const lines: string[] = [];
    let curLine = '';
    let lastY: number | null = null;

    for (const item of items) {
      const str = item.str;
      if (str.trim().length === 0) {
        curLine += ' ';
        continue;
      }
      const y = Math.round(item.transform[5]);
      if (lastY !== null && Math.abs(y - lastY) > 4) {
        if (curLine.trim()) lines.push(curLine.trim());
        curLine = str;
      } else {
        curLine += (curLine ? ' ' : '') + str;
      }
      lastY = y;
    }
    if (curLine.trim()) lines.push(curLine.trim());

    for (const line of lines) {
      // 1. Check for PDF page marker: —   SUMBER PDF HALAMAN (\d+)   —
      const markerMatch = line.match(/[—–-]\s*SUMBER PDF HALAMAN\s+(\d+)\s*[—–-]/i);
      if (markerMatch) {
        currentPdfPage = parseInt(markerMatch[1], 10);
        pdfPageTracking.add(currentPdfPage);
      }

      // 2. Check for explicit anomaly notes in text
      if (line.includes('Catatan:') || line.includes('terlewati') || line.includes('Nomor opsional:') || line.includes('Jangan digunakan')) {
        rawAnomalies.push({
          description: line,
          pdfPage: currentPdfPage,
          wordPage: pageNum,
          context: line
        });
      }

      // Skip headers / footers
      if (line.startsWith('MAKtabah ELEKTRONIK') || line.startsWith('Ekstraksi dari PDF pengguna') || line.match(/^[—–-]\s*SUMBER PDF HALAMAN/)) {
        continue;
      }

      // 3. Match Notation patterns
      // Patterns:
      // •   000   Ilmu Komputer, Informasi, Karya Umum
      // o   004.0151   Prinsip Matematika dalam Ilmu Komputer
      // ▪   005.101   Filsafat dan Teori Pemrograman Komputer
      // 000 Ilmu Komputer, Informasi, Karya Umum (heading without bullet)
      // •   004.01   - 004.09 Subdivisi Standar...
      // •   2X1.11   Rasm Utsmani
      // •   499.221 1   Sistem Tulisan...

      const bulletMatch = line.match(/^([•o▪])\s+([0-9]{3}(?:\.[0-9]+(?:\s+[0-9]+)*)?|[0-9]{3}\s*[-–]\s*[0-9]{3}|2X[0-9]*(?:\.[0-9]+)?)\s+(.*)/i);
      const headingMatch = line.match(/^([0-9]{3}|2X[0-9]*)\s+([A-Z].*)/);

      let matchedCode: string | null = null;
      let matchedTitle: string | null = null;
      let markerType: NotationItem['markerType'] = 'text';

      if (bulletMatch) {
        markerType = bulletMatch[1] === '•' ? 'bullet_dot' : bulletMatch[1] === 'o' ? 'bullet_circle' : 'bullet_square';
        matchedCode = bulletMatch[2].trim();
        matchedTitle = bulletMatch[3].trim();
      } else if (headingMatch && !line.startsWith('Kelas ') && !line.startsWith('DDC Kelas:')) {
        markerType = 'header';
        matchedCode = headingMatch[1].trim();
        matchedTitle = headingMatch[2].trim();
      }

      if (matchedCode && matchedTitle) {
        // Clean code (e.g. "499.221 1" -> "499.2211" or standard format "499.221 1")
        const cleanCode = matchedCode.replace(/\s+/g, '');
        
        let categoryType: NotationItem['categoryType'] = 'subdivision';
        let level = 4;

        if (cleanCode.startsWith('2X')) {
          categoryType = 'islam_2x';
          level = cleanCode.length === 2 ? 1 : cleanCode.length === 3 ? 2 : 3 + (cleanCode.includes('.') ? cleanCode.split('.')[1].length : 0);
        } else if (cleanCode.includes('-') || cleanCode.includes('–')) {
          categoryType = 'range';
          level = 3;
        } else if (cleanCode.length === 3) {
          if (cleanCode.endsWith('00')) {
            categoryType = 'main_class';
            level = 1;
          } else if (cleanCode.endsWith('0')) {
            categoryType = 'division';
            level = 2;
          } else {
            categoryType = 'section';
            level = 3;
          }
        } else if (cleanCode.includes('.')) {
          categoryType = 'subdivision';
          const decimalPart = cleanCode.split('.')[1];
          level = 3 + decimalPart.length;
        }

        // Determine authority scope
        let authorityScope: NotationItem['authorityScope'] = 'oclc_standard';
        if (cleanCode.startsWith('2X')) {
          authorityScope = 'kemenag_2x';
        } else if (currentPdfPage >= 79 && currentPdfPage <= 84 && cleanCode.startsWith('297')) {
          // Adaptasi Perpusnas RI / SKB Menag & Mendikbud
          authorityScope = 'national_adaptation';
        } else if (
          cleanCode.includes('598') || // Notasi wilayah Indonesia di berbagai kelas
          cleanCode.startsWith('899.221') || // Sastra Indonesia
          cleanCode.startsWith('499.221') || // Bahasa Indonesia
          cleanCode.startsWith('499.222') || // Bahasa Daerah
          cleanCode.startsWith('410') && matchedTitle.includes('Bahasa Indonesia') // Opsi lokal 410
        ) {
          authorityScope = 'national_adaptation';
        }

        allNotations.push({
          code: matchedCode,
          cleanCode,
          title: matchedTitle,
          level,
          pdfPage: currentPdfPage,
          wordPage: pageNum,
          markerType,
          categoryType,
          authorityScope
        });
      }
    }
  }

  // Analyze Results
  const totalEntries = allNotations.length;
  const uniqueCleanCodes = new Map<string, NotationItem[]>();

  for (const n of allNotations) {
    const list = uniqueCleanCodes.get(n.cleanCode) || [];
    list.push(n);
    uniqueCleanCodes.set(n.cleanCode, list);
  }

  const duplicates = Array.from(uniqueCleanCodes.entries())
    .filter(([_, list]) => list.length > 1)
    .map(([code, list]) => ({
      code,
      count: list.length,
      occurrences: list.map(x => ({ pdfPage: x.pdfPage, wordPage: x.wordPage, title: x.title, scope: x.authorityScope }))
    }));

  // Group by Main Class
  const classBreakdown: Record<string, { count: number; unique: number; minPage: number; maxPage: number }> = {};
  const mainClassesList = ['000', '100', '200', '300', '400', '500', '600', '700', '800', '900', '2X'];

  for (const mc of mainClassesList) {
    classBreakdown[mc] = { count: 0, unique: 0, minPage: 999, maxPage: 0 };
  }

  for (const n of allNotations) {
    let key = 'Lainnya';
    if (n.cleanCode.startsWith('2X')) {
      key = '2X';
    } else {
      key = n.cleanCode[0] + '00';
    }
    if (classBreakdown[key]) {
      classBreakdown[key].count++;
      classBreakdown[key].minPage = Math.min(classBreakdown[key].minPage, n.pdfPage);
      classBreakdown[key].maxPage = Math.max(classBreakdown[key].maxPage, n.pdfPage);
    }
  }

  for (const [code, list] of uniqueCleanCodes.entries()) {
    let key = code.startsWith('2X') ? '2X' : code[0] + '00';
    if (classBreakdown[key]) {
      classBreakdown[key].unique++;
    }
  }

  // Hierarchy levels
  const levelCounts: Record<string, number> = {
    'Level 1 (Main Classes 000-900 / 2X0)': 0,
    'Level 2 (Divisions 010, 020, ..., 2X1)': 0,
    'Level 3 (Sections 001, 002, ..., 2X1.1)': 0,
    'Level 4+ (Subdivisions desimal)': 0,
    'Rentang / Spans (misal 012-019)': 0
  };

  for (const [code, list] of uniqueCleanCodes.entries()) {
    const item = list[0];
    if (item.categoryType === 'range') {
      levelCounts['Rentang / Spans (misal 012-019)']++;
    } else if (item.level === 1) {
      levelCounts['Level 1 (Main Classes 000-900 / 2X0)']++;
    } else if (item.level === 2) {
      levelCounts['Level 2 (Divisions 010, 020, ..., 2X1)']++;
    } else if (item.level === 3) {
      levelCounts['Level 3 (Sections 001, 002, ..., 2X1.1)']++;
    } else {
      levelCounts['Level 4+ (Subdivisions desimal)']++;
    }
  }

  // Check Missing Parents (Orphans)
  // For each notation, does its logical parent exist in the set?
  const missingParents: { childCode: string; expectedParent: string; title: string; pdfPage: number }[] = [];
  for (const [code, list] of uniqueCleanCodes.entries()) {
    if (code.includes('-') || code.includes('–')) continue;
    if (code.length === 3 && code.endsWith('00')) continue; // Root classes
    if (code === '2X0' || code === '2X') continue;

    let parentCode = '';
    if (code.startsWith('2X')) {
      if (code.includes('.')) {
        const parts = code.split('.');
        const dec = parts[1];
        if (dec.length > 1) {
          parentCode = parts[0] + '.' + dec.slice(0, -1);
        } else {
          parentCode = parts[0];
        }
      } else if (code.length === 3) {
        parentCode = '2X0';
      }
    } else if (code.includes('.')) {
      const parts = code.split('.');
      const dec = parts[1];
      if (dec.length > 1) {
        parentCode = parts[0] + '.' + dec.slice(0, -1);
      } else {
        parentCode = parts[0];
      }
    } else if (code.length === 3) {
      if (code.endsWith('0')) {
        parentCode = code[0] + '00';
      } else {
        parentCode = code.slice(0, 2) + '0';
      }
    }

    if (parentCode && !uniqueCleanCodes.has(parentCode)) {
      missingParents.push({
        childCode: code,
        expectedParent: parentCode,
        title: list[0].title,
        pdfPage: list[0].pdfPage
      });
    }
  }

  // Missing divisions / unused numbers mentioned in document
  const unusedNumbers = allNotations.filter(n => 
    n.title.toLowerCase().includes('tidak digunakan') || 
    n.title.toLowerCase().includes('dikosongkan')
  );

  const reportData = {
    summary: {
      totalWordPages: doc.numPages,
      totalPdfPagesTracked: Math.max(...Array.from(pdfPageTracking)),
      totalRawNotationsFound: totalEntries,
      totalUniqueCodes: uniqueCleanCodes.size,
      totalDuplicateCodes: duplicates.length,
      totalMissingParents: missingParents.length,
      totalUnusedExplicitlyMarked: unusedNumbers.length
    },
    classBreakdown,
    levelCounts,
    duplicatesSample: duplicates.slice(0, 30),
    missingParentsSample: missingParents.slice(0, 30),
    unusedSample: unusedNumbers.slice(0, 20),
    rawAnomaliesSample: rawAnomalies.slice(0, 30)
  };

  fs.writeFileSync('audit-comprehensive-report.json', JSON.stringify(reportData, null, 2));
  console.log('Audit komprehensif selesai. Ringkasan:', reportData.summary);
}

runComprehensiveAudit().catch(console.error);
