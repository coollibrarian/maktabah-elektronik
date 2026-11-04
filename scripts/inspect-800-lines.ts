import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';

async function inspect(filePath: string, maxPages = 3) {
  console.log(`=== Inspecting ${filePath} ===`);
  const data = new Uint8Array(fs.readFileSync(filePath));
  const doc = await pdfjsLib.getDocument({ data }).promise;
  console.log(`Num pages: ${doc.numPages}`);

  for (let pageNum = 1; pageNum <= Math.min(doc.numPages, maxPages); pageNum++) {
    const page = await doc.getPage(pageNum);
    const textContent = await page.getTextContent();
    const items = textContent.items as any[];

    // Group items by line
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
    console.log(`--- Page ${pageNum} (${sortedY.length} lines) ---`);
    for (const y of sortedY.slice(0, 15)) {
      const lineItems = lineMap.get(y) || [];
      lineItems.sort((a, b) => a.transform[4] - b.transform[4]);
      const lineText = lineItems.map((it: any) => it.str).join(' ').replace(/\s+/g, ' ').trim();
      console.log(`  ${lineText}`);
    }
  }
}

async function main() {
  await inspect('public/assets/aistudio/Kelas_800-809_ffb74696.pdf', 3);
  await inspect('public/assets/aistudio/Kelas_899.221_54e42c16.pdf', 3);
}

main().catch(console.error);
