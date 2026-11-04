import * as fs from 'node:fs';

const raw = JSON.parse(fs.readFileSync('scripts/extracted-raw-pdf-entries.json', 'utf-8'));
const entries000 = raw['Kelas 000-009.pdf'] || [];

console.log('Total entries in Kelas 000-009.pdf:', entries000.length);
console.log('First 20 codes in 000-009:');
entries000.slice(0, 20).forEach((e: any) => console.log(`  code: "${e.ddcCode}", title: "${e.titleId}"`));
