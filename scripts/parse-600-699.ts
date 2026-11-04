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
  { fileName: 'Kelas 600-609.pdf', classRange: '600-609', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_600-609_cf45e52b.pdf' },
  { fileName: 'Kelas 610-619.pdf', classRange: '610-619', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_610-619_ed7d286c.pdf' },
  { fileName: 'Kelas 620-629.pdf', classRange: '620-629', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_620-629_a5ef96c3.pdf' },
  { fileName: 'Kelas 630-639.pdf', classRange: '630-639', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_630-639_ac61c6c5.pdf' },
  { fileName: 'Kelas 640-649.pdf', classRange: '640-649', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_640-649_674c3dfd.pdf' },
  { fileName: 'Kelas 650-659.pdf', classRange: '650-659', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_650-659_770e573f.pdf' },
  { fileName: 'Kelas 660-669.pdf', classRange: '660-669', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_660-669_34fd9918.pdf' },
  { fileName: 'Kelas 670-679.pdf', classRange: '670-679', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_670-679_598f60fc.pdf' },
  { fileName: 'Kelas 680-689.pdf', classRange: '680-689', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_680-689_70cc4ae9.pdf' },
  { fileName: 'Kelas 690-699.pdf', classRange: '690-699', mainClassCode: '600', filePath: 'public/assets/aistudio/Kelas_690-699_ceb25742.pdf' },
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

      // Match notation e.g. "600 Teknologi...", "601 - 609 Subdivisi...", "610 Ilmu Kedokteran...", "612.014 Fisiologi..."
      const notationMatch = line.match(/^(6[0-9]{2}(?:\.[0-9]+)?(?:\s*[-–]\s*6[0-9]{2}(?:\.[0-9]+)?)?)\s+(.*)/);

      // Check if this line is an instructional note rather than a new notation header
      const isInstructionalPrefix = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Lebih|Contoh|Begitu|Perhatian)\b/i.test(line);

      if (notationMatch && !isInstructionalPrefix) {
        const ddcCode = notationMatch[1].replace(/\s+/g, ' ').replace('–', '-').trim();
        const rawTitle = notationMatch[2].trim();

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

      // Group header check without DDC code e.g. "DDC Kelas: 600 - 609 Teknologi"
      if (/^DDC Kelas:\s*6[0-9]{2}(?:\.[0-9]+)?/i.test(line)) {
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
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 10 FILE PDF DDC 600-699 ===\n');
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
  fs.writeFileSync('scripts/extracted-raw-600-699.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('Disimpan di scripts/extracted-raw-600-699.json');
}

run().catch(console.error);
