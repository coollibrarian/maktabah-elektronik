/**
 * Utilitas ekspor data dan cetak laporan resmi Maktabah Elektronik
 * Mendukung format CSV UTF-8 dengan BOM (kompatibel penuh dengan Microsoft Excel)
 * dan format dokumen cetak resmi perpustakaan.
 */

import { Book, Category, BookActivity, DdcChangeHistory } from '../types/database';

export interface ExecutiveReportStats {
  activeBooksCount: number;
  draftBooksCount: number;
  archivedBooksCount: number;
  membersCount: number;
  categories: Category[];
  categoryDistribution: Record<string, number>;
  ddcStats: { unverified: number; verified: number; rejected: number };
  generatedAt: string;
  librarianName?: string;
  librarianEmail?: string;
}

/**
 * Format satu sel CSV agar aman dari karakter khusus koma, tanda petik, dan baris baru
 */
export function formatCsvCell(val: string | number | null | undefined): string {
  if (val === null || val === undefined) return '""';
  const str = String(val);
  // Jika mengandung tanda petik ganda, koma, titik koma, atau baris baru, bungkus dengan petik ganda dan escape petik
  if (/[",\n\r;]/.test(str)) {
    return `"${str.replace(/"/g, '""')}"`;
  }
  return `"${str}"`;
}

/**
 * Menghasilkan string CSV lengkap diawali UTF-8 Byte Order Mark (\uFEFF)
 * agar karakter non-ASCII (seperti huruf Arab atau tanda baca Indonesia) tampil rapi di Excel
 */
export function generateCsvContent(headers: string[], rows: (string | number | null | undefined)[][]): string {
  const BOM = '\uFEFF';
  const headerLine = headers.map(formatCsvCell).join(',');
  const rowLines = rows.map((row) => row.map(formatCsvCell).join(','));
  return BOM + [headerLine, ...rowLines].join('\r\n');
}

/**
 * Memulai unduhan file CSV di browser pengguna
 */
export function triggerCsvDownload(filename: string, csvContent: string): void {
  if (typeof window === 'undefined') return;
  const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' });
  const url = URL.createObjectURL(blob);
  const link = document.createElement('a');
  link.setAttribute('href', url);
  link.setAttribute('download', filename.endsWith('.csv') ? filename : `${filename}.csv`);
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
  URL.revokeObjectURL(url);
}

/**
 * Format tanggal Indonesia ramah cetak (cth: "30 Oktober 2026, 14:30 WIB")
 */
export function formatIndonesianDate(isoString?: string | Date): string {
  if (!isoString) return '-';
  try {
    const d = typeof isoString === 'string' ? new Date(isoString) : isoString;
    return new Intl.DateTimeFormat('id-ID', {
      day: 'numeric',
      month: 'long',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
      timeZoneName: 'short'
    }).format(d);
  } catch {
    return String(isoString);
  }
}

/**
 * Bangun CSV Inventaris Buku Katalog
 */
export function buildBooksCatalogCsv(books: Book[], categories: Category[]): string {
  const catMap = new Map<string, string>();
  categories.forEach((c) => catMap.set(c.id, c.name));

  const headers = [
    'No',
    'Judul Buku',
    'Penulis / Pengarang',
    'Penerbit',
    'Tahun Terbit',
    'ISBN',
    'Kategori',
    'Kelas DDC',
    'Label Subjek DDC',
    'Status DDC',
    'Jumlah Halaman',
    'Bahasa',
    'Status Publikasi',
    'Cover Tersedia',
    'PDF Tersedia',
    'Tanggal Ditambahkan'
  ];

  const rows = books.map((b, idx) => [
    idx + 1,
    b.title,
    b.author,
    b.publisher || '-',
    b.publication_year || '-',
    b.isbn || '-',
    (b.category_id && catMap.get(b.category_id)) || 'Tanpa Kategori',
    b.ddc_number || '-',
    b.ddc_subject_label || '-',
    b.ddc_status || 'unverified',
    b.page_count || 0,
    b.language || 'id',
    b.status,
    b.cover_path ? 'Ya' : 'Tidak',
    b.pdf_path ? 'Ya' : 'Tidak',
    formatIndonesianDate(b.created_at)
  ]);

  return generateCsvContent(headers, rows);
}

/**
 * Bangun CSV Laporan Audit DDC
 */
export function buildDdcAuditCsv(books: Book[]): string {
  const headers = [
    'No',
    'Judul Buku',
    'Penulis',
    'Nomor DDC',
    'Label Subjek DDC',
    'Status Verifikasi',
    'Sumber Otoritatif DDC',
    'Petugas Verifikator',
    'Terakhir Diperbarui'
  ];

  const rows = books.map((b, idx) => [
    idx + 1,
    b.title,
    b.author,
    b.ddc_number || '-',
    b.ddc_subject_label || '-',
    b.ddc_status === 'verified' ? 'Terverifikasi (Verified)' : b.ddc_status === 'rejected' ? 'Ditolak (Rejected)' : 'Belum Diverifikasi (Unverified)',
    b.ddc_source_name || '-',
    b.ddc_verified_by || '-',
    formatIndonesianDate(b.ddc_verified_at || b.updated_at || b.created_at)
  ]);

  return generateCsvContent(headers, rows);
}

/**
 * Bangun CSV Riwayat Aktivitas Katalog
 */
export function buildActivitiesCsv(activities: BookActivity[]): string {
  const headers = [
    'No',
    'Waktu Aktivitas',
    'Jenis Aksi',
    'Judul Naskah Terkait',
    'ID Pengguna / Aktor',
    'Ringkasan Keterangan Perubahan'
  ];

  const rows = activities.map((act, idx) => [
    idx + 1,
    formatIndonesianDate(act.created_at),
    act.action,
    act.book?.title || '(Koleksi Naskah)',
    act.actor?.display_name || act.actor_id || 'System/Database',
    act.summary || '-'
  ]);

  return generateCsvContent(headers, rows);
}

/**
 * Bangun CSV Ringkasan Eksekutif Perpustakaan
 */
export function buildExecutiveSummaryCsv(stats: ExecutiveReportStats): string {
  const headers = ['Indikator Kinerja Perpustakaan', 'Nilai / Jumlah', 'Keterangan'];
  
  const totalBuku = stats.activeBooksCount + stats.draftBooksCount + stats.archivedBooksCount;
  const ddcTotal = stats.ddcStats.verified + stats.ddcStats.unverified + stats.ddcStats.rejected;
  const verifiedPercentage = ddcTotal > 0 ? `${((stats.ddcStats.verified / ddcTotal) * 100).toFixed(1)}%` : '0%';

  const rows: (string | number)[][] = [
    ['Nama Instansi', 'Maktabah Elektronik (مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ)', 'Perpustakaan Digital Terakreditasi'],
    ['Waktu Penarikan Laporan', stats.generatedAt, 'Waktu server laporan resmi'],
    ['Pustakawan Penanggung Jawab', stats.librarianName || 'Pustakawan', stats.librarianEmail || '-'],
    ['------------------------------', '------------------------------', '------------------------------'],
    ['Total Koleksi Naskah Terdaftar', totalBuku, 'Seluruh naskah terdata di database'],
    ['Buku Terbit (Aktif / Published)', stats.activeBooksCount, 'Dapat diakses pemustaka'],
    ['Buku Draf (Draft)', stats.draftBooksCount, 'Dalam penyusunan metadata/unggah'],
    ['Buku Diarsipkan (Archived)', stats.archivedBooksCount, 'Disimpan di arsip digital'],
    ['Total Pemustaka Terdaftar (Members)', stats.membersCount, 'Akun pemustaka aktif'],
    ['------------------------------', '------------------------------', '------------------------------'],
    ['DDC Terverifikasi (Verified)', stats.ddcStats.verified, `Telah tervalidasi (${verifiedPercentage})`],
    ['DDC Belum Diverifikasi (Unverified)', stats.ddcStats.unverified, 'Perlu peninjauan pustakawan'],
    ['DDC Ditolak (Rejected)', stats.ddcStats.rejected, 'Klasifikasi perlu direvisi'],
    ['------------------------------', '------------------------------', '------------------------------']
  ];

  stats.categories.forEach((cat) => {
    const count = stats.categoryDistribution[cat.id] || 0;
    rows.push([`Kategori: ${cat.name}`, count, `Kode DDC: ${cat.ddc_class_code || '-'}`]);
  });

  return generateCsvContent(headers, rows);
}

/**
 * Melakukan pencetakan dokumen laporan melalui iframe terisolasi untuk hasil cetak bersih
 */
export function printReportDocument(reportTitle: string, elementId = 'printable-report'): void {
  if (typeof window === 'undefined') return;
  const element = document.getElementById(elementId);
  if (!element) {
    window.print();
    return;
  }

  const reportHtml = element.innerHTML;
  const printFrame = document.createElement('iframe');
  printFrame.style.position = 'fixed';
  printFrame.style.right = '0';
  printFrame.style.bottom = '0';
  printFrame.style.width = '0';
  printFrame.style.height = '0';
  printFrame.style.border = '0';
  document.body.appendChild(printFrame);

  const frameDoc = printFrame.contentWindow?.document;
  if (frameDoc) {
    frameDoc.open();
    frameDoc.write(`
      <!DOCTYPE html>
      <html>
      <head>
        <title>${reportTitle}</title>
        <meta charset="utf-8" />
        <style>
          @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Amiri:wght@700&display=swap');
          body { font-family: 'Plus Jakarta Sans', system-ui, sans-serif; background: #ffffff; color: #211E19; margin: 20px; padding: 0; }
          .font-arabic { font-family: 'Amiri', serif; }
          table { width: 100%; border-collapse: collapse; margin-top: 12px; font-size: 11px; }
          th, td { border: 1px solid #e5e7eb; padding: 6px 10px; text-align: left; }
          th { background-color: #FAF7F2; color: #174B35; font-weight: 700; }
          .text-center { text-align: center; }
          .text-right { text-align: right; }
          .font-bold { font-weight: 700; }
          .font-mono { font-family: monospace; }
          .divide-y > * + * { border-top: 1px solid #f3f4f6; }
          @media print {
            body { margin: 10mm; }
            @page { size: A4 portrait; margin: 10mm; }
            button, .print\\:hidden { display: none !important; }
          }
        </style>
      </head>
      <body>
        ${reportHtml}
      </body>
      </html>
    `);
    frameDoc.close();
    setTimeout(() => {
      try {
        printFrame.contentWindow?.focus();
        printFrame.contentWindow?.print();
      } catch {
        window.print();
      } finally {
        setTimeout(() => {
          if (document.body.contains(printFrame)) {
            document.body.removeChild(printFrame);
          }
        }, 3000);
      }
    }, 400);
  } else {
    window.print();
  }
}

/**
 * Konversi string yang memuat oklch(...), oklab(...), atau warna CSS modern menjadi warna standar #HEX / RGB
 */
export function replaceOklchInString(str: string): string {
  if (!str || (!str.includes('oklch') && !str.includes('oklab') && !str.includes('lab(') && !str.includes('lch('))) return str;

  let ctx: CanvasRenderingContext2D | null = null;
  if (typeof document !== 'undefined') {
    try {
      const canvas = document.createElement('canvas');
      ctx = canvas.getContext('2d');
    } catch {
      ctx = null;
    }
  }

  // Matching regex untuk oklch(...), oklab(...), lab(...), lch(...), color(...)
  return str.replace(/(oklch|oklab|lab|lch|color)\([^)]+\)/gi, (match) => {
    if (ctx) {
      try {
        ctx.fillStyle = '#174b35'; // default fallback ke warna utama Maktabah
        ctx.fillStyle = match;
        const resolved = ctx.fillStyle;
        if (resolved && !resolved.includes('oklch') && !resolved.includes('oklab')) {
          return resolved;
        }
      } catch {
        // Fallback jika canvas gagal parse
      }
    }
    return '#174b35';
  });
}

/**
 * Helper internal untuk mengecek apakah string memuat format warna CSS modern yang tidak didukung html2canvas
 */
export function isUnsafeCssColor(text?: string | null): boolean {
  if (!text) return false;
  return text.includes('oklch') || text.includes('oklab') || text.includes('lab(') || text.includes('lch(');
}

/**
 * Helper internal untuk mengonversi warna CSS oklch/oklab pada elemen dan inline style
 */
export function sanitizeOklchColors(container: HTMLElement): void {
  const elements = [container, ...Array.from(container.querySelectorAll('*'))] as HTMLElement[];

  elements.forEach((el) => {
    try {
      const inlineStyle = el.getAttribute('style');
      if (inlineStyle && isUnsafeCssColor(inlineStyle)) {
        el.setAttribute('style', replaceOklchInString(inlineStyle));
      }

      const computed = window.getComputedStyle(el);

      if (computed.boxShadow && (computed.boxShadow !== 'none' || isUnsafeCssColor(computed.boxShadow))) {
        el.style.boxShadow = 'none';
      }

      if (computed.color && isUnsafeCssColor(computed.color)) {
        el.style.color = replaceOklchInString(computed.color);
      }
      if (computed.backgroundColor && isUnsafeCssColor(computed.backgroundColor)) {
        el.style.backgroundColor = replaceOklchInString(computed.backgroundColor);
      }
      if (computed.borderColor && isUnsafeCssColor(computed.borderColor)) {
        el.style.borderColor = replaceOklchInString(computed.borderColor);
      }
    } catch {
      // Abaikan node non-element
    }
  });
}

/**
 * Mengunduh dokumen laporan resmi secara langsung sebagai berkas PDF asli (.pdf)
 */
export async function downloadReportNativePdf(filename: string, reportTitle: string, elementId = 'printable-report'): Promise<boolean> {
  if (typeof window === 'undefined') return false;
  const element = document.getElementById(elementId);
  if (!element) return false;

  // 1. Buat kontainer klon sementara terisolasi
  const tempContainer = document.createElement('div');
  tempContainer.style.position = 'absolute';
  tempContainer.style.left = '-9999px';
  tempContainer.style.top = '0px';
  tempContainer.style.width = '794px'; // Lebar A4 standar (96 DPI)
  tempContainer.style.backgroundColor = '#ffffff';
  tempContainer.style.color = '#211E19';
  tempContainer.style.fontFamily = "'Plus Jakarta Sans', system-ui, -apple-system, sans-serif";
  tempContainer.style.padding = '20px';

  tempContainer.innerHTML = element.innerHTML;
  document.body.appendChild(tempContainer);

  // 2. Sanitasi sementara seluruh tag <style> di dokumen utama saat rendering PDF berlangsung
  const modifiedStyles: { element: HTMLStyleElement; originalText: string }[] = [];
  const styleElements = Array.from(document.querySelectorAll('style'));

  styleElements.forEach((styleEl) => {
    if (isUnsafeCssColor(styleEl.textContent)) {
      modifiedStyles.push({ element: styleEl, originalText: styleEl.textContent || '' });
      styleEl.textContent = replaceOklchInString(styleEl.textContent || '');
    }
  });

  try {
    // 3. Konversi elemen inline dan computed style pada kontainer klon
    sanitizeOklchColors(tempContainer);

    // 4. Impor html2pdf dan buat dokumen PDF asli
    const html2pdfModule = await import('html2pdf.js');
    const html2pdf = (html2pdfModule as any).default || html2pdfModule;

    const pdfFilename = filename.endsWith('.pdf') ? filename : `${filename}.pdf`;

    const opt = {
      margin: [10, 8, 10, 8],
      filename: pdfFilename,
      image: { type: 'jpeg', quality: 0.98 },
      html2canvas: { 
        scale: 2, 
        useCORS: true, 
        logging: false,
        backgroundColor: '#ffffff',
        onclone: (clonedDoc: Document) => {
          // Sanitasi tag <style> pada dokumen klon yang dibuat html2canvas
          const clonedStyles = Array.from(clonedDoc.querySelectorAll('style'));
          clonedStyles.forEach((s) => {
            if (isUnsafeCssColor(s.textContent)) {
              s.textContent = replaceOklchInString(s.textContent || '');
            }
          });
          if (clonedDoc.body) {
            sanitizeOklchColors(clonedDoc.body);
          }
        }
      },
      jsPDF: { unit: 'mm', format: 'a4', orientation: 'portrait' },
      pagebreak: { mode: ['avoid-all', 'css', 'legacy'] }
    };

    await html2pdf().set(opt).from(tempContainer).save();
    return true;
  } catch (err) {
    console.error('Gagal mengunduh berkas PDF asli:', err);
    return false;
  } finally {
    // 5. Kembalikan isi tag <style> asli
    modifiedStyles.forEach(({ element, originalText }) => {
      element.textContent = originalText;
    });
    // 6. Bersihkan kontainer klon sementara
    if (document.body.contains(tempContainer)) {
      document.body.removeChild(tempContainer);
    }
  }
}

/**
 * Mengunduh dokumen laporan resmi sebagai berkas HTML mandiri ramah cetak (.html)
 */
export function downloadReportAsHtml(filename: string, reportTitle: string, elementId = 'printable-report'): boolean {
  if (typeof window === 'undefined') return false;
  const element = document.getElementById(elementId);
  if (!element) return false;

  const reportContent = element.innerHTML;
  const fullHtml = `<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>${reportTitle}</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Amiri:wght@700&display=swap');
    body { font-family: 'Plus Jakarta Sans', system-ui, sans-serif; background: #ffffff; color: #211E19; margin: 20px; padding: 20px; }
    .font-arabic { font-family: 'Amiri', serif; }
    table { width: 100%; border-collapse: collapse; margin-top: 12px; font-size: 11px; }
    th, td { border: 1px solid #e5e7eb; padding: 6px 10px; text-align: left; }
    th { background-color: #FAF7F2; color: #174B35; font-weight: 700; }
    .text-center { text-align: center; }
    .text-right { text-align: right; }
    .font-bold { font-weight: 700; }
    .font-mono { font-family: monospace; }
    .divide-y > * + * { border-top: 1px solid #f3f4f6; }
    @media print {
      body { margin: 10mm; padding: 0; }
      @page { size: A4 portrait; margin: 10mm; }
      button, .print\\:hidden { display: none !important; }
    }
  </style>
</head>
<body>
  ${reportContent}
</body>
</html>`;

  const blob = new Blob([fullHtml], { type: 'text/html;charset=utf-8;' });
  const url = URL.createObjectURL(blob);
  const link = document.createElement('a');
  const htmlFilename = filename.endsWith('.html') ? filename : filename.replace(/\.pdf$/, '') + '.html';
  link.setAttribute('href', url);
  link.setAttribute('download', htmlFilename);
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
  URL.revokeObjectURL(url);
  return true;
}

/**
 * Mengunduh dokumen laporan resmi menggunakan jsPDF dan html2canvas secara langsung
 */
export async function downloadReportWithJsPdf(filename: string, reportTitle: string, elementId = 'printable-report'): Promise<boolean> {
  if (typeof window === 'undefined') return false;
  const element = document.getElementById(elementId);
  if (!element) return false;

  const tempContainer = document.createElement('div');
  tempContainer.style.position = 'absolute';
  tempContainer.style.left = '-9999px';
  tempContainer.style.top = '0px';
  tempContainer.style.width = '794px'; // Lebar A4 standar (96 DPI)
  tempContainer.style.backgroundColor = '#ffffff';
  tempContainer.style.color = '#211E19';
  tempContainer.style.fontFamily = "'Plus Jakarta Sans', system-ui, -apple-system, sans-serif";
  tempContainer.style.padding = '20px';

  tempContainer.innerHTML = element.innerHTML;
  document.body.appendChild(tempContainer);

  const modifiedStyles: { element: HTMLStyleElement; originalText: string }[] = [];
  const styleElements = Array.from(document.querySelectorAll('style'));

  styleElements.forEach((styleEl) => {
    if (isUnsafeCssColor(styleEl.textContent)) {
      modifiedStyles.push({ element: styleEl, originalText: styleEl.textContent || '' });
      styleEl.textContent = replaceOklchInString(styleEl.textContent || '');
    }
  });

  try {
    sanitizeOklchColors(tempContainer);

    const [{ default: jsPDF }, { default: html2canvas }] = await Promise.all([
      import('jspdf'),
      import('html2canvas')
    ]);

    const canvas = await html2canvas(tempContainer, {
      scale: 2,
      useCORS: true,
      logging: false,
      backgroundColor: '#ffffff',
      onclone: (clonedDoc: Document) => {
        const clonedStyles = Array.from(clonedDoc.querySelectorAll('style'));
        clonedStyles.forEach((s) => {
          if (isUnsafeCssColor(s.textContent)) {
            s.textContent = replaceOklchInString(s.textContent || '');
          }
        });
        if (clonedDoc.body) {
          sanitizeOklchColors(clonedDoc.body);
        }
      }
    });

    const imgData = canvas.toDataURL('image/jpeg', 0.98);
    const pdf = new jsPDF({
      orientation: 'portrait',
      unit: 'mm',
      format: 'a4'
    });

    const imgWidth = 190;
    const pageHeight = 297;
    const imgHeight = (canvas.height * imgWidth) / canvas.width;
    let heightLeft = imgHeight;
    let position = 10;

    pdf.addImage(imgData, 'JPEG', 10, position, imgWidth, imgHeight);
    heightLeft -= pageHeight - 20;

    while (heightLeft > 0) {
      position = heightLeft - imgHeight + 10;
      pdf.addPage();
      pdf.addImage(imgData, 'JPEG', 10, position, imgWidth, imgHeight);
      heightLeft -= pageHeight - 20;
    }

    const pdfFilename = filename.endsWith('.pdf') ? filename : `${filename}.pdf`;
    pdf.save(pdfFilename);
    return true;
  } catch (err) {
    console.error('Gagal membuat PDF menggunakan jsPDF + html2canvas:', err);
    return false;
  } finally {
    modifiedStyles.forEach(({ element, originalText }) => {
      element.textContent = originalText;
    });
    if (document.body.contains(tempContainer)) {
      document.body.removeChild(tempContainer);
    }
  }
}

/**
 * Mencoba mengunduh dokumen laporan sebagai berkas PDF asli (.pdf).
 * Jika konversi PDF mengalami hambatan, secara otomatis beralih mengunduh berkas HTML mandiri (.html)
 */
export async function exportReportPdfOrHtml(filename: string, reportTitle: string, elementId = 'printable-report'): Promise<'pdf' | 'html' | 'error'> {
  try {
    const successPdf = await downloadReportWithJsPdf(filename, reportTitle, elementId);
    if (successPdf) return 'pdf';
  } catch (pdfErr) {
    console.warn('Ekspor PDF dengan jsPDF bermasalah, beralih ke HTML:', pdfErr);
  }

  console.warn('Beralih ke format berkas HTML laporan...');
  const successHtml = downloadReportAsHtml(filename, reportTitle, elementId);
  return successHtml ? 'html' : 'error';
}

