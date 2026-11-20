import type { RealtimeChannel, SupabaseClient } from '@supabase/supabase-js';

export const DEVICE_ID_STORAGE_KEY = 'maktabah_browser_device_id';
export const DEVICE_NOTICE_STORAGE_KEY = 'maktabah_device_notice';
export const DEVICE_SESSION_NONCE_PREFIX = 'maktabah_device_session_nonce_';
export const LAST_ACTIVE_AT_PREFIX = 'maktabah_last_active_at_';
export const DEVICE_SESSION_HEARTBEAT_INTERVAL_MS = 45_000;
export const INACTIVITY_LOGOUT_DAYS = 14;
export const INACTIVITY_LOGOUT_MS = INACTIVITY_LOGOUT_DAYS * 24 * 60 * 60 * 1000;

export type DeviceLoginNoticeType =
  | 'blocked_other_device'
  | 'intrusion_kicked'
  | 'inactivity_14d';

export interface DeviceSessionRow {
  user_id: string;
  active_device_id: string | null;
  session_nonce: string | null;
  last_heartbeat_at: string;
  revoked_at: string | null;
  revocation_reason:
    | 'intrusion_attempt'
    | 'manual_logout'
    | 'password_changed'
    | 'inactivity_14d'
    | null;
  updated_at?: string;
}

export interface ClaimDeviceSessionResult {
  allowed: boolean;
  reason: 'ok' | 'active_on_other_device' | 'rpc_unavailable' | 'error';
  sessionNonce?: string | null;
  unavailable?: boolean;
  errorMessage?: string;
}

export interface VerifyPersistentDeviceSessionResult {
  allowed: boolean;
  reason:
    | 'ok'
    | 'active_on_other_device'
    | 'intrusion_attempt'
    | 'inactivity_14d'
    | 'revoked'
    | 'rpc_unavailable'
    | 'error';
  sessionNonce?: string | null;
  unavailable?: boolean;
  errorMessage?: string;
}

export interface HeartbeatDeviceSessionResult {
  valid: boolean;
  reason: string;
  unavailable?: boolean;
}

let sessionWatchChannel: RealtimeChannel | null = null;
let sessionWatchClient: SupabaseClient | null = null;

function generateFallbackUuidV4(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (c) => {
    const r = (Math.random() * 16) | 0;
    const v = c === 'x' ? r : (r & 0x3) | 0x8;
    return v.toString(16);
  });
}

/**
 * Mengambil atau membuat UUID perangkat/browser persisten di localStorage
 * sehingga multi-tab pada browser atau aplikasi yang sama berbagi satu identitas perangkat.
 */
export function getOrCreateDeviceId(): string {
  const createNewId = () => {
    if (typeof crypto !== 'undefined' && typeof crypto.randomUUID === 'function') {
      return crypto.randomUUID();
    }
    return generateFallbackUuidV4();
  };

  if (typeof window === 'undefined') {
    return createNewId();
  }

  try {
    const existing = window.localStorage.getItem(DEVICE_ID_STORAGE_KEY);
    if (existing && existing.trim().length >= 8 && existing.trim().length <= 128) {
      return existing.trim();
    }
    const created = createNewId();
    window.localStorage.setItem(DEVICE_ID_STORAGE_KEY, created);
    return created;
  } catch {
    return createNewId();
  }
}

export function readStoredDeviceNotice(): DeviceLoginNoticeType | null {
  if (typeof window === 'undefined') return null;
  try {
    const val = window.sessionStorage.getItem(DEVICE_NOTICE_STORAGE_KEY);
    if (
      val === 'blocked_other_device' ||
      val === 'intrusion_kicked' ||
      val === 'inactivity_14d'
    ) {
      return val;
    }
    return null;
  } catch {
    return null;
  }
}

export function writeStoredDeviceNotice(notice: DeviceLoginNoticeType | null): void {
  if (typeof window === 'undefined') return;
  try {
    if (notice) {
      window.sessionStorage.setItem(DEVICE_NOTICE_STORAGE_KEY, notice);
    } else {
      window.sessionStorage.removeItem(DEVICE_NOTICE_STORAGE_KEY);
    }
  } catch {
    // Abaikan error akses storage pada mode privat ekstrem
  }
}

export function readStoredSessionNonce(userId: string): string | null {
  if (typeof window === 'undefined' || !userId) return null;
  try {
    const raw = window.localStorage.getItem(`${DEVICE_SESSION_NONCE_PREFIX}${userId}`);
    return raw && raw.trim().length > 0 ? raw.trim() : null;
  } catch {
    return null;
  }
}

export function writeStoredSessionNonce(userId: string, nonce: string | null): void {
  if (typeof window === 'undefined' || !userId) return;
  try {
    const key = `${DEVICE_SESSION_NONCE_PREFIX}${userId}`;
    if (nonce && nonce.trim()) {
      window.localStorage.setItem(key, nonce.trim());
    } else {
      window.localStorage.removeItem(key);
    }
  } catch {
    // Abaikan error storage
  }
}

export function readLastActiveAt(userId: string): number | null {
  if (typeof window === 'undefined' || !userId) return null;
  try {
    const raw = window.localStorage.getItem(`${LAST_ACTIVE_AT_PREFIX}${userId}`);
    if (!raw) return null;
    const parsed = Number(raw);
    return Number.isFinite(parsed) && parsed > 0 ? parsed : null;
  } catch {
    return null;
  }
}

export function touchLocalLastActiveAt(userId: string, nowMs = Date.now()): void {
  if (typeof window === 'undefined' || !userId) return;
  try {
    window.localStorage.setItem(`${LAST_ACTIVE_AT_PREFIX}${userId}`, String(nowMs));
  } catch {
    // Abaikan error storage
  }
}

export function clearLocalLastActiveAt(userId: string): void {
  if (typeof window === 'undefined' || !userId) return;
  try {
    window.localStorage.removeItem(`${LAST_ACTIVE_AT_PREFIX}${userId}`);
  } catch {
    // Abaikan error storage
  }
}

export function isInactivityExpired(
  lastActiveAtMs: number | null | undefined,
  nowMs = Date.now()
): boolean {
  if (typeof lastActiveAtMs !== 'number' || !Number.isFinite(lastActiveAtMs) || lastActiveAtMs <= 0) {
    return false;
  }
  return nowMs - lastActiveAtMs >= INACTIVITY_LOGOUT_MS;
}

function isMissingDeviceRpcError(
  error: { code?: string; message?: string } | null | undefined,
  fnName: string
): boolean {
  if (!error) return false;
  const msg = `${error.code ?? ''} ${error.message ?? ''}`.toLowerCase();
  return (
    msg.includes(fnName.toLowerCase()) &&
    (msg.includes('could not find') ||
      msg.includes('does not exist') ||
      error.code === 'PGRST202' ||
      error.code === '42883')
  );
}

/**
 * Mengevaluasi pembaruan baris user_active_sessions untuk menentukan apakah sesi
 * perangkat saat ini masih sah, kedaluwarsa 14 hari, atau dicabut akibat tabrakan perangkat lain.
 */
export function evaluateDeviceSessionRowStatus(
  row: Partial<DeviceSessionRow> | null | undefined,
  currentDeviceId: string,
  currentSessionNonce?: string | null
): 'ok' | 'intrusion_kicked' | 'inactivity_14d' | 'revoked' {
  if (!row) return 'ok';

  if (row.revocation_reason === 'intrusion_attempt') {
    return 'intrusion_kicked';
  }

  if (row.revocation_reason === 'inactivity_14d') {
    return 'inactivity_14d';
  }

  if (row.revoked_at) {
    return 'revoked';
  }

  if (row.active_device_id && row.active_device_id !== currentDeviceId) {
    return 'intrusion_kicked';
  }

  if (
    currentSessionNonce &&
    row.session_nonce &&
    row.session_nonce !== currentSessionNonce
  ) {
    return 'revoked';
  }

  return 'ok';
}

/**
 * Mengklaim kunci sesi perangkat tunggal melalui RPC server-side claim_device_session.
 */
export async function claimDeviceSession(
  supabase: SupabaseClient | null,
  deviceId: string
): Promise<ClaimDeviceSessionResult> {
  if (!supabase || !deviceId.trim()) {
    return { allowed: true, reason: 'rpc_unavailable', unavailable: true };
  }

  try {
    const { data, error } = await supabase.rpc('claim_device_session', {
      p_device_id: deviceId.trim()
    });

    if (error) {
      if (isMissingDeviceRpcError(error, 'claim_device_session')) {
        console.warn('Migration 34/36 (claim_device_session) belum dijalankan di Supabase:', error.message);
        return { allowed: true, reason: 'rpc_unavailable', unavailable: true };
      }
      return {
        allowed: false,
        reason: 'error',
        errorMessage: error.message
      };
    }

    const payload = (data && typeof data === 'object' ? data : {}) as Record<string, unknown>;
    const allowed = Boolean(payload.allowed);
    const sessionNonce = typeof payload.session_nonce === 'string' ? payload.session_nonce : null;

    if (!allowed) {
      return {
        allowed: false,
        reason: 'active_on_other_device'
      };
    }

    return {
      allowed: true,
      reason: 'ok',
      sessionNonce
    };
  } catch (err) {
    return {
      allowed: false,
      reason: 'error',
      errorMessage: err instanceof Error ? err.message : 'Gagal memverifikasi sesi perangkat.'
    };
  }
}

/**
 * Memverifikasi sesi persisten yang sudah pernah masuk sebelumnya saat aplikasi dibuka ulang.
 * Menggunakan heartbeat dengan session_nonce lebih dahulu agar bila Perangkat A sempat ditutup
 * saat terjadi tabrakan dengan Perangkat B, Perangkat A tetap menerima pencabutan 'intrusion_attempt'.
 */
export async function verifyPersistentDeviceSession(
  supabase: SupabaseClient | null,
  deviceId: string,
  storedNonce?: string | null
): Promise<VerifyPersistentDeviceSessionResult> {
  if (!supabase || !deviceId.trim()) {
    return { allowed: true, reason: 'rpc_unavailable', unavailable: true };
  }

  if (storedNonce && storedNonce.trim()) {
    const hb = await heartbeatDeviceSession(supabase, deviceId, storedNonce.trim());
    if (hb.unavailable) {
      return {
        allowed: true,
        reason: 'rpc_unavailable',
        sessionNonce: storedNonce.trim(),
        unavailable: true
      };
    }

    if (hb.valid) {
      return {
        allowed: true,
        reason: 'ok',
        sessionNonce: storedNonce.trim()
      };
    }

    if (hb.reason === 'intrusion_attempt' || hb.reason === 'device_mismatch') {
      return { allowed: false, reason: 'intrusion_attempt' };
    }

    if (hb.reason === 'inactivity_14d') {
      return { allowed: false, reason: 'inactivity_14d' };
    }

    if (
      hb.reason === 'session_replaced' ||
      hb.reason === 'manual_logout' ||
      hb.reason === 'password_changed' ||
      hb.reason === 'revoked'
    ) {
      return { allowed: false, reason: 'revoked' };
    }

    // Jika no_session (misalnya belum pernah dibuat baris sesi di migration 34/36), lanjutkan klaim baru
  }

  const claimRes = await claimDeviceSession(supabase, deviceId);
  return {
    allowed: claimRes.allowed,
    reason: claimRes.reason,
    sessionNonce: claimRes.sessionNonce,
    unavailable: claimRes.unavailable,
    errorMessage: claimRes.errorMessage
  };
}

/**
 * Mengirim sinyal aktif (heartbeat) berkala agar masa aktif 14 hari tetap diperbarui
 * sekaligus memeriksa apakah sesi telah dicabut oleh perangkat lain atau kedaluwarsa 14 hari.
 */
export async function heartbeatDeviceSession(
  supabase: SupabaseClient | null,
  deviceId: string,
  sessionNonce?: string | null
): Promise<HeartbeatDeviceSessionResult> {
  if (!supabase || !deviceId.trim()) {
    return { valid: true, reason: 'rpc_unavailable', unavailable: true };
  }

  try {
    const { data, error } = await supabase.rpc('heartbeat_device_session', {
      p_device_id: deviceId.trim(),
      p_session_nonce: sessionNonce ?? null
    });

    if (error) {
      if (isMissingDeviceRpcError(error, 'heartbeat_device_session')) {
        return { valid: true, reason: 'rpc_unavailable', unavailable: true };
      }
      return { valid: true, reason: 'transient_error' };
    }

    const payload = (data && typeof data === 'object' ? data : {}) as Record<string, unknown>;
    const valid = payload.valid !== false;
    const reason = typeof payload.reason === 'string' ? payload.reason : valid ? 'ok' : 'revoked';

    return { valid, reason };
  } catch {
    return { valid: true, reason: 'transient_error' };
  }
}

/**
 * Melepaskan kunci sesi perangkat di server saat logout manual, ganti sandi, atau kedaluwarsa 14 hari.
 */
export async function releaseDeviceSession(
  supabase: SupabaseClient | null,
  deviceId: string,
  reason: 'manual_logout' | 'password_changed' | 'inactivity_14d' = 'manual_logout'
): Promise<boolean> {
  if (!supabase || !deviceId.trim()) return false;

  try {
    const { data, error } = await supabase.rpc('release_device_session', {
      p_device_id: deviceId.trim(),
      p_reason: reason
    });

    if (error) {
      return false;
    }

    const payload = (data && typeof data === 'object' ? data : {}) as Record<string, unknown>;
    return Boolean(payload.released);
  } catch {
    return false;
  }
}

/**
 * Menghentikan langganan Realtime untuk pemantauan sesi perangkat.
 */
export async function stopDeviceSessionWatch(supabase?: SupabaseClient | null): Promise<void> {
  const channelToRemove = sessionWatchChannel;
  const clientToUse = supabase ?? sessionWatchClient;

  sessionWatchChannel = null;
  sessionWatchClient = null;

  if (channelToRemove && clientToUse) {
    try {
      await clientToUse.removeChannel(channelToRemove);
    } catch {
      // Abaikan error pembersihan channel saat sesi ditutup
    }
  }
}

/**
 * Berlangganan perubahan tabel user_active_sessions lewat Supabase Realtime
 * agar Perangkat A langsung keluar saat ada upaya masuk dari perangkat lain.
 */
export function startDeviceSessionWatch(
  supabase: SupabaseClient | null,
  params: {
    userId: string;
    deviceId: string;
    sessionNonce?: string | null;
    onSessionRevoked: (kind: 'intrusion_kicked' | 'inactivity_14d' | 'revoked') => void;
  }
): () => void {
  if (!supabase || !params.userId || !params.deviceId) {
    return () => {};
  }

  void stopDeviceSessionWatch(supabase);

  const channelName = `maktabah:device_guard:${params.userId}`;
  const channel = supabase.channel(channelName);
  sessionWatchChannel = channel;
  sessionWatchClient = supabase;

  channel
    .on(
      'postgres_changes',
      {
        event: '*',
        schema: 'public',
        table: 'user_active_sessions',
        filter: `user_id=eq.${params.userId}`
      },
      (payload) => {
        if (sessionWatchChannel !== channel) return;

        if (payload.eventType === 'DELETE') {
          params.onSessionRevoked('revoked');
          return;
        }

        const nextRow = (payload.new ?? null) as Partial<DeviceSessionRow> | null;
        const status = evaluateDeviceSessionRowStatus(
          nextRow,
          params.deviceId,
          params.sessionNonce
        );
        if (status === 'intrusion_kicked') {
          params.onSessionRevoked('intrusion_kicked');
        } else if (status === 'inactivity_14d') {
          params.onSessionRevoked('inactivity_14d');
        } else if (status === 'revoked') {
          params.onSessionRevoked('revoked');
        }
      }
    )
    .subscribe();

  return () => {
    if (sessionWatchChannel === channel) {
      void stopDeviceSessionWatch(supabase);
    }
  };
}
