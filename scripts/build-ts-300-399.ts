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
  sourceOccurrences: any[];
}

const resolvedData: ResolvedItem[] = JSON.parse(
  fs.readFileSync('scripts/resolved-300-399.json', 'utf-8')
);

// We keep all 2051 candidate items (excluding 300 which is root main class)
const items = resolvedData.filter(r => r.ddcCode !== '300');

const tsItems = items.map(r => {
  const notesSummary = r.contentBlocks
    .filter(b => b.type !== 'group_header')
    .map(b => b.text)
    .join('\n');

  return {
    id: `ref-pdf-${r.ddcCode.toLowerCase().replace(/[^a-z0-9]+/g, '-')}`,
    source_id: '00000000-0000-0000-0000-000000000001',
    document_source_id: '00000000-0000-0000-0000-000000000002',
    authority_scope: 'international_standard',
    edition_version: '23',
    bibliographic_authority: 'oclc_international',
    source_schema: 'oclc_ddc23_summary',
    ddc_code: r.ddcCode,
    canonical_heading_id: r.titleId,
    canonical_heading_en: r.titleEn || null,
    raw_heading_pdf: r.rawLine,
    notation_level: r.level,
    parent_id: r.parentCode ? `ref-pdf-${r.parentCode.toLowerCase().replace(/[^a-z0-9]+/g, '-')}` : null,
    record_type: r.recordType,
    reference_status: r.referenceStatus,
    content_review_status: 'pending',
    is_active: true,
    is_classifiable: r.isClassifiable,
    content_blocks: r.contentBlocks,
    source_occurrences: r.sourceOccurrences,
    source_pdf_page: r.pdfPage,
    notes: notesSummary || null
  };
});

const tsFileContent = `import { DdcReference } from '../types/database';

/**
 * Maktabah Elektronik — Data Staging / Fallback Referensi DDC Kelas 300–399 (Ilmu-ilmu Sosial)
 * Sumber: Dokumen PDF Resmi DDC Kelas 300–399 (OCLC DDC 23)
 * Total entri: ${tsItems.length}
 */
export const DDC_STAGING_ENTRIES_300_399: Partial<DdcReference>[] = ${JSON.stringify(tsItems, null, 2)};
`;

fs.writeFileSync('src/data/ddcStagingEntries300_399.ts', tsFileContent);
console.log(`Berhasil membuat src/data/ddcStagingEntries300_399.ts dengan ${tsItems.length} entri.`);
