export type ImageCompressionPreset = 'book-cover' | 'avatar';

export interface ImageCompressionConfig {
  maxWidth: number;
  maxHeight: number;
  quality: number;
  targetMime: 'image/webp' | 'image/jpeg';
}

export const IMAGE_COMPRESSION_PRESETS: Record<ImageCompressionPreset, ImageCompressionConfig> = {
  'book-cover': {
    maxWidth: 640,
    maxHeight: 960,
    quality: 0.82,
    targetMime: 'image/webp'
  },
  avatar: {
    maxWidth: 320,
    maxHeight: 320,
    quality: 0.82,
    targetMime: 'image/webp'
  }
};

export interface ImageCompressionResult {
  file: File;
  originalSize: number;
  compressedSize: number;
  savedBytes: number;
  savedPercent: number;
  width: number;
  height: number;
  mimeType: string;
  wasCompressed: boolean;
}

/**
 * Menghitung dimensi baru secara proporsional tanpa pernah memperbesar gambar kecil (no upscaling).
 */
export function calculateResizedDimensions(
  srcWidth: number,
  srcHeight: number,
  maxWidth: number,
  maxHeight: number
): { width: number; height: number; resized: boolean } {
  const safeW = Math.max(1, Math.round(srcWidth || 1));
  const safeH = Math.max(1, Math.round(srcHeight || 1));
  const limitW = Math.max(1, Math.round(maxWidth || safeW));
  const limitH = Math.max(1, Math.round(maxHeight || safeH));

  if (safeW <= limitW && safeH <= limitH) {
    return { width: safeW, height: safeH, resized: false };
  }

  const ratio = Math.min(limitW / safeW, limitH / safeH);
  return {
    width: Math.max(1, Math.round(safeW * ratio)),
    height: Math.max(1, Math.round(safeH * ratio)),
    resized: true
  };
}

function replaceFileExtension(originalName: string, newExt: string): string {
  const base = (originalName || 'image').replace(/\.[^/.]+$/, '');
  return `${base || 'image'}.${newExt}`;
}

async function decodeImageFile(file: File): Promise<{
  source: CanvasImageSource;
  width: number;
  height: number;
  cleanup: () => void;
}> {
  if (typeof createImageBitmap === 'function') {
    const bitmap = await createImageBitmap(file);
    return {
      source: bitmap,
      width: bitmap.width,
      height: bitmap.height,
      cleanup: () => {
        try {
          bitmap.close();
        } catch {}
      }
    };
  }

  if (typeof Image === 'undefined' || typeof URL === 'undefined' || !URL.createObjectURL) {
    throw new Error('Browser canvas image decoder tidak tersedia.');
  }

  const objUrl = URL.createObjectURL(file);
  return await new Promise((resolve, reject) => {
    const img = new Image();
    img.onload = () => {
      resolve({
        source: img,
        width: img.naturalWidth || img.width || 1,
        height: img.naturalHeight || img.height || 1,
        cleanup: () => {
          URL.revokeObjectURL(objUrl);
        }
      });
    };
    img.onerror = () => {
      URL.revokeObjectURL(objUrl);
      reject(new Error('Gagal membaca berkas gambar untuk kompresi.'));
    };
    img.src = objUrl;
  });
}

function encodeCanvasToBlob(
  canvas: HTMLCanvasElement,
  mimeType: string,
  quality: number
): Promise<Blob | null> {
  return new Promise((resolve) => {
    canvas.toBlob((blob) => resolve(blob), mimeType, quality);
  });
}

/**
 * Mengompresi & mengecilkan dimensi gambar menjadi WebP ringan langsung di browser
 * sebelum diunggah ke Supabase Storage (menghemat Storage & Egress paket Free tanpa layanan berbayar).
 */
export async function compressImageForUpload(
  file: File,
  preset: ImageCompressionPreset = 'book-cover',
  customConfig?: Partial<ImageCompressionConfig>
): Promise<ImageCompressionResult> {
  const base = IMAGE_COMPRESSION_PRESETS[preset];
  const cfg: ImageCompressionConfig = {
    ...base,
    ...customConfig
  };

  const fallbackUnchanged = (width = 0, height = 0): ImageCompressionResult => ({
    file,
    originalSize: file.size,
    compressedSize: file.size,
    savedBytes: 0,
    savedPercent: 0,
    width,
    height,
    mimeType: file.type || 'image/octet-stream',
    wasCompressed: false
  });

  if (typeof document === 'undefined' || !file || !file.type.startsWith('image/')) {
    return fallbackUnchanged();
  }

  let decoded: Awaited<ReturnType<typeof decodeImageFile>> | null = null;
  try {
    decoded = await decodeImageFile(file);
    const { width, height, resized } = calculateResizedDimensions(
      decoded.width,
      decoded.height,
      cfg.maxWidth,
      cfg.maxHeight
    );

    // Jika file sudah berformat WebP, tidak perlu diperkecil, dan ukurannya sudah sangat ringkas (< 35 KB)
    if (file.type === 'image/webp' && !resized && file.size <= 35 * 1024) {
      return fallbackUnchanged(decoded.width, decoded.height);
    }

    const canvas = document.createElement('canvas');
    canvas.width = width;
    canvas.height = height;
    const ctx = canvas.getContext('2d', { alpha: true });
    if (!ctx) {
      return fallbackUnchanged(decoded.width, decoded.height);
    }

    ctx.imageSmoothingEnabled = true;
    ctx.imageSmoothingQuality = 'high';
    ctx.drawImage(decoded.source, 0, 0, width, height);

    let encoded = await encodeCanvasToBlob(canvas, cfg.targetMime, cfg.quality);
    let finalMime: string = cfg.targetMime;
    let finalExt = cfg.targetMime === 'image/webp' ? 'webp' : 'jpg';

    // Fallback ke JPEG jika browser gagal menghasilkan WebP
    if (!encoded || (cfg.targetMime === 'image/webp' && encoded.type !== 'image/webp')) {
      const jpegBlob = await encodeCanvasToBlob(canvas, 'image/jpeg', cfg.quality);
      if (jpegBlob && (!encoded || jpegBlob.size < encoded.size)) {
        encoded = jpegBlob;
        finalMime = 'image/jpeg';
        finalExt = 'jpg';
      }
    }

    canvas.width = 0;
    canvas.height = 0;

    if (!encoded || encoded.size === 0) {
      return fallbackUnchanged(decoded.width, decoded.height);
    }

    // Jika hasil kompresi justru lebih besar dari file asli (dan file asli sudah sesuai dimensi)
    if (!resized && encoded.size >= file.size) {
      return fallbackUnchanged(decoded.width, decoded.height);
    }

    const compressedFile = new File([encoded], replaceFileExtension(file.name, finalExt), {
      type: finalMime,
      lastModified: Date.now()
    });

    const savedBytes = Math.max(0, file.size - compressedFile.size);
    const savedPercent = file.size > 0 ? Math.round((savedBytes / file.size) * 100) : 0;

    return {
      file: compressedFile,
      originalSize: file.size,
      compressedSize: compressedFile.size,
      savedBytes,
      savedPercent,
      width,
      height,
      mimeType: finalMime,
      wasCompressed: true
    };
  } catch {
    return fallbackUnchanged();
  } finally {
    decoded?.cleanup();
  }
}

export function formatBytesReadable(bytes: number): string {
  if (!Number.isFinite(bytes) || bytes <= 0) return '0 KB';
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(2)} MB`;
}
