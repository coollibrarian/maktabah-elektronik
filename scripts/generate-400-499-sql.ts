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
  fs.readFileSync('scripts/resolved-400-499.json', 'utf-8')
);

// Filter out 400 which is root main class in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '400');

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
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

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

// 4 well-balanced parts strictly under 450 KB
const partsDef: { name: string; fileSuffix: string; filter: (item: ResolvedItem) => boolean }[] = [
  {
    name: 'DDC 400.1–429 (Linguistik Umum, Bahasa Inggris & Anglo-Saxon)',
    fileSuffix: 'part01_ddc_400_429.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 400 && codeNum < 430;
    }
  },
  {
    name: 'DDC 430–459 (Bahasa Jerman, Roman, Prancis, Italia)',
    fileSuffix: 'part02_ddc_430_459.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 430 && codeNum < 460;
    }
  },
  {
    name: 'DDC 460–489 (Bahasa Spanyol, Portugis, Latin, Yunani & Helenik)',
    fileSuffix: 'part03_ddc_460_489.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 460 && codeNum < 490;
    }
  },
  {
    name: 'DDC 490–499.221 (Bahasa-bahasa Lain & Bahasa Indonesia)',
    fileSuffix: 'part04_ddc_490_499.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 490 && codeNum < 500;
    }
  }
];

const totalParts = partsDef.length;
const baseMigrationPrefix = '20261103000019_';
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

console.log('=== PEMBUATAN FILE SQL DDC 400-499 SELESAI (4 PART) ===');
console.log(`Total kandidat: ${candidatesToInsert.length}`);
console.log(`Total terdistribusi ke 4 part: ${totalAssigned}`);
console.log('\nRincian File SQL:');
console.table(generatedFilesSummary);
fs.writeFileSync('scripts/sql-summary-400-499.json', JSON.stringify(generatedFilesSummary, null, 2));
