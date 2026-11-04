import * as fs from 'node:fs';
import * as path from 'node:path';

interface ResolvedItem {
  ddcCode: string;
  rawLine: string;
  titleId: string;
  titleEn?: string | null;
  pdfFileName: string;
  pdfPage: number;
  recordType: 'single_notation' | 'number_range';
  isClassifiable: boolean;
  referenceStatus: 'verified' | 'deprecated';
  contentBlocks: { type: string; text: string }[];
  parentCode: string | null;
  level: number;
  sourceOccurrences: any[];
}

const resolvedData: ResolvedItem[] = JSON.parse(
  fs.readFileSync('scripts/resolved-600-699.json', 'utf-8')
);

// Filter out 600 which is root main class in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '600');

function escapeSql(str: string | null | undefined): string {
  if (str === null || str === undefined) return 'NULL';
  return `'${str.replace(/'/g, "''")}'`;
}

function buildSqlFile(title: string, items: ResolvedItem[], partNumber: number, totalParts: number): string {
  // Sort within part by level ascending, then code numeric
  items.sort((a, b) => {
    if (a.level !== b.level) return a.level - b.level;
    return a.ddcCode.localeCompare(b.ddcCode, undefined, { numeric: true });
  });

  const partPadded = String(partNumber).padStart(2, '0');
  const totalPadded = String(totalParts).padStart(2, '0');

  let sql = `-- ====================================================================\n` +
    `-- Maktabah Elektronik — ${title} (Bagian ${partPadded} dari ${totalPadded})\n` +
    `-- Total Entri: ${items.length}\n` +
    `-- ====================================================================\n\n` +
    `DO $$\n` +
    `DECLARE\n` +
    `    v_src_id UUID;\n` +
    `    v_doc_id UUID;\n` +
    `    v_inserted_count INT := 0;\n` +
    `    v_skipped_count INT := 0;\n` +
    `BEGIN\n` +
    `    -- 1. Verifikasi Keberadaan Sumber Otoritas OCLC_DDC23\n` +
    `    SELECT id INTO v_src_id \n` +
    `    FROM public.ddc_sources \n` +
    `    WHERE source_code = 'OCLC_DDC23' AND authority_scope = 'international_standard' AND edition_or_version = '23';\n\n` +
    `    IF v_src_id IS NULL THEN\n` +
    `        RAISE EXCEPTION 'GAGAL IMPOR DDC: Sumber otoritas OCLC_DDC23 edisi 23 tidak ditemukan di public.ddc_sources.';\n` +
    `    END IF;\n\n` +
    `    -- 2. Ambil ID Dokumen Kompilasi PDF\n` +
    `    SELECT id INTO v_doc_id \n` +
    `    FROM public.ddc_documents \n` +
    `    WHERE document_code = 'DDC_COMPILATION_PDF_000_900';\n\n` +
    `    -- 3. Impor Baris demi Baris Sesuai Tingkat Hierarki (Level 2 -> 3 -> 4 -> 5)\n`;

  for (const item of items) {
    const parentLookup = item.parentCode
      ? `(SELECT id FROM public.ddc_references WHERE ddc_code = ${escapeSql(item.parentCode)} AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

    const notesSummary = item.contentBlocks
      .filter(b => b.type !== 'group_header')
      .map(b => b.text)
      .join('\n');

    const sourceOccurrencesJson = JSON.stringify(item.sourceOccurrences);

    sql += `    IF NOT EXISTS (\n` +
      `        SELECT 1 FROM public.ddc_references \n` +
      `        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = ${escapeSql(item.ddcCode)}\n` +
      `    ) THEN\n` +
      `        INSERT INTO public.ddc_references (\n` +
      `            source_id,\n` +
      `            document_source_id,\n` +
      `            authority_scope,\n` +
      `            edition_version,\n` +
      `            bibliographic_authority,\n` +
      `            source_schema,\n` +
      `            ddc_code,\n` +
      `            canonical_heading_id,\n` +
      `            canonical_heading_en,\n` +
      `            raw_heading_pdf,\n` +
      `            notation_level,\n` +
      `            parent_id,\n` +
      `            record_type,\n` +
      `            reference_status,\n` +
      `            content_review_status,\n` +
      `            is_active,\n` +
      `            is_classifiable,\n` +
      `            content_blocks,\n` +
      `            source_occurrences,\n` +
      `            source_pdf_page,\n` +
      `            notes\n` +
      `        ) VALUES (\n` +
      `            v_src_id,\n` +
      `            v_doc_id,\n` +
      `            'international_standard',\n` +
      `            '23',\n` +
      `            'oclc_international',\n` +
      `            'oclc_ddc23_summary',\n` +
      `            ${escapeSql(item.ddcCode)},\n` +
      `            ${escapeSql(item.titleId)},\n` +
      `            ${escapeSql(item.titleEn)},\n` +
      `            ${escapeSql(item.rawLine)},\n` +
      `            ${item.level},\n` +
      `            ${parentLookup},\n` +
      `            '${item.recordType}',\n` +
      `            '${item.referenceStatus}',\n` +
      `            'pending',\n` +
      `            TRUE,\n` +
      `            ${item.isClassifiable ? 'TRUE' : 'FALSE'},\n` +
      `            ${escapeSql(JSON.stringify(item.contentBlocks))}::jsonb,\n` +
      `            ${escapeSql(sourceOccurrencesJson)}::jsonb,\n` +
      `            ${item.pdfPage},\n` +
      `            ${escapeSql(notesSummary || null)}\n` +
      `        );\n` +
      `        v_inserted_count := v_inserted_count + 1;\n` +
      `    ELSE\n` +
      `        v_skipped_count := v_skipped_count + 1;\n` +
      `    END IF;\n\n`;
  }

  sql += `    RAISE NOTICE '${title} Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;\n` +
    `END $$;\n`;

  return sql;
}

interface PartDef {
  title: string;
  fileSuffix: string;
  predicate: (item: ResolvedItem) => boolean;
}

const partDefs: PartDef[] = [
  {
    title: 'DDC 600–609 (Teknologi Umum)',
    fileSuffix: 'part01_ddc_600_609.sql',
    predicate: r => r.ddcCode.startsWith('60')
  },
  {
    title: 'DDC 610–611 (Kedokteran & Anatomi Manusia)',
    fileSuffix: 'part02_ddc_610_611.sql',
    predicate: r => r.ddcCode.startsWith('610') || r.ddcCode.startsWith('611')
  },
  {
    title: 'DDC 612 (Fisiologi Manusia)',
    fileSuffix: 'part03_ddc_612.sql',
    predicate: r => r.ddcCode.startsWith('612')
  },
  {
    title: 'DDC 613–614 (Kesehatan Pribadi, Higiene & Kesehatan Masyarakat)',
    fileSuffix: 'part04_ddc_613_614.sql',
    predicate: r => r.ddcCode.startsWith('613') || r.ddcCode.startsWith('614')
  },
  {
    title: 'DDC 615 (Farmakologi & Terapi)',
    fileSuffix: 'part05_ddc_615.sql',
    predicate: r => r.ddcCode.startsWith('615')
  },
  {
    title: 'DDC 616.0–616.3 (Penyakit Klinis, Kardiovaskular & Pencernaan)',
    fileSuffix: 'part06_ddc_616_0_616_3.sql',
    predicate: r => r.ddcCode === '616' || /^616\.[0-3]/.test(r.ddcCode)
  },
  {
    title: 'DDC 616.4–616.88 (Penyakit Endokrin, Infeksi, Kulit & Gangguan Saraf)',
    fileSuffix: 'part07_ddc_616_4_616_88.sql',
    predicate: r => /^616\.[4-7]/.test(r.ddcCode) || (/^616\.8/.test(r.ddcCode) && !/^616\.89/.test(r.ddcCode))
  },
  {
    title: 'DDC 616.89–616.99 (Kesehatan Jiwa & Penyakit Menular)',
    fileSuffix: 'part08_ddc_616_89_616_99.sql',
    predicate: r => /^616\.89/.test(r.ddcCode) || /^616\.9/.test(r.ddcCode)
  },
  {
    title: 'DDC 617 (Ilmu Bedah, Oftalmologi & Otologi)',
    fileSuffix: 'part09_ddc_617.sql',
    predicate: r => r.ddcCode.startsWith('617')
  },
  {
    title: 'DDC 618–619 (Ginekologi, Pediatri & Kedokteran Hewan)',
    fileSuffix: 'part10_ddc_618_619.sql',
    predicate: r => r.ddcCode.startsWith('618') || r.ddcCode.startsWith('619')
  },
  {
    title: 'DDC 620–621.3 (Rekayasa Umum & Teknik Tenaga Listrik)',
    fileSuffix: 'part11_ddc_620_621_3.sql',
    predicate: r => r.ddcCode.startsWith('620') || r.ddcCode === '621' || /^621\.[0-3]/.test(r.ddcCode)
  },
  {
    title: 'DDC 621.4–621.9 (Teknik Mesin, Termal, Pabrikasi & Perkakas)',
    fileSuffix: 'part12_ddc_621_4_621_9.sql',
    predicate: r => /^621\.[4-9]/.test(r.ddcCode)
  },
  {
    title: 'DDC 622–624 (Teknik Pertambangan, Militer & Rekayasa Sipil)',
    fileSuffix: 'part13_ddc_622_624.sql',
    predicate: r => r.ddcCode.startsWith('622') || r.ddcCode.startsWith('623') || r.ddcCode.startsWith('624')
  },
  {
    title: 'DDC 625–629 (Jalan Raya, Sanitasi, Transportasi & Penerbangan)',
    fileSuffix: 'part14_ddc_625_629.sql',
    predicate: r => r.ddcCode.startsWith('625') || r.ddcCode.startsWith('626') || r.ddcCode.startsWith('627') || r.ddcCode.startsWith('628') || r.ddcCode.startsWith('629')
  },
  {
    title: 'DDC 630–634 (Pertanian, Agronomi & Hortikultura)',
    fileSuffix: 'part15_ddc_630_634.sql',
    predicate: r => r.ddcCode.startsWith('630') || r.ddcCode.startsWith('631') || r.ddcCode.startsWith('632') || r.ddcCode.startsWith('633') || r.ddcCode.startsWith('634')
  },
  {
    title: 'DDC 635–639 (Sayuran, Bunga, Peternakan & Perikanan)',
    fileSuffix: 'part16_ddc_635_639.sql',
    predicate: r => r.ddcCode.startsWith('635') || r.ddcCode.startsWith('636') || r.ddcCode.startsWith('637') || r.ddcCode.startsWith('638') || r.ddcCode.startsWith('639')
  },
  {
    title: 'DDC 640–649 (Manajemen Rumah Tangga, Makanan & Keluarga)',
    fileSuffix: 'part17_ddc_640_649.sql',
    predicate: r => r.ddcCode.startsWith('64')
  },
  {
    title: 'DDC 650–657 (Manajemen Perkantoran & Akuntansi)',
    fileSuffix: 'part18_ddc_650_657.sql',
    predicate: r => r.ddcCode.startsWith('650') || r.ddcCode.startsWith('651') || r.ddcCode.startsWith('652') || r.ddcCode.startsWith('653') || r.ddcCode.startsWith('654') || r.ddcCode.startsWith('655') || r.ddcCode.startsWith('656') || r.ddcCode.startsWith('657')
  },
  {
    title: 'DDC 658–659 (Manajemen Umum, Distribusi & Periklanan)',
    fileSuffix: 'part19_ddc_658_659.sql',
    predicate: r => r.ddcCode.startsWith('658') || r.ddcCode.startsWith('659')
  },
  {
    title: 'DDC 660–664 (Teknologi Kimia, Bioteknologi & Pengolahan Makanan)',
    fileSuffix: 'part20_ddc_660_664.sql',
    predicate: r => r.ddcCode.startsWith('660') || r.ddcCode.startsWith('661') || r.ddcCode.startsWith('662') || r.ddcCode.startsWith('663') || r.ddcCode.startsWith('664')
  },
  {
    title: 'DDC 665–669 (Teknologi Minyak, Keramik, Polimer & Metalurgi)',
    fileSuffix: 'part21_ddc_665_669.sql',
    predicate: r => r.ddcCode.startsWith('665') || r.ddcCode.startsWith('666') || r.ddcCode.startsWith('667') || r.ddcCode.startsWith('668') || r.ddcCode.startsWith('669')
  },
  {
    title: 'DDC 670–679 (Manufaktur Pabrikasi, Kayu, Kertas & Tekstil)',
    fileSuffix: 'part22_ddc_670_679.sql',
    predicate: r => r.ddcCode.startsWith('67')
  },
  {
    title: 'DDC 680–689 (Manufaktur untuk Keperluan Khusus & Kerajinan)',
    fileSuffix: 'part23_ddc_680_689.sql',
    predicate: r => r.ddcCode.startsWith('68')
  },
  {
    title: 'DDC 690–699 (Konstruksi Bangunan & Utilitas Bangunan)',
    fileSuffix: 'part24_ddc_690_699.sql',
    predicate: r => r.ddcCode.startsWith('69')
  }
];

console.log('=== MEMULAI GENERASI PARTISI SQL DDC 600-699 ===');
const totalParts = partDefs.length;
const summary: any[] = [];
const migrationDir = path.join(process.cwd(), 'supabase', 'migrations');

let totalExported = 0;
let hasOversized = false;

for (let i = 0; i < partDefs.length; i++) {
  const def = partDefs[i];
  const items = candidatesToInsert.filter(def.predicate);
  const partNum = i + 1;
  const partPadded = String(partNum).padStart(2, '0');
  const fileName = `20261103000021_${def.fileSuffix}`;
  const filePath = path.join(migrationDir, fileName);

  const sqlContent = buildSqlFile(def.title, items, partNum, totalParts);
  fs.writeFileSync(filePath, sqlContent, 'utf-8');

  const stats = fs.statSync(filePath);
  const sizeKb = (stats.size / 1024).toFixed(1);

  if (stats.size > 450000) {
    console.error(`PERINGATAN: File ${fileName} melebihi 450 KB (${sizeKb} KB)!`);
    hasOversized = true;
  }

  totalExported += items.length;
  summary.push({
    part: partNum,
    fileName,
    title: def.title,
    count: items.length,
    sizeKb: `${sizeKb} KB`,
    sizeBytes: stats.size
  });

  console.log(`Bagian ${partPadded}/${String(totalParts).padStart(2, '0')}: ${fileName} -> ${items.length} entri (${sizeKb} KB)`);
}

console.log(`\nTOTAL ENTRI DIEKSPOR KE SQL: ${totalExported} (target: ${candidatesToInsert.length})`);
if (totalExported !== candidatesToInsert.length) {
  console.error('ERROR: Ada ketidaksesuaian jumlah entri yang diekspor!');
}
if (!hasOversized) {
  console.log('SEMUA FILE SQL BERADA DI BAWAH BATAS MAKSIMAL 450 KB!');
}

fs.writeFileSync('scripts/sql-summary-600-699.json', JSON.stringify(summary, null, 2));
console.log('Ringkasan disimpan di scripts/sql-summary-600-699.json');
