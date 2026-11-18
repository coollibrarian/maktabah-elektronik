import type { SupabaseClient, User } from '@supabase/supabase-js';

export const LEGACY_LITERACY_METADATA_KEY = 'maktabah_literacy_v1';
export const MAX_SAFE_METADATA_KEY_BYTES = 1024;
export const MAX_SAFE_USER_METADATA_BYTES = 1536;
export const MAX_SAFE_JWT_CHARS = 4096;

const inFlightPurges = new Map<string, Promise<MetadataPurgeResult>>();
const lastAttemptAt = new Map<string, number>();
const PURGE_COOLDOWN_MS = 15_000;

export interface MetadataPurgeResult {
  cleaned: boolean;
  refreshed: boolean;
  headerBlocked?: boolean;
  error?: string;
}

/**
 * Mendeteksi pesan error HTTP header / JWT terlalu besar dari Supabase Storage atau Gateway.
 */
export function isJwtOrHeaderSizeError(message?: string | null): boolean {
  if (!message) return false;
  const normalized = message.toLowerCase();
  return (
    normalized.includes('exceeded maximum allowed http header size') ||
    normalized.includes('request header fields too large') ||
    normalized.includes('header too large') ||
    normalized.includes('headers too large') ||
    /\b431\b/.test(normalized)
  );
}

/**
 * Menghitung ukuran string JSON sebuah nilai metadata secara aman.
 */
export function getSerializedByteSize(value: unknown): number {
  if (value === undefined || value === null) return 0;
  try {
    return JSON.stringify(value).length;
  } catch {
    return 0;
  }
}

/**
 * Memeriksa apakah user_metadata atau JWT access_token mengalami pembengkakan ukuran
 * (umumnya akibat payload `maktabah_literacy_v1` atau data URI yang masuk ke claim JWT).
 */
export function hasBloatedAuthMetadata(
  user?: Pick<User, 'user_metadata'> | null,
  accessToken?: string | null
): boolean {
  const meta = user?.user_metadata;
  if (meta && typeof meta === 'object') {
    const legacySnap = (meta as Record<string, unknown>)[LEGACY_LITERACY_METADATA_KEY];
    if (legacySnap !== undefined && legacySnap !== null) {
      return true;
    }

    for (const [, val] of Object.entries(meta)) {
      if (val === undefined || val === null) continue;
      if (getSerializedByteSize(val) > MAX_SAFE_METADATA_KEY_BYTES) {
        return true;
      }
    }

    if (getSerializedByteSize(meta) > MAX_SAFE_USER_METADATA_BYTES) {
      return true;
    }
  }

  if (typeof accessToken === 'string' && accessToken.length > MAX_SAFE_JWT_CHARS) {
    return true;
  }

  return false;
}

/**
 * Menyusun payload minimal untuk menghapus key penyebab pembengkakan JWT di user_metadata
 * tanpa menghapus identitas ringan seperti full_name / display_name.
 */
export function buildMetadataCleanupPayload(
  userMetadata?: Record<string, unknown> | null
): Record<string, null> | null {
  if (!userMetadata || typeof userMetadata !== 'object') return null;

  const payload: Record<string, null> = {};

  if (
    userMetadata[LEGACY_LITERACY_METADATA_KEY] !== undefined &&
    userMetadata[LEGACY_LITERACY_METADATA_KEY] !== null
  ) {
    payload[LEGACY_LITERACY_METADATA_KEY] = null;
  }

  for (const [key, val] of Object.entries(userMetadata)) {
    if (val === undefined || val === null) continue;
    if (key === LEGACY_LITERACY_METADATA_KEY) continue;
    if (getSerializedByteSize(val) > MAX_SAFE_METADATA_KEY_BYTES) {
      payload[key] = null;
    }
  }

  return Object.keys(payload).length > 0 ? payload : null;
}

/**
 * Membersihkan key user_metadata berukuran besar (mis. `maktabah_literacy_v1`) dari akun Supabase Auth
 * lalu memanggil `refreshSession()` agar JWT `access_token` baru yang ramping langsung menggantikan token lama.
 */
export async function purgeLegacyBloatedAuthMetadata(
  supabase: SupabaseClient | null | undefined,
  user?: User | null,
  options: { force?: boolean; onBeforeClearLegacySnapshot?: (snapshot: Record<string, unknown>) => void } = {}
): Promise<MetadataPurgeResult> {
  if (!supabase || !user?.id) {
    return { cleaned: false, refreshed: false };
  }

  const cleanupPayload = buildMetadataCleanupPayload(
    (user.user_metadata as Record<string, unknown> | undefined) ?? null
  );
  if (!cleanupPayload) {
    return { cleaned: false, refreshed: false };
  }

  const existingPromise = inFlightPurges.get(user.id);
  if (existingPromise) {
    return existingPromise;
  }

  const lastTs = lastAttemptAt.get(user.id) || 0;
  if (!options.force && Date.now() - lastTs < PURGE_COOLDOWN_MS) {
    return { cleaned: false, refreshed: false };
  }

  const task = (async (): Promise<MetadataPurgeResult> => {
    lastAttemptAt.set(user.id, Date.now());
    try {
      const legacySnap = (user.user_metadata as Record<string, unknown> | undefined)?.[
        LEGACY_LITERACY_METADATA_KEY
      ];
      if (legacySnap && typeof legacySnap === 'object') {
        try {
          options.onBeforeClearLegacySnapshot?.(legacySnap as Record<string, unknown>);
        } catch {
          // Jangan hentikan pembersihan JWT bila backup lokal gagal
        }
      }

      const { error: updateErr } = await supabase.auth.updateUser({
        data: cleanupPayload
      });

      if (updateErr) {
        return {
          cleaned: false,
          refreshed: false,
          headerBlocked: isJwtOrHeaderSizeError(updateErr.message),
          error: updateErr.message
        };
      }

      const { error: refreshErr } = await supabase.auth.refreshSession();
      if (refreshErr) {
        return {
          cleaned: true,
          refreshed: false,
          headerBlocked: isJwtOrHeaderSizeError(refreshErr.message),
          error: refreshErr.message
        };
      }

      return { cleaned: true, refreshed: true };
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Gagal membersihkan metadata sesi.';
      return {
        cleaned: false,
        refreshed: false,
        headerBlocked: isJwtOrHeaderSizeError(msg),
        error: msg
      };
    } finally {
      inFlightPurges.delete(user.id);
    }
  })();

  inFlightPurges.set(user.id, task);
  return task;
}

/**
 * Mengembalikan pesan error yang jelas dan aman bagi pengguna saat upload/request
 * ditolak akibat ukuran header HTTP/JWT melebihi batas gateway.
 */
export function formatHeaderSizeErrorMessage(isIndonesian: boolean): string {
  return isIndonesian
    ? 'Gagal mengunggah karena ukuran header sesi (JWT) melebihi batas server. Silakan muat ulang atau logout lalu login kembali. Jika masih terjadi, bersihkan metadata lama di SQL Editor Supabase (migration 33).'
    : 'Upload failed because your session header (JWT) exceeded the server limit. Please refresh or sign out and sign in again. If the issue persists, run the JWT metadata cleanup SQL (migration 33).';
}
