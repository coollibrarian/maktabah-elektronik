import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import {
  IMAGE_COMPRESSION_PRESETS,
  calculateResizedDimensions,
  compressImageForUpload,
  formatBytesReadable
} from './imageCompression';

describe('imageCompression', () => {
  it('defines WebP compression presets for book-cover and avatar uploads', () => {
    assert.deepEqual(IMAGE_COMPRESSION_PRESETS['book-cover'], {
      maxWidth: 640,
      maxHeight: 960,
      quality: 0.82,
      targetMime: 'image/webp'
    });
    assert.deepEqual(IMAGE_COMPRESSION_PRESETS.avatar, {
      maxWidth: 320,
      maxHeight: 320,
      quality: 0.82,
      targetMime: 'image/webp'
    });
  });

  it('calculates proportional resize dimensions without upscaling smaller images', () => {
    // Gambar sudah lebih kecil dari batas -> tidak diperbesar
    assert.deepEqual(calculateResizedDimensions(400, 600, 640, 960), {
      width: 400,
      height: 600,
      resized: false
    });

    // Gambar besar 1600x2400 -> tepat diperkecil ke 640x960
    assert.deepEqual(calculateResizedDimensions(1600, 2400, 640, 960), {
      width: 640,
      height: 960,
      resized: true
    });

    // Gambar landscape 1280x640 dengan batas 640x960 -> dibatasi lebar 640x320
    assert.deepEqual(calculateResizedDimensions(1280, 640, 640, 960), {
      width: 640,
      height: 320,
      resized: true
    });

    // Avatar 1000x500 dengan batas 320x320 -> 320x160
    assert.deepEqual(calculateResizedDimensions(1000, 500, 320, 320), {
      width: 320,
      height: 160,
      resized: true
    });
  });

  it('formats byte counts cleanly into B, KB, and MB', () => {
    assert.equal(formatBytesReadable(0), '0 KB');
    assert.equal(formatBytesReadable(512), '512 B');
    assert.equal(formatBytesReadable(2048), '2.0 KB');
    assert.equal(formatBytesReadable(1536 * 1024), '1.50 MB');
  });

  it('falls back safely without throwing when DOM canvas APIs are unavailable', async () => {
    const dummyBytes = new Uint8Array([1, 2, 3, 4]);
    const file = new File([dummyBytes], 'cover.jpg', { type: 'image/jpeg' });
    const result = await compressImageForUpload(file, 'book-cover');
    assert.equal(result.file, file);
    assert.equal(result.wasCompressed, false);
    assert.equal(result.originalSize, 4);
    assert.equal(result.compressedSize, 4);
    assert.equal(result.savedBytes, 0);
  });
});
