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
  { fileName: 'Kelas 900-909.pdf', classRange: '900-909', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_900-909_e3c76b38.pdf' },
  { fileName: 'Kelas 910-919.pdf', classRange: '910-919', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_910-919_a3c933a6.pdf' },
  { fileName: 'Kelas 912.598.pdf', classRange: '912.598', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_912.598_9a25db38.pdf' },
  { fileName: 'Kelas 915.98.pdf', classRange: '915.98', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_915.98_79a0fc28.pdf' },
  { fileName: 'Kelas 920-929.pdf', classRange: '920-929', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_920-929_d1b82ea4.pdf' },
  { fileName: 'Kelas 930-939.pdf', classRange: '930-939', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_930-939_24e58ade.pdf' },
  { fileName: 'Kelas 940-949.pdf', classRange: '940-949', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_940-949_02bc5294.pdf' },
  { fileName: 'Kelas 950-959.pdf', classRange: '950-959', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_950-959_709640bf.pdf' },
  { fileName: 'Kelas 959.8.pdf', classRange: '959.8', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_959.8_d0729122.pdf' },
  { fileName: 'Kelas 960-969.pdf', classRange: '960-969', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_960-969_d9452757.pdf' },
  { fileName: 'Kelas 970-979.pdf', classRange: '970-979', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_970-979_5f599dff.pdf' },
  { fileName: 'Kelas 980-989.pdf', classRange: '980-989', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_980-989_44d749e4.pdf' },
  { fileName: 'Kelas 990-999.pdf', classRange: '990-999', mainClassCode: '900', filePath: 'public/assets/aistudio/Kelas_990-999_980e53ba.pdf' },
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

      // Match notation e.g. "900 Ilmu Sejarah...", "901 - 909 Subdivisi...", "912.5981112 Peta Banda Aceh", "959.8 Sejarah Indonesia"
      const notationMatch = line.match(/^(9[0-9]{2}(?:\.[0-9]+)?(?:\s*[-–]\s*9[0-9]{2}(?:\.[0-9]+)?)?)(?:\s+(.*))?$/);

      // Check if this line is an instructional note rather than a new notation header
      const isInstructionalPrefix = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Tambahkah|Lebih|Contoh|Begitu|Perhatian|Penting|Keterangan|Penambahan|Karya|Majalah)\b/i.test(line);

      if (notationMatch && !isInstructionalPrefix) {
        const ddcCode = notationMatch[1].replace(/\s+/g, ' ').replace('–', '-').trim();
        const rawTitle = (notationMatch[2] || '').trim();

        // Check if rawTitle is actually a wrapped note starting with instructional phrasing
        const isNoteContinuation = /^(?:Jangan|Kelaskan|Termasuk|Lihat juga|Nomor opsional|Berdasarkan|Tambahkan|Tambahkah|Lebih|Contoh|Begitu|Perhatian|Penting|Keterangan|Penambahan|tempat wisata|pariwisata)\b/i.test(rawTitle);
        if (isNoteContinuation) {
          if (currentRecord) {
            if (/^Jangan/i.test(rawTitle)) {
              currentRecord.contentBlocks.push({ type: 'exclusion_note', text: line });
            } else {
              currentRecord.contentBlocks.push({ type: 'note', text: line });
            }
          } else {
            unhandledLines.push(`[${fileDef.fileName} p.${pageNum}] ${line}`);
          }
          continue;
        }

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

      // Group header check without DDC code e.g. "DDC Kelas: 900 - 909 Sejarah Umum"
      if (/^DDC Kelas:\s*9[0-9]{2}(?:\.[0-9]+)?/i.test(line)) {
        continue;
      }

      // If it looks like a section heading without code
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
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 13 FILE PDF DDC 900-999 ===\n');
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

  console.log(`\nTOTAL DIEKSTRAK DARI 13 FILE: ${total} entri.`);
  console.log(`TOTAL UNHANDLED LINES: ${allUnhandled.length}`);
  if (allUnhandled.length > 0) {
    console.log(`Sample unhandled lines (first 10):`, allUnhandled.slice(0, 10));
  }
  fs.writeFileSync('scripts/extracted-raw-900-999.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('Disimpan di scripts/extracted-raw-900-999.json');
}

run().catch(console.error);
