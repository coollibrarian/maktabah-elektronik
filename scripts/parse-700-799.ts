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
  { fileName: 'Kelas 700-709.pdf', classRange: '700-709', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_700-709_6004aab2.pdf' },
  { fileName: 'Kelas 710-719.pdf', classRange: '710-719', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_710-719_c2f65693.pdf' },
  { fileName: 'Kelas 720-729.pdf', classRange: '720-729', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_720-729_d20c7cd3.pdf' },
  { fileName: 'Kelas 730-739.pdf', classRange: '730-739', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_730-739_1404dac9.pdf' },
  { fileName: 'Kelas 740-749.pdf', classRange: '740-749', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_740-749_a70e360b.pdf' },
  { fileName: 'Kelas 750-759.pdf', classRange: '750-759', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_750-759_4a3fbac4.pdf' },
  { fileName: 'Kelas 760-769.pdf', classRange: '760-769', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_760-769_84dfb5a6.pdf' },
  { fileName: 'Kelas 770-779.pdf', classRange: '770-779', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_770-779_160513e0.pdf' },
  { fileName: 'Kelas 780-789.pdf', classRange: '780-789', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_780-789_e16928cd.pdf' },
  { fileName: 'Kelas 790-799.pdf', classRange: '790-799', mainClassCode: '700', filePath: 'public/assets/aistudio/Kelas_790-799_33c754c6.pdf' },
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
        if (lineText.includes('DDC Online Bahasa Indonesia') || lineText.includes('pustakawan.org/ddc.php') || /^\d+\/\d+\/\d+,\s+\d+:\d+\s+[AP]M/.test(lineText)) {
          continue;
        }
        pageLines.push(lineText);
      }
    }

    for (let i = 0; i < pageLines.length; i++) {
      const line = pageLines[i];

      // Match notation e.g. "700 Kesenian...", "700.1 - 700.9 Subdivisi...", "744 Tidak digunakan"
      const notationMatch = line.match(/^(7[0-9]{2}(?:\.[0-9]+)?(?:\s*[-–]\s*7[0-9]{2}(?:\.[0-9]+)?)?)(?:\s+(.*))?$/);

      // Check if this line is an instructional note rather than a new notation header
      const isInstructionalPrefix = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Tambahkah|Lebih|Contoh|Begitu|Perhatian)\b/i.test(line);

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

      // Group header check without DDC code e.g. "DDC Kelas: 700 - 709 Kesenian"
      if (/^DDC Kelas:\s*7[0-9]{2}(?:\.[0-9]+)?/i.test(line)) {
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
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 10 FILE PDF DDC 700-799 ===\n');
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

  console.log(`\nTOTAL DIEKSTRAK DARI 10 FILE: ${total} entri.`);
  console.log(`TOTAL UNHANDLED LINES: ${allUnhandled.length}`);
  if (allUnhandled.length > 0) {
    console.log(`Sample unhandled lines (first 10):`, allUnhandled.slice(0, 10));
  }
  fs.writeFileSync('scripts/extracted-raw-700-799.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('Disimpan di scripts/extracted-raw-700-799.json');
}

run().catch(console.error);
