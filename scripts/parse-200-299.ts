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
  { fileName: 'Kelas 200-209.pdf', classRange: '200-209', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_200-209_28b34d46.pdf' },
  { fileName: 'Kelas 210-219.pdf', classRange: '210-219', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_210-219_9aa1cf6c.pdf' },
  { fileName: 'Kelas 220-229.pdf', classRange: '220-229', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_220-229_abd97e25.pdf' },
  { fileName: 'Kelas 230-239.pdf', classRange: '230-239', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_230-239_dbfadfcf.pdf' },
  { fileName: 'Kelas 240-249.pdf', classRange: '240-249', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_240-249_80db2553.pdf' },
  { fileName: 'Kelas 250-259.pdf', classRange: '250-259', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_250-259_9b0cb070.pdf' },
  { fileName: 'Kelas 260-269.pdf', classRange: '260-269', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_260-269_f601ef64.pdf' },
  { fileName: 'Kelas 270-279.pdf', classRange: '270-279', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_270-279_5f4db800.pdf' },
  { fileName: 'Kelas 280-289.pdf', classRange: '280-289', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_280-289_dde7c8ce.pdf' },
  { fileName: 'Kelas 290-299.pdf', classRange: '290-299', mainClassCode: '200', filePath: 'public/assets/aistudio/Kelas_290-299_96a8feeb.pdf' },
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

      // Match notation e.g. "200 Agama...", "200.1 - 200.9 Subdivisi...", "220.599221 Versi..."
      const notationMatch = line.match(/^([2-9][0-9]{2}(?:\.[0-9]+)?(?:\s*[-–]\s*[2-9][0-9]{2}(?:\.[0-9]+)?)?)\s+(.*)/);

      const isNonEntryPrefix = /^(?:Kelaskan|Termasuk|Lihat juga|Jangan|Nomor opsional|Berdasarkan|Tambahkan|Lebih|Contoh|Begitu|Perhatian|Peralatan|Pendidikan|Kompilasi|Statistik|Direktori|Kamus|Majalah|Organisasi|Aplikasi|Sistem religi|Monoteistik|Hubungan|Sikap|Kuil|Spiritualitas|Karya|Messiah|Asosiasi|Antropomorfisme|Kafir|Eksistensi|Penciptaan|Keadilan|Teknologi|Kekekalan|Konkordans|Ensiklopedia|Teks|Alkitab|Komentar|Interpretasi|Sejarah|Hexateuch|Samuel|Ketuvim|Nabi|Obadiah|Injil|Beatitudes|Tesalonika|Yakobus|Apokiripa|Pseudopigrafa|Dominion|Sekolah|Ketuhanan|Mahakuasa|Cara|Sejarah Natal|Orangtua|Penciptaan dan|Pengampunan|Doa|Buku doa|Seni|Bangunan gereja|Pengalaman spiritual|Layanan agama|Untuk gereja|Naskah khotbah|Kependetaan|Psikologi kependetaan|Metode kependetaan|Kegiatan pastoral|Hukum kanon|Hari Kenaikan|Kebaktian|Komuni|Sisters|Theatines|Cistercians|Alcantarines|Trinitarians|Carthusians|Martir|Gnostikisme|Manicheisme|Arianisme|Pelagianisme|Albigensianisme|Molinisme|Doktin|Kristen Protestan|Gereja|Kristenisasi|Kateketik|Amish|Terbatas|Paganisme|Biksu|Sidharta|Theravada|Madhyamika|Brahmanisme|Samhita|Purana|Sepuluh Guru|Mazdaisme|Soferim|Ordo Zera|Zohar|Misneh|Mitzvot|Yom Kippur|Berit milah|Urantia|Vanteira|Zombiisme)/i.test(line);

      if (notationMatch && !isNonEntryPrefix) {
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
        // User explicit rule: "Jika suatu kode DDC memiliki nama kelas atau judul notasi yang jelas dan benar-benar tercantum dalam PDF, tetapkan reference_status = 'verified'. Jika nama kelas atau judul notasi kosong, tidak ditemukan, NULL, atau hanya berisi tulisan Tidak digunakan, tetapkan reference_status = 'deprecated'."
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

      // Group header check without DDC code
      const isGroupHeader = /^(?:DDC Kelas:\s*2[0-9]{2}\s*[-–]\s*2[0-9]{2}|Mitologi Keagamaan, Teologi Sosial$|Aspek Tertentu dari Agama$|Doktrin-doktrin Agama$|Praktik Keagamaan Lainnya$|Pengalaman Religius$|Filsafat dan Teori Agama$|Konsep tentang Tuhan$|Alkitab$|Asal Mula dan Keaslian Alkitab$|Teks Asli, Versi dan Terjemahan Alkitab$|Perjanjian Lama$|Perjanjian Baru$|Gospel dan Kisah Para Rasul$|Surat-Surat Rasul$|Kristianitas, Teologi Kristen$|Doktrin Teologi Kristianitas, Doktrin Teologi Agama Kristen$|Manusia dalam Konsep Agama Kristen$|Moral Kristen dan Teologi Peribadatan$|Etika Kristen$|Literatur Devosi$|Pengalaman Hidup Kristiani$|Gereja Kristen dan Ordo Keagamaan$|Gereja Lokal$|Teologi Sosial dan Eklesiastik Kristen$|Teologi Sosial Kristen$|Eklesiologi$|Hari, Waktu, Tempat Ibadat$|Ibadat Umum$|Misi Kristen, Penyebaran Agama Kristen$|Sejarah Kristianitas$|Periodesasi Sejarah Kristianitas$|Kongregasi dan Ordo Keagamaan dalam Sejarah Gereja$|Persekusi dalam Sejarah Gereja$|Pertentangan Doktrin dan Bidah dalam Sejarah Gereja Pada Umumnya$|Kristianitas di Lokasi Tertentu di Dunia Modern$|Denominasi dan Sekte Kristen$|Gereja Masa Awal Kristen$|Gereja Ortodoks$|Gereja Katolik Roma$|Protestan dan Denominasi Lainnya$|Agama-agama Selain Kristen$|Agama Klasik$|Agama Jermania$|Agama-agama Asal India$|Agama Buddha$|Agama Jaini$|Agama Hindu$|Agama Sikh$|Agama Zoroaster$|Agama Yahudi$|Agama Islam$|Agama-agama Lainnya$)/i.test(line);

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
  console.log('=== MEMULAI EKSTRAKSI BERSAMA 10 FILE PDF DDC 200-299 ===\n');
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
  fs.writeFileSync('scripts/extracted-raw-200-299.json', JSON.stringify(allRecordsByFile, null, 2));
  console.log('Disimpan di scripts/extracted-raw-200-299.json');
}

run().catch(console.error);
