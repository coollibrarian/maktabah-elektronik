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
  fs.readFileSync('scripts/resolved-800-899.json', 'utf-8')
);

// Filter out 800 which is root main class already in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '800');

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
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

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
    title: 'DDC 800–809 (Kesusastraan Umum, Retorika & Aneka Ragam Sastra)',
    fileSuffix: 'part01_ddc_800_809.sql',
    predicate: r => r.ddcCode.startsWith('80')
  },
  {
    title: 'DDC 810–819 (Kesusastraan Amerika dalam Bahasa Inggris)',
    fileSuffix: 'part02_ddc_810_819.sql',
    predicate: r => r.ddcCode.startsWith('81')
  },
  {
    title: 'DDC 820–829 (Kesusastraan Inggris & Inggris Kuno / Anglo-Saxon)',
    fileSuffix: 'part03_ddc_820_829.sql',
    predicate: r => r.ddcCode.startsWith('82')
  },
  {
    title: 'DDC 830–839 (Kesusastraan Bahasa Jerman & Sastra Terkait)',
    fileSuffix: 'part04_ddc_830_839.sql',
    predicate: r => r.ddcCode.startsWith('83')
  },
  {
    title: 'DDC 840–849 (Kesusastraan Bahasa Prancis & Roman Terkait)',
    fileSuffix: 'part05_ddc_840_849.sql',
    predicate: r => r.ddcCode.startsWith('84')
  },
  {
    title: 'DDC 850–859 (Kesusastraan Bahasa Italia, Rumania & Retoroman)',
    fileSuffix: 'part06_ddc_850_859.sql',
    predicate: r => r.ddcCode.startsWith('85')
  },
  {
    title: 'DDC 860–869 (Kesusastraan Bahasa Spanyol & Portugis)',
    fileSuffix: 'part07_ddc_860_869.sql',
    predicate: r => r.ddcCode.startsWith('86')
  },
  {
    title: 'DDC 870–879 (Kesusastraan Bahasa Latin & Bahasa Italik Terkait)',
    fileSuffix: 'part08_ddc_870_879.sql',
    predicate: r => r.ddcCode.startsWith('87')
  },
  {
    title: 'DDC 880–889 (Kesusastraan Bahasa Yunani Klasik & Modern)',
    fileSuffix: 'part09_ddc_880_889.sql',
    predicate: r => r.ddcCode.startsWith('88')
  },
  {
    title: 'DDC 890–894 (Kesusastraan Indo-Eropa Lain, Semit, Afro-Asiatik & Altaik)',
    fileSuffix: 'part10_ddc_890_894.sql',
    predicate: r => /^(?:89[0-4])/.test(r.ddcCode)
  },
  {
    title: 'DDC 895–899 (Kesusastraan Asia Timur, Afrika & Indonesia 899.221)',
    fileSuffix: 'part11_ddc_895_899.sql',
    predicate: r => /^(?:89[5-9])/.test(r.ddcCode)
  }
];

async function main() {
  console.log(`=== GENERASI MIGRASI SQL TERPARTISI DDC 800-899 ===\n`);
  console.log(`Total kandidat yang akan dimasukkan: ${candidatesToInsert.length} entri.\n`);

  const migrationDir = path.join(process.cwd(), 'supabase', 'migrations');
  const baseMigrationTimestamp = '20261103000023';

  const summary: {
    fileName: string;
    title: string;
    entryCount: number;
    fileSizeBytes: number;
    fileSizeKB: string;
  }[] = [];

  let totalAllocated = 0;
  const allocatedCodes = new Set<string>();

  for (let idx = 0; idx < partDefs.length; idx++) {
    const partDef = partDefs[idx];
    const partNum = idx + 1;
    const items = candidatesToInsert.filter(partDef.predicate);

    for (const item of items) {
      if (allocatedCodes.has(item.ddcCode)) {
        console.warn(`PERINGATAN: Kode ${item.ddcCode} dialokasikan lebih dari 1 kali!`);
      }
      allocatedCodes.add(item.ddcCode);
    }

    totalAllocated += items.length;

    const fullFileName = `${baseMigrationTimestamp}_${partDef.fileSuffix}`;
    const filePath = path.join(migrationDir, fullFileName);
    const sqlContent = buildSqlFile(partDef.title, items, partNum, partDefs.length);

    fs.writeFileSync(filePath, sqlContent, 'utf-8');
    const stat = fs.statSync(filePath);

    summary.push({
      fileName: fullFileName,
      title: partDef.title,
      entryCount: items.length,
      fileSizeBytes: stat.size,
      fileSizeKB: (stat.size / 1024).toFixed(1) + ' KB'
    });

    console.log(`Part ${String(partNum).padStart(2, '0')}: ${fullFileName}`);
    console.log(`  -> ${items.length} entri, ${(stat.size / 1024).toFixed(1)} KB`);
  }

  console.log(`\nTOTAL ENTRI DIEKSPOR KE SQL: ${totalAllocated} (target: ${candidatesToInsert.length})`);
  if (totalAllocated !== candidatesToInsert.length) {
    const unallocated = candidatesToInsert.filter(c => !allocatedCodes.has(c.ddcCode));
    console.error(`ERROR: Ada ${unallocated.length} entri yang tidak teralokasi:`, unallocated.map(u => u.ddcCode));
    process.exit(1);
  }

  fs.writeFileSync('scripts/sql-summary-800-899.json', JSON.stringify(summary, null, 2));

  // Build frontend staging entries file
  console.log('\n=== MEMBUAT DATA STAGING FRONTEND src/data/ddcStagingEntries800_899.ts ===');
  const stagingItems = candidatesToInsert.map(item => ({
    id: `oclc-ddc23-${item.ddcCode}`,
    ddc_code: item.ddcCode,
    canonical_heading_id: item.titleId,
    canonical_heading_en: item.titleEn || null,
    raw_heading_pdf: item.rawLine,
    notation_level: item.level,
    parent_ddc_code: item.parentCode,
    record_type: item.recordType,
    reference_status: item.referenceStatus,
    content_review_status: 'pending',
    is_active: true,
    is_classifiable: item.isClassifiable,
    content_blocks: item.contentBlocks,
    source_occurrences: item.sourceOccurrences,
    source_pdf_page: item.pdfPage,
    notes: item.contentBlocks.filter(b => b.type !== 'group_header').map(b => b.text).join('\n') || null
  }));

  const stagingTsContent = `// DDC Staging Entries for Class 800-899 (Kesusastraan & Sastra)
// Total entries: ${stagingItems.length}
// Generated automatically from verified OCR and hierarchy resolver

export const DDC_STAGING_ENTRIES_800_899: any[] = ${JSON.stringify(stagingItems, null, 2)};
`;

  fs.writeFileSync('src/data/ddcStagingEntries800_899.ts', stagingTsContent, 'utf-8');
  const stagingStat = fs.statSync('src/data/ddcStagingEntries800_899.ts');
  console.log(`File staging dibuat: src/data/ddcStagingEntries800_899.ts (${(stagingStat.size / 1024).toFixed(1)} KB, ${stagingItems.length} entri)`);
}

main().catch(console.error);
