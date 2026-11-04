/**
 * Skrip Impor Otomatis Data Master Referensi DDC 800–899
 * Memasukkan 400 entri secara bertahap (batch size 50) ke Supabase PostgreSQL
 */

import fs from 'fs';
import path from 'path';
import { createClient } from '@supabase/supabase-js';
import { DDC_STAGING_ENTRIES_800_899 } from '../src/data/ddcStagingEntries800_899';

// Muat file .env secara manual jika ada
try {
  const envPath = path.join(process.cwd(), '.env');
  if (fs.existsSync(envPath)) {
    const envContent = fs.readFileSync(envPath, 'utf-8');
    envContent.split('\n').forEach(line => {
      const match = line.match(/^\s*([\w.-]+)\s*=\s*["']?(.*?)["']?\s*$/);
      if (match && !process.env[match[1]]) {
        process.env[match[1]] = match[2];
      }
    });
  }
} catch {
  // Abaikan error pembacaan .env
}

async function main() {
  const args = process.argv.slice(2);
  const argUrl = args[0];
  const argKey = args[1];

  const supabaseUrl = argUrl || process.env.VITE_SUPABASE_URL || '';
  const supabaseAnonKey = argKey || process.env.VITE_SUPABASE_ANON_KEY || process.env.VITE_SUPABASE_PUBLISHABLE_KEY || '';

  if (!supabaseUrl || !supabaseAnonKey || supabaseUrl.includes('placeholder') || supabaseUrl.includes('your-project-id')) {
    console.error('\n====================================================================');
    console.error('PETUNJUK PENGGUNAAN SKRIP IMPOR OTOMATIS DDC 800–899');
    console.error('====================================================================');
    console.error('Kredensial Supabase tidak ditemukan di .env atau argumen command-line.');
    console.error('\nOpsi 1: Jalankan dengan argumen langsung:');
    console.error('  npx tsx scripts/execute-ddc-import-direct-800-899.ts "<URL_SUPABASE>" "<ANON_KEY>"\n');
    console.error('Opsi 2: Salin dan jalankan 11 file SQL di Supabase SQL Editor:');
    console.error('  File tersimpan di folder supabase/migrations/ (berkas 20261103000023_part01 s.d. part11)');
    console.error('====================================================================\n');
    process.exit(1);
  }

  const supabase = createClient(supabaseUrl, supabaseAnonKey);

  console.log(`\nMemulai impor massal ${DDC_STAGING_ENTRIES_800_899.length} entri DDC 800-899 ke Supabase...`);
  console.log(`Target URL: ${supabaseUrl}`);

  // Ambil ID source OCLC_DDC23
  const { data: srcData, error: srcErr } = await supabase
    .from('ddc_sources')
    .select('id')
    .eq('source_code', 'OCLC_DDC23')
    .eq('authority_scope', 'international_standard')
    .eq('edition_or_version', '23')
    .single();

  if (srcErr || !srcData) {
    console.error('GAGAL: Sumber otoritas OCLC_DDC23 edisi 23 tidak ditemukan di public.ddc_sources.', srcErr);
    process.exit(1);
  }

  const sourceId = srcData.id;

  // Ambil ID document
  const { data: docData } = await supabase
    .from('ddc_documents')
    .select('id')
    .eq('document_code', 'DDC_COMPILATION_PDF_000_900')
    .single();

  const docId = docData?.id || null;

  const batchSize = 50;
  let successCount = 0;
  let failCount = 0;

  for (let i = 0; i < DDC_STAGING_ENTRIES_800_899.length; i += batchSize) {
    const batch = DDC_STAGING_ENTRIES_800_899.slice(i, i + batchSize);
    
    // Transformasi payload
    const records = batch.map(item => ({
      source_id: sourceId,
      document_source_id: docId,
      authority_scope: 'international_standard',
      edition_version: '23',
      bibliographic_authority: 'oclc_international',
      source_schema: 'oclc_ddc23_summary',
      ddc_code: item.ddc_code,
      canonical_heading_id: item.canonical_heading_id,
      canonical_heading_en: item.canonical_heading_en || null,
      raw_heading_pdf: item.raw_heading_pdf || null,
      notation_level: item.notation_level || 2,
      record_type: item.record_type || 'single_notation',
      reference_status: item.reference_status || 'verified',
      content_review_status: 'pending',
      is_active: item.is_active !== undefined ? item.is_active : true,
      is_classifiable: item.is_classifiable !== undefined ? item.is_classifiable : true,
      content_blocks: item.content_blocks || null,
      source_occurrences: item.source_occurrences || null,
      source_pdf_page: item.source_pdf_page || null,
      notes: item.notes || null
    }));

    const { error } = await supabase
      .from('ddc_references')
      .upsert(records, { onConflict: 'authority_scope,edition_version,ddc_code' });

    if (error) {
      console.warn(`[Batch ${Math.floor(i / batchSize) + 1}] Peringatan: ${error.message}`);
      failCount += batch.length;
    } else {
      successCount += batch.length;
      console.log(`[Batch ${Math.floor(i / batchSize) + 1}] Berhasil mengunggah ${batch.length} entri (Total: ${successCount}/${DDC_STAGING_ENTRIES_800_899.length})`);
    }
  }

  console.log(`\nImpor Selesai! Berhasil: ${successCount}, Gagal/Skip: ${failCount}`);
}

main().catch(err => {
  console.error('Error saat menjalankan impor:', err);
  process.exit(1);
});
