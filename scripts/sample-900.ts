import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

async function sample(fileRel: string, maxPages: number = 2) {
  console.log(`\n================= SAMPLE ${fileRel} =================`);
  const fullPath = path.join(process.cwd(), fileRel);
  const data = new Uint8Array(fs.readFileSync(fullPath));
  const doc = await pdfjsLib.getDocument({ data }).promise;

  for (let p = 1; p <= Math.min(doc.numPages, maxPages); p++) {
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
    console.log(`--- Page ${p} (${sortedY.length} lines) ---`);
    for (const y of sortedY.slice(0, 15)) {
      const lineItems = lineMap.get(y) || [];
      lineItems.sort((a, b) => a.transform[4] - b.transform[4]);
      const lineText = lineItems.map((it: any) => it.str).join(' ').replace(/\s+/g, ' ').trim();
      console.log(`[p.${p}] ${lineText}`);
    }
  }
}

async function main() {
  await sample('public/assets/aistudio/Kelas_900-909_e3c76b38.pdf', 2);
  await sample('public/assets/aistudio/Kelas_912.598_9a25db38.pdf', 2);
  await sample('public/assets/aistudio/Kelas_959.8_d0729122.pdf', 2);
}

main().catch(console.error);
