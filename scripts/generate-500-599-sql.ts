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
  fs.readFileSync('scripts/resolved-500-599.json', 'utf-8')
);

// Filter out 500 which is root main class in DB
const candidatesToInsert = resolvedData.filter(r => r.ddcCode !== '500');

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
      : `(SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1)`;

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

// 9 clean parts strictly under 450 KB
const partsDef: { name: string; fileSuffix: string; filter: (item: ResolvedItem) => boolean }[] = [
  {
    name: 'DDC 500.1–519 (Ilmu Pengetahuan Alam Umum & Matematika)',
    fileSuffix: 'part01_ddc_500_519.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 500 && codeNum < 520;
    }
  },
  {
    name: 'DDC 520–529 (Astronomi & Ilmu Terkait)',
    fileSuffix: 'part02_ddc_520_529.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 520 && codeNum < 530;
    }
  },
  {
    name: 'DDC 530–539 (Fisika)',
    fileSuffix: 'part03_ddc_530_539.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 530 && codeNum < 540;
    }
  },
  {
    name: 'DDC 540–549 (Kimia & Ilmu Terkait)',
    fileSuffix: 'part04_ddc_540_549.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 540 && codeNum < 550;
    }
  },
  {
    name: 'DDC 550–559 (Ilmu Bumi / Geosains)',
    fileSuffix: 'part05_ddc_550_559.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 550 && codeNum < 560;
    }
  },
  {
    name: 'DDC 560–569 (Paleontologi & Fosil)',
    fileSuffix: 'part06_ddc_560_569.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 560 && codeNum < 570;
    }
  },
  {
    name: 'DDC 570–579 (Biologi & Ilmu Hayat)',
    fileSuffix: 'part07_ddc_570_579.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 570 && codeNum < 580;
    }
  },
  {
    name: 'DDC 580–589 (Tanaman / Botani)',
    fileSuffix: 'part08_ddc_580_589.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 580 && codeNum < 590;
    }
  },
  {
    name: 'DDC 590–599 (Hewan / Zoologi)',
    fileSuffix: 'part09_ddc_590_599.sql',
    filter: r => {
      const codeNum = parseFloat(r.ddcCode.split(/[-–.]/)[0]);
      return codeNum >= 590 && codeNum < 600;
    }
  }
];

const migrationsDir = path.join(process.cwd(), 'supabase', 'migrations');
if (!fs.existsSync(migrationsDir)) {
  fs.mkdirSync(migrationsDir, { recursive: true });
}

const summary: any[] = [];
let totalPartitionedItems = 0;

partsDef.forEach((def, idx) => {
  const partNum = idx + 1;
  const items = candidatesToInsert.filter(def.filter);
  totalPartitionedItems += items.length;

  const fileName = `20261103000020_${def.fileSuffix}`;
  const filePath = path.join(migrationsDir, fileName);
  const sql = buildSqlFile(def.name, items, partNum, partsDef.length);

  fs.writeFileSync(filePath, sql, 'utf-8');
  const sizeBytes = fs.statSync(filePath).size;
  const sizeKB = (sizeBytes / 1024).toFixed(2);

  console.log(`Bagian ${partNum}: ${fileName} (${items.length} entri, ${sizeKB} KB)`);
  summary.push({
    part: partNum,
    fileName,
    name: def.name,
    count: items.length,
    sizeBytes,
    sizeKB: `${sizeKB} KB`
  });
});

console.log(`\nTOTAL ENTRI TERPARTISI: ${totalPartitionedItems} dari ${candidatesToInsert.length} kandidat.`);
fs.writeFileSync('scripts/sql-summary-500-599.json', JSON.stringify(summary, null, 2));
