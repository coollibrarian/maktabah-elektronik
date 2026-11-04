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
  fs.readFileSync('scripts/resolved-700-799.json', 'utf-8')
);

// Filter out 700 which is root main class in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '700');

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
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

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
    title: 'DDC 700–709 (Kesenian Umum & Seni Rupa)',
    fileSuffix: 'part01_ddc_700_709.sql',
    predicate: r => r.ddcCode.startsWith('70')
  },
  {
    title: 'DDC 710–719 (Arsitektur Perkotaan & Lanskap)',
    fileSuffix: 'part02_ddc_710_719.sql',
    predicate: r => r.ddcCode.startsWith('71')
  },
  {
    title: 'DDC 720–729 (Arsitektur & Desain Struktur)',
    fileSuffix: 'part03_ddc_720_729.sql',
    predicate: r => r.ddcCode.startsWith('72')
  },
  {
    title: 'DDC 730–739 (Seni Patung, Keramik & Seni Logam)',
    fileSuffix: 'part04_ddc_730_739.sql',
    predicate: r => r.ddcCode.startsWith('73')
  },
  {
    title: 'DDC 740–749 (Seni Grafika, Seni Dekoratif & Kerajinan)',
    fileSuffix: 'part05_ddc_740_749.sql',
    predicate: r => r.ddcCode.startsWith('74')
  },
  {
    title: 'DDC 750–759 (Seni Lukis & Lukisan)',
    fileSuffix: 'part06_ddc_750_759.sql',
    predicate: r => r.ddcCode.startsWith('75')
  },
  {
    title: 'DDC 760–769 (Seni Mencetak, Litografi & Percetakan)',
    fileSuffix: 'part07_ddc_760_769.sql',
    predicate: r => r.ddcCode.startsWith('76')
  },
  {
    title: 'DDC 770–779 (Fotografi, Seni Komputer & Sinematografi)',
    fileSuffix: 'part08_ddc_770_779.sql',
    predicate: r => r.ddcCode.startsWith('77')
  },
  {
    title: 'DDC 780–782 (Musik Umum, Teori Musik & Vokal)',
    fileSuffix: 'part09_ddc_780_782.sql',
    predicate: r => r.ddcCode.startsWith('780') || r.ddcCode.startsWith('781') || r.ddcCode.startsWith('782')
  },
  {
    title: 'DDC 783–789 (Musik Suara Tunggal, Ansambel & Alat Musik)',
    fileSuffix: 'part10_ddc_783_789.sql',
    predicate: r => /^(?:78[3-9])/.test(r.ddcCode)
  },
  {
    title: 'DDC 790–795 (Rekreasi, Pertunjukan, Hiburan & Permainan)',
    fileSuffix: 'part11_ddc_790_795.sql',
    predicate: r => /^(?:79[0-5])/.test(r.ddcCode)
  },
  {
    title: 'DDC 796.0–796.3 (Olahraga Atletik, Basket, Voli & Sepak Bola)',
    fileSuffix: 'part12_ddc_796_0_796_3.sql',
    predicate: r => r.ddcCode === '796' || /^796\.[0-3]/.test(r.ddcCode)
  },
  {
    title: 'DDC 796.4–799 (Gimnastik, Sepeda, Beladiri, Olahraga Air & Berburu)',
    fileSuffix: 'part13_ddc_796_4_799.sql',
    predicate: r => /^796\.[4-9]/.test(r.ddcCode) || /^(?:79[7-9])/.test(r.ddcCode)
  }
];

async function main() {
  console.log(`=== GENERASI MIGRASI SQL TERPARTISI DDC 700-799 ===\n`);
  console.log(`Total kandidat yang akan dimasukkan: ${candidatesToInsert.length} entri.\n`);

  const migrationDir = path.join(process.cwd(), 'supabase', 'migrations');
  const baseMigrationTimestamp = '20261103000022';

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

  fs.writeFileSync('scripts/sql-summary-700-799.json', JSON.stringify(summary, null, 2));

  // Build frontend staging entries file
  console.log('\n=== MEMBUAT DATA STAGING FRONTEND src/data/ddcStagingEntries700_799.ts ===');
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

  const stagingTsContent = `// DDC Staging Entries for Class 700-799 (Kesenian, Hiburan, Olahraga)
// Total entries: ${stagingItems.length}
// Generated automatically from verified OCR and hierarchy resolver

export const DDC_STAGING_ENTRIES_700_799: any[] = ${JSON.stringify(stagingItems, null, 2)};
`;

  fs.writeFileSync('src/data/ddcStagingEntries700_799.ts', stagingTsContent, 'utf-8');
  const stagingStat = fs.statSync('src/data/ddcStagingEntries700_799.ts');
  console.log(`File staging dibuat: src/data/ddcStagingEntries700_799.ts (${(stagingStat.size / 1024).toFixed(1)} KB, ${stagingItems.length} entri)`);
}

main().catch(console.error);
