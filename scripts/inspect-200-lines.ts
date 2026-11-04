import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

interface PdfFileDef {
  fileName: string;
  classRange: string;
  filePath: string;
}

const pdfFiles: PdfFileDef[] = [
  { fileName: 'Kelas 200-209.pdf', classRange: '200-209', filePath: 'public/assets/aistudio/Kelas_200-209_28b34d46.pdf' },
  { fileName: 'Kelas 210-219.pdf', classRange: '210-219', filePath: 'public/assets/aistudio/Kelas_210-219_9aa1cf6c.pdf' },
  { fileName: 'Kelas 220-229.pdf', classRange: '220-229', filePath: 'public/assets/aistudio/Kelas_220-229_abd97e25.pdf' },
  { fileName: 'Kelas 230-239.pdf', classRange: '230-239', filePath: 'public/assets/aistudio/Kelas_230-239_dbfadfcf.pdf' },
  { fileName: 'Kelas 240-249.pdf', classRange: '240-249', filePath: 'public/assets/aistudio/Kelas_240-249_80db2553.pdf' },
  { fileName: 'Kelas 250-259.pdf', classRange: '250-259', filePath: 'public/assets/aistudio/Kelas_250-259_9b0cb070.pdf' },
  { fileName: 'Kelas 260-269.pdf', classRange: '260-269', filePath: 'public/assets/aistudio/Kelas_260-269_f601ef64.pdf' },
  { fileName: 'Kelas 270-279.pdf', classRange: '270-279', filePath: 'public/assets/aistudio/Kelas_270-279_5f4db800.pdf' },
  { fileName: 'Kelas 280-289.pdf', classRange: '280-289', filePath: 'public/assets/aistudio/Kelas_280-289_dde7c8ce.pdf' },
  { fileName: 'Kelas 290-299.pdf', classRange: '290-299', filePath: 'public/assets/aistudio/Kelas_290-299_96a8feeb.pdf' },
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
        if (/^[0-9]/.test(lineText) || lineText.length < 60) {
          console.log(`  [P${p}] ${lineText}`);
        }
      }
    }
  }
}

inspectLines().catch(console.error);
