import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

interface ExtractedEntry {
  rawLine: string;
  code: string;
  title: string;
  notes?: string;
  pdfPage: number;
  wordPage: number;
  type: 'main_class' | 'division' | 'section' | 'subdivision' | 'range' | 'islam_2x' | 'other';
  authorityGuess: 'oclc_standard' | 'national_adaptation' | 'kemenag_2x' | 'ambiguous';
}

async function analyzeFullPdf() {
  const filePath = path.join(process.cwd(), 'archive/aistudio_source_docs/DDC_000-900_Ekstraksi_Teks_9d64618f.pdf');
  const data = new Uint8Array(fs.readFileSync(filePath));
  const doc = await pdfjsLib.getDocument({ data }).promise;

  console.log(`Membaca total ${doc.numPages} halaman dokumen...`);

  let currentPdfPage = 1;
  const entries: ExtractedEntry[] = [];
  const pageTexts: { wordPage: number; pdfPage: number; lines: string[] }[] = [];
  const rangeHeadings: { text: string; wordPage: number; pdfPage: number }[] = [];
  const notesFound: { note: string; wordPage: number; pdfPage: number }[] = [];

  for (let pageNum = 1; pageNum <= doc.numPages; pageNum++) {
    const page = await doc.getPage(pageNum);
    const textContent = await page.getTextContent();
    
    // Group text items by y-coordinate or line
    const items = textContent.items as any[];
    // Join items with whitespace
    const fullText = items.map(it => it.str).join(' ');
    
    // Check for source PDF page marker: — SUMBER PDF HALAMAN X —
    const lines = fullText.split(/(?=— SUMBER PDF HALAMAN \d+ —)/g);
    
    // Better line splitting: reconstruct lines based on bullet points and markers
    // Let's do a more structured extraction
    const rawLines: string[] = [];
    let curLine = '';
    let lastY: number | null = null;

    for (const item of items) {
      const str = item.str;
      if (str.trim().length === 0) {
        curLine += ' ';
        continue;
      }
      
      const y = Math.round(item.transform[5]);
      if (lastY !== null && Math.abs(y - lastY) > 5) {
        if (curLine.trim()) rawLines.push(curLine.trim());
        curLine = str;
      } else {
        curLine += (curLine ? ' ' : '') + str;
      }
      lastY = y;
    }
    if (curLine.trim()) rawLines.push(curLine.trim());

    // Process raw lines for this word page
    for (const line of rawLines) {
      // Check marker
      const markerMatch = line.match(/— SUMBER PDF HALAMAN (\d+) —/i);
      if (markerMatch) {
        currentPdfPage = parseInt(markerMatch[1], 10);
      }

      // Check DDC Classes banner
      if (/^DDC Kelas:\s*([0-9X\s–-]+)/i.test(line) || /^Kelas\s+([0-9X\s–-]+):/i.test(line)) {
        rangeHeadings.push({ text: line, wordPage: pageNum, pdfPage: currentPdfPage });
      }

      // Check bullet / numbered notations:
      // Patterns:
      // • 001 Pengetahuan, Ilmu Pengetahuan
      // o 004.0151 Prinsip Matematika
      // ▪ 005.101 Filsafat dan Teori
      // 000 Ilmu Komputer, Informasi, Karya Umum
      // 2X1.11 Rasm Utsmani
      // 499.221 1 Sistem Tulisan...
      
      // Let's test notation regex
      const notationRegex = /(?:[•o▪]\s*)?([0-9]{3}(?:\.[0-9]+(?:\s+[0-9]+)*)?|[0-9]{3}\s*[-–]\s*[0-9]{3}|2X[0-9]?(?:\.[0-9]+)?)\s+(.*)/i;
      const match = line.match(notationRegex);

      if (match) {
        let code = match[1].trim();
        let rest = match[2].trim();

        // Standardize code: if it's "499.221 1", clean spaces inside code
        // Keep note of raw representation
        const normalizedCode = code.replace(/\s+/g, ' ');

        // Discard if code is just pure number in sentence (like years 1945)
        // DDC notation is usually 000-999 or 2X...
        const isDdcCode = /^([0-9]{3}(\.[0-9]+(\s+[0-9]+)*)?|[0-9]{3}\s*[-–]\s*[0-9]{3}|2X[0-9]*(\.[0-9]+)?)$/.test(code);
        
        if (isDdcCode && rest.length > 0 && !line.startsWith('Ekstraksi dari PDF')) {
          let type: ExtractedEntry['type'] = 'other';
          if (code.startsWith('2X')) {
            type = 'islam_2x';
          } else if (code.includes('-') || code.includes('–')) {
            type = 'range';
          } else if (code.length === 3 && code.endsWith('00')) {
            type = 'main_class';
          } else if (code.length === 3 && code.endsWith('0')) {
            type = 'division';
          } else if (code.length === 3) {
            type = 'section';
          } else if (code.includes('.')) {
            type = 'subdivision';
          }

          let authGuess: ExtractedEntry['authorityGuess'] = 'oclc_standard';
          if (code.startsWith('2X')) {
            authGuess = 'kemenag_2x';
          } else if (currentPdfPage >= 79 && currentPdfPage <= 84 && code.startsWith('297')) {
            authGuess = 'national_adaptation'; // Adaptasi Perpusnas RI / SKB Menag
          } else if (code.startsWith('011.299221') || code.startsWith('020.622598') || code.startsWith('025.29598') || code.startsWith('027.5598') || code.startsWith('039.99221') || code.startsWith('059.99221') || code.startsWith('068.598') || code.startsWith('079.598') || code.startsWith('089.99221') || code.startsWith('091.598') || code.startsWith('199.598') || code.startsWith('200.9598') || code.startsWith('304.8598') || code.startsWith('305.899221') || code.startsWith('315.98') || code.startsWith('320.4598') || code.startsWith('320.9598') || code.startsWith('324.2598') || code.startsWith('324.9598') || code.startsWith('327.598') || code.startsWith('328.598') || code.startsWith('330.9598') || code.startsWith('337.598') || code.startsWith('338.9598') || code.startsWith('349.598') || code.startsWith('351.598') || code.startsWith('361.9598') || code.startsWith('369.4598') || code.startsWith('370.9598') || code.startsWith('378.598') || code.startsWith('379.598') || code.startsWith('390.09598') || code.startsWith('398.09598') || code.startsWith('409.598') || code.startsWith('419.598') || code.startsWith('499.22') || code.startsWith('508.598') || code.startsWith('509.598') || code.startsWith('555.98') || code.startsWith('560.9598') || code.startsWith('590.9598') || code.startsWith('606.0598') || code.startsWith('608.7598') || code.startsWith('609.598') || code.startsWith('630.9598') || code.startsWith('641.59598') || code.startsWith('708.9598') || code.startsWith('709.598') || code.startsWith('720.9598') || code.startsWith('730.9598') || code.startsWith('759.9598') || code.startsWith('769.569') || code.startsWith('899.221') || code.startsWith('912.598') || code.startsWith('915.98') || code.startsWith('940.5318') || code.startsWith('959.8')) {
            authGuess = 'national_adaptation';
          }

          entries.push({
            rawLine: line,
            code: normalizedCode,
            title: rest,
            pdfPage: currentPdfPage,
            wordPage: pageNum,
            type,
            authorityGuess: authGuess
          });
        }
      }
    }
  }

  console.log(`\n=== HASIL AUDIT DOKUMEN DDC 000-900 (TOTAL ${doc.numPages} HALAMAN WORD / ${currentPdfPage} HALAMAN PDF) ===`);
  console.log(`Total baris notasi terekstrak: ${entries.length}`);

  // Unique codes
  const codeCountMap = new Map<string, ExtractedEntry[]>();
  for (const e of entries) {
    const list = codeCountMap.get(e.code) || [];
    list.push(e);
    codeCountMap.set(e.code, list);
  }

  console.log(`Total notasi unik: ${codeCountMap.size}`);

  // Duplikat
  const duplicates: { code: string; count: number; occurrences: { pdfPage: number; title: string }[] }[] = [];
  for (const [code, list] of codeCountMap.entries()) {
    if (list.length > 1) {
      duplicates.push({
        code,
        count: list.length,
        occurrences: list.map(item => ({ pdfPage: item.pdfPage, title: item.title }))
      });
    }
  }

  console.log(`Jumlah notasi yang muncul lebih dari sekali (duplikat): ${duplicates.length}`);

  // Distribusi per kelas utama
  const classDist: Record<string, number> = {
    '000': 0, '100': 0, '200': 0, '300': 0, '400': 0, 
    '500': 0, '600': 0, '700': 0, '800': 0, '900': 0,
    '2X': 0, 'Lainnya': 0
  };

  for (const [code] of codeCountMap.entries()) {
    if (code.startsWith('2X')) {
      classDist['2X']++;
    } else {
      const firstDigit = code.charAt(0);
      const mainClassKey = firstDigit + '00';
      if (classDist[mainClassKey] !== undefined) {
        classDist[mainClassKey]++;
      } else {
        classDist['Lainnya']++;
      }
    }
  }

  console.log('\nDistribusi Notasi Unik per Kelas Utama:');
  console.table(classDist);

  // Breakdown by Type
  const typeDist: Record<string, number> = {
    main_class: 0,
    division: 0,
    section: 0,
    subdivision: 0,
    range: 0,
    islam_2x: 0,
    other: 0
  };
  for (const [code, list] of codeCountMap.entries()) {
    typeDist[list[0].type]++;
  }
  console.log('\nDistribusi Berdasarkan Tingkat Hierarki:');
  console.table(typeDist);

  // Output summary to json file for deep review
  const auditResult = {
    totalPagesWord: doc.numPages,
    maxPdfPageSeen: currentPdfPage,
    totalRawEntries: entries.length,
    totalUniqueCodes: codeCountMap.size,
    duplicateCount: duplicates.length,
    duplicatesSample: duplicates.slice(0, 50),
    classDistribution: classDist,
    typeDistribution: typeDist,
    rangeHeadingsSample: rangeHeadings.slice(0, 30)
  };

  fs.writeFileSync(path.join(process.cwd(), 'audit-ddc-raw-summary.json'), JSON.stringify(auditResult, null, 2));
  console.log('\nAudit summary tersimpan di audit-ddc-raw-summary.json');
}

analyzeFullPdf().catch(console.error);
