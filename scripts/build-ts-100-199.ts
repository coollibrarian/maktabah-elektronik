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
  referenceStatus: 'pending_human_verification' | 'deprecated';
  contentBlocks: { type: string; text: string }[];
  parentCode: string | null;
  level: number;
}

const resolvedData: ResolvedItem[] = JSON.parse(
  fs.readFileSync('scripts/resolved-100-199.json', 'utf-8')
);

// We keep all 460 candidate items (excluding 100 which is root main class)
const items = resolvedData.filter(r => r.ddcCode !== '100');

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
    source_occurrences: [
      {
        pdf_file: r.pdfFileName,
        pdf_page: r.pdfPage,
        raw_title: r.rawLine
      }
    ],
    source_pdf_page: r.pdfPage,
    notes: notesSummary || null
  };
});

const tsCode = `/**
 * Data Master Referensi DDC 100–199 Ekstraksi PDF Resmi
 * Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
 * Total 460 entri terstruktur dengan parent_id, content_blocks, dan metadata PDF
 */

import { DdcReference } from '../types/database';

export const DDC_STAGING_ENTRIES_100_199: Partial<DdcReference>[] = ${JSON.stringify(tsItems, null, 2)};
`;

fs.writeFileSync('src/data/ddcStagingEntries100_199.ts', tsCode);
console.log('Staging TS file created: src/data/ddcStagingEntries100_199.ts');
console.log(`Total entri: ${tsItems.length}`);
