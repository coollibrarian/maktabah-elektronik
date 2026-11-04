import * as fs from 'node:fs';

const raw = JSON.parse(fs.readFileSync('scripts/extracted-raw-pdf-entries.json', 'utf-8'));
const summary = JSON.parse(fs.readFileSync('scripts/staging-report-summary.json', 'utf-8'));

console.log('=== BREAKDOWN PER FILE PDF ===\n');

for (const rep of summary.fileReports) {
  console.log(`📄 File: ${rep.pdfFileName}`);
  console.log(`   - Jumlah entri ditemukan dalam PDF : ${rep.totalFoundInPdf}`);
  console.log(`   - Jumlah entri sudah ada (dilewati)  : ${rep.existingSkippedCount}`);
  console.log(`   - Calon entri baru                 : ${rep.candidateNewCount}`);
  console.log(`   - Entri Deprecated ('Tidak digunakan'): ${rep.deprecatedCount}`);
  console.log(`   - Notasi Rentang ('number_range')   : ${rep.numberRangeCount}`);
  console.log(`   - Memiliki Penjelasan/Catatan/Contoh: ${rep.entriesWithExplanationCount}`);
  console.log(`   - Konflik / Induk tidak jelas       : ${rep.conflictsOrUnclearParentsCount}`);
  console.log('');
}
