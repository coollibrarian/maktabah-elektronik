import { createClient, SupabaseClient } from '@supabase/supabase-js';

export interface SupabaseConfigValidation {
  isValid: boolean;
  urlValid: boolean;
  keyValid: boolean;
  errorMessage?: string;
}

/**
 * Validasi murni konfigurasi Supabase URL dan Anon Key.
 * Memastikan URL berformat https valid dan Anon/Publishable Key tidak kosong serta bukan service_role.
 */
export function validateSupabaseConfig(url?: string | null, key?: string | null): SupabaseConfigValidation {
  const trimmedUrl = (url || '').trim();
  const trimmedKey = (key || '').trim();

  const isUrlProvided = Boolean(trimmedUrl);
  const isKeyProvided = Boolean(trimmedKey);

  let urlValid = false;
  if (isUrlProvided) {
    try {
      const parsed = new URL(trimmedUrl);
      urlValid = parsed.protocol === 'https:' && parsed.hostname.length > 0;
    } catch {
      urlValid = false;
    }
  }

  // Validasi kunci: tidak boleh placeholder default, dan dilarang keras service_role
  const isPlaceholder = trimmedKey === 'your-anon-publishable-key' || trimmedKey.includes('placeholder');
  const isServiceRole = trimmedKey.toLowerCase().includes('service_role');
  const keyValid = isKeyProvided && !isPlaceholder && !isServiceRole && trimmedKey.length >= 20;

  if (isServiceRole) {
    return {
      isValid: false,
      urlValid,
      keyValid: false,
      errorMessage: 'PERINGATAN KEAMANAN: Kunci service_role tidak boleh digunakan pada client browser!'
    };
  }

  if (!isUrlProvided || !isKeyProvided || isPlaceholder) {
    return {
      isValid: false,
      urlValid,
      keyValid,
      errorMessage: 'Kredensial Supabase (VITE_SUPABASE_URL dan VITE_SUPABASE_ANON_KEY) belum dikonfigurasi.'
    };
  }

  if (!urlValid) {
    return {
      isValid: false,
      urlValid: false,
      keyValid,
      errorMessage: 'Format VITE_SUPABASE_URL harus berupa URL HTTPS valid (contoh: https://xyz.supabase.co).'
    };
  }

  return {
    isValid: urlValid && keyValid,
    urlValid,
    keyValid
  };
}

// Kompatibel baik di browser (Vite static env replacement) maupun lingkungan test/node (process.env).
// Penting: Vite hanya mengganti import.meta.env.VITE_* saat diakses secara statis (bukan bracket dinamis).
const viteUrl =
  typeof import.meta !== 'undefined' && import.meta.env
    ? import.meta.env.VITE_SUPABASE_URL
    : undefined;
const viteAnonKey =
  typeof import.meta !== 'undefined' && import.meta.env
    ? import.meta.env.VITE_SUPABASE_ANON_KEY
    : undefined;
const vitePublishableKey =
  typeof import.meta !== 'undefined' && import.meta.env
    ? import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY
    : undefined;

const nodeEnv = typeof process !== 'undefined' && process.env ? process.env : undefined;

export const supabaseUrl = viteUrl || nodeEnv?.VITE_SUPABASE_URL || '';
export const supabaseAnonKey =
  viteAnonKey ||
  vitePublishableKey ||
  nodeEnv?.VITE_SUPABASE_ANON_KEY ||
  nodeEnv?.VITE_SUPABASE_PUBLISHABLE_KEY ||
  '';

export const supabaseConfigStatus = validateSupabaseConfig(supabaseUrl, supabaseAnonKey);

let cachedClient: SupabaseClient | null = null;

/**
 * Mengambil instance Supabase Client terpusat (singleton).
 * Mengembalikan null jika konfigurasi belum lengkap, agar UI dapat menampilkan panduan setup Phase 0 secara aman.
 */
export function getSupabaseClient(): SupabaseClient | null {
  if (!supabaseConfigStatus.isValid) {
    return null;
  }

  if (!cachedClient && supabaseUrl && supabaseAnonKey) {
    cachedClient = createClient(supabaseUrl.trim(), supabaseAnonKey.trim(), {
      auth: {
        autoRefreshToken: true,
        persistSession: true,
        detectSessionInUrl: true,
        storageKey: 'maktabah_elektronik_auth_session'
      }
    });
  }

  return cachedClient;
}

/**
 * Helper untuk memeriksa status konektivitas dasar ke endpoint Supabase.
 */
export async function testSupabaseConnection(): Promise<{
  connected: boolean;
  latencyMs?: number;
  message: string;
}> {
  const client = getSupabaseClient();
  if (!client || !supabaseUrl) {
    return {
      connected: false,
      message: 'Klien Supabase belum dikonfigurasi dengan URL dan Anon Key yang valid.'
    };
  }

  const startTime = Date.now();
  try {
    const { error } = await client.auth.getSession();
    const latencyMs = Date.now() - startTime;
    
    if (error) {
      return {
        connected: false,
        latencyMs,
        message: `Gagal berkomunikasi dengan Supabase: ${error.message}`
      };
    }

    return {
      connected: true,
      latencyMs,
      message: 'Terhubung ke layanan Supabase maktabah-elektroniyyah.'
    };
  } catch (err) {
    return {
      connected: false,
      message: err instanceof Error ? err.message : 'Kesalahan jaringan saat menghubungi Supabase.'
    };
  }
}
