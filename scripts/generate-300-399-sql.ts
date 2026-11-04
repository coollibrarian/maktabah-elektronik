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
  fs.readFileSync('scripts/resolved-300-399.json', 'utf-8')
);

// Filter out 300 which is root main class in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '300');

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
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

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

// 16 well-balanced parts strictly <= 360 KB (under 450 KB limit)
const partsDef: { name: string; fileSuffix: string; filter: (item: ResolvedItem) => boolean }[] = [
  {
    name: 'DDC 300.1–309 (Sosiologi & Antropologi)',
    fileSuffix: 'part01_ddc_300_309.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 300 && codeNum < 310;
    }
  },
  {
    name: 'DDC 310–319 (Statistik Umum) & 320–324 (Politik & Partai)',
    fileSuffix: 'part02_ddc_310_324.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return (codeNum >= 310 && codeNum < 320) || (codeNum >= 320 && codeNum < 325);
    }
  },
  {
    name: 'DDC 325–329 (Migrasi Internasional & Hubungan Internasional)',
    fileSuffix: 'part03_ddc_325_329.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 325 && codeNum < 330;
    }
  },
  {
    name: 'DDC 330–332 (Teori Ekonomi, Tenaga Kerja & Keuangan)',
    fileSuffix: 'part04_ddc_330_332.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 330 && codeNum < 333;
    }
  },
  {
    name: 'DDC 333–335 (Ekonomi Lahan, Energi, Koperasi & Sosialisme)',
    fileSuffix: 'part05_ddc_333_335.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 333 && codeNum < 336;
    }
  },
  {
    name: 'DDC 336–339 (Keuangan Publik, Produksi & Makroekonomi)',
    fileSuffix: 'part06_ddc_336_339.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 336 && codeNum < 340;
    }
  },
  {
    name: 'DDC 340–344 (Hukum Internasional, Tata Negara & Perdata)',
    fileSuffix: 'part07_ddc_340_344.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 340 && codeNum < 345;
    }
  },
  {
    name: 'DDC 345–349 (Hukum Pidana, Acara & Hukum Wilayah Tertentu)',
    fileSuffix: 'part08_ddc_345_349.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 345 && codeNum < 350;
    }
  },
  {
    name: 'DDC 350–354 (Administrasi Pemerintahan & Pelayanan Publik)',
    fileSuffix: 'part09_ddc_350_354.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 350 && codeNum < 355;
    }
  },
  {
    name: 'DDC 355–359 (Ilmu Kemiliteran & Pertahanan)',
    fileSuffix: 'part10_ddc_355_359.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 355 && codeNum < 360;
    }
  },
  {
    name: 'DDC 360–363 (Masalah Sosial, Layanan Sosial, Keselamatan Umum)',
    fileSuffix: 'part11_ddc_360_363.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 360 && codeNum < 364;
    }
  },
  {
    name: 'DDC 364–369 (Kriminologi, Pemasyarakatan, Asuransi & Asosiasi)',
    fileSuffix: 'part12_ddc_364_369.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 364 && codeNum < 370;
    }
  },
  {
    name: 'DDC 370–374 (Pendidikan Umum, Karakter, Kurikulum & Dewasa)',
    fileSuffix: 'part13_ddc_370_374.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 370 && codeNum < 375;
    }
  },
  {
    name: 'DDC 375–379 (Perguruan Tinggi, Manajemen Sekolah & Regulasi)',
    fileSuffix: 'part14_ddc_375_379.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 375 && codeNum < 380;
    }
  },
  {
    name: 'DDC 380–389 (Perdagangan, Komunikasi & Transportasi)',
    fileSuffix: 'part15_ddc_380_389.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 380 && codeNum < 390;
    }
  },
  {
    name: 'DDC 390–399 (Adat Istiadat, Etiket & Folklor)',
    fileSuffix: 'part16_ddc_390_399.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 390 && codeNum < 400;
    }
  }
];

// Clean up old part files if any
const existingFiles = fs.readdirSync('supabase/migrations');
for (const f of existingFiles) {
  if (f.startsWith('20261103000018_part')) {
    fs.unlinkSync(path.join('supabase/migrations', f));
  }
}

const totalParts = partsDef.length;
const baseMigrationPrefix = '20261103000018_';
const generatedFilesSummary: { part: number; name: string; file: string; count: number; sizeKb: number }[] = [];

let totalAssigned = 0;

for (let i = 0; i < partsDef.length; i++) {
  const pDef = partsDef[i];
  const items = candidatesToInsert.filter(pDef.filter);
  totalAssigned += items.length;

  const sql = buildSqlFile(pDef.name, items, i + 1, totalParts);
  const fileName = `${baseMigrationPrefix}${pDef.fileSuffix}`;
  const outPath = path.join('supabase/migrations', fileName);
  fs.writeFileSync(outPath, sql);

  const stats = fs.statSync(outPath);
  const sizeKb = Math.round(stats.size / 1024);

  generatedFilesSummary.push({
    part: i + 1,
    name: pDef.name,
    file: fileName,
    count: items.length,
    sizeKb
  });
}

console.log('=== PEMBUATAN FILE SQL DDC 300-399 SELESAI (16 PART) ===');
console.log(`Total kandidat: ${candidatesToInsert.length}`);
console.log(`Total terdistribusi ke 16 part: ${totalAssigned}`);
console.log('\nRincian File SQL:');
console.table(generatedFilesSummary);
fs.writeFileSync('scripts/sql-summary-300-399.json', JSON.stringify(generatedFilesSummary, null, 2));
