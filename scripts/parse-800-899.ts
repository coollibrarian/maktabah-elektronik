import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

interface PdfFileDef {
  fileName: string;
  classRange: string;
  mainClassCode: string;
  filePath: string;
}

const pdfFiles: PdfFileDef[] = [
  { fileName: 'Kelas 800-809.pdf', classRange: '800-809', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_800-809_ffb74696.pdf' },
  { fileName: 'Kelas 810-819.pdf', classRange: '810-819', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_810-819_0160b832.pdf' },
  { fileName: 'Kelas 820-829.pdf', classRange: '820-829', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_820-829_d212e1e2.pdf' },
  { fileName: 'Kelas 830-839.pdf', classRange: '830-839', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_830-839_2e064d2b.pdf' },
  { fileName: 'Kelas 840-849.pdf', classRange: '840-849', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_840-849_b835728c.pdf' },
  { fileName: 'Kelas 850-859.pdf', classRange: '850-859', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_850-859_bf8ab3c7.pdf' },
  { fileName: 'Kelas 860-869.pdf', classRange: '860-869', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_860-869_d422bf95.pdf' },
  { fileName: 'Kelas 870-879.pdf', classRange: '870-879', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_870-879_7fac8e74.pdf' },
  { fileName: 'Kelas 880-889.pdf', classRange: '880-889', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_880-889_4f8d80ff.pdf' },
  { fileName: 'Kelas 890-899.pdf', classRange: '890-899', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_890-899_aee0a758.pdf' },
  { fileName: 'Kelas 899.221.pdf', classRange: '899.221', mainClassCode: '800', filePath: 'public/assets/aistudio/Kelas_899.221_54e42c16.pdf' },
];

export interface ExtractedBlock {
  type: 'scope_note' | 'inclusion_note' | 'exclusion_note' | 'example' | 'see_also' | 'note' | 'group_header';
  text: string;
}

export interface ExtractedRecord {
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

async function parsePdf(fileDef: PdfFileDef): Promise<{ records: ExtractedRecord[]; unhandledLines: string[] }> {
  const absolutePath = path.join(process.cwd(), fileDef.filePath);
  const data = new Uint8Array(fs.readFileSync(absolutePath));
  const doc = await pdfjsLib.getDocument({ data }).promise;

  const records: ExtractedRecord[] = [];
  const unhandledLines: string[] = [];
  let currentGroupHeader = '';
  let currentRecord: ExtractedRecord | null = null;

  for (let pageNum = 1; pageNum <= doc.numPages; pageNum++) {
    const page = await doc.getPage(pageNum);
    const textContent = await page.getTextContent();
    const items = textContent.items as any[];

    // Group items by line (y-coordinate)
    const lineMap = new Map<number, any[]>();
    for (const item of items) {
      if (!item.str || !item.str.trim()) continue;
      const y = Math.round(item.transform[5]);
      let foundY = y;
      for (const existingY of lineMap.keys()) {
        if (Math.abs(existingY - y) <= 3) {
          foundY = existingY;
          break;
        }
      }
      const list = lineMap.get(foundY) || [];
      list.push(item);
      lineMap.set(foundY, list);
    }

    const sortedY = Array.from(lineMap.keys()).sort((a, b) => b - a);

    const pageLines: string[] = [];
    for (const y of sortedY) {
      const lineItems = lineMap.get(y) || [];
      lineItems.sort((a, b) => a.transform[4] - b.transform[4]);
      const lineText = lineItems.map((it: any) => it.str).join(' ').replace(/\s+/g, ' ').trim();
      if (lineText) {
        if (
          lineText.includes('DDC Online Bahasa Indonesia') ||
          lineText.includes('pustakawan.org/ddc.php') ||
          /^\d+\/\d+\/\d+,\s+\d+:\d+\s+[AP]M/.test(lineText)
        ) {
          continue;
        }
        pageLines.push(lineText);
      }
    }

    for (let i = 0; i < pageLines.length; i++) {
      const line = pageLines[i];

      // Match notation e.g. "800 Kesusastraan...", "801 - 807 Subdivisi...", "804 Tidak Digunakan", "899.221 Kesusastraan Indonesia"
      const notationMatch = line.match(/^(8[0-9]{2}(?:\.[0-9]+)?(?:\s*[-–]\s*8[0-9]{2}(?:\.[0-9]+)?)?)(?:\s+(.*))?$/);

      // Check if this line is an instructional note rather than a new notation header
      const isInstructionalPrefix = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Tambahkah|Lebih|Contoh|Begitu|Perhatian|Penting)\b/i.test(line);

      if (notationMatch && !isInstructionalPrefix) {
        const ddcCode = notationMatch[1].replace(/\s+/g, ' ').replace('–', '-').trim();
        const rawTitle = (notationMatch[2] || '').trim();

        if (currentRecord) {
          records.push(currentRecord);
          currentRecord = null;
        }

        let titleEn: string | null = null;
        let titleId = rawTitle;

        if (rawTitle.includes('/')) {
          const parts = rawTitle.split('/');
          titleEn = parts[0].trim();
          titleId = parts.slice(1).join('/').trim();
        }

        const isRange = ddcCode.includes('-');
        const isDeprecated = /tidak\s+digunakan/i.test(rawTitle) || /unassigned/i.test(rawTitle) || !titleId || titleId.trim() === '';

        const recordType: ExtractedRecord['recordType'] = isRange ? 'number_range' : 'single_notation';
        const isClassifiable = !isRange && !isDeprecated;
        const referenceStatus: ExtractedRecord['referenceStatus'] = isDeprecated ? 'deprecated' : 'verified';

        currentRecord = {
          ddcCode,
          rawLine: line,
          titleId: titleId || rawTitle,
          titleEn,
          pdfFileName: fileDef.fileName,
          pdfPage: pageNum,
          recordType,
          isClassifiable,
          referenceStatus,
          contentBlocks: [],
          parentCodeGuess: null,
          notationLevel: 1
        };

        if (currentGroupHeader) {
          currentRecord.contentBlocks.push({
            type: 'group_header',
            text: currentGroupHeader
          });
        }
        continue;
      }

      // Group header check without DDC code e.g. "DDC Kelas: 800 - 809 Kesusastraan dan Retorika"
      if (/^DDC Kelas:\s*8[0-9]{2}(?:\.[0-9]+)?/i.test(line)) {
        continue;
      }

      // If it looks like a major section heading without code
      if (!currentRecord && line.length < 80 && !isInstructionalPrefix) {
        currentGroupHeader = line;
        continue;
      }

      if (currentRecord) {
        if (/^Kelaskan di sini\b/i.test(line) || /^Kelaskan\b/i.test(line)) {
          currentRecord.contentBlocks.push({ type: 'scope_note', text: line });
        } else if (/^Termasuk\b/i.test(line)) {
          currentRecord.contentBlocks.push({ type: 'inclusion_note', text: line });
        } else if (/^Jangan gunakan\b/i.test(line) || /^Jangan digunakan\b/i.test(line) || /^Jangan\b/i.test(line)) {
          currentRecord.contentBlocks.push({ type: 'exclusion_note', text: line });
        } else if (/^Lihat juga\b/i.test(line)) {
          currentRecord.contentBlocks.push({ type: 'see_also', text: line });
        } else if (/^Contoh:\b/i.test(line) || /^Contoh\b/i.test(line)) {
          currentRecord.contentBlocks.push({ type: 'example', text: line });
        } else {
          currentRecord.contentBlocks.push({ type: 'note', text: line });
        }
      } else {
        unhandledLines.push(`[${fileDef.fileName} p.${pageNum}] ${line}`);
      }
    }
  }

  if (currentRecord) {
    records.push(currentRecord);
  }

  return { records, unhandledLines };
}

async function run() {
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 11 FILE PDF DDC 800-899 ===\n');
  const allRecordsByFile: Record<string, ExtractedRecord[]> = {};
  let total = 0;
  const allUnhandled: string[] = [];

  for (const pdfDef of pdfFiles) {
    console.log(`Menganalisis ${pdfDef.fileName}...`);
    const { records: recs, unhandledLines } = await parsePdf(pdfDef);
    allRecordsByFile[pdfDef.fileName] = recs;
    total += recs.length;
    allUnhandled.push(...unhandledLines);
    console.log(`  -> ${recs.length} entri terekstrak dari ${pdfDef.fileName}`);
  }

  console.log(`\nTOTAL DIEKSTRAK DARI 11 FILE: ${total} entri.`);
  console.log(`TOTAL UNHANDLED LINES: ${allUnhandled.length}`);
  if (allUnhandled.length > 0) {
    console.log(`Sample unhandled lines (first 10):`, allUnhandled.slice(0, 10));
  }
  fs.writeFileSync('scripts/extracted-raw-800-899.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('Disimpan di scripts/extracted-raw-800-899.json');
}

run().catch(console.error);
