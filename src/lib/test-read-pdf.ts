import * as pdfjsLib from 'pdfjs-dist/legacy/build/pdf.mjs';
import * as fs from 'node:fs';
import * as path from 'node:path';

async function testRead() {
  const filePath = path.join(process.cwd(), 'archive/aistudio_source_docs/DDC_000-900_Ekstraksi_Teks_9d64618f.pdf');
  const data = new Uint8Array(fs.readFileSync(filePath));
  const doc = await pdfjsLib.getDocument({ data }).promise;
  console.log('Total pages:', doc.numPages);
  const page1 = await doc.getPage(1);
  const textContent = await page1.getTextContent();
  const strings = textContent.items.map((item: any) => item.str).join(' ');
  console.log('Page 1 snippet:', strings.slice(0, 200));
}

testRead().catch(console.error);
