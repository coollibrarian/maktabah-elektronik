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
  { fileName: 'Kelas 100-109.pdf', classRange: '100-109', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_100-109_38b4197d.pdf' },
  { fileName: 'Kelas 110-119.pdf', classRange: '110-119', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_110-119_f7a3905d.pdf' },
  { fileName: 'Kelas 120-129.pdf', classRange: '120-129', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_120-129_9ce2477b.pdf' },
  { fileName: 'Kelas 130-139.pdf', classRange: '130-139', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_130-139_544b660c.pdf' },
  { fileName: 'Kelas 140-149.pdf', classRange: '140-149', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_140-149_65508226.pdf' },
  { fileName: 'Kelas 150-159.pdf', classRange: '150-159', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_150-159_7afbb8c9.pdf' },
  { fileName: 'Kelas 160-169.pdf', classRange: '160-169', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_160-169_c1a3fe3a.pdf' },
  { fileName: 'Kelas 170-179.pdf', classRange: '170-179', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_170-179_6500968d.pdf' },
  { fileName: 'Kelas 180-189.pdf', classRange: '180-189', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_180-189_3e3d8c47.pdf' },
  { fileName: 'Kelas 190-199.pdf', classRange: '190-199', mainClassCode: '100', filePath: 'public/assets/aistudio/Kelas_190-199_e15b5b93.pdf' },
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

async function parsePdf(fileDef: PdfFileDef): Promise<ExtractedRecord[]> {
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

    let currentRecord: ExtractedRecord | null = null;

    for (let i = 0; i < pageLines.length; i++) {
      const line = pageLines[i];

      // Match notation e.g. "100 Filsafat...", "101 - 109 Subdivisi...", "102.5 Direktori...", "153.123 Mengingat"
      const notationMatch = line.match(/^([1-9][0-9]{2}(?:\.[0-9]+)?(?:\s*[-–]\s*[1-9][0-9]{2}(?:\.[0-9]+)?)?)\s+(.*)/);

      const isNonEntryPrefix = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Lebih|Contoh|Begitu|Perhatian|Peralatan|Pendidikan|Kompilasi|Statistik|Direktori|Kamus|Majalah|Organisasi|Aplikasi|Sistem|Pengolahan|Eksperimen|Karya|Konsep|Filsafat metafisika|Metafisika:|Kosmologi:|Epistemologi:|Poltergeist:|Mnemonic|Psikologi|Id,|Mimpi|Alturisme|Teori|Seks|Karakteristik|Pengampunan|Respek|Gerakan|Keabadian|Materi|Negasi|Free|Kontradiksi|Silogisme|Baik|Kode|Patuh|Jaminan|Etika|Amal|Pantangan|Kesombongan|Keramahan|Shio|Rajah|Membaca|Cakra|Spiritualisme|Fisiognomi:|Frenologi:|Panpsikisme|Ideologi|Animisme|Konstruktivisme|Nomina|Neorealisme|Meliorisme|Kafir|Fatalisme|Neo-Thomisme|Dekonstruksi|Watsonian|Associationism|Sistem Sigmund|Psikotes|Biografi)/i.test(line);

      if (notationMatch && !isNonEntryPrefix) {
        const ddcCode = notationMatch[1].replace(/\s+/g, ' ').trim();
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

      // Group header check without DDC code
      const isGroupHeader = /^(?:DDC Kelas:\s*1[0-9]{2}\s*[-–]\s*1[0-9]{2}|Filsafat$|Metafisika$|Ontologi$|Kosmologi$|Epistemologi$|Hubungan Sebab Akibat$|Teleologi$|Filsafat Kehidupan Manusia$|Parapsikologi dan Okultisme$|Topik Tertentu tentang Parapsikologi dan Ilmu Gaib$|Pandangan Filsafat Khusus dan Sistem Doktrin$|Idealisme dan Doktrin yang Berkaitan$|Filsafat Kritis$|Filsafat Humanisme dan Doktrin yang Berkaitan$|Naturalisme dan Doktrin yang Berkaitan$|Panteisme dan Doktrin yang Berkaitan$|Sistem Filsafat dan Doktrin Lainnya$|Psikologi, Ilmu Jiwa$|Persepsi Indra, Perasaan$|Kecerdasan Proses Intelektual dan Mental$|Psikologi Bawah Sadar$|Psikologi Diferensial dan Psikologi Perkembangan$|Psikologi Perbandingan$|Psikologi Terapan$|Filosofi Logika, Logika, Ilmu tentang Pemikiran$|Etika, Filsafat Moral$|Sistem Etika$|Etika Politik$|Etika Profesi$|Norma Etika Lainnya$|Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur$|Filsafat Timur$|Filsafat Yunani$|Filsafat Barat Modern dan Selain Filsafat Timur$)/i.test(line);

      if (isGroupHeader && !currentRecord) {
        if (!line.startsWith('DDC Kelas:')) {
          currentGroupHeader = line;
        }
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
      }
    }

    if (currentRecord) {
      records.push(currentRecord);
    }
  }

  return records;
}

async function run() {
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 10 FILE PDF DDC 100-199 ===\n');
  const allRecordsByFile: Record<string, ExtractedRecord[]> = {};
  let total = 0;

  for (const pdfDef of pdfFiles) {
    console.log(`Menganalisis ${pdfDef.fileName}...`);
    const recs = await parsePdf(pdfDef);
    allRecordsByFile[pdfDef.fileName] = recs;
    total += recs.length;
    console.log(`  -> ${recs.length} entri terekstrak dari ${pdfDef.fileName}`);
  }

  console.log(`\nTOTAL DIEKSTRAK DARI 10 FILE: ${total} entri.`);
  fs.writeFileSync('scripts/extracted-raw-100-199.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('Disimpan di scripts/extracted-raw-100-199.json');
}

run().catch(console.error);
