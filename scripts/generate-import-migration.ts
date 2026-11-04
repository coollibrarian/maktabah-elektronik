import * as fs from 'node:fs';

interface ExtractedBlock {
  type: 'scope_note' | 'inclusion_note' | 'exclusion_note' | 'example' | 'see_also' | 'note' | 'group_header';
  text: string;
}

interface ExtractedRecord {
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

function escapeSql(str: string | null | undefined): string {
  if (str === null || str === undefined) return 'NULL';
  return `'${str.replace(/'/g, "''")}'`;
}

function generateMigrationSql() {
  const stagingData: Record<string, ExtractedRecord[]> = JSON.parse(
    fs.readFileSync('scripts/processed-staging-entries.json', 'utf-8')
  );

  let sql = `-- ====================================================================\n`;
  sql += `-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُONِيَّةٌ\n`;
  sql += `-- Migration 15: Impor Massal Master Referensi DDC 000–099 dari Naskah PDF\n`;
  sql += `-- Versi: 1.0 (Strict Authority: OCLC_DDC23, Pending Human Verification)\n`;
  sql += `-- ====================================================================\n\n`;

  sql += `DO $$\n`;
  sql += `DECLARE\n`;
  sql += `    v_src_id UUID;\n`;
  sql += `    v_doc_id UUID;\n`;
  sql += `    v_inserted_count INT := 0;\n`;
  sql += `    v_skipped_count INT := 0;\n`;
  sql += `BEGIN\n`;
  sql += `    -- 1. Verifikasi Keberadaan Sumber Otoritas OCLC_DDC23\n`;
  sql += `    SELECT id INTO v_src_id \n`;
  sql += `    FROM public.ddc_sources \n`;
  sql += `    WHERE source_code = 'OCLC_DDC23' AND authority_scope = 'international_standard' AND edition_or_version = '23';\n\n`;
  sql += `    IF v_src_id IS NULL THEN\n`;
  sql += `        RAISE EXCEPTION 'GAGAL IMPOR DDC: Sumber otoritas OCLC_DDC23 edisi 23 tidak ditemukan di public.ddc_sources.';\n`;
  sql += `    END IF;\n\n`;

  sql += `    -- 2. Ambil ID Dokumen Kompilasi PDF\n`;
  sql += `    SELECT id INTO v_doc_id \n`;
  sql += `    FROM public.ddc_documents \n`;
  sql += `    WHERE document_code = 'DDC_COMPILATION_PDF_000_900';\n\n`;

  // Process entries ordered by notationLevel ascending (level 2, then level 3, level 4, level 5)
  const allEntries: ExtractedRecord[] = [];
  for (const entries of Object.values(stagingData)) {
    allEntries.push(...entries);
  }

  allEntries.sort((a, b) => a.notationLevel - b.notationLevel);

  sql += `    -- 3. Impor Baris demi Baris Sesuai Tingkat Hierarki (Level 2 -> 3 -> 4 -> 5)\n`;

  for (const item of allEntries) {
    const parentSubquery = item.parentCodeGuess
      ? `(SELECT id FROM public.ddc_references WHERE ddc_code = ${escapeSql(item.parentCodeGuess)} AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`
      : 'NULL';

    const occurrencesJson = JSON.stringify([{
      pdf_file: item.pdfFileName,
      pdf_page: item.pdfPage,
      raw_title: item.rawLine
    }]);

    const contentBlocksJson = JSON.stringify(item.contentBlocks);

    sql += `    IF NOT EXISTS (\n`;
    sql += `        SELECT 1 FROM public.ddc_references \n`;
    sql += `        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = ${escapeSql(item.ddcCode)}\n`;
    sql += `    ) THEN\n`;
    sql += `        INSERT INTO public.ddc_references (\n`;
    sql += `            source_id,\n`;
    sql += `            document_source_id,\n`;
    sql += `            authority_scope,\n`;
    sql += `            edition_version,\n`;
    sql += `            bibliographic_authority,\n`;
    sql += `            source_schema,\n`;
    sql += `            ddc_code,\n`;
    sql += `            canonical_heading_id,\n`;
    sql += `            canonical_heading_en,\n`;
    sql += `            raw_heading_pdf,\n`;
    sql += `            notation_level,\n`;
    sql += `            parent_id,\n`;
    sql += `            record_type,\n`;
    sql += `            reference_status,\n`;
    sql += `            content_review_status,\n`;
    sql += `            is_active,\n`;
    sql += `            is_classifiable,\n`;
    sql += `            content_blocks,\n`;
    sql += `            source_occurrences,\n`;
    sql += `            source_pdf_page,\n`;
    sql += `            notes\n`;
    sql += `        ) VALUES (\n`;
    sql += `            v_src_id,\n`;
    sql += `            v_doc_id,\n`;
    sql += `            'international_standard',\n`;
    sql += `            '23',\n`;
    sql += `            'oclc_international',\n`;
    sql += `            'oclc_ddc23_summary',\n`;
    sql += `            ${escapeSql(item.ddcCode)},\n`;
    sql += `            ${escapeSql(item.titleId)},\n`;
    sql += `            ${escapeSql(item.titleEn)},\n`;
    sql += `            ${escapeSql(item.rawLine)},\n`;
    sql += `            ${item.notationLevel},\n`;
    sql += `            ${parentSubquery},\n`;
    sql += `            '${item.recordType}',\n`;
    sql += `            '${item.referenceStatus}',\n`;
    sql += `            'pending',\n`;
    sql += `            TRUE,\n`;
    sql += `            ${item.isClassifiable ? 'TRUE' : 'FALSE'},\n`;
    sql += `            '${contentBlocksJson.replace(/'/g, "''")}'::jsonb,\n`;
    sql += `            '${occurrencesJson.replace(/'/g, "''")}'::jsonb,\n`;
    sql += `            ${item.pdfPage},\n`;
    sql += `            ${escapeSql(item.contentBlocks.map(b => b.text).join('\n') || null)}\n`;
    sql += `        );\n`;
    sql += `        v_inserted_count := v_inserted_count + 1;\n`;
    sql += `    ELSE\n`;
    sql += `        v_skipped_count := v_skipped_count + 1;\n`;
    sql += `    END IF;\n\n`;
  }

  sql += `    RAISE NOTICE 'SUKSES IMPOR DDC 000-099: % entri baru tersimpan, % entri dilewati.', v_inserted_count, v_skipped_count;\n`;
  sql += `END $$;\n`;

  fs.writeFileSync('supabase/migrations/20261103000015_import_ddc_000_099_pdf.sql', sql);
  console.log(`Migration created: supabase/migrations/20261103000015_import_ddc_000_099_pdf.sql (${allEntries.length} entries)`);
}

generateMigrationSql();
