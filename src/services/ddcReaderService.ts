/**
 * Layanan Pembaca Master Referensi DDC (Dewey Decimal Classification) 000–900
 * Berdasarkan Naskah PDF Ekstraksi Lengkap 'DDC 000-900.pdf' (395 Halaman)
 * Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
 */

export interface DdcPdfItem {
  code: string;
  title: string;
  isNotUsed: boolean;
  page: string;
  descriptions: string[];
  examples: string[];
  rawLine?: string;
}

export interface DdcPdfGroup {
  range: string;
  title: string;
  page: string;
  intro: string[];
  items: DdcPdfItem[];
}

export interface DdcMainClassInfo {
  code: string;
  range: string;
  titleId: string;
  titleEn: string;
  description: string;
  startPage: number;
  endPage: number;
  divisionOverview: string[];
}

export const DDC_MAIN_CLASSES: DdcMainClassInfo[] = [
  {
    code: '000',
    range: '000–099',
    titleId: 'Karya Umum, Ilmu Komputer & Informasi',
    titleEn: 'Computer science, information & general works',
    description: 'Ilmu komputer, sistem pemrosesan data, bibliografi, ilmu perpustakaan dan informasi, ensiklopedia umum, periodikal umum, organisasi dan museologi, jurnalisme, penerbitan, naskah dan buku langka.',
    startPage: 1,
    endPage: 27,
    divisionOverview: [
      '000–009 Ilmu Komputer, Pengetahuan, Sistem',
      '010–019 Bibliografi & Katalog',
      '020–029 Perpustakaan & Ilmu Informasi',
      '030–039 Karya Ensiklopedia Umum',
      '050–059 Majalah, Jurnal, Terbitan Berseri Umum',
      '060–069 Organisasi Umum & Museologi',
      '070–079 Media Berita, Jurnalisme, Penerbitan',
      '080–089 Kumpulan Koleksi Umum',
      '090–099 Naskah, Manuskrip, Buku Langka'
    ]
  },
  {
    code: '100',
    range: '100–199',
    titleId: 'Filsafat & Psikologi',
    titleEn: 'Philosophy & psychology',
    description: 'Teori filsafat, metafisika, epistemologi, sebab-musabab, parapsikologi dan okultisme, aliran-aliran filsafat, psikologi proses sadar dan bawah sadar, logika, etika moral, filsafat kuno, dan filsafat modern.',
    startPage: 28,
    endPage: 47,
    divisionOverview: [
      '100–109 Filsafat & Teori',
      '110–119 Metafisika (Ontologi & Kosmologi)',
      '120–129 Epistemologi, Kausalitas, Hakikat Manusia',
      '130–139 Parapsikologi & Okultisme',
      '140–149 Aliran-aliran & Mazhab Filsafat',
      '150–159 Psikologi & Perkembangan Mental',
      '160–169 Logika & Metode Penalaran',
      '170–179 Etika & Filsafat Moral',
      '180–189 Filsafat Kuno, Pertengahan, & Timur',
      '190–199 Filsafat Barat Modern'
    ]
  },
  {
    code: '200',
    range: '200–299',
    titleId: 'Agama',
    titleEn: 'Religion',
    description: 'Studi perbandingan agama, mitologi keagamaan, teologi alami, Kitab Suci Alkitab, teologi dan sejarah gereja Kristen, agama-agama dunia (Hindu, Buddha, Yudaisme), serta Agama Islam (skema DDC 23 internasional, adaptasi Perpustakaan Nasional RI, dan sistem notasi 2X Kemenag).',
    startPage: 48,
    endPage: 90,
    divisionOverview: [
      '200–209 Agama, Mitologi, Teologi Sosial',
      '210–219 Filsafat Agama (Teologi Alami)',
      '220–229 Alkitab (Perjanjian Lama & Baru)',
      '230–239 Teologi Kristen (Kristianitas)',
      '240–249 Peribadatan & Praktik Kristen',
      '250–259 Gereja Lokal & Pelayanan Pastoral',
      '260–269 Eklesiologi & Lembaga Gereja',
      '270–279 Sejarah Gereja & Kekristenan',
      '280–289 Denominasi & Sekte Kristen',
      '290–299 Agama-agama Lain & Islam (DDC 23, Perpusnas, 2X Kemenag)'
    ]
  },
  {
    code: '300',
    range: '300–399',
    titleId: 'Ilmu-ilmu Sosial',
    titleEn: 'Social sciences',
    description: 'Sosiologi, antropologi sosial, dinamika interaksi masyarakat, statistik umum kependudukan, ilmu politik dan pemerintahan, ilmu ekonomi makro-mikro, ilmu hukum nasional dan internasional, administrasi publik dan militer, layanan sosial, pendidikan dasar hingga tinggi, perdagangan dan transportasi, adat istiadat, etiket, dan folklor.',
    startPage: 91,
    endPage: 127,
    divisionOverview: [
      '300–309 Sosiologi & Antropologi',
      '310–319 Statistik Umum',
      '320–329 Ilmu Politik & Pemerintahan',
      '330–339 Ilmu Ekonomi & Keuangan',
      '340–349 Ilmu Hukum & Yurisprudensi',
      '350–359 Administrasi Publik & Kemiliteran',
      '360–369 Masalah Sosial & Layanan Sosial',
      '370–379 Pendidikan & Kurikulum',
      '380–389 Perdagangan, Komunikasi, Transportasi',
      '390–399 Adat Istiadat, Tata Krama, Folklor'
    ]
  },
  {
    code: '400',
    range: '400–499',
    titleId: 'Bahasa',
    titleEn: 'Language',
    description: 'Linguistik umum teoretis dan terapan, sistem aksara dan fonologi, bahasa isyarat, rumpun bahasa Inggris dan Anglo-Saxon, bahasa Jermanik, Romanika (Prancis, Italia, Spanyol, Portugis), bahasa Latin klasik dan Yunani kuno, bahasa Afroasiatika (Arab, Ibrani), bahasa Asia Timur, rumpun Austronesia, serta kajian komprehensif Bahasa Indonesia dan bahasa-bahasa daerah Nusantara.',
    startPage: 128,
    endPage: 164,
    divisionOverview: [
      '400–409 Linguistik Umum',
      '410–419 Linguistik Komparatif & Bahasa Isyarat',
      '420–429 Bahasa Inggris & Anglo-Saxon',
      '430–439 Bahasa Jerman & Rumpun Jermanik',
      '440–449 Bahasa Prancis & Romanika Barat',
      '450–459 Bahasa Italia, Romania, Rhaeto-Roman',
      '460–469 Bahasa Spanyol, Portugis, Galisia',
      '470–479 Bahasa Latin Klasik & Italik',
      '480–489 Bahasa Yunani Klasik & Helenik',
      '490–499 Bahasa Lainnya & Bahasa Indonesia (499.221)'
    ]
  },
  {
    code: '500',
    range: '500–599',
    titleId: 'Sains',
    titleEn: 'Science',
    description: 'Sains murni dan sejarah alam, matematika diskrit, aljabar, kalkulus, dan statistik matematis, astronomi tata surya dan astrofisika kosmologi, fisika mekanika klasik, optik, termodinamika, elektromagnetisme, dan fisika nuklir, kimia teoretis, anorganik, dan organik, geologi kebumian dan meteorologi, paleontologi fosil purba, biologi sel dan genetika, botani tumbuhan, serta zoologi margasatwa.',
    startPage: 165,
    endPage: 211,
    divisionOverview: [
      '500–509 Sains Umum & Sejarah Alam',
      '510–519 Matematika, Aljabar, Analisis',
      '520–529 Astronomi & Astrofisika',
      '530–539 Fisika Klasik & Modern',
      '540–549 Kimia Murni & Mineralogi',
      '550–559 Ilmu Kebumian, Geologi, Meteorologi',
      '560–569 Paleontologi & Fosil Prasejarah',
      '570–579 Biologi, Genetika, Ekologi',
      '580–589 Botani (Ilmu Tumbuhan)',
      '590–599 Zoologi (Ilmu Hewan)'
    ]
  },
  {
    code: '600',
    range: '600–699',
    titleId: 'Teknologi',
    titleEn: 'Technology',
    description: 'Sains terapan dan penemuan paten, kedokteran manusia anatomi-fisiologi, farmakologi, dan cabang klinis, rekayasa teknik mesin, elektro, sipil, lingkungan, dan otomotif, agronomi pertanian, perkebunan, peternakan, dan perikanan, manajemen rumah tangga dan seni kuliner tata boga, administrasi bisnis perkantoran, akuntansi, dan pemasaran, teknik kimia dan pengolahan industri bahan pangan-petrokimia, manufaktur fabrikasi material, perakitan barang jadi instrumen-garmen, serta teknik konstruksi gedung.',
    startPage: 212,
    endPage: 254,
    divisionOverview: [
      '600–609 Teknologi Umum & Invensi',
      '610–619 Kedokteran & Ilmu Kesehatan',
      '620–629 Ilmu Rekayasa & Teknik Mesin/Sipil',
      '630–639 Pertanian, Peternakan, Perikanan',
      '640–649 Manajemen Rumah Tangga & Kuliner',
      '650–659 Manajemen Bisnis, Akuntansi, Pemasaran',
      '660–669 Teknik Kimia & Teknologi Industri',
      '670–679 Manufaktur Pemrosesan Bahan',
      '680–689 Fabrikasi Produk Jadi & Perkakas',
      '690–699 Konstruksi Bangunan Gedung'
    ]
  },
  {
    code: '700',
    range: '700–799',
    titleId: 'Kesenian & Rekreasi',
    titleEn: 'Arts & recreation',
    description: 'Filsafat estetika seni rupa dan sejarah seni dunia, perencanaan wilayah tata kota dan arsitektur bentang alam, arsitektur gedung peribadatan dan hunian, seni patung dan kriya logam mulia, seni lukis murni berbagai media, seni grafis cetak manual cukil-etsa-sablon, seni musik komposisi vokal, orkestra, dan instrumen, serta seni pertunjukan sinema, teater drama, tari tradisional, permainan papan catur, dan cabang-cabang olahraga atletik-lapangan.',
    startPage: 255,
    endPage: 298,
    divisionOverview: [
      '700–709 Seni Rupa & Sejarah Seni Dunia',
      '710–719 Tata Kota & Arsitektur Lanskap',
      '720–729 Arsitektur Bangunan Gedung',
      '730–739 Seni Patung, Pahat, & Kriya Logam',
      '750–759 Seni Lukis & Komposisi Warna',
      '760–769 Seni Grafis & Seni Cetak Manual',
      '780–789 Seni Musik, Vokal, & Instrumen',
      '790–799 Seni Pertunjukan, Teater, Permainan & Olahraga'
    ]
  },
  {
    code: '800',
    range: '800–899',
    titleId: 'Kesusastraan',
    titleEn: 'Literature',
    description: 'Teori sastra umum, retorika, seni menulis kreatif puisi-drama-prosa, dan kritik sastra komparatif, sastra bahasa Inggris Amerika dan Britania Raya (Shakespeare, Chaucer), sastra bahasa Jermanik, sastra bahasa Prancis, sastra bahasa Italia (Dante, Boccaccio), sastra bahasa Latin klasik (Vergil, Cicero) dan Yunani kuno (Homer, Sophocles), sastra dunia Slavia, Arab, Tiongkok, dan Jepang, serta kajian komprehensif Kesusastraan Bahasa Indonesia dan sastra daerah Nusantara.',
    startPage: 299,
    endPage: 339,
    divisionOverview: [
      '800–809 Teori, Retorika & Kritik Sastra',
      '810–819 Sastra Amerika Serikat',
      '820–829 Sastra Inggris & Britania Raya',
      '830–839 Sastra Bahasa Jerman',
      '840–849 Sastra Bahasa Prancis',
      '850–859 Sastra Bahasa Italia',
      '870–889 Sastra Latin Klasik & Yunani Kuno',
      '890–899 Sastra Bahasa-bahasa Lain di Dunia',
      '899.221 Kesusastraan Bahasa Indonesia'
    ]
  },
  {
    code: '900',
    range: '900–999',
    titleId: 'Sejarah & Geografi',
    titleEn: 'History & geography',
    description: 'Filsafat sejarah dan metodologi historiografi, geografi bumi, pemetaan atlas, dan catatan penjelajahan samudra, biografi kolektif, genealogi keluarga, dan lambang kebangsawanan heraldik, sejarah peradaban dunia kuno Mesopotamia, Mesir, India, Tiongkok, Yunani, dan Romawi, sejarah benua Eropa abad pertengahan hingga modern, sejarah benua Asia dan Sejarah Nasional Indonesia (kerajaan kuno, kolonialisme, revolusi kemerdekaan, Orde Baru, hingga Reformasi), sejarah benua Afrika, Amerika Utara, Amerika Selatan, serta sejarah Oseania, Australia, kawasan kutub, dan dunia luar angkasa.',
    startPage: 340,
    endPage: 395,
    divisionOverview: [
      '900–909 Sejarah Dunia & Historiografi',
      '910–919 Geografi Bumi & Penjelajahan',
      '920–929 Biografi Kolektif & Genealogi',
      '930–939 Sejarah Dunia Kuno (pra-500 M)',
      '940–949 Sejarah Benua Eropa',
      '950–959 Sejarah Benua Asia & Sejarah Indonesia (959.8)',
      '960–969 Sejarah Benua Afrika',
      '970–979 Sejarah Benua Amerika Utara',
      '980–989 Sejarah Benua Amerika Selatan',
      '990–999 Sejarah Oseania, Australia, Kutub, & Antariksa'
    ]
  }
];

// Cache in-memory & L2 IndexedDB untuk menyimpan teks yang sudah di-fetch & diparse
let cachedRawText: string | null = null;
const parsedClassesCache = new Map<string, DdcPdfGroup[]>();

const DDC_TEXT_IDB_NAME = 'maktabah_ddc_text_cache_v1';
const DDC_TEXT_IDB_VERSION = 1;
const DDC_TEXT_IDB_STORE = 'raw_texts';
const DDC_TEXT_IDB_KEY = 'ddc_master_txt_v1';
const DDC_TEXT_IDB_TTL_MS = 7 * 24 * 60 * 60 * 1000; // 7 hari

function openDdcTextIdb(): Promise<IDBDatabase | null> {
  if (typeof window === 'undefined' || !('indexedDB' in window) || !window.indexedDB) {
    return Promise.resolve(null);
  }
  return new Promise((resolve) => {
    try {
      const req = window.indexedDB.open(DDC_TEXT_IDB_NAME, DDC_TEXT_IDB_VERSION);
      req.onupgradeneeded = () => {
        const db = req.result;
        if (!db.objectStoreNames.contains(DDC_TEXT_IDB_STORE)) {
          db.createObjectStore(DDC_TEXT_IDB_STORE);
        }
      };
      req.onsuccess = () => resolve(req.result);
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

async function readDdcTextFromIdb(): Promise<string | null> {
  const db = await openDdcTextIdb();
  if (!db) return null;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(DDC_TEXT_IDB_STORE, 'readonly');
      const req = tx.objectStore(DDC_TEXT_IDB_STORE).get(DDC_TEXT_IDB_KEY);
      req.onsuccess = () => {
        const entry = req.result as { text?: string; updatedAt?: number } | undefined;
        if (
          entry &&
          typeof entry.text === 'string' &&
          entry.text.length > 0 &&
          Date.now() - (entry.updatedAt || 0) < DDC_TEXT_IDB_TTL_MS
        ) {
          resolve(entry.text);
        } else {
          resolve(null);
        }
      };
      req.onerror = () => resolve(null);
    } catch {
      resolve(null);
    }
  });
}

async function writeDdcTextToIdb(text: string): Promise<void> {
  if (!text) return;
  const db = await openDdcTextIdb();
  if (!db) return;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(DDC_TEXT_IDB_STORE, 'readwrite');
      tx.objectStore(DDC_TEXT_IDB_STORE).put({ text, updatedAt: Date.now() }, DDC_TEXT_IDB_KEY);
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

export async function clearDdcTextCache(): Promise<void> {
  cachedRawText = null;
  parsedClassesCache.clear();
  const db = await openDdcTextIdb();
  if (!db) return;
  return new Promise((resolve) => {
    try {
      const tx = db.transaction(DDC_TEXT_IDB_STORE, 'readwrite');
      tx.objectStore(DDC_TEXT_IDB_STORE).clear();
      tx.oncomplete = () => resolve();
      tx.onerror = () => resolve();
    } catch {
      resolve();
    }
  });
}

function cleanBulletMarker(str: string): string {
  return str.replace(/^[•o▪\?\*\uFFFD\s–-]+/g, '').trim();
}

/**
 * Mem-parse baris-baris teks naskah untuk kelas utama tertentu menjadi kelompok-kelompok divisi
 * sesuai urutan dan struktur aslinya dalam naskah PDF.
 */
export function parseDdcClassText(fullText: string, classCode: string): DdcPdfGroup[] {
  if (parsedClassesCache.has(classCode)) {
    return parsedClassesCache.get(classCode)!;
  }

  const lines = fullText.split('\n');
  const classHeaders = [
    { code: '000', start: 'Kelas 000 - 009' },
    { code: '100', start: 'DDC Kelas: 100 - 109' },
    { code: '200', start: 'DDC Kelas: 200 - 209' },
    { code: '300', start: 'DDC Kelas: 300 - 309' },
    { code: '400', start: 'DDC Kelas: 400 - 409' },
    { code: '500', start: 'DDC Kelas: 500 - 509' },
    { code: '600', start: 'DDC Kelas: 600 - 609' },
    { code: '700', start: 'DDC Kelas: 700 - 709' },
    { code: '800', start: 'DDC Kelas: 800 - 809' },
    { code: '900', start: 'DDC Kelas: 900 - 909' }
  ];

  const currentIdx = classHeaders.findIndex(c => c.code === classCode);
  if (currentIdx === -1) return [];

  const startLine = lines.findIndex(l => l.includes(classHeaders[currentIdx].start));
  if (startLine === -1) return [];

  const endLine = (currentIdx < classHeaders.length - 1)
    ? lines.findIndex(l => l.includes(classHeaders[currentIdx + 1].start))
    : lines.length;

  const classLines = lines.slice(startLine, endLine === -1 ? lines.length : endLine);
  const groups: DdcPdfGroup[] = [];
  let currentGroup: DdcPdfGroup | null = null;
  let currentHalaman = '';
  let currentItem: DdcPdfItem | null = null;

  for (let i = 0; i < classLines.length; i++) {
    const raw = classLines[i];
    const trimmed = raw.trim();
    if (!trimmed) continue;

    // 1. Deteksi penanda halaman PDF: '• SUMBER PDF HALAMAN 28 •'
    const halMatch = trimmed.match(/(?:—|•|\*|\?|\uFFFD)?\s*SUMBER PDF HALAMAN\s+(\d+)\s*(?:—|•|\*|\?|\uFFFD)?/i);
    if (halMatch) {
      currentHalaman = halMatch[1];
      continue;
    }

    // 2. Deteksi Header Kelompok Divisi:
    // Contoh: 'DDC Kelas: 100 - 109 Filsafat' atau 'Kelas 000 - 009: Ilmu Komputer, Pengetahuan, Sistem'
    const grpMatch = trimmed.match(/^(?:DDC\s+)?Kelas:?\s*([0-9X]{3}(?:\s*[-–]\s*[0-9X]{3})?)(?:\s*[:\-–]\s*|\s+)(.*)/i);
    if (grpMatch) {
      currentGroup = {
        range: grpMatch[1].trim(),
        title: grpMatch[2].trim(),
        page: currentHalaman,
        intro: [],
        items: []
      };
      groups.push(currentGroup);
      currentItem = null;
      continue;
    }

    if (!currentGroup) {
      currentGroup = {
        range: classCode + '–099',
        title: 'Divisi Utama & Pengantar',
        page: currentHalaman,
        intro: [],
        items: []
      };
      groups.push(currentGroup);
    }

    // 3. Deteksi Baris Notasi DDC:
    // Format: '100 Filsafat dan Psikologi', '• 101 Teori Filsafat', '104 Tidak digunakan', '001.01 Teori Pengetahuan'
    const notMatch = trimmed.match(/^(?:[•▪\uFFFD\-\*]\s*)?([0-9]{3}(?:\.[0-9]+(?:\s+[0-9]+)*)?|[0-9]{3}\s*[-–]\s*[0-9]{3}|2X[0-9]?(?:\.[0-9]+)?)(?:\s+(.*))?$/);
    const isBulletDescription = /^[o\?•▪\uFFFD]\s+(?:Catatan|Contoh|Karya komprehensif|Termasuk|Jangan|Untuk|Sifat|Hakikat|Kumpulan|Glosarium)/i.test(trimmed);

    if (notMatch && !isBulletDescription) {
      const code = notMatch[1].replace(/\s+/g, ' ').trim();
      const title = notMatch[2] ? notMatch[2].trim() : '';

      // Bila ada baris nomor saja yang langsung disusul baris nomor + judul identik, satukan
      if (currentItem && currentItem.code === code) {
        if (!currentItem.title && title) {
          currentItem.title = title;
        }
        if (title && /tidak\s+digunakan/i.test(title)) {
          currentItem.isNotUsed = true;
          currentItem.title = 'Tidak digunakan';
        }
        continue;
      }

      const isNotUsed = /tidak\s+digunakan/i.test(title);

      currentItem = {
        code,
        title: isNotUsed ? 'Tidak digunakan' : (title || code),
        isNotUsed,
        page: currentHalaman,
        descriptions: [],
        examples: [],
        rawLine: trimmed
      };
      currentGroup.items.push(currentItem);
      continue;
    }

    // 4. Deskripsi, Catatan, Contoh, atau Pengantar Kelompok
    if (currentItem) {
      if (/^\?\s+/i.test(trimmed)) {
        currentItem.examples.push(cleanBulletMarker(trimmed));
      } else {
        currentItem.descriptions.push(cleanBulletMarker(trimmed));
      }
    } else {
      currentGroup.intro.push(trimmed);
    }
  }

  parsedClassesCache.set(classCode, groups);
  return groups;
}

import { getSupabaseClient } from '../lib/supabase';

/**
 * Mengambil teks penuh naskah DDC dari Supabase Storage Bucket Privat ('ddc-reference-private')
 * menggunakan sesi Supabase Auth yang sedang aktif.
 */
export async function fetchRawDdcText(): Promise<string> {
  if (cachedRawText) {
    return cachedRawText;
  }

  // Cek L2 IndexedDB lokal terlebih dahulu agar tidak mengunduh ulang naskah DDC privat dari Supabase Storage
  const persistedText = await readDdcTextFromIdb();
  if (persistedText) {
    cachedRawText = persistedText;
    return persistedText;
  }

  const supabase = getSupabaseClient();
  if (!supabase) {
    throw new Error('Klien Supabase tidak tersedia. Silakan periksa sesi otentikasi Anda.');
  }

  try {
    // 1. Coba unduh langsung menggunakan sesi Supabase Auth terautentikasi (Pustakawan)
    const { data: blob, error: downloadError } = await supabase
      .storage
      .from('ddc-reference-private')
      .download('DDC_000-900_Ekstraksi_Teks_020e6bcc.txt');

    if (!downloadError && blob) {
      const text = await blob.text();
      cachedRawText = text;
      void writeDdcTextToIdb(text);
      return text;
    }

    // 2. Alternatif Signed URL berdurasi pendek (3600s) jika direktori memerlukan Signed URL
    const { data: signedData, error: signedError } = await supabase
      .storage
      .from('ddc-reference-private')
      .createSignedUrl('DDC_000-900_Ekstraksi_Teks_020e6bcc.txt', 3600);

    if (!signedError && signedData?.signedUrl) {
      const res = await fetch(signedData.signedUrl);
      if (res.ok) {
        const text = await res.text();
        cachedRawText = text;
        void writeDdcTextToIdb(text);
        return text;
      }
    }

    const errorDetail = downloadError?.message || signedError?.message || 'Akses ditolak atau berkas belum diunggah';
    throw new Error(`Akses naskah referensi DDC privat ditolak atau berkas belum tersedia di Supabase Storage (Bucket: ddc-reference-private). Status: ${errorDetail}`);
  } catch (err) {
    console.error('Error fetching DDC raw text from private storage:', err);
    throw err instanceof Error ? err : new Error('Gagal memuat naskah DDC dari penyimpanan privat');
  }
}

/**
 * Memuat kelompok subdivisi terstruktur untuk suatu kelas utama DDC.
 */
export async function getDdcClassDivisions(classCode: string): Promise<DdcPdfGroup[]> {
  const text = await fetchRawDdcText();
  return parseDdcClassText(text, classCode);
}
