import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

interface PdfFileDef {
  fileName: string;
  classRange: string;
  filePath: string;
}

const pdfFiles: PdfFileDef[] = [
  { fileName: 'Kelas 100-109.pdf', classRange: '100-109', filePath: 'public/assets/aistudio/Kelas_100-109_38b4197d.pdf' },
  { fileName: 'Kelas 110-119.pdf', classRange: '110-119', filePath: 'public/assets/aistudio/Kelas_110-119_f7a3905d.pdf' },
  { fileName: 'Kelas 120-129.pdf', classRange: '120-129', filePath: 'public/assets/aistudio/Kelas_120-129_9ce2477b.pdf' },
  { fileName: 'Kelas 130-139.pdf', classRange: '130-139', filePath: 'public/assets/aistudio/Kelas_130-139_544b660c.pdf' },
  { fileName: 'Kelas 140-149.pdf', classRange: '140-149', filePath: 'public/assets/aistudio/Kelas_140-149_65508226.pdf' },
  { fileName: 'Kelas 150-159.pdf', classRange: '150-159', filePath: 'public/assets/aistudio/Kelas_150-159_7afbb8c9.pdf' },
  { fileName: 'Kelas 160-169.pdf', classRange: '160-169', filePath: 'public/assets/aistudio/Kelas_160-169_c1a3fe3a.pdf' },
  { fileName: 'Kelas 170-179.pdf', classRange: '170-179', filePath: 'public/assets/aistudio/Kelas_170-179_6500968d.pdf' },
  { fileName: 'Kelas 180-189.pdf', classRange: '180-189', filePath: 'public/assets/aistudio/Kelas_180-189_3e3d8c47.pdf' },
  { fileName: 'Kelas 190-199.pdf', classRange: '190-199', filePath: 'public/assets/aistudio/Kelas_190-199_e15b5b93.pdf' },
];

async function inspectLines() {
  for (const pdf of pdfFiles) {
    const data = new Uint8Array(fs.readFileSync(path.join(process.cwd(), pdf.filePath)));
    const doc = await pdfjsLib.getDocument({ data }).promise;
    console.log(`\n=================== ${pdf.fileName} (Pages: ${doc.numPages}) ===================`);
    
    for (let p = 1; p <= doc.numPages; p++) {
      const page = await doc.getPage(p);
      const textContent = await page.getTextContent();
      const items = textContent.items as any[];
      
      const lineMap = new Map<number, any[]>();
      for (const item of items) {
        if (!item.str || !item.str.trim()) continue;
        const y = Math.round(item.transform[5]);
        let foundY = y;
        for (const existingY of lineMap.keys()) {
          if (Math.abs(existingY - y) <= 3) {
            foundY = existingY;
            break;
          }
        }
        const list = lineMap.get(foundY) || [];
        list.push(item);
        lineMap.set(foundY, list);
      }
      
      const sortedY = Array.from(lineMap.keys()).sort((a, b) => b - a);
      console.log(`--- Page ${p} ---`);
      for (const y of sortedY) {
        const lineItems = lineMap.get(y) || [];
        lineItems.sort((a, b) => a.transform[4] - b.transform[4]);
        const lineText = lineItems.map((it: any) => it.str).join(' ').replace(/\s+/g, ' ').trim();
        if (lineText.includes('DDC Online Bahasa Indonesia') || lineText.includes('pustakawan.org/ddc.php') || /^\d+\/\d+\/\d+,\s+\d+:\d+\s+[AP]M/.test(lineText)) {
          continue;
        }
        // Print lines starting with numbers or potential headers
        if (/^[0-9]/.test(lineText) || lineText.length < 50) {
          console.log(`  [P${p}] ${lineText}`);
        }
      }
    }
  }
}

inspectLines().catch(console.error);
