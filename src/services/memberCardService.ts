/**
 * Maktabah Elektronik — Digital Library Membership Card Service
 * Format Penomoran Resmi:
 * - Pemustaka: ME-YYYYMMDD-NNN (contoh: ME-20261104-001)
 * - Pustakawan: ME-LIB-NNN (contoh: ME-LIB-001)
 * Konsisten dan deterministik.
 */

import QRCode from 'qrcode';
import html2canvas from 'html2canvas';

export interface MemberNumberParams {
  role?: 'member' | 'librarian' | string | null;
  createdAt?: string | Date | null;
  id?: string | null;
  sequence?: number | null;
}

export interface ParsedMemberNumber {
  isValid: boolean;
  role: 'member' | 'librarian' | 'unknown';
  dateStr?: string;
  sequenceNumber: number;
  formatted: string;
}

/**
 * Menghasilkan nomor urut 3 digit (001 - 999) yang deterministik berdasarkan string ID/UUID.
 * Menjamin nomor yang dihasilkan selalu identik dan konsisten untuk pengguna yang sama.
 */
export function generateDeterministicSequence(id?: string | null): string {
  if (!id || typeof id !== 'string') return '001';
  
  // Menggunakan algoritma hash FNV-1a 32-bit untuk distribusi merata
  let hash = 2166136261;
  for (let i = 0; i < id.length; i++) {
    hash ^= id.charCodeAt(i);
    hash = Math.imul(hash, 16777619);
  }
  const num = (Math.abs(hash) % 999) + 1;
  return String(num).padStart(3, '0');
}

/**
 * Memformat tanggal menjadi format string YYYYMMDD.
 */
export function formatCardDate(dateInput?: string | Date | null): string {
  let date: Date;
  if (!dateInput) {
    date = new Date();
  } else if (typeof dateInput === 'string') {
    date = new Date(dateInput);
    if (isNaN(date.getTime())) {
      date = new Date();
    }
  } else {
    date = dateInput;
  }

  const yyyy = date.getFullYear();
  const mm = String(date.getMonth() + 1).padStart(2, '0');
  const dd = String(date.getDate()).padStart(2, '0');
  return `${yyyy}${mm}${dd}`;
}

/**
 * Format nomor resmi anggota perpustakaan digital:
 * - Pemustaka: ME-YYYYMMDD-NNN
 * - Pustakawan: ME-LIB-NNN
 */
export function formatMemberNumber(params: MemberNumberParams): string {
  const isLibrarian = params.role === 'librarian';

  // Tentukan sequence 3 digit (bisa dari parameter sequence atau deterministik dari ID)
  let seqStr: string;
  if (typeof params.sequence === 'number' && params.sequence > 0) {
    seqStr = String(params.sequence).padStart(3, '0');
  } else {
    seqStr = generateDeterministicSequence(params.id);
  }

  if (isLibrarian) {
    return `ME-LIB-${seqStr}`;
  }

  const dateStr = formatCardDate(params.createdAt);
  return `ME-${dateStr}-${seqStr}`;
}

/**
 * Memvalidasi dan mengekstrak komponen dari nomor anggota.
 */
export function parseMemberNumber(memberNumber: string): ParsedMemberNumber {
  if (!memberNumber || typeof memberNumber !== 'string') {
    return { isValid: false, role: 'unknown', sequenceNumber: 0, formatted: '' };
  }

  const trimmed = memberNumber.trim().toUpperCase();

  // Pola Pustakawan: ME-LIB-NNN
  const libMatch = /^ME-LIB-(\d{3,})$/.exec(trimmed);
  if (libMatch) {
    const seq = parseInt(libMatch[1], 10);
    return {
      isValid: true,
      role: 'librarian',
      sequenceNumber: seq,
      formatted: `ME-LIB-${String(seq).padStart(3, '0')}`
    };
  }

  // Pola Pemustaka: ME-YYYYMMDD-NNN
  const memMatch = /^ME-(\d{8})-(\d{3,})$/.exec(trimmed);
  if (memMatch) {
    const dateStr = memMatch[1];
    const seq = parseInt(memMatch[2], 10);
    return {
      isValid: true,
      role: 'member',
      dateStr,
      sequenceNumber: seq,
      formatted: `ME-${dateStr}-${String(seq).padStart(3, '0')}`
    };
  }

  return {
    isValid: false,
    role: 'unknown',
    sequenceNumber: 0,
    formatted: trimmed
  };
}

/**
 * Menghasilkan Data URL untuk QR Code SVG / PNG dengan konfigurasi kontras tinggi.
 */
export async function generateMemberQrCode(verificationData: {
  memberNumber: string;
  name: string;
  email: string;
  role: string;
}): Promise<string> {
  const payload = JSON.stringify({
    app: 'Maktabah Elektronik',
    no: verificationData.memberNumber,
    name: verificationData.name,
    email: verificationData.email,
    role: verificationData.role,
    status: 'Aktif',
    url: typeof window !== 'undefined' ? `${window.location.origin}/verify?id=${encodeURIComponent(verificationData.memberNumber)}` : ''
  });

  return QRCode.toDataURL(payload, {
    width: 256,
    margin: 1,
    color: {
      dark: '#0E3825',
      light: '#FFFFFF'
    },
    errorCorrectionLevel: 'M'
  });
}

let tempColorCtx: CanvasRenderingContext2D | null = null;

export function normalizeCssColor(colorStr: string): string {
  if (!colorStr || colorStr === 'transparent' || colorStr === 'none') return colorStr;
  if (!tempColorCtx && typeof document !== 'undefined') {
    const canvas = document.createElement('canvas');
    canvas.width = 1;
    canvas.height = 1;
    tempColorCtx = canvas.getContext('2d', { willReadFrequently: true });
  }
  if (!tempColorCtx) return colorStr;
  try {
    tempColorCtx.fillStyle = '#000000';
    tempColorCtx.fillStyle = colorStr;
    return tempColorCtx.fillStyle || colorStr;
  } catch {
    return colorStr;
  }
}

/**
 * Pindai tunggal cepat O(N) untuk menghapus/mengonversi seluruh fungsi warna oklab(), oklch(), color()
 * dari teks CSS (termasuk yang memiliki kurung bersarang seperti var() atau calc())
 */
export function sanitizeAllCssColors(cssText: string): string {
  if (!cssText || (!cssText.includes('oklab') && !cssText.includes('oklch') && !cssText.includes('color('))) {
    return cssText;
  }

  let out = '';
  let i = 0;
  const len = cssText.length;

  while (i < len) {
    if (
      (cssText[i] === 'o' && (cssText.startsWith('oklab(', i) || cssText.startsWith('oklch(', i))) ||
      (cssText[i] === 'c' && cssText.startsWith('color(', i))
    ) {
      const startKw = cssText.startsWith('oklab(', i) ? 'oklab(' : cssText.startsWith('oklch(', i) ? 'oklch(' : 'color(';
      let depth = 1;
      let j = i + startKw.length;
      while (j < len && depth > 0) {
        if (cssText[j] === '(') depth++;
        else if (cssText[j] === ')') depth--;
        j++;
      }
      const rawColor = cssText.substring(i, j);
      const normalized = normalizeCssColor(rawColor);
      out += (normalized && normalized !== rawColor && !normalized.includes('oklab') && !normalized.includes('oklch')) 
        ? normalized 
        : 'rgba(0, 0, 0, 0)';
      i = j;
    } else {
      out += cssText[i];
      i++;
    }
  }

  return out;
}

/**
 * Mengunduh elemen kartu sebagai file gambar PNG beresolusi tinggi.
 */
export async function downloadCardImage(element: HTMLElement, filename = 'kartu-anggota-maktabah.png'): Promise<boolean> {
  try {
    const canvas = await html2canvas(element, {
      scale: 3, // Skala tinggi (3x) agar tajam dan jernih saat dicetak
      useCORS: true,
      allowTaint: true,
      backgroundColor: null,
      logging: false,
      onclone: (clonedDoc, clonedEl) => {
        // 1. Sanitasi seluruh elemen <style> pada dokumen kloning agar html2canvas tidak error pada oklab/oklch
        const styleElements = clonedDoc.querySelectorAll('style');
        styleElements.forEach((styleEl) => {
          if (styleEl.textContent && (styleEl.textContent.includes('oklab') || styleEl.textContent.includes('oklch') || styleEl.textContent.includes('color('))) {
            styleEl.textContent = sanitizeAllCssColors(styleEl.textContent);
          }
        });

        // 2. Normalisasi computed color ke Hex/RGB murni tanpa mengubah rona warna aslinya
        const origNodes = element.querySelectorAll('*');
        const cloneNodes = clonedEl.querySelectorAll('*');

        const applyRgbStyles = (orig: Element, clone: HTMLElement) => {
          const computed = window.getComputedStyle(orig);
          const styleProps = [
            'background-color',
            'color',
            'border-top-color',
            'border-right-color',
            'border-bottom-color',
            'border-left-color',
            'outline-color'
          ];

          styleProps.forEach((prop) => {
            const val = computed.getPropertyValue(prop);
            if (val && (val.includes('oklab') || val.includes('oklch') || val.includes('color('))) {
              const normalized = sanitizeAllCssColors(val);
              clone.style.setProperty(prop, normalized);
            }
          });
        };

        applyRgbStyles(element, clonedEl);
        origNodes.forEach((origNode, idx) => {
          const cloneNode = cloneNodes[idx] as HTMLElement;
          if (cloneNode && origNode instanceof Element) {
            applyRgbStyles(origNode, cloneNode);
          }
        });
      }
    });

    const dataUrl = canvas.toDataURL('image/png');
    const link = document.createElement('a');
    link.download = filename;
    link.href = dataUrl;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    return true;
  } catch (err) {
    console.error('Gagal mengunduh kartu anggota:', err);
    return false;
  }
}




