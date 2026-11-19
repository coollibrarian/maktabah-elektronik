/**
 * Maktabah Elektronik — Enkripsi Brankas Lokal AES-256-GCM (Web Crypto API)
 * Mengenkripsi file PDF privat sebelum disimpan ke disk lokal (Desktop Tauri)
 * atau IndexedDB (Web Browser), dengan kunci per-akun yang langsung dimusnahkan saat Logout manual.
 */

import { invokeTauriCommand, isDesktopTauri } from './runtime';

const VAULT_MAGIC_HEADER = new Uint8Array([0x4d, 0x4b, 0x42, 0x31]); // 'MKB1'
const IV_LENGTH_BYTES = 12;
const KEY_STORAGE_PREFIX = 'maktabah_vault_aes_key_v1_';

// Fallback memori untuk lingkungan test Node.js yang tidak memiliki localStorage
const memoryKeyStore = new Map<string, string>();

function getWebCrypto(): Crypto {
  if (typeof globalThis !== 'undefined' && globalThis.crypto?.subtle) {
    return globalThis.crypto;
  }
  throw new Error('Web Crypto API (AES-256-GCM) tidak tersedia di perangkat ini.');
}

/**
 * Konversi Uint8Array ke Base64 aman untuk payload besar (chunked, tanpa stack overflow).
 */
export function uint8ArrayToBase64(bytes: Uint8Array): string {
  if (typeof Buffer !== 'undefined') {
    return Buffer.from(bytes.buffer, bytes.byteOffset, bytes.byteLength).toString('base64');
  }
  const chunkSize = 0x8000;
  let binary = '';
  for (let i = 0; i < bytes.length; i += chunkSize) {
    const slice = bytes.subarray(i, i + chunkSize);
    binary += String.fromCharCode(...slice);
  }
  return btoa(binary);
}

/**
 * Konversi Base64 kembali ke Uint8Array.
 */
export function base64ToUint8Array(base64: string): Uint8Array {
  if (typeof Buffer !== 'undefined') {
    const buf = Buffer.from(base64, 'base64');
    return new Uint8Array(buf.buffer, buf.byteOffset, buf.byteLength);
  }
  const binary = atob(base64);
  const out = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i++) {
    out[i] = binary.charCodeAt(i);
  }
  return out;
}

export function generateVaultKeyBase64(): string {
  const cryptoApi = getWebCrypto();
  const rawKey = new Uint8Array(32); // 256-bit AES key
  cryptoApi.getRandomValues(rawKey);
  return uint8ArrayToBase64(rawKey);
}

async function importAesKey(rawKeyBase64: string): Promise<CryptoKey> {
  const cryptoApi = getWebCrypto();
  const keyBytes = base64ToUint8Array(rawKeyBase64);
  if (keyBytes.byteLength !== 32) {
    throw new Error('Panjang kunci enkripsi brankas tidak valid (wajib 256-bit).');
  }
  const copiedKey = new Uint8Array(keyBytes);
  return cryptoApi.subtle.importKey(
    'raw',
    copiedKey,
    { name: 'AES-GCM', length: 256 },
    false,
    ['encrypt', 'decrypt']
  );
}

/**
 * Enkripsi byte PDF menjadi paket biner terautentikasi:
 * [4 byte magic 'MKB1'] + [12 byte IV acak] + [ciphertext + 16 byte GCM auth tag]
 */
export async function encryptVaultBytes(
  plaintext: Uint8Array,
  rawKeyBase64: string
): Promise<Uint8Array> {
  const cryptoApi = getWebCrypto();
  const key = await importAesKey(rawKeyBase64);
  const iv = new Uint8Array(IV_LENGTH_BYTES);
  cryptoApi.getRandomValues(iv);

  const plainCopy = new Uint8Array(plaintext);
  const cipherBuffer = await cryptoApi.subtle.encrypt(
    { name: 'AES-GCM', iv },
    key,
    plainCopy
  );

  const cipherBytes = new Uint8Array(cipherBuffer);
  const output = new Uint8Array(
    VAULT_MAGIC_HEADER.length + IV_LENGTH_BYTES + cipherBytes.length
  );
  output.set(VAULT_MAGIC_HEADER, 0);
  output.set(iv, VAULT_MAGIC_HEADER.length);
  output.set(cipherBytes, VAULT_MAGIC_HEADER.length + IV_LENGTH_BYTES);
  return output;
}

/**
 * Dekripsi byte dari brankas lokal kembali ke PDF asli di memori (RAM) saja.
 * Memverifikasi magic header dan GCM authentication tag.
 */
export async function decryptVaultBytes(
  encryptedPayload: Uint8Array,
  rawKeyBase64: string
): Promise<Uint8Array> {
  const minLength = VAULT_MAGIC_HEADER.length + IV_LENGTH_BYTES + 16;
  if (!encryptedPayload || encryptedPayload.byteLength < minLength) {
    throw new Error('Format berkas brankas terenkripsi rusak atau tidak lengkap.');
  }

  for (let i = 0; i < VAULT_MAGIC_HEADER.length; i++) {
    if (encryptedPayload[i] !== VAULT_MAGIC_HEADER[i]) {
      throw new Error('Header berkas brankas Maktabah tidak dikenali.');
    }
  }

  const cryptoApi = getWebCrypto();
  const key = await importAesKey(rawKeyBase64);
  const ivStart = VAULT_MAGIC_HEADER.length;
  const cipherStart = ivStart + IV_LENGTH_BYTES;
  const iv = new Uint8Array(encryptedPayload.subarray(ivStart, cipherStart));
  const ciphertext = new Uint8Array(encryptedPayload.subarray(cipherStart));

  const plainBuffer = await cryptoApi.subtle.decrypt(
    { name: 'AES-GCM', iv },
    key,
    ciphertext
  );
  return new Uint8Array(plainBuffer);
}

/**
 * Mengambil atau membuat kunci AES-256-GCM per-akun di perangkat ini.
 * - Desktop Tauri: disimpan di penyimpanan kunci native aplikasi dengan izin terbatas.
 * - Web Browser: disimpan di localStorage terisolasi origin (dihapus saat Logout manual / ganti akun).
 */
export async function getOrCreateUserVaultKey(userId: string): Promise<string> {
  const safeUser = userId.trim();
  if (!safeUser) {
    throw new Error('User ID diperlukan untuk mengakses kunci brankas.');
  }

  if (isDesktopTauri()) {
    try {
      const nativeKey = await invokeTauriCommand<string>('vault_get_or_create_key', {
        userId: safeUser
      });
      if (nativeKey && base64ToUint8Array(nativeKey).byteLength === 32) {
        return nativeKey;
      }
    } catch (err) {
      console.warn('Fallback kunci brankas lokal karena command native gagal:', err);
    }
  }

  const storageKey = `${KEY_STORAGE_PREFIX}${safeUser}`;
  try {
    if (typeof localStorage !== 'undefined') {
      const existing = localStorage.getItem(storageKey);
      if (existing && base64ToUint8Array(existing).byteLength === 32) {
        return existing;
      }
      const created = generateVaultKeyBase64();
      localStorage.setItem(storageKey, created);
      return created;
    }
  } catch {
    // Fallback ke memory store
  }

  const memExisting = memoryKeyStore.get(storageKey);
  if (memExisting) return memExisting;
  const memCreated = generateVaultKeyBase64();
  memoryKeyStore.set(storageKey, memCreated);
  return memCreated;
}

/**
 * Memusnahkan kunci AES-256-GCM milik pengguna tertentu (crypto-shredding saat Logout manual / ganti akun).
 */
export async function deleteUserVaultKey(userId: string): Promise<void> {
  const safeUser = userId.trim();
  if (!safeUser) return;

  if (isDesktopTauri()) {
    try {
      await invokeTauriCommand('vault_delete_key', { userId: safeUser });
    } catch {
      // Lanjut bersihkan fallback lokal
    }
  }

  const storageKey = `${KEY_STORAGE_PREFIX}${safeUser}`;
  memoryKeyStore.delete(storageKey);
  try {
    if (typeof localStorage !== 'undefined') {
      localStorage.removeItem(storageKey);
    }
  } catch {}
}

/**
 * Memusnahkan seluruh kunci brankas lokal di perangkat ini.
 */
export async function deleteAllLocalVaultKeys(): Promise<void> {
  memoryKeyStore.clear();
  try {
    if (typeof localStorage !== 'undefined') {
      const keysToRemove: string[] = [];
      for (let i = 0; i < localStorage.length; i++) {
        const k = localStorage.key(i);
        if (k && k.startsWith(KEY_STORAGE_PREFIX)) {
          keysToRemove.push(k);
        }
      }
      keysToRemove.forEach((k) => localStorage.removeItem(k));
    }
  } catch {}
}
