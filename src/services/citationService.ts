/**
 * Maktabah Elektronik — Service Sitasi & Kutipan Akademik Otomatis
 * Menghasilkan sitasi bibliografi terstandarisasi untuk mahasiswa, santri, dan peneliti
 * dalam format: APA 7th, Chicago 17th, MLA 9th, Harvard, Format Tradisional Turats Maktabah, dan BibTeX.
 */

import { Book } from '../types/database';

export type CitationStyle = 'apa' | 'chicago' | 'mla' | 'harvard' | 'turats' | 'bibtex';

export interface CitationOption {
  id: CitationStyle;
  label: string;
  description: string;
  text: string;
}

/**
 * Format nama pengarang untuk sitasi (contoh: "Imam Jalaluddin al-Mahalli" -> "al-Mahalli, Imam Jalaluddin")
 */
export function formatAuthorForCitation(author?: string | null): string {
  if (!author || !author.trim()) return 'Anonim';
  const clean = author.trim();

  // Jika nama mengandung koma atau 'dkk.' / 'et al.', pertahankan
  if (clean.includes(',') || clean.toLowerCase().includes('dkk') || clean.toLowerCase().includes('et al')) {
    return clean;
  }

  const parts = clean.split(/\s+/);
  if (parts.length === 1) return parts[0];

  // Ambil nama belakang / gelar marga sebagai awalan
  const lastName = parts[parts.length - 1];
  const firstNames = parts.slice(0, parts.length - 1).join(' ');
  return `${lastName}, ${firstNames}`;
}

function formatFullBookTitle(book: Book): string {
  const mainTitle = (book.title || '').trim();
  const sub = (book.subtitle || '').trim();
  if (!sub) return mainTitle;
  return mainTitle.endsWith(':') || mainTitle.endsWith('—') || mainTitle.endsWith('-')
    ? `${mainTitle} ${sub}`
    : `${mainTitle}: ${sub}`;
}

export const citationService = {
  /**
   * Menghasilkan teks sitasi APA Style (7th Edition)
   * Contoh: Al-Mahalli, I. J. (1505). Tafsir Jalalain (Ahmad, Penerj.). Maktabah Heritage. Hal. 4.
   */
  generateApa(book: Book, page?: number): string {
    const author = book.author ? formatAuthorForCitation(book.author) : 'Anonim';
    const year = book.publication_year ? `(${book.publication_year})` : '(t.t.)';
    const title = formatFullBookTitle(book);
    const translatorPart = book.translator?.trim() ? ` (${book.translator.trim()}, Penerj.)` : '';
    const publisher = book.publisher ? `${book.publisher.trim()}.` : '';
    const pageSuffix = page && page > 0 ? ` Hal. ${page}.` : '';
    const ddcSuffix = book.ddc_number ? ` [DDC: ${book.ddc_number}]` : '';

    return `${author}. ${year}. ${title}${translatorPart}. ${publisher}${pageSuffix}${ddcSuffix}`.replace(/\s+/g, ' ').trim();
  },

  /**
   * Menghasilkan teks sitasi Chicago Manual of Style (17th Edition - Notes & Bibliography)
   * Contoh: Al-Mahalli, Imam Jalaluddin. Tafsir Jalalain. Diterjemahkan oleh Ahmad. Maktabah Heritage, 1505.
   */
  generateChicago(book: Book, page?: number): string {
    const author = book.author ? formatAuthorForCitation(book.author) : 'Anonim';
    const title = formatFullBookTitle(book);
    const translatorPart = book.translator?.trim() ? ` Diterjemahkan oleh ${book.translator.trim()}.` : '';
    const publisher = book.publisher ? book.publisher.trim() : '';
    const year = book.publication_year ? `${book.publication_year}` : 'n.d.';
    
    let pubAndYear = '';
    if (publisher && year) pubAndYear = `${publisher}, ${year}`;
    else if (publisher) pubAndYear = publisher;
    else if (year) pubAndYear = year;

    const pageSuffix = page && page > 0 ? `, hal. ${page}` : '';
    return `${author}. *${title}*.${translatorPart} ${pubAndYear}${pageSuffix}.`.replace(/\s+/g, ' ').trim();
  },

  /**
   * Menghasilkan teks sitasi Modern Language Association (MLA 9th Edition)
   * Contoh: Al-Mahalli, Imam Jalaluddin. *Tafsir Jalalain*. Diterjemahkan oleh Ahmad, Maktabah Heritage, 1505.
   */
  generateMla(book: Book, page?: number): string {
    const author = book.author ? formatAuthorForCitation(book.author) : 'Anonim';
    const title = formatFullBookTitle(book);
    const translatorPart = book.translator?.trim() ? `Diterjemahkan oleh ${book.translator.trim()}, ` : '';
    const publisher = book.publisher ? `${book.publisher.trim()}, ` : '';
    const year = book.publication_year ? `${book.publication_year}.` : 'n.d.';
    const pageSuffix = page && page > 0 ? ` hlm. ${page}.` : '';

    return `${author}. *${title}*. ${translatorPart}${publisher}${year}${pageSuffix}`.replace(/\s+/g, ' ').trim();
  },

  /**
   * Menghasilkan teks sitasi Harvard Referencing Style
   * Contoh: Al-Mahalli, I.J., 1505. *Tafsir Jalalain*. Terj. Ahmad. Maktabah Heritage, hlm. 4.
   */
  generateHarvard(book: Book, page?: number): string {
    const author = book.author ? formatAuthorForCitation(book.author) : 'Anonim';
    const year = book.publication_year ? `${book.publication_year}` : 't.t.';
    const title = formatFullBookTitle(book);
    const translatorPart = book.translator?.trim() ? `. Terj. ${book.translator.trim()}` : '';
    const publisher = book.publisher ? `${book.publisher.trim()}` : '';
    const pageSuffix = page && page > 0 ? `, hlm. ${page}` : '';

    const pubPart = publisher ? `. ${publisher}` : '';
    return `${author}, ${year}. *${title}*${translatorPart}${pubPart}${pageSuffix}.`.replace(/\s+/g, ' ').trim();
  },

  /**
   * Menghasilkan teks sitasi Format Tradisional Maktabah & Kitab Turats
   * Sangat cocok untuk perujukan kitab klasik, naskah keilmuan, dan literatur pesantren/kampus Islam
   * Contoh: Imam Jalaluddin al-Mahalli, Tafsir Jalalain, Penerbit: Maktabah Heritage (1505), DDC: 297.122, Hal. 4.
   */
  generateTurats(book: Book, page?: number): string {
    const author = book.author ? book.author.trim() : 'Buku / Naskah Anonim';
    const title = formatFullBookTitle(book);
    const origPart = book.original_title?.trim() ? ` (Judul Asli: ${book.original_title.trim()})` : '';
    const transPart = book.translator?.trim() ? `, Penerjemah: ${book.translator.trim()}` : '';
    const publisherPart = book.publisher ? `, Penerbit: ${book.publisher.trim()}` : '';
    const yearPart = book.publication_year ? ` (${book.publication_year})` : '';
    const ddcPart = book.ddc_number ? `, Klasifikasi DDC: ${book.ddc_number}` : '';
    const categoryPart = book.category?.name ? ` [${book.category.name}]` : '';
    const pagePart = page && page > 0 ? `, Halaman: ${page}` : '';

    return `${author}, *${title}*${origPart}${transPart}${publisherPart}${yearPart}${categoryPart}${ddcPart}${pagePart}.`.replace(/\s+/g, ' ').trim();
  },

  /**
   * Menghasilkan format sitasi BibTeX untuk aplikasi pengelola referensi (Zotero, Mendeley, LaTeX)
   */
  generateBibtex(book: Book, page?: number): string {
    const safeKey = (book.author ? book.author.toLowerCase().replace(/[^a-z0-9]/g, '') : 'naskah') +
      (book.publication_year || 'book') +
      book.id.slice(0, 4);
    const fullTitle = formatFullBookTitle(book);
    const translatorLine = book.translator?.trim() ? `\n  translator = {${book.translator.trim()}},` : '';

    return `@book{${safeKey},
  title     = {${fullTitle}},
  author    = {${book.author || 'Anonim'}},${translatorLine}
  year      = {${book.publication_year || 's.a.'}},
  publisher = {${book.publisher || 'Maktabah Elektronik'}},
  isbn      = {${book.isbn || '-'}},
  note      = {Klasifikasi DDC: ${book.ddc_number || '-'}${page ? `, Hal. ${page}` : ''}}
}`;
  },

  /**
   * Menghasilkan seluruh opsi sitasi dalam satu panggilan terpadu
   */
  getAllCitations(book: Book, page?: number): CitationOption[] {
    return [
      {
        id: 'apa',
        label: 'APA 7th',
        description: 'Standar American Psychological Association edisi ke-7, umum di bidang sains & sosial.',
        text: this.generateApa(book, page)
      },
      {
        id: 'chicago',
        label: 'Chicago / Turabian',
        description: 'Standar Chicago Manual of Style 17th ed., umum dalam ilmu humaniora, sejarah, dan studi agama.',
        text: this.generateChicago(book, page)
      },
      {
        id: 'mla',
        label: 'MLA 9th',
        description: 'Standar Modern Language Association edisi ke-9, umum dalam bidang sastra, bahasa, dan seni.',
        text: this.generateMla(book, page)
      },
      {
        id: 'harvard',
        label: 'Harvard',
        description: 'Format Author-Date terkemuka untuk karya ilmiah dan publikasi akademik.',
        text: this.generateHarvard(book, page)
      },
      {
        id: 'turats',
        label: 'Tradisional Turats',
        description: 'Format sitasi khas kepustakaan Islam dan naskah klasik (Pengarang, Kitab, Penerbit, DDC, Halaman).',
        text: this.generateTurats(book, page)
      },
      {
        id: 'bibtex',
        label: 'BibTeX (LaTeX)',
        description: 'Format data sitasi untuk aplikasi Zotero, Mendeley, JabRef, dan dokumen LaTeX.',
        text: this.generateBibtex(book, page)
      }
    ];
  },

  /**
   * Salin teks sitasi ke clipboard dengan penanganan fallback browser
   */
  async copyToClipboard(text: string): Promise<boolean> {
    try {
      if (typeof navigator !== 'undefined' && navigator.clipboard?.writeText) {
        await navigator.clipboard.writeText(text);
        return true;
      }
    } catch {}

    // Fallback document.execCommand('copy')
    try {
      const textarea = document.createElement('textarea');
      textarea.value = text;
      textarea.style.position = 'fixed';
      textarea.style.left = '-9999px';
      textarea.style.top = '0';
      document.body.appendChild(textarea);
      textarea.focus();
      textarea.select();
      const success = document.execCommand('copy');
      document.body.removeChild(textarea);
      return success;
    } catch {
      return false;
    }
  }
};
