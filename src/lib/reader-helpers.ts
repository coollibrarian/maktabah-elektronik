/**
 * Helper fungsi untuk navigasi, kalkulasi zoom, kalkulasi progress pembaca PDF,
 * serta kalkulasi halaman mode Flipbook HTML5 interaktif.
 */

export interface FlipbookSpread {
  leftPage: number | null;
  rightPage: number | null;
}

export function calculateNextPage(currentPage: number, totalPages: number, step: number = 1): number {
  if (totalPages <= 0) return 1;
  return Math.min(totalPages, currentPage + step);
}

export function calculatePrevPage(currentPage: number, step: number = 1): number {
  return Math.max(1, currentPage - step);
}

export function calculateZoom(currentScale: number, delta: number, min: number = 0.6, max: number = 2.5): number {
  const next = currentScale + delta;
  const clamped = Math.max(min, Math.min(max, next));
  return Number(clamped.toFixed(2));
}

export function calculateReadingProgress(currentPage: number, totalPages: number): number {
  if (totalPages <= 0) return 0;
  const percent = Math.round((currentPage / totalPages) * 100);
  return Math.max(0, Math.min(100, percent));
}

/**
 * Menghitung bentangan dua halaman (spread) untuk mode Flipbook:
 * - Halaman 1 (Cover / Sampul Depan): tampil di sisi kanan sendirian.
 * - Halaman genap berada di kiri, halaman ganjil berada di kanan (format standar buku cetak).
 */
export function getFlipbookSpread(currentPage: number, totalPages: number): FlipbookSpread {
  if (totalPages <= 0) {
    return { leftPage: null, rightPage: null };
  }
  if (currentPage <= 1) {
    return { leftPage: null, rightPage: 1 };
  }

  // Jika currentPage ganjil, bentangan dimulai dari nomor genap sebelumnya
  const left = currentPage % 2 === 1 ? currentPage - 1 : currentPage;
  const right = left + 1 <= totalPages ? left + 1 : null;
  return { leftPage: left, rightPage: right };
}

/**
 * Menghitung nomor halaman tujuan saat membalik ke bentangan berikutnya di Flipbook
 */
export function getNextFlipbookPage(currentPage: number, totalPages: number): number {
  if (totalPages <= 0) return 1;
  if (currentPage <= 1) {
    return totalPages >= 2 ? 2 : 1;
  }
  const currentLeft = currentPage % 2 === 1 ? currentPage - 1 : currentPage;
  const nextLeft = currentLeft + 2;
  return Math.min(totalPages, nextLeft);
}

/**
 * Menghitung nomor halaman tujuan saat membalik ke bentangan sebelumnya di Flipbook
 */
export function getPrevFlipbookPage(currentPage: number): number {
  if (currentPage <= 2) {
    return 1;
  }
  const currentLeft = currentPage % 2 === 1 ? currentPage - 1 : currentPage;
  const prevLeft = currentLeft - 2;
  return Math.max(1, prevLeft);
}

/**
 * Memainkan efek suara desiran kertas lembut (paper turn rustle) menggunakan Web Audio API.
 * Berjalan murni di browser tanpa aset berkas eksternal dan bebas latensi.
 */
export function playPaperRustleSound(volume: number = 0.25): void {
  try {
    const AudioContextClass = typeof window !== 'undefined' 
      ? (window.AudioContext || (window as any).webkitAudioContext) 
      : null;
    if (!AudioContextClass) return;

    const ctx = new AudioContextClass();
    const duration = 0.25;
    const sampleRate = ctx.sampleRate;
    const buffer = ctx.createBuffer(1, Math.floor(sampleRate * duration), sampleRate);
    const data = buffer.getChannelData(0);

    for (let i = 0; i < data.length; i++) {
      const progress = i / data.length;
      const envelope = Math.pow(1 - progress, 2.2) * Math.sin(progress * Math.PI);
      data[i] = (Math.random() * 2 - 1) * envelope;
    }

    const source = ctx.createBufferSource();
    source.buffer = buffer;

    const filter = ctx.createBiquadFilter();
    filter.type = 'bandpass';
    filter.frequency.setValueAtTime(1400, ctx.currentTime);
    filter.Q.setValueAtTime(0.8, ctx.currentTime);

    const gainNode = ctx.createGain();
    gainNode.gain.setValueAtTime(volume, ctx.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + duration);

    source.connect(filter);
    filter.connect(gainNode);
    gainNode.connect(ctx.destination);

    source.start();
    source.onended = () => {
      ctx.close().catch(() => {});
    };
  } catch {
    // Abaikan jika browser belum menerima interaksi pengguna untuk audio
  }
}
