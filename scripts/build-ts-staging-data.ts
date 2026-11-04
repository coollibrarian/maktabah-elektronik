import * as fs from 'node:fs';
import * as path from 'node:path';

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

function generateTsStagingData() {
  const stagingData: Record<string, ExtractedRecord[]> = JSON.parse(
    fs.readFileSync('scripts/processed-staging-entries.json', 'utf-8')
  );

  const allEntries: ExtractedRecord[] = [];
  for (const entries of Object.values(stagingData)) {
    allEntries.push(...entries);
  }

  const fileContent = `/**
 * Data Master Referensi DDC 000–099 Ekstraksi PDF Resmi
 * Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
 * Total 685 entri terstruktur dengan parent_id, content_blocks, dan metadata PDF
 */

import { DdcReference } from '../types/database';

export const DDC_STAGING_ENTRIES_000_099: Partial<DdcReference>[] = ${JSON.stringify(allEntries.map(e => ({
    id: `ref-pdf-${e.ddcCode.replace(/[^a-zA-Z0-9]/g, '-')}`,
    source_id: '00000000-0000-0000-0000-000000000001',
    document_source_id: '00000000-0000-0000-0000-000000000002',
    authority_scope: 'international_standard',
    edition_version: '23',
    bibliographic_authority: 'oclc_international',
    source_schema: 'oclc_ddc23_summary',
    ddc_code: e.ddcCode,
    canonical_heading_id: e.titleId,
    canonical_heading_en: e.titleEn || null,
    raw_heading_pdf: e.rawLine,
    notation_level: e.notationLevel,
    parent_id: e.parentCodeGuess ? `ref-pdf-${e.parentCodeGuess.replace(/[^a-zA-Z0-9]/g, '-')}` : null,
    record_type: e.recordType,
    reference_status: e.referenceStatus,
    content_review_status: 'pending',
    is_active: true,
    is_classifiable: e.isClassifiable,
    content_blocks: e.contentBlocks,
    source_occurrences: [{
      pdf_file: e.pdfFileName,
      pdf_page: e.pdfPage,
      raw_title: e.rawLine
    }],
    source_pdf_page: e.pdfPage,
    notes: e.contentBlocks.map(b => b.text).join('\n') || null,
    created_at: '2026-11-03T00:00:00.000Z',
    updated_at: '2026-11-03T00:00:00.000Z'
  })), null, 2)};
`;

  fs.mkdirSync('src/data', { recursive: true });
  fs.writeFileSync('src/data/ddcStagingEntries000_099.ts', fileContent);
  console.log(`Generated src/data/ddcStagingEntries000_099.ts (${allEntries.length} entries)`);
}

generateTsStagingData();
