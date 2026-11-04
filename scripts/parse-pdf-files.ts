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
  { fileName: 'Kelas 000-009.pdf', classRange: '000-009', mainClassCode: '000', filePath: 'public/assets/aistudio/Kelas_000-009_40f23fd7.pdf' },
  { fileName: 'Kelas 010-019.pdf', classRange: '010-019', mainClassCode: '010', filePath: 'public/assets/aistudio/Kelas_010-019_4de1bdc4.pdf' },
  { fileName: 'Kelas 020-029.pdf', classRange: '020-029', mainClassCode: '020', filePath: 'public/assets/aistudio/Kelas_020-029_5daff8ce.pdf' },
  { fileName: 'Kelas 030-039.pdf', classRange: '030-039', mainClassCode: '030', filePath: 'public/assets/aistudio/Kelas_030-039_8f51ae73.pdf' },
  { fileName: 'Kelas 050-059.pdf', classRange: '050-059', mainClassCode: '050', filePath: 'public/assets/aistudio/Kelas_050-059_792d0750.pdf' },
  { fileName: 'Kelas 060-069.pdf', classRange: '060-069', mainClassCode: '060', filePath: 'public/assets/aistudio/Kelas_060-069_c2b96043.pdf' },
  { fileName: 'Kelas 070-079.pdf', classRange: '070-079', mainClassCode: '070', filePath: 'public/assets/aistudio/Kelas_070-079_1b4529bb.pdf' },
  { fileName: 'Kelas 080-089.pdf', classRange: '080-089', mainClassCode: '080', filePath: 'public/assets/aistudio/Kelas_080-089_27f926bb.pdf' },
  { fileName: 'Kelas 090-099.pdf', classRange: '090-099', mainClassCode: '090', filePath: 'public/assets/aistudio/Kelas_090-099_e3064718.pdf' },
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
  referenceStatus: 'pending_human_verification' | 'deprecated';
  contentBlocks: ExtractedBlock[];
  parentCodeGuess: string | null;
  notationLevel: number;
}

async function parsePdf(fileDef: PdfFileDef) {
  const absolutePath = path.join(process.cwd(), fileDef.filePath);
  const data = new Uint8Array(fs.readFileSync(absolutePath));
  const doc = await pdfjsLib.getDocument({ data }).promise;

  const records: ExtractedRecord[] = [];
  let currentGroupHeader = '';

  for (let pageNum = 1; pageNum <= doc.numPages; pageNum++) {
    const page = await doc.getPage(pageNum);
    const textContent = await page.getTextContent();
    const items = textContent.items as any[];

    // Group items by line (y-coordinate)
    const lineMap = new Map<number, any[]>();
    for (const item of items) {
      if (!item.str || !item.str.trim()) continue;
      const y = Math.round(item.transform[5]);
      // Group nearby y coordinates (within 3px)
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

    // Sort y from top to bottom (descending y)
    const sortedY = Array.from(lineMap.keys()).sort((a, b) => b - a);

    const pageLines: string[] = [];
    for (const y of sortedY) {
      const lineItems = lineMap.get(y) || [];
      // Sort line items by x (ascending transform[4])
      lineItems.sort((a, b) => a.transform[4] - b.transform[4]);
      const lineText = lineItems.map((it: any) => it.str).join(' ').replace(/\s+/g, ' ').trim();
      if (lineText) {
        // Skip header/footer stamp lines (e.g. "11/3/26, 2:50 PM DDC Online ...", "https://pustakawan.org/...")
        if (lineText.includes('DDC Online Bahasa Indonesia') || lineText.includes('pustakawan.org/ddc.php') || /^\d+\/\d+\/\d+,\s+\d+:\d+\s+[AP]M/.test(lineText)) {
          continue;
        }
        pageLines.push(lineText);
      }
    }

    // Process pageLines into entries and their blocks
    let currentRecord: ExtractedRecord | null = null;

    for (let i = 0; i < pageLines.length; i++) {
      const line = pageLines[i];

      // Detect notation pattern at start of line:
      // Examples:
      // "001.43 Descriptive and Experimental Methods/Metode Penelitian Deskriptif dan Eksperimental"
      // "004.01 - 004.09 Standard Subdivisions of Computer Science (Tabel 1...)"
      // "007 Unassigned/Tidak Digunakan"
      // "010.1 - 010.9 Subdivisi Standar dari Bibliografi"
      // "011 Bibliografi dan Katalog"
      // "020.622598 Organisasi Perpustakaan di Indonesia"
      // "055.99 Terbitan Berseri Berbahasa Rhaetia..."
      
      const notationMatch = line.match(/^([0-9]{3}(?:\.[0-9]+)?(?:\s*[-–]\s*[0-9]{3}(?:\.[0-9]+)?)?)\s+(.*)/);
      const isBulletDescription = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Lebih|Contoh|Begitu|Perhatian|Peralatan|Teori|Dokumentasi|Humas|Denah|Perencanaan|Meja|Konsultansi|Peraturan|Tesis|Biobibliografi|Buku pegangan|Diskografi|Bantuan|Perawatan|Pendidikan|Kompilasi|Statistik|Direktori|Kamus|Majalah|Organisasi|Aplikasi|Sistem|Pengolahan|Ilmu|Metode|Satu|Dua|Suku)/i.test(line) && !notationMatch;

      if (notationMatch && !line.startsWith('Kelaskan') && !line.startsWith('Lihat juga') && !line.startsWith('Tambahkan') && !line.startsWith('Contoh') && !line.startsWith('Berdasarkan') && !line.startsWith('Jangan')) {
        const ddcCode = notationMatch[1].replace(/\s+/g, ' ').trim();
        const rawTitle = notationMatch[2].trim();

        // Push previous record if any
        if (currentRecord) {
          records.push(currentRecord);
          currentRecord = null;
        }

        // Parse titles (EN / ID)
        // Format: "English Title/Indonesian Title" or "Indonesian Title"
        let titleEn: string | null = null;
        let titleId = rawTitle;

        if (rawTitle.includes('/')) {
          const parts = rawTitle.split('/');
          titleEn = parts[0].trim();
          titleId = parts.slice(1).join('/').trim();
        }

        // Determine record type & classifiability
        const isRange = ddcCode.includes('-') || ddcCode.includes('–');
        const isDeprecated = /tidak\s+digunakan/i.test(rawTitle) || /unassigned/i.test(rawTitle);

        const recordType: ExtractedRecord['recordType'] = isRange ? 'number_range' : 'single_notation';
        const isClassifiable = !isRange && !isDeprecated;
        const referenceStatus: ExtractedRecord['referenceStatus'] = isDeprecated ? 'deprecated' : 'pending_human_verification';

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

      // Check if line is a Group Heading without DDC number (e.g. "The Book (Buku)", "Sytems (Sistem)", "Computer Science (Ilmu Komputer)")
      const isGroupHeader = /^(?:The Book\b|Sytems\b|Systems\b|Computer Science\b|Special Computer Methods\b|Bibliografi Umum dan Katalog Umum|Hubungan Perpustakaan|Administrasi Fisik Perpustakaan|Manajemen Personalia Perpustakaan|Operasi Perpustakaan|Administrasi Perpustakaan|Perpustakaan, Kearsipan|Perpustakaan Umum|Karya Ensiklopedia Umum|Terbitan Berseri Umum|Organisasi-organisasi Umum|Museologi|Media Berita|Kumpulan Koleksi Umum|Buku Langka|Manuskrip|Buku Blok|Inkunabula|Buku Tercetak|Buku Berjilid Khusus|Buku Istimewa|Karya Terlarang)/i.test(line);

      if (isGroupHeader && !currentRecord) {
        currentGroupHeader = line;
        continue;
      }

      // Attach blocks to currentRecord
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
      }
    }

    if (currentRecord) {
      records.push(currentRecord);
    }
  }

  return records;
}

async function runAll() {
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 9 FILE PDF DDC 000-099 ===\n');
  const allRecordsByFile: Record<string, ExtractedRecord[]> = {};

  for (const pdfDef of pdfFiles) {
    console.log(`Menganalisis ${pdfDef.fileName}...`);
    const recs = await parsePdf(pdfDef);
    allRecordsByFile[pdfDef.fileName] = recs;
    console.log(`  -> ${recs.length} entri terekstrak dari ${pdfDef.fileName}`);
  }

  // Write raw JSON output
  fs.writeFileSync('scripts/extracted-raw-pdf-entries.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('\nExtracted records written to scripts/extracted-raw-pdf-entries.json');
}

runAll().catch(console.error);
