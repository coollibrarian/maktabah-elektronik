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
  referenceStatus: 'pending_human_verification' | 'deprecated';
  contentBlocks: { type: string; text: string }[];
  parentCode: string | null;
  level: number;
}

const resolvedData: ResolvedItem[] = JSON.parse(
  fs.readFileSync('scripts/resolved-100-199.json', 'utf-8')
);

// Filter out 100 which already exists in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '100');

// Sort by level ascending so parents are always inserted before children
candidatesToInsert.sort((a, b) => {
  if (a.level !== b.level) return a.level - b.level;
  return a.ddcCode.localeCompare(b.ddcCode, undefined, { numeric: true });
});

// Split into 3 logical parts
const part1List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 100 && codeNum < 140;
});

const part2List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 140 && codeNum < 160;
});

const part3List = candidatesToInsert.filter(r => {
  const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
  return codeNum >= 160 && codeNum < 200;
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
    `    -- 3. Impor Baris demi Baris Sesuai Tingkat Hierarki\n`;

  for (const item of items) {
    const parentLookup = item.parentCode
      ? `(SELECT id FROM public.ddc_references WHERE ddc_code = ${escapeSql(item.parentCode)} AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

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
      `            ${escapeSql(item.recordType)},\n` +
      `            ${escapeSql(item.referenceStatus)},\n` +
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

  sql += `    RAISE NOTICE '${title} BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;\nEND $$;\n`;
  return sql;
}

const part1Sql = buildSqlFile('Bagian 1 (DDC 100-139)', part1List);
const part2Sql = buildSqlFile('Bagian 2 (DDC 140-159)', part2List);
const part3Sql = buildSqlFile('Bagian 3 (DDC 160-199)', part3List);

fs.writeFileSync('supabase/migrations/20261103000016_part1_ddc_100_139.sql', part1Sql);
fs.writeFileSync('supabase/migrations/20261103000016_part2_ddc_140_159.sql', part2Sql);
fs.writeFileSync('supabase/migrations/20261103000016_part3_ddc_160_199.sql', part3Sql);

console.log('=== PEMBUATAN FILE SQL SELESAI ===');
console.log(`Part 1: supabase/migrations/20261103000016_part1_ddc_100_139.sql -> ${part1List.length} entri (${(part1Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Part 2: supabase/migrations/20261103000016_part2_ddc_140_159.sql -> ${part2List.length} entri (${(part2Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Part 3: supabase/migrations/20261103000016_part3_ddc_160_199.sql -> ${part3List.length} entri (${(part3Sql.length / 1024).toFixed(1)} KB)`);
console.log(`Total entri baru di 3 file: ${part1List.length + part2List.length + part3List.length}`);
