import fs from 'fs';
import path from 'path';

const srcFile = path.join(process.cwd(), 'supabase/migrations/20261103000015_import_ddc_000_099_pdf.sql');
const fullContent = fs.readFileSync(srcFile, 'utf-8');

const parts = fullContent.split('    IF NOT EXISTS (');
const blocks = parts.slice(1).map(b => '    IF NOT EXISTS (' + b);

// Total 685 blocks. Let's split into 3 parts (~228, ~228, ~229)
const part1Blocks = blocks.slice(0, 228);
const part2Blocks = blocks.slice(228, 456);
const part3Blocks = blocks.slice(456);

function buildSqlFile(title: string, partBlocks: string[]): string {
  const fileHeader = `-- ====================================================================\n` +
    `-- Maktabah Elektronik — ${title}\n` +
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
    `    -- 3. Impor Baris demi Baris\n`;

  let body = partBlocks.join('');
  // Make sure the last block ends before END $$;
  if (body.endsWith('END $$;\n')) {
    body = body.slice(0, -'END $$;\n'.length);
  } else if (body.endsWith('END $$;')) {
    body = body.slice(0, -'END $$;'.length);
  }

  const fileFooter = `\n    RAISE NOTICE '${title} BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;\nEND $$;\n`;

  return fileHeader + body + fileFooter;
}

const part1Content = buildSqlFile('Bagian 1 (Entri 1-228)', part1Blocks);
const part2Content = buildSqlFile('Bagian 2 (Entri 229-456)', part2Blocks);
const part3Content = buildSqlFile('Bagian 3 (Entri 457-685)', part3Blocks);

fs.writeFileSync(path.join(process.cwd(), 'supabase/migrations/20261103000015_part1_ddc_000_009.sql'), part1Content);
fs.writeFileSync(path.join(process.cwd(), 'supabase/migrations/20261103000015_part2_ddc_010_039.sql'), part2Content);
fs.writeFileSync(path.join(process.cwd(), 'supabase/migrations/20261103000015_part3_ddc_050_099.sql'), part3Content);

console.log('Successfully regenerated split migration SQL files with declared variables:');
console.log('- Part 1 size:', (part1Content.length / 1024).toFixed(1), 'KB');
console.log('- Part 2 size:', (part2Content.length / 1024).toFixed(1), 'KB');
console.log('- Part 3 size:', (part3Content.length / 1024).toFixed(1), 'KB');
