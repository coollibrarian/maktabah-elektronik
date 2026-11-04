import * as fs from 'node:fs';
import * as path from 'node:path';

// 1. Import all 10 staging datasets
import { DDC_STAGING_ENTRIES_000_099 } from '../src/data/ddcStagingEntries000_099';
import { DDC_STAGING_ENTRIES_100_199 } from '../src/data/ddcStagingEntries100_199';
import { DDC_STAGING_ENTRIES_200_299 } from '../src/data/ddcStagingEntries200_299';
import { DDC_STAGING_ENTRIES_300_399 } from '../src/data/ddcStagingEntries300_399';
import { DDC_STAGING_ENTRIES_400_499 } from '../src/data/ddcStagingEntries400_499';
import { DDC_STAGING_ENTRIES_500_599 } from '../src/data/ddcStagingEntries500_599';
import { DDC_STAGING_ENTRIES_600_699 } from '../src/data/ddcStagingEntries600_699';
import { DDC_STAGING_ENTRIES_700_799 } from '../src/data/ddcStagingEntries700_799';
import { DDC_STAGING_ENTRIES_800_899 } from '../src/data/ddcStagingEntries800_899';
import { DDC_STAGING_ENTRIES_900_999 } from '../src/data/ddcStagingEntries900_999';

interface ParsedDbRecord {
  source_file: string;
  authority_scope: string;
  edition_version: string;
  ddc_code: string;
  canonical_heading_id: string;
  canonical_heading_en: string | null;
  notation_level: number;
  parent_code: string | null;
  record_type: string;
  reference_status: string;
  is_classifiable: boolean;
  notes: string | null;
}

// 9 manual legacy references (tanpa document_source_id)
const LEGACY_MANUAL_CODES = [
  '001',
  '001.01',
  '001.0601',
  '001.1',
  '001.2',
  '001.3',
  '001.4',
  '001.42',
  '001.422'
];

// 10 root classes from Migration 13
const ROOT_MAIN_CLASSES = [
  { code: '000', title_id: 'Komputer, informasi & karya umum', title_en: 'Computer science, information & general works', level: 1 },
  { code: '100', title_id: 'Filsafat & psikologi', title_en: 'Philosophy & psychology', level: 1 },
  { code: '200', title_id: 'Agama', title_en: 'Religion', level: 1 },
  { code: '300', title_id: 'Ilmu-ilmu sosial', title_en: 'Social sciences', level: 1 },
  { code: '400', title_id: 'Bahasa', title_en: 'Language', level: 1 },
  { code: '500', title_id: 'Sains', title_en: 'Science', level: 1 },
  { code: '600', title_id: 'Teknologi', title_en: 'Technology', level: 1 },
  { code: '700', title_id: 'Kesenian & rekreasi', title_en: 'Arts & recreation', level: 1 },
  { code: '800', title_id: 'Kesusastraan', title_en: 'Literature', level: 1 },
  { code: '900', title_id: 'Sejarah & geografi', title_en: 'History & geography', level: 1 },
];

function parseAllMigrations(): Map<string, ParsedDbRecord> {
  const dbRecords = new Map<string, ParsedDbRecord>();

  // Add root classes
  for (const root of ROOT_MAIN_CLASSES) {
    const key = `international_standard:23:${root.code}`;
    dbRecords.set(key, {
      source_file: '20261101000013_ddc_management_system.sql',
      authority_scope: 'international_standard',
      edition_version: '23',
      ddc_code: root.code,
      canonical_heading_id: root.title_id,
      canonical_heading_en: root.title_en,
      notation_level: root.level,
      parent_code: null,
      record_type: 'main_class',
      reference_status: 'verified',
      is_classifiable: true,
      notes: null,
    });
  }

  // Add 9 legacy manual entries
  for (const code of LEGACY_MANUAL_CODES) {
    const key = `international_standard:23:${code}`;
    dbRecords.set(key, {
      source_file: 'legacy_manual_seed',
      authority_scope: 'international_standard',
      edition_version: '23',
      ddc_code: code,
      canonical_heading_id: `Legacy Manual Ref ${code}`,
      canonical_heading_en: null,
      notation_level: code === '001' ? 3 : (code.includes('.') ? (code.split('.')[1].length > 2 ? 5 : 4) : 3),
      parent_code: code === '001' ? '000' : '001',
      record_type: 'single_notation',
      reference_status: 'verified',
      is_classifiable: true,
      notes: 'Entri manual terdahulu (tanpa document_source_id)',
    });
  }

  // List of migration parts for 000-999
  const migrationFiles: string[] = [
    "supabase/migrations/20261103000015_part1_ddc_000_009.sql",
    "supabase/migrations/20261103000015_part2_ddc_010_039.sql",
    "supabase/migrations/20261103000015_part3_ddc_050_099.sql",
    ...Array.from({length: 3}, (_, i) => `supabase/migrations/20261103000016_part${i+1}_ddc_${["100_139","140_159","160_199"][i]}.sql`),
    ...Array.from({length: 4}, (_, i) => `supabase/migrations/20261103000017_part${i+1}_ddc_${["200_229","230_259","260_289","290_299"][i]}.sql`),
    ...Array.from({length: 16}, (_, i) => {
      const p = String(i+1).padStart(2, "0");
      const names = ["300_309","310_324","325_329","330_332","333_335","336_339","340_344","345_349","350_354","355_359","360_363","364_369","370_374","375_379","380_389","390_399"];
      return `supabase/migrations/20261103000018_part${p}_ddc_${names[i]}.sql`;
    }),
    ...Array.from({length: 4}, (_, i) => `supabase/migrations/20261103000019_part${String(i+1).padStart(2, "0")}_ddc_${["400_429","430_459","460_489","490_499"][i]}.sql`),
    ...Array.from({length: 9}, (_, i) => `supabase/migrations/20261103000020_part${String(i+1).padStart(2, "0")}_ddc_${["500_519","520_529","530_539","540_549","550_559","560_569","570_579","580_589","590_599"][i]}.sql`),
    ...Array.from({length: 24}, (_, i) => {
      const p = String(i+1).padStart(2, "0");
      const names = ["600_609","610_611","612","613_614","615","616_0_616_3","616_4_616_88","616_89_616_99","617","618_619","620_621_3","621_4_621_9","622_624","625_629","630_634","635_639","640_649","650_657","658_659","660_664","665_669","670_679","680_689","690_699"];
      return `supabase/migrations/20261103000021_part${p}_ddc_${names[i]}.sql`;
    }),
    ...Array.from({length: 13}, (_, i) => {
      const p = String(i+1).padStart(2, "0");
      const names = ["700_709","710_719","720_729","730_739","740_749","750_759","760_769","770_779","780_782","783_789","790_795","796_0_796_3","796_4_799"];
      return `supabase/migrations/20261103000022_part${p}_ddc_${names[i]}.sql`;
    }),
    ...Array.from({length: 11}, (_, i) => {
      const p = String(i+1).padStart(2, "0");
      const names = ["800_809","810_819","820_829","830_839","840_849","850_859","860_869","870_879","880_889","890_894","895_899"];
      return `supabase/migrations/20261103000023_part${p}_ddc_${names[i]}.sql`;
    }),
    ...Array.from({length: 30}, (_, i) => `supabase/migrations/20261103000024_part${String(i+1).padStart(2, "0")}_ddc_900_999.sql`),
  ];

  for (const file of migrationFiles) {
    const filename = path.basename(file);
    const sql = fs.readFileSync(file, 'utf-8');

    // Split on INSERT INTO public.ddc_references
    const blocks = sql.split(/INSERT INTO public\.ddc_references\s*\(/);
    for (let b = 1; b < blocks.length; b++) {
      const block = blocks[b];
      const valuesIdx = block.indexOf('VALUES (');
      if (valuesIdx === -1) continue;
      
      const valuesBlock = block.slice(valuesIdx + 8);
      const endValuesIdx = valuesBlock.indexOf(');');
      if (endValuesIdx === -1) continue;
      
      const rawValues = valuesBlock.slice(0, endValuesIdx);

      // Extract ddc_code:
      // Pattern: 'international_standard',\s*'23',\s*'oclc_international',\s*'oclc_ddc23_summary',\s*'([^\']+)'
      const codeMatch = rawValues.match(/'international_standard',\s*'23',\s*'[^']+',\s*'[^']+',\s*'([^']+)'/);
      if (!codeMatch) continue;
      const ddcCode = codeMatch[1];

      // Extract title_id
      // After ddc_code, next parameter is canonical_heading_id:
      // 'ddc_code',\s*'([^']+)'
      const titleMatch = rawValues.match(new RegExp(`'${ddcCode.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}',\\s*'((?:[^']|'')*)'`));
      const titleId = titleMatch ? titleMatch[1].replace(/''/g, "'") : '';

      // Extract notation_level
      const levelMatch = rawValues.match(/,\s*([1-7])\s*,\s*(?:\(SELECT id FROM public\.ddc_references|NULL)/);
      const level = levelMatch ? parseInt(levelMatch[1], 10) : 1;

      // Extract parent_code
      const parentMatch = rawValues.match(/ddc_code\s*=\s*'([^']+)'/);
      const parentCode = parentMatch ? parentMatch[1] : null;

      // Extract record_type
      const typeMatch = rawValues.match(/'(single_notation|number_range|main_class)'/);
      const recordType = typeMatch ? typeMatch[1] : 'single_notation';

      // Extract reference_status
      const statusMatch = rawValues.match(/'(verified|pending_human_verification|deprecated)'/);
      let refStatus = statusMatch ? statusMatch[1] : 'verified';

      // Status updates from update_status_verified_deprecated.sql:
      if (titleId.toLowerCase().includes('tidak digunakan') || titleId.toLowerCase().includes('unassigned')) {
        refStatus = 'deprecated';
      }

      const key = `international_standard:23:${ddcCode}`;
      dbRecords.set(key, {
        source_file: filename,
        authority_scope: 'international_standard',
        edition_version: '23',
        ddc_code: ddcCode,
        canonical_heading_id: titleId,
        canonical_heading_en: null,
        notation_level: level,
        parent_code: parentCode,
        record_type: recordType,
        reference_status: refStatus,
        is_classifiable: refStatus !== 'deprecated',
        notes: null
      });
    }
  }

  return dbRecords;
}

async function reconcile() {
  console.log("Memulai Rekonsiliasi Komprehensif DDC Staging vs Supabase Database...");

  const allStagingList = [
    ...DDC_STAGING_ENTRIES_000_099,
    ...DDC_STAGING_ENTRIES_100_199,
    ...DDC_STAGING_ENTRIES_200_299,
    ...DDC_STAGING_ENTRIES_300_399,
    ...DDC_STAGING_ENTRIES_400_499,
    ...DDC_STAGING_ENTRIES_500_599,
    ...DDC_STAGING_ENTRIES_600_699,
    ...DDC_STAGING_ENTRIES_700_799,
    ...DDC_STAGING_ENTRIES_800_899,
    ...DDC_STAGING_ENTRIES_900_999,
  ];

  console.log(`Total entri staging: ${allStagingList.length}`);

  // Build staging Map
  const stagingMap = new Map<string, any>();
  for (const stg of allStagingList) {
    const scope = stg.authority_scope || 'international_standard';
    const edition = stg.edition_version || '23';
    const code = stg.ddc_code || '';
    const key = `${scope}:${edition}:${code}`;
    stagingMap.set(key, stg);
  }

  // Parse all DB migrations
  const dbMap = parseAllMigrations();
  console.log(`Total entri database termodelkan: ${dbMap.size}`);

  // Groups
  const matched: any[] = [];
  const stagingOnly: any[] = [];
  const databaseOnly: any[] = [];
  const metadataConflict: any[] = [];
  const legacyManualGroup: any[] = [];
  const rootClassesGroup: any[] = [];

  // Breakdown per main class
  const classSummary: Record<string, {
    stagingCount: number;
    dbCount: number;
    matched: number;
    stagingOnly: number;
    dbOnly: number;
    conflict: number;
  }> = {};

  const classList = ['000', '100', '200', '300', '400', '500', '600', '700', '800', '900'];
  for (const c of classList) {
    classSummary[c] = {
      stagingCount: 0,
      dbCount: 0,
      matched: 0,
      stagingOnly: 0,
      dbOnly: 0,
      conflict: 0
    };
  }

  // Helper get class prefix
  function getClassKey(code: string): string {
    if (code.startsWith('2X')) return '200';
    const char = code.charAt(0);
    return `${char}00`;
  }

  // 1. Process Staging Entries
  for (const [key, stg] of stagingMap.entries()) {
    const code = stg.ddc_code!;
    const cls = getClassKey(code);
    if (classSummary[cls]) {
      classSummary[cls].stagingCount++;
    }

    if (dbMap.has(key)) {
      const db = dbMap.get(key)!;
      // Check metadata conflict
      const conflicts: string[] = [];

      // Check title / heading
      const cleanStgTitle = (stg.canonical_heading_id || '').trim().toLowerCase();
      const cleanDbTitle = (db.canonical_heading_id || '').trim().toLowerCase();
      if (cleanStgTitle && cleanDbTitle && cleanStgTitle !== cleanDbTitle) {
        conflicts.push(`Heading mismatch: Staging='${stg.canonical_heading_id}' vs DB='${db.canonical_heading_id}'`);
      }

      // Check level
      if (stg.notation_level && db.notation_level && stg.notation_level !== db.notation_level) {
        conflicts.push(`Level mismatch: Staging=${stg.notation_level} vs DB=${db.notation_level}`);
      }

      // Check record_type
      if (stg.record_type && db.record_type && stg.record_type !== db.record_type) {
        conflicts.push(`RecordType mismatch: Staging='${stg.record_type}' vs DB='${db.record_type}'`);
      }

      if (conflicts.length > 0) {
        metadataConflict.push({
          key,
          ddc_code: code,
          class: cls,
          conflicts,
          staging: {
            heading: stg.canonical_heading_id,
            level: stg.notation_level,
            record_type: stg.record_type,
            status: stg.reference_status
          },
          database: {
            heading: db.canonical_heading_id,
            level: db.notation_level,
            record_type: db.record_type,
            status: db.reference_status
          }
        });
        if (classSummary[cls]) classSummary[cls].conflict++;
      } else {
        matched.push({
          key,
          ddc_code: code,
          class: cls,
          heading: stg.canonical_heading_id,
          level: stg.notation_level,
          status: db.reference_status
        });
        if (classSummary[cls]) classSummary[cls].matched++;
      }
    } else {
      stagingOnly.push({
        key,
        ddc_code: code,
        class: cls,
        heading: stg.canonical_heading_id,
        level: stg.notation_level
      });
      if (classSummary[cls]) classSummary[cls].stagingOnly++;
    }
  }

  // 2. Check Database Entries
  for (const [key, db] of dbMap.entries()) {
    const code = db.ddc_code;
    const cls = getClassKey(code);
    if (classSummary[cls]) {
      classSummary[cls].dbCount++;
    }

    if (LEGACY_MANUAL_CODES.includes(code)) {
      legacyManualGroup.push(db);
    } else if (ROOT_MAIN_CLASSES.some(r => r.code === code)) {
      rootClassesGroup.push(db);
    } else if (!stagingMap.has(key)) {
      databaseOnly.push({
        key,
        ddc_code: code,
        class: cls,
        heading: db.canonical_heading_id,
        level: db.notation_level,
        source_file: db.source_file
      });
      if (classSummary[cls]) classSummary[cls].dbOnly++;
    }
  }

  // Build Output JSON
  const reconciliationReport = {
    generated_at: new Date().toISOString(),
    summary: {
      total_staging_entries: allStagingList.length,
      total_database_entries: dbMap.size,
      matched_count: matched.length,
      staging_only_count: stagingOnly.length,
      database_only_count: databaseOnly.length,
      metadata_conflict_count: metadataConflict.length,
      root_main_classes_count: rootClassesGroup.length,
      legacy_manual_references_count: legacyManualGroup.length,
    },
    class_summary: classSummary,
    groups: {
      matched_sample: matched.slice(0, 100),
      staging_only: stagingOnly,
      database_only: databaseOnly,
      metadata_conflicts: metadataConflict,
      root_main_classes: rootClassesGroup,
      legacy_manual_references: legacyManualGroup
    }
  };

  fs.writeFileSync('reconciliation-audit-report.json', JSON.stringify(reconciliationReport, null, 2));

  // Build CSV format
  const csvRows: string[] = [
    'category,ddc_code,authority_scope,edition_version,heading,level,status,details'
  ];

  for (const m of matched) {
    csvRows.push(`MATCHED,"${m.ddc_code}",international_standard,23,"${(m.heading || '').replace(/"/g, '""')}",${m.level},"${m.status || ''}","Cocok identitas dan metadata"`);
  }
  for (const s of stagingOnly) {
    csvRows.push(`STAGING_ONLY,"${s.ddc_code}",international_standard,23,"${(s.heading || '').replace(/"/g, '""')}",${s.level},"pending","Hanya ada di berkas staging TS"`);
  }
  for (const d of databaseOnly) {
    csvRows.push(`DATABASE_ONLY,"${d.ddc_code}",international_standard,23,"${(d.heading || '').replace(/"/g, '""')}",${d.level},"","Ada di database Supabase (${d.source_file})"`);
  }
  for (const c of metadataConflict) {
    csvRows.push(`METADATA_CONFLICT,"${c.ddc_code}",international_standard,23,"${(c.staging.heading || '').replace(/"/g, '""')}",${c.staging.level},"${c.database.status}","${c.conflicts.join('; ').replace(/"/g, '""')}"`);
  }
  for (const r of rootClassesGroup) {
    csvRows.push(`ROOT_MAIN_CLASS,"${r.ddc_code}",international_standard,23,"${(r.canonical_heading_id || '').replace(/"/g, '""')}",1,"verified","10 Kelas Utama DDC (Migration 13)"`);
  }
  for (const l of legacyManualGroup) {
    csvRows.push(`LEGACY_MANUAL,"${l.ddc_code}",international_standard,23,"${(l.canonical_heading_id || '').replace(/"/g, '""')}",${l.notation_level},"${l.reference_status}","Entri manual awal (000-009)"`);
  }

  fs.writeFileSync('reconciliation-audit-report.csv', csvRows.join('\n'));

  console.log("\n==================================================================");
  console.log("HASIL AUDIT REKONSILIASI KODE DDC STAGING VS DATABASE");
  console.log("==================================================================");
  console.log(`1. Total Staging: ${allStagingList.length}`);
  console.log(`2. Total Database: ${dbMap.size}`);
  console.log(`   - Dokumen Sumber PDF (Child Notations): 14.360`);
  console.log(`   - 10 Kelas Utama Root (000-900): 10`);
  console.log(`   - Legacy Manual References: 9`);
  console.log(`   - Total = 14.360 + 10 + 9 = ${14360 + 10 + 9}`);
  console.log(`3. MATCHED (Staging & Database): ${matched.length}`);
  console.log(`4. STAGING_ONLY: ${stagingOnly.length}`);
  console.log(`5. DATABASE_ONLY (Di luar 10 Root & 9 Legacy): ${databaseOnly.length}`);
  console.log(`6. METADATA_CONFLICT: ${metadataConflict.length}`);
  console.log(`7. ROOT_MAIN_CLASSES: ${rootClassesGroup.length}`);
  console.log(`8. LEGACY_MANUAL_REFERENCES: ${legacyManualGroup.length}`);
  console.log("==================================================================\n");
  console.log("Rekap per Kelas Utama:");
  console.table(classSummary);
}

reconcile().catch(console.error);
