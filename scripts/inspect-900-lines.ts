import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

const files = [
  { name: 'Kelas 900-909.pdf', path: 'public/assets/aistudio/Kelas_900-909_e3c76b38.pdf' },
  { name: 'Kelas 910-919.pdf', path: 'public/assets/aistudio/Kelas_910-919_a3c933a6.pdf' },
  { name: 'Kelas 912.598.pdf', path: 'public/assets/aistudio/Kelas_912.598_9a25db38.pdf' },
  { name: 'Kelas 915.98.pdf', path: 'public/assets/aistudio/Kelas_915.98_79a0fc28.pdf' },
  { name: 'Kelas 920-929.pdf', path: 'public/assets/aistudio/Kelas_920-929_d1b82ea4.pdf' },
  { name: 'Kelas 930-939.pdf', path: 'public/assets/aistudio/Kelas_930-939_24e58ade.pdf' },
  { name: 'Kelas 940-949.pdf', path: 'public/assets/aistudio/Kelas_940-949_02bc5294.pdf' },
  { name: 'Kelas 950-959.pdf', path: 'public/assets/aistudio/Kelas_950-959_709640bf.pdf' },
  { name: 'Kelas 959.8.pdf', path: 'public/assets/aistudio/Kelas_959.8_d0729122.pdf' },
  { name: 'Kelas 960-969.pdf', path: 'public/assets/aistudio/Kelas_960-969_d9452757.pdf' },
  { name: 'Kelas 970-979.pdf', path: 'public/assets/aistudio/Kelas_970-979_5f599dff.pdf' },
  { name: 'Kelas 980-989.pdf', path: 'public/assets/aistudio/Kelas_980-989_44d749e4.pdf' },
  { name: 'Kelas 990-999.pdf', path: 'public/assets/aistudio/Kelas_990-999_980e53ba.pdf' },
];

async function inspect() {
  for (const f of files) {
    const fullPath = path.join(process.cwd(), f.path);
    if (!fs.existsSync(fullPath)) {
      console.log(`MISSING: ${f.name} at ${fullPath}`);
      continue;
    }
    const data = new Uint8Array(fs.readFileSync(fullPath));
    const doc = await pdfjsLib.getDocument({ data }).promise;
    console.log(`OK: ${f.name} — ${doc.numPages} halaman, ${data.byteLength} bytes`);
  }
}

inspect().catch(console.error);
