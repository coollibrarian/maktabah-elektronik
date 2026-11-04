/**
 * Skrip Impor Otomatis Data Master Referensi DDC 000–099
 * Memasukkan 685 entri secara bertahap (batch size 50) ke Supabase PostgreSQL
 */

import fs from 'fs';
import path from 'path';
import { createClient } from '@supabase/supabase-js';
import { DDC_STAGING_ENTRIES_000_099 } from '../src/data/ddcStagingEntries000_099';

// Coba muat file .env secara manual jika ada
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
    console.error('PETUNJUK PENGGUNAAN SKRIP IMPOR OTOMATIS DDC (SOLUSI B)');
    console.error('====================================================================');
    console.error('URL dan Anon Key Supabase tidak ditemukan di .env atau argumen.');
    console.error('\nSilakan jalankan skrip ini dengan salah satu cara berikut:\n');
    console.error('Cara 1 (Dengan Argumen Langsung):');
    console.error('  npx tsx scripts/execute-ddc-import-direct.ts <URL_SUPABASE> <ANON_KEY>\n');
    console.error('Contoh:');
    console.error('  npx tsx scripts/execute-ddc-import-direct.ts "https://xyz.supabase.co" "eyJhbGci..."\n');
    console.error('Cara 2 (Inline Environment Variables):');
    console.error('  VITE_SUPABASE_URL="https://xyz.supabase.co" VITE_SUPABASE_ANON_KEY="eyJhbGci..." npx tsx scripts/execute-ddc-import-direct.ts\n');
    console.error('Cara 3 (File .env):');
    console.error('  Isi VITE_SUPABASE_URL dan VITE_SUPABASE_ANON_KEY di file .env lalu jalankan:');
    console.error('  npx tsx scripts/execute-ddc-import-direct.ts\n');
    console.error('====================================================================\n');
    process.exit(1);
  }

  const supabase = createClient(supabaseUrl, supabaseAnonKey);

  console.log(`\nMemulai impor massal ${DDC_STAGING_ENTRIES_000_099.length} entri DDC ke Supabase...`);
  console.log(`Target URL: ${supabaseUrl}`);

  const batchSize = 50;
  let successCount = 0;
  let failCount = 0;

  for (let i = 0; i < DDC_STAGING_ENTRIES_000_099.length; i += batchSize) {
    const batch = DDC_STAGING_ENTRIES_000_099.slice(i, i + batchSize);
    
    // Transformasi payload
    const records = batch.map(item => ({
      source_id: item.source_id,
      document_source_id: item.document_source_id,
      authority_scope: item.authority_scope || 'international_standard',
      edition_version: item.edition_version || '23',
      bibliographic_authority: item.bibliographic_authority || 'oclc_international',
      source_schema: item.source_schema || 'oclc_ddc23_summary',
      ddc_code: item.ddc_code,
      canonical_heading_id: item.canonical_heading_id,
      canonical_heading_en: item.canonical_heading_en || null,
      raw_heading_pdf: item.raw_heading_pdf || null,
      notation_level: item.notation_level || 2,
      parent_id: item.parent_id || null,
      record_type: item.record_type || 'single_notation',
      reference_status: item.reference_status || 'pending_human_verification',
      content_review_status: item.content_review_status || 'pending',
      is_active: item.is_active !== undefined ? item.is_active : true,
      is_classifiable: item.is_classifiable !== undefined ? item.is_classifiable : true,
      content_blocks: item.content_blocks || null,
      source_occurrences: item.source_occurrences || null,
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
      console.log(`[Batch ${Math.floor(i / batchSize) + 1}] Berhasil mengunggah ${batch.length} entri (Total: ${successCount}/${DDC_STAGING_ENTRIES_000_099.length})`);
    }
  }

  console.log(`\nImpor Selesai! Berhasil: ${successCount}, Gagal/Skip: ${failCount}`);
}

main().catch(err => {
  console.error('Error saat menjalankan impor:', err);
  process.exit(1);
});
