import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

interface PdfFileDef {
  fileName: string;
  classRange: string;
  filePath: string;
}

const pdfFiles: PdfFileDef[] = [
  { fileName: 'Kelas 300-309.pdf', classRange: '300-309', filePath: 'public/assets/aistudio/Kelas_300-309_d028fb77.pdf' },
  { fileName: 'Kelas 310-319.pdf', classRange: '310-319', filePath: 'public/assets/aistudio/Kelas_310-319_e6f191b1.pdf' },
  { fileName: 'Kelas 320-329.pdf', classRange: '320-329', filePath: 'public/assets/aistudio/Kelas_320-329_7e9aa4c4.pdf' },
  { fileName: 'Kelas 330-339.pdf', classRange: '330-339', filePath: 'public/assets/aistudio/Kelas_330-339_782dbb9c.pdf' },
  { fileName: 'Kelas 340-349.pdf', classRange: '340-349', filePath: 'public/assets/aistudio/Kelas_340-349_83815168.pdf' },
  { fileName: 'Kelas 350-359.pdf', classRange: '350-359', filePath: 'public/assets/aistudio/Kelas_350-359_dc28b3b5.pdf' },
  { fileName: 'Kelas 360-369.pdf', classRange: '360-369', filePath: 'public/assets/aistudio/Kelas_360-369_43aa0bab.pdf' },
  { fileName: 'Kelas 370-379.pdf', classRange: '370-379', filePath: 'public/assets/aistudio/Kelas_370-379_5a75e338.pdf' },
  { fileName: 'Kelas 380-389.pdf', classRange: '380-389', filePath: 'public/assets/aistudio/Kelas_380-389_7ef31161.pdf' },
  { fileName: 'Kelas 390-399.pdf', classRange: '390-399', filePath: 'public/assets/aistudio/Kelas_390-399_5c977838.pdf' },
];

async function inspectLines() {
  for (const pdf of pdfFiles) {
    const data = new Uint8Array(fs.readFileSync(path.join(process.cwd(), pdf.filePath)));
    const doc = await pdfjsLib.getDocument({ data }).promise;
    console.log(`\n=================== ${pdf.fileName} (Pages: ${doc.numPages}) ===================`);
    
    let totalLines = 0;
    let notationLines = 0;
    const sampleNotations: string[] = [];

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
      for (const y of sortedY) {
        const lineItems = lineMap.get(y) || [];
        lineItems.sort((a, b) => a.transform[4] - b.transform[4]);
        const lineText = lineItems.map((it: any) => it.str).join(' ').replace(/\s+/g, ' ').trim();
        if (lineText.includes('DDC Online Bahasa Indonesia') || lineText.includes('pustakawan.org/ddc.php') || /^\d+\/\d+\/\d+,\s+\d+:\d+\s+[AP]M/.test(lineText)) {
          continue;
        }
        totalLines++;
        if (/^3[0-9]{2}/.test(lineText)) {
          notationLines++;
          if (sampleNotations.length < 5) {
            sampleNotations.push(`p.${p}: ${lineText.slice(0, 80)}`);
          }
        }
      }
    }
    console.log(`Total non-header lines: ${totalLines}, Lines starting with 3xx: ${notationLines}`);
    console.log(`Sample notations:\n  ${sampleNotations.join('\n  ')}`);
  }
}

inspectLines().catch(console.error);
