import type { SupabaseClient } from '@supabase/supabase-js';
import type { UserRole } from '../types/database';

export type RealtimeMonitorConnectionStatus =
  | 'connecting'
  | 'connected'
  | 'reconnecting'
  | 'disconnected';

export interface RawSessionSecurityEventRow {
  id: number;
  target_user_id: string;
  event_type: 'intrusion_attempt';
  occurred_at: string;
  acknowledged_at: string | null;
  acknowledged_by?: string | null;
}

export interface SessionSecurityAlertItem {
  id: number;
  targetUserId: string;
  eventType: 'intrusion_attempt';
  occurredAt: string;
  displayName: string;
  email: string | null;
  role: UserRole;
}

interface ProfileSummary {
  id: string;
  display_name: string | null;
  email: string | null;
  role: UserRole;
}

function isMissingSecurityMonitorSchemaError(error: { code?: string; message?: string } | null | undefined): boolean {
  if (!error) return false;
  const msg = `${error.code ?? ''} ${error.message ?? ''}`.toLowerCase();
  return (
    msg.includes('session_security_events') &&
    (msg.includes('does not exist') ||
      msg.includes('could not find') ||
      error.code === '42P01' ||
      error.code === 'PGRST205' ||
      error.code === 'PGRST202' ||
      error.code === '42883')
  );
}

/**
 * Memetakan status kanal Supabase Realtime menjadi status koneksi yang jelas.
 */
export function mapRealtimeSubscribeStatus(status: string): RealtimeMonitorConnectionStatus {
  if (status === 'SUBSCRIBED') return 'connected';
  if (status === 'CHANNEL_ERROR' || status === 'TIMED_OUT') return 'reconnecting';
  if (status === 'CLOSED') return 'disconnected';
  return 'connecting';
}

/**
 * Memformat waktu kejadian peringatan agar mudah dibaca Pustakawan (jam pasti & tanggal).
 */
export function formatAlertTimeLabel(
  isoTimestamp: string,
  options: { now?: Date; isIndonesian?: boolean } = {}
): string {
  const isId = options.isIndonesian ?? true;
  const parsed = new Date(isoTimestamp);
  if (Number.isNaN(parsed.getTime())) {
    return isId ? 'Waktu tidak diketahui' : 'Unknown time';
  }

  const now = options.now ?? new Date();
  const locale = isId ? 'id-ID' : 'en-US';
  const timePart = parsed.toLocaleTimeString(locale, {
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
    hour12: false
  });

  const sameDay =
    parsed.getFullYear() === now.getFullYear() &&
    parsed.getMonth() === now.getMonth() &&
    parsed.getDate() === now.getDate();

  if (sameDay) {
    return isId ? `Hari ini, ${timePart}` : `Today, ${timePart}`;
  }

  const datePart = parsed.toLocaleDateString(locale, {
    day: 'numeric',
    month: 'short'
  });
  return `${datePart}, ${timePart}`;
}

function buildAlertItem(
  row: RawSessionSecurityEventRow,
  profileMap: ReadonlyMap<string, ProfileSummary>
): SessionSecurityAlertItem {
  const prof = profileMap.get(row.target_user_id);
  const fallbackName = prof?.email ? prof.email.split('@')[0] : 'Pengguna Terdaftar';
  return {
    id: row.id,
    targetUserId: row.target_user_id,
    eventType: row.event_type,
    occurredAt: row.occurred_at,
    displayName: prof?.display_name?.trim() || fallbackName,
    email: prof?.email ?? null,
    role: prof?.role === 'librarian' ? 'librarian' : 'member'
  };
}

/**
 * Mengambil seluruh kejadian upaya login perangkat lain yang belum ditinjau oleh Pustakawan.
 */
export async function fetchUnacknowledgedSessionAlerts(
  supabase: SupabaseClient | null,
  profileCache?: Map<string, ProfileSummary>
): Promise<{ alerts: SessionSecurityAlertItem[]; unavailable?: boolean }> {
  if (!supabase) return { alerts: [], unavailable: true };

  try {
    const { data: eventRows, error } = await supabase
      .from('session_security_events')
      .select('id, target_user_id, event_type, occurred_at, acknowledged_at')
      .is('acknowledged_at', null)
      .order('occurred_at', { ascending: false })
      .limit(25);

    if (error) {
      if (isMissingSecurityMonitorSchemaError(error)) {
        return { alerts: [], unavailable: true };
      }
      return { alerts: [] };
    }

    const rows = (eventRows ?? []) as RawSessionSecurityEventRow[];
    if (rows.length === 0) {
      return { alerts: [] };
    }

    const localMap = profileCache ?? new Map<string, ProfileSummary>();
    const missingIds = Array.from(
      new Set(
        rows
          .map((r) => r.target_user_id)
          .filter((uid) => Boolean(uid) && !localMap.has(uid))
      )
    );

    if (missingIds.length > 0) {
      const { data: profilesData } = await supabase
        .from('profiles')
        .select('id, display_name, email, role')
        .in('id', missingIds);

      if (Array.isArray(profilesData)) {
        for (const p of profilesData as ProfileSummary[]) {
          localMap.set(p.id, p);
        }
      }
    }

    return {
      alerts: rows.map((row) => buildAlertItem(row, localMap))
    };
  } catch {
    return { alerts: [] };
  }
}

/**
 * Mengubah satu baris Realtime INSERT menjadi item peringatan lengkap dengan profil akun target.
 */
export async function hydrateSessionSecurityAlert(
  supabase: SupabaseClient | null,
  row: RawSessionSecurityEventRow,
  profileCache?: Map<string, ProfileSummary>
): Promise<SessionSecurityAlertItem> {
  const localMap = profileCache ?? new Map<string, ProfileSummary>();

  if (supabase && row.target_user_id && !localMap.has(row.target_user_id)) {
    try {
      const { data } = await supabase
        .from('profiles')
        .select('id, display_name, email, role')
        .eq('id', row.target_user_id)
        .maybeSingle();

      if (data) {
        localMap.set(row.target_user_id, data as ProfileSummary);
      }
    } catch {
      // Gunakan fallback nama default bila lookup profil gagal sesaat
    }
  }

  return buildAlertItem(row, localMap);
}

/**
 * Menandai satu atau semua peringatan keamanan sesi sebagai sudah ditinjau di server.
 */
export async function acknowledgeSessionSecurityAlerts(
  supabase: SupabaseClient | null,
  eventIds?: number[]
): Promise<{ ok: boolean; unavailable?: boolean }> {
  if (!supabase) return { ok: false, unavailable: true };

  try {
    const { error } = await supabase.rpc('acknowledge_session_security_events', {
      p_event_ids: eventIds && eventIds.length > 0 ? eventIds : null
    });

    if (error) {
      if (isMissingSecurityMonitorSchemaError(error)) {
        return { ok: false, unavailable: true };
      }
      return { ok: false };
    }

    return { ok: true };
  } catch {
    return { ok: false };
  }
}

/**
 * Membuka langganan Supabase Realtime khusus kejadian keamanan sesi untuk Dashboard Pustakawan.
 */
export function subscribeToSessionSecurityAlerts(
  supabase: SupabaseClient | null,
  callbacks: {
    onNewEvent: (row: RawSessionSecurityEventRow) => void;
    onUpdatedEvent: (row: RawSessionSecurityEventRow) => void;
    onConnectionStatusChange: (status: RealtimeMonitorConnectionStatus) => void;
  }
): () => void {
  if (!supabase) {
    callbacks.onConnectionStatusChange('disconnected');
    return () => {};
  }

  callbacks.onConnectionStatusChange('connecting');

  const channel = supabase
    .channel('maktabah:librarian_session_security')
    .on(
      'postgres_changes',
      {
        event: 'INSERT',
        schema: 'public',
        table: 'session_security_events'
      },
      (payload) => {
        const row = payload.new as RawSessionSecurityEventRow | undefined;
        if (row && typeof row.id === 'number') {
          callbacks.onNewEvent(row);
        }
      }
    )
    .on(
      'postgres_changes',
      {
        event: 'UPDATE',
        schema: 'public',
        table: 'session_security_events'
      },
      (payload) => {
        const row = payload.new as RawSessionSecurityEventRow | undefined;
        if (row && typeof row.id === 'number') {
          callbacks.onUpdatedEvent(row);
        }
      }
    )
    .subscribe((status) => {
      callbacks.onConnectionStatusChange(mapRealtimeSubscribeStatus(status));
    });

  return () => {
    void supabase.removeChannel(channel);
  };
}
