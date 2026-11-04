import * as fs from 'node:fs';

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
}

const resolvedData: ResolvedItem[] = JSON.parse(
  fs.readFileSync('scripts/resolved-200-299.json', 'utf-8')
);

// Filter out 200 which is root main class in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '200');

// Sort by level ascending so parents are always inserted before children
candidatesToInsert.sort((a, b) => {
  if (a.level !== b.level) return a.level - b.level;
  return a.ddcCode.localeCompare(b.ddcCode, undefined, { numeric: true });
});

// Split into 4 logical parts
const part1List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 200 && codeNum < 230;
});

const part2List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 230 && codeNum < 260;
});

const part3List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 260 && codeNum < 290;
});

const part4List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 290 && codeNum < 300;
});

function escapeSql(str: string | null | undefined): string {
  if (str === null || str === undefined) return 'NULL';
  return `'${str.replace(/'/g, "''")}'`;
}

function buildSqlFile(title: string, items: ResolvedItem[]): string {
  let sql = `-- ====================================================================\n` +
    `-- Maktabah Elektronik — ${title}\n` +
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
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

    const notesSummary = item.contentBlocks
      .filter(b => b.type !== 'group_header')
      .map(b => b.text)
      .join('\n');

    const sourceOccurrencesJson = JSON.stringify([{
      pdf_file: item.pdfFileName,
      pdf_page: item.pdfPage,
      raw_title: item.rawLine
    }]);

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
      `            notes,\n` +
      `            verified_at\n` +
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
      `            ${escapeSql(item.recordType)},\n` +
      `            ${escapeSql(item.referenceStatus)},\n` +
      `            'pending',\n` +
      `            TRUE,\n` +
      `            ${item.isClassifiable ? 'TRUE' : 'FALSE'},\n` +
      `            ${escapeSql(JSON.stringify(item.contentBlocks))}::jsonb,\n` +
      `            ${escapeSql(sourceOccurrencesJson)}::jsonb,\n` +
      `            ${item.pdfPage},\n` +
      `            ${escapeSql(notesSummary || null)},\n` +
      `            ${item.referenceStatus === 'verified' ? 'pg_catalog.now()' : 'NULL'}\n` +
      `        );\n` +
      `        v_inserted_count := v_inserted_count + 1;\n` +
      `    ELSE\n` +
      `        v_skipped_count := v_skipped_count + 1;\n` +
      `    END IF;\n\n`;
  }

  sql += `    RAISE NOTICE '${title} BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;\nEND $$;\n`;
  return sql;
}

const part1Sql = buildSqlFile('Bagian 1 (DDC 200-229)', part1List);
const part2Sql = buildSqlFile('Bagian 2 (DDC 230-259)', part2List);
const part3Sql = buildSqlFile('Bagian 3 (DDC 260-289)', part3List);
const part4Sql = buildSqlFile('Bagian 4 (DDC 290-299)', part4List);

fs.writeFileSync('supabase/migrations/20261103000017_part1_ddc_200_229.sql', part1Sql);
fs.writeFileSync('supabase/migrations/20261103000017_part2_ddc_230_259.sql', part2Sql);
fs.writeFileSync('supabase/migrations/20261103000017_part3_ddc_260_289.sql', part3Sql);
fs.writeFileSync('supabase/migrations/20261103000017_part4_ddc_290_299.sql', part4Sql);

console.log('=== PEMBUATAN FILE SQL KELAS 200-299 SELESAI ===');
console.log(`Part 1: supabase/migrations/20261103000017_part1_ddc_200_229.sql -> ${part1List.length} entri (${(part1Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Part 2: supabase/migrations/20261103000017_part2_ddc_230_259.sql -> ${part2List.length} entri (${(part2Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Part 3: supabase/migrations/20261103000017_part3_ddc_260_289.sql -> ${part3List.length} entri (${(part3Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Part 4: supabase/migrations/20261103000017_part4_ddc_290_299.sql -> ${part4List.length} entri (${(part4Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Total entri baru di 4 file: ${part1List.length + part2List.length + part3List.length + part4List.length}`);
