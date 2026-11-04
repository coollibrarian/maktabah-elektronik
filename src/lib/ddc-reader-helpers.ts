// ====================================================================
// Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
// Helper Penelusuran & Referensi Bacaan DDC (Single-Page Reading Reference)
// Memetakan kelompok divisi puluhan dan indentasi statis sesuai naskah asli PDF
// ====================================================================

export interface DdcGroupHeaderInfo {
  rangeCode: string;
  groupTitle: string;
}

// Judul-judul kelompok resmi persis sesuai naskah dokumen DDC 000–900 PDF
export const DDC_PDF_GROUP_HEADINGS: Record<string, string> = {
  // 000 - 099
  '000-009': 'DDC Kelas: 000 - 009 Ilmu Komputer, Informasi, Karya Umum',
  '010-019': 'DDC Kelas: 010 - 019 Bibliografi',
  '020-029': 'DDC Kelas: 020 - 029 Perpustakaan dan Ilmu Informasi',
  '030-039': 'DDC Kelas: 030 - 039 Karya Ensiklopedia Umum',
  '040-049': 'DDC Kelas: 040 - 049 Tidak digunakan',
  '050-059': 'DDC Kelas: 050 - 059 Majalah, Jurnal, Terbitan Berseri Umum',
  '060-069': 'DDC Kelas: 060 - 069 Organisasi Umum dan Museum',
  '070-079': 'DDC Kelas: 070 - 079 Media Berita, Jurnalisme, Penerbitan',
  '080-089': 'DDC Kelas: 080 - 089 Kumpulan Karya Umum',
  '090-099': 'DDC Kelas: 090 - 099 Naskah, Manuskrip, Buku-buku Langka',

  // 100 - 199 (Filsafat dan Psikologi)
  '100-109': 'DDC Kelas: 100 - 109 Filsafat',
  '110-119': 'DDC Kelas: 110 - 119 Metafisika',
  '120-129': 'DDC Kelas: 120 - 129 Epistemologi, Sebab Musabab, Umat Manusia',
  '130-139': 'DDC Kelas: 130 - 139 Parapsikologi dan Okultisme',
  '140-149': 'DDC Kelas: 140 - 149 Aliran-aliran Filsafat dan Sistem Filosofis Khusus',
  '150-159': 'DDC Kelas: 150 - 159 Psikologi',
  '160-169': 'DDC Kelas: 160 - 169 Logika',
  '170-179': 'DDC Kelas: 170 - 179 Etika (Filsafat Moral)',
  '180-189': 'DDC Kelas: 180 - 189 Filsafat Kuno, Abad Pertengahan, dan Filsafat Timur',
  '190-199': 'DDC Kelas: 190 - 199 Filsafat Barat Modern',

  // 200 - 299 & 2X0 - 2X9 (Agama & Islam)
  '200-209': 'DDC Kelas: 200 - 209 Agama, Mitologi Keagamaan, Teologi Sosial',
  '210-219': 'DDC Kelas: 210 - 219 Filsafat dan Teori Agama (Teologi Alami)',
  '220-229': 'DDC Kelas: 220 - 229 Alkitab (Kitab Suci Kristen)',
  '230-239': 'DDC Kelas: 230 - 239 Teologi Kristen',
  '240-249': 'DDC Kelas: 240 - 249 Peribadatan, Teologi Moral Kristen',
  '250-259': 'DDC Kelas: 250 - 259 Gereja Lokal dan Pelayanan Pastoral',
  '260-269': 'DDC Kelas: 260 - 269 Teologi Sosial dan Eklesiologi',
  '270-279': 'DDC Kelas: 270 - 279 Sejarah Gereja dan Sejarah Kekristenan',
  '280-289': 'DDC Kelas: 280 - 289 Denominasi dan Sekte Kristen',
  '290-299': 'DDC Kelas: 290 - 299 Agama-agama Lain dan Perbandingan Agama',
  '2X0-2X9': 'DDC Kelas: 2X0 - 2X9 Agama Islam (Sistem Adaptasi Nasional Perpusnas / Kemenag)',

  // 300 - 399
  '300-309': 'DDC Kelas: 300 - 309 Ilmu-ilmu Sosial, Sosiologi, Antropologi',
  '310-319': 'DDC Kelas: 310 - 319 Kumpulan Statistik Umum',
  '320-329': 'DDC Kelas: 320 - 329 Ilmu Politik dan Pemerintahan',
  '330-339': 'DDC Kelas: 330 - 339 Ilmu Ekonomi',
  '340-349': 'DDC Kelas: 340 - 349 Ilmu Hukum',
  '350-359': 'DDC Kelas: 350 - 359 Administrasi Publik dan Ilmu Kemiliteran',
  '360-369': 'DDC Kelas: 360 - 369 Permasalahan Sosial dan Layanan Sosial',
  '370-379': 'DDC Kelas: 370 - 379 Pendidikan',
  '380-389': 'DDC Kelas: 380 - 389 Perdagangan, Komunikasi, Transportasi',
  '390-399': 'DDC Kelas: 390 - 399 Adat Istiadat, Etiket, dan Folklor',

  // 400 - 499
  '400-409': 'DDC Kelas: 400 - 409 Bahasa (Linguistik Umum)',
  '410-419': 'DDC Kelas: 410 - 419 Linguistik Komparatif dan Fonetik',
  '420-429': 'DDC Kelas: 420 - 429 Bahasa Inggris dan Bahasa Inggris Kuno',
  '430-439': 'DDC Kelas: 430 - 439 Bahasa Jerman dan Rumpun Jermanik Barat Terkait',
  '440-449': 'DDC Kelas: 440 - 449 Bahasa Prancis dan Bahasa Romanika Terkait',
  '450-459': 'DDC Kelas: 450 - 459 Bahasa Italia, Sardinia, dan Rhaeto-Romanika',
  '460-469': 'DDC Kelas: 460 - 469 Bahasa Spanyol, Portugis, dan Galisia',
  '470-479': 'DDC Kelas: 470 - 479 Bahasa Latin dan Bahasa-bahasa Italik Terkait',
  '480-489': 'DDC Kelas: 480 - 489 Bahasa Yunani Klasik dan Rumpun Helenik',
  '490-499': 'DDC Kelas: 490 - 499 Bahasa-bahasa Lainnya',

  // 500 - 599
  '500-509': 'DDC Kelas: 500 - 509 Sains (Ilmu-ilmu Murni)',
  '510-519': 'DDC Kelas: 510 - 519 Matematika',
  '520-529': 'DDC Kelas: 520 - 529 Astronomi dan Sains Antariksa',
  '530-539': 'DDC Kelas: 530 - 539 Fisika',
  '540-549': 'DDC Kelas: 540 - 549 Kimia dan Mineralogi',
  '550-559': 'DDC Kelas: 550 - 559 Ilmu Kebumian dan Geologi',
  '560-569': 'DDC Kelas: 560 - 569 Paleontologi dan Fosil',
  '570-579': 'DDC Kelas: 570 - 579 Biologi dan Ilmu Hayati',
  '580-589': 'DDC Kelas: 580 - 589 Botani dan Ilmu Tumbuh-tumbuhan',
  '590-599': 'DDC Kelas: 590 - 599 Zoologi dan Ilmu Hewan',

  // 600 - 699
  '600-609': 'DDC Kelas: 600 - 609 Teknologi dan Ilmu-ilmu Terapan',
  '610-619': 'DDC Kelas: 610 - 619 Kedokteran dan Kesehatan',
  '620-629': 'DDC Kelas: 620 - 629 Ilmu Rekayasa dan Teknik (Engineering)',
  '630-639': 'DDC Kelas: 630 - 639 Pertanian, Peternakan, dan Pemanfaatan Satwa',
  '640-649': 'DDC Kelas: 640 - 649 Manajemen Rumah Tangga dan Kuliner',
  '650-659': 'DDC Kelas: 650 - 659 Manajemen dan Layanan Perusahaan',
  '660-669': 'DDC Kelas: 660 - 669 Teknik Kimia dan Teknologi Terkait',
  '670-679': 'DDC Kelas: 670 - 679 Manufaktur dan Pabrikasi Pemrosesan Bahan',
  '680-689': 'DDC Kelas: 680 - 689 Pabrikasi Produk Jadi Tertentu',
  '690-699': 'DDC Kelas: 690 - 699 Konstruksi dan Teknologi Bangunan',

  // 700 - 799
  '700-709': 'DDC Kelas: 700 - 709 Kesenian dan Seni Rekreasi (Karya Umum)',
  '710-719': 'DDC Kelas: 710 - 719 Perencanaan Wilayah, Tata Kota, dan Arsitektur Lanskap',
  '720-729': 'DDC Kelas: 720 - 729 Arsitektur Bangunan Gedung',
  '730-739': 'DDC Kelas: 730 - 739 Seni Pahat, Seni Patung, dan Kriya Logam/Batu',
  '740-749': 'DDC Kelas: 740 - 749 Menggambar dan Seni Dekoratif Terapan',
  '750-759': 'DDC Kelas: 750 - 759 Seni Lukis dan Lukisan (Painting)',
  '760-769': 'DDC Kelas: 760 - 769 Seni Grafis dan Seni Cetak Manual (Printmaking)',
  '770-779': 'DDC Kelas: 770 - 779 Fotografi, Seni Komputer, Sinematografi',
  '780-789': 'DDC Kelas: 780 - 789 Seni Musik (Music)',
  '790-799': 'DDC Kelas: 790 - 799 Seni Pertunjukan, Rekreasi, Permainan, dan Olahraga',

  // 800 - 899
  '800-809': 'DDC Kelas: 800 - 809 Kesusastraan, Retorika, dan Kritik Sastra (Karya Umum)',
  '810-829': 'DDC Kelas: 810 - 829 Kesusastraan Bahasa Inggris (Sastra Amerika dan Sastra Inggris)',
  '830-839': 'DDC Kelas: 830 - 839 Kesusastraan Bahasa Jerman dan Rumpun Jermanik Barat Terkait',
  '840-849': 'DDC Kelas: 840 - 849 Kesusastraan Bahasa Prancis dan Romanika Terkait',
  '850-859': 'DDC Kelas: 850 - 859 Kesusastraan Bahasa Italia, Sardinia, dan Rhaeto-Romanika',
  '860-869': 'DDC Kelas: 860 - 869 Kesusastraan Bahasa Spanyol, Portugis, dan Galisia',
  '870-889': 'DDC Kelas: 870 - 889 Kesusastraan Bahasa Latin Klasik dan Yunani Kuno',
  '890-899': 'DDC Kelas: 890 - 899 Kesusastraan Bahasa-Bahasa Lain',

  // 900 - 999
  '900-909': 'DDC Kelas: 900 - 909 Sejarah Dunia, Geografi, dan Disiplin Terkait',
  '910-919': 'DDC Kelas: 910 - 919 Geografi, Pemetaan, Penjelajahan, dan Perjalanan Dunia',
  '920-929': 'DDC Kelas: 920 - 929 Biografi Kolektif, Genealogi, dan Ilmu Tanda Kebangsawanan',
  '930-939': 'DDC Kelas: 930 - 939 Sejarah Dunia Kuno (Hingga ± 499 M)',
  '940-949': 'DDC Kelas: 940 - 949 Sejarah Umum Benua Eropa',
  '950-959': 'DDC Kelas: 950 - 959 Sejarah Umum Benua Asia dan Asia Tenggara (Nusantara)',
  '960-969': 'DDC Kelas: 960 - 969 Sejarah Umum Benua Afrika',
  '970-979': 'DDC Kelas: 970 - 979 Sejarah Umum Benua Amerika Utara',
  '980-989': 'DDC Kelas: 980 - 989 Sejarah Umum Benua Amerika Selatan',
  '990-999': 'DDC Kelas: 990 - 999 Sejarah Umum Oseania, Australia, Kawasan Kutub, dan Wilayah Ekstraterestrial'
};

/**
 * Mendapatkan identitas kelompok puluhan dari sebuah nomor DDC (misal '107.1' -> '100-109')
 */
export function getDdcGroupRangeKey(ddcCode: string): string {
  const code = ddcCode.trim();
  if (code.startsWith('2X')) {
    return '2X0-2X9';
  }

  // Jika berupa rentang yang sudah ada strip (contoh: '100-109' atau '109.3 - 109.9')
  const rangeMatch = code.match(/^(\d{3})\s*[-–]\s*(\d{3})/);
  if (rangeMatch) {
    const startNum = parseInt(rangeMatch[1], 10);
    const decadeStart = Math.floor(startNum / 10) * 10;
    const decadeEnd = decadeStart + 9;
    return `${String(decadeStart).padStart(3, '0')}-${String(decadeEnd).padStart(3, '0')}`;
  }

  // Ekstrak 3 digit angka pertama
  const numMatch = code.match(/^(\d{3})/);
  if (!numMatch) return 'lainnya';

  const baseNum = parseInt(numMatch[1], 10);
  const decadeStart = Math.floor(baseNum / 10) * 10;
  const decadeEnd = decadeStart + 9;

  // Kasus khusus pengelompokan PDF 810–829 atau 870–889
  if (baseNum >= 810 && baseNum <= 829) return '810-829';
  if (baseNum >= 870 && baseNum <= 889) return '870-889';

  return `${String(decadeStart).padStart(3, '0')}-${String(decadeEnd).padStart(3, '0')}`;
}

/**
 * Mendapatkan judul banner kelompok resmi PDF
 */
export function getDdcGroupBannerTitle(rangeKey: string, fallbackClassTitle?: string): string {
  if (DDC_PDF_GROUP_HEADINGS[rangeKey]) {
    return DDC_PDF_GROUP_HEADINGS[rangeKey];
  }
  if (fallbackClassTitle) {
    return `DDC Kelas: ${rangeKey} ${fallbackClassTitle}`;
  }
  return `DDC Kelas: ${rangeKey}`;
}

/**
 * Menghitung tingkat indentasi statis murni dari format nomor notasi (0, 1, 2, 3, 4)
 * Menjamin tidak mengandalkan notation_level database yang inkonsisten.
 */
export function calculateStaticIndentLevel(ddcCode: string): number {
  const code = ddcCode.trim();

  // Kasus 2X Islam:
  if (code.startsWith('2X')) {
    if (code === '2X0' || code === '2X') return 0;
    if (/^2X\d$/.test(code)) return 1;
    if (code.includes('.')) {
      const parts = code.split('.');
      const decimalLength = parts[1]?.length || 1;
      return Math.min(4, 1 + decimalLength);
    }
    return 1;
  }

  // Jika format rentang angka (misal '100 - 109'): tingkat dasar 0
  if (code.includes('-') || code.includes('–')) {
    return 0;
  }

  // Cek apakah memiliki titik desimal
  if (!code.includes('.')) {
    // 3 digit bulat:
    const num = parseInt(code.substring(0, 3), 10);
    if (isNaN(num)) return 0;

    // Angka ratusan bulat (000, 100, 200, ...): tingkat 0
    if (num % 100 === 0) return 0;
    // Angka puluhan bulat (010, 020, 110, 120, ...): tingkat 0 / heading divisi
    if (num % 10 === 0) return 0;
    // Angka satuan (101, 102, 111, 112, ...): tingkat 1
    return 1;
  }

  // Memiliki titik desimal (subdivisi spesifik):
  const parts = code.split('.');
  const decimal = parts[1] || '';
  const decimalLength = decimal.replace(/\s+/g, '').length;

  if (decimalLength <= 1) return 2; // misal: 107.1, 111.1
  if (decimalLength === 2) return 3; // misal: 111.85, 107.25
  return 4; // misal: 108.31, 199.492, 005.101 (3+ digit desimal)
}

/**
 * Mendapatkan kelas Tailwind margin-left berdasarkan tingkat indentasi statis
 */
export function getIndentClass(indentLevel: number): string {
  switch (indentLevel) {
    case 0:
      return 'pl-0 border-l-0';
    case 1:
      return 'pl-3 sm:pl-5 border-l-2 border-[#D9B76A]/40';
    case 2:
      return 'pl-6 sm:pl-9 border-l-2 border-[#174B35]/25';
    case 3:
      return 'pl-9 sm:pl-12 border-l-2 border-stone-300';
    case 4:
    default:
      return 'pl-12 sm:pl-16 border-l-2 border-stone-200';
  }
}

/**
 * Helper untuk membersihkan catatan dari boilerplate pengulangan dan mengekstrak info rujukan
 */
export function parseNotesDisplay(notes?: string | null): {
  displayText?: string;
  sourcePdfPage?: number;
  sourceWordPage?: number;
} {
  if (!notes) return {};

  let text = notes;
  let pdfPage: number | undefined;
  let wordPage: number | undefined;

  const pdfMatch = text.match(/PDF\s*(?:Hal(?:aman)?\.?|p\.)\s*(\d+)/i);
  if (pdfMatch) pdfPage = parseInt(pdfMatch[1], 10);

  const wordMatch = text.match(/Word\s*(?:Hal(?:aman)?\.?|p\.)\s*(\d+)/i);
  if (wordMatch) wordPage = parseInt(wordMatch[1], 10);

  // Jika notes hanya berisi info ekstraksi "Sumber Ekstraksi: PDF Hal X...", kosongkan displayText agar tidak berulang
  const isOnlyExtractionMeta = /^Sumber Ekstraksi:\s*PDF Hal \d+.*$/i.test(text.trim());
  if (isOnlyExtractionMeta) {
    // Periksa apakah ada catatan substantif setelah pipe "|"
    const parts = text.split('|');
    if (parts.length > 1) {
      const substantive = parts.slice(1).join(' ').trim();
      // Hilangkan "Juga tercantum di PDF Hal..." jika itu hanya duplikat judul
      if (!/^Juga tercantum di PDF Hal/i.test(substantive)) {
        text = substantive;
      } else {
        text = '';
      }
    } else {
      text = '';
    }
  }

  return {
    displayText: text.trim() || undefined,
    sourcePdfPage: pdfPage,
    sourceWordPage: wordPage
  };
}
