import type { RealtimeChannel, SupabaseClient } from '@supabase/supabase-js';
import type { UserRole } from '../types/database';

export const MAKTABAH_PRESENCE_CHANNEL = 'maktabah:online_presence';
export const PRESENCE_HEARTBEAT_INTERVAL_MS = 60_000;
export const LAST_SEEN_MIN_INTERVAL_MS = 30_000;

export interface PresenceSnapshot {
  onlineUserIds: Set<string>;
  recentlyDisconnectedAt: Record<string, string>;
}

export type MemberActivityKind = 'online' | 'offline' | 'never';

export interface ResolvedMemberStatus {
  kind: MemberActivityKind;
  label: string;
  shortLabel: string;
  exactTimestampLabel: string | null;
  lastSeenIso: string | null;
}

type PresenceListener = (snapshot: PresenceSnapshot) => void;

// State singleton saluran Presence agar hanya ada satu koneksi WebSocket per sesi
let activeChannel: RealtimeChannel | null = null;
let activeClient: SupabaseClient | null = null;
let activeUserId: string | null = null;
let activeUserRole: UserRole | null = null;
let lastPresenceState: PresenceSnapshot = {
  onlineUserIds: new Set<string>(),
  recentlyDisconnectedAt: {}
};
const listeners = new Set<PresenceListener>();

// Kontrol throttling & fallback aman untuk RPC touch_last_seen
let lastTouchEpochMs = 0;
let inFlightTouch: Promise<string | null> | null = null;
let rpcUnavailable = false;

function emitSnapshot(): void {
  const snapshot: PresenceSnapshot = {
    onlineUserIds: new Set(lastPresenceState.onlineUserIds),
    recentlyDisconnectedAt: { ...lastPresenceState.recentlyDisconnectedAt }
  };
  listeners.forEach((listener) => {
    try {
      listener(snapshot);
    } catch {
      // Abaikan error dari consumer UI individual
    }
  });
}

/**
 * Mengekstrak daftar user_id yang sedang online dari state Supabase Realtime Presence.
 */
export function extractOnlineUserIds(
  presenceState: Record<string, Array<Record<string, unknown>>> | null | undefined
): Set<string> {
  const onlineIds = new Set<string>();
  if (!presenceState || typeof presenceState !== 'object') {
    return onlineIds;
  }

  for (const [presenceKey, entries] of Object.entries(presenceState)) {
    if (!Array.isArray(entries) || entries.length === 0) {
      continue;
    }

    let foundPayloadUserId = false;
    for (const entry of entries) {
      if (entry && typeof entry === 'object') {
        const uid = entry.user_id;
        if (typeof uid === 'string' && uid.trim().length > 0) {
          onlineIds.add(uid.trim());
          foundPayloadUserId = true;
        }
      }
    }

    if (!foundPayloadUserId && presenceKey.trim().length > 0) {
      onlineIds.add(presenceKey.trim());
    }
  }

  return onlineIds;
}

/**
 * Menghitung pembaruan peta user yang baru saja terputus (transisi online -> offline)
 * tanpa menghapus riwayat diskoneksi user lain dan tanpa menandai user yang masih punya tab aktif.
 */
export function computeDisconnectedUsers(
  prevOnlineIds: ReadonlySet<string>,
  nextOnlineIds: ReadonlySet<string>,
  existingDisconnected: Record<string, string>,
  nowIso: string = new Date().toISOString()
): Record<string, string> {
  const updated: Record<string, string> = { ...existingDisconnected };

  for (const onlineId of nextOnlineIds) {
    if (onlineId in updated) {
      delete updated[onlineId];
    }
  }

  for (const prevId of prevOnlineIds) {
    if (!nextOnlineIds.has(prevId)) {
      updated[prevId] = nowIso;
    }
  }

  return updated;
}

export function getPresenceSnapshot(): PresenceSnapshot {
  return {
    onlineUserIds: new Set(lastPresenceState.onlineUserIds),
    recentlyDisconnectedAt: { ...lastPresenceState.recentlyDisconnectedAt }
  };
}

export function subscribeToOnlinePresence(listener: PresenceListener): () => void {
  listeners.add(listener);
  listener(getPresenceSnapshot());
  return () => {
    listeners.delete(listener);
  };
}

export async function refreshPresenceTrack(): Promise<void> {
  if (!activeChannel || !activeUserId) return;
  if (typeof document !== 'undefined' && document.visibilityState === 'hidden') return;

  try {
    await activeChannel.track({
      user_id: activeUserId,
      role: activeUserRole,
      online_at: new Date().toISOString()
    });
  } catch {
    // Abaikan apabila channel belum sepenuhnya subscribed
  }
}

export async function untrackCurrentPresence(): Promise<void> {
  if (!activeChannel) return;
  try {
    await activeChannel.untrack();
  } catch {
    // Abaikan error saat halaman ditutup
  }
}

/**
 * Menginisialisasi saluran Realtime Presence tunggal untuk pengguna terautentikasi.
 */
export function startUserPresenceSession(
  supabase: SupabaseClient | null,
  params: { userId: string; role: UserRole | null }
): void {
  if (!supabase || !params.userId) return;

  if (activeChannel && activeClient === supabase && activeUserId === params.userId) {
    if (activeUserRole !== params.role) {
      activeUserRole = params.role;
      void refreshPresenceTrack();
    }
    return;
  }

  // Bersihkan sesi presence sebelumnya jika user atau client berubah
  void stopUserPresenceSession(activeClient ?? supabase, { touchServer: false });

  activeClient = supabase;
  activeUserId = params.userId;
  activeUserRole = params.role;

  const channel = supabase.channel(MAKTABAH_PRESENCE_CHANNEL, {
    config: {
      presence: {
        key: params.userId
      }
    }
  });

  activeChannel = channel;

  const syncFromChannel = () => {
    if (activeChannel !== channel) return;
    const rawState = channel.presenceState() as Record<string, Array<Record<string, unknown>>>;
    const nextOnline = extractOnlineUserIds(rawState);
    const nextDisconnected = computeDisconnectedUsers(
      lastPresenceState.onlineUserIds,
      nextOnline,
      lastPresenceState.recentlyDisconnectedAt
    );

    lastPresenceState = {
      onlineUserIds: nextOnline,
      recentlyDisconnectedAt: nextDisconnected
    };
    emitSnapshot();
  };

  channel
    .on('presence', { event: 'sync' }, syncFromChannel)
    .on('presence', { event: 'join' }, syncFromChannel)
    .on('presence', { event: 'leave' }, ({ key, leftPresences }) => {
      if (activeChannel !== channel) return;
      const rawState = channel.presenceState() as Record<string, Array<Record<string, unknown>>>;
      const nextOnline = extractOnlineUserIds(rawState);
      const nowIso = new Date().toISOString();
      const nextDisconnected = computeDisconnectedUsers(
        lastPresenceState.onlineUserIds,
        nextOnline,
        lastPresenceState.recentlyDisconnectedAt,
        nowIso
      );

      // Pastikan user yang baru saja keluar juga dicatat bila tidak ada lagi di presenceState
      const candidates = new Set<string>();
      if (typeof key === 'string' && key.trim()) candidates.add(key.trim());
      if (Array.isArray(leftPresences)) {
        for (const item of leftPresences) {
          const uid = item && typeof item === 'object' ? (item as Record<string, unknown>).user_id : undefined;
          if (typeof uid === 'string' && uid.trim()) candidates.add(uid.trim());
        }
      }
      for (const uid of candidates) {
        if (!nextOnline.has(uid)) {
          nextDisconnected[uid] = nowIso;
        }
      }

      lastPresenceState = {
        onlineUserIds: nextOnline,
        recentlyDisconnectedAt: nextDisconnected
      };
      emitSnapshot();
    })
    .subscribe(async (status) => {
      if (status === 'SUBSCRIBED' && activeChannel === channel) {
        await refreshPresenceTrack();
        void touchLastSeen(supabase, { force: true });
      }
    });
}

/**
 * Menghentikan saluran Realtime Presence (saat logout / session lock / unmount).
 */
export async function stopUserPresenceSession(
  supabase: SupabaseClient | null,
  options: { touchServer?: boolean } = {}
): Promise<void> {
  const clientToUse = supabase ?? activeClient;
  const channelToRemove = activeChannel;

  activeChannel = null;
  activeUserId = null;
  activeUserRole = null;

  if (options.touchServer && clientToUse) {
    await Promise.race([
      touchLastSeen(clientToUse, { force: true }),
      new Promise<null>((resolve) => setTimeout(() => resolve(null), 700))
    ]);
  }

  if (channelToRemove) {
    try {
      await channelToRemove.untrack();
    } catch {
      // Abaikan error untrack saat sesi sudah tertutup
    }
    if (clientToUse) {
      try {
        await clientToUse.removeChannel(channelToRemove);
      } catch {
        // Abaikan error cleanup channel
      }
    }
  }

  lastPresenceState = {
    onlineUserIds: new Set<string>(),
    recentlyDisconnectedAt: {}
  };
  emitSnapshot();
}

/**
 * Memperbarui last_seen_at pengguna saat ini ke jam server PostgreSQL melalui RPC touch_last_seen().
 * Di-throttle agar tidak membebani database secara berlebihan.
 */
export async function touchLastSeen(
  supabase: SupabaseClient | null,
  options: { force?: boolean } = {}
): Promise<string | null> {
  if (!supabase || rpcUnavailable) return null;

  const nowMs = Date.now();
  if (!options.force && nowMs - lastTouchEpochMs < LAST_SEEN_MIN_INTERVAL_MS) {
    return null;
  }

  if (inFlightTouch) {
    return inFlightTouch;
  }

  lastTouchEpochMs = nowMs;
  inFlightTouch = (async () => {
    try {
      const { data, error } = await supabase.rpc('touch_last_seen');
      if (error) {
        const msg = `${error.code ?? ''} ${error.message ?? ''}`.toLowerCase();
        // Jika migrasi SQL touch_last_seen belum dijalankan di database live, hentikan panggilan berulang dengan aman
        if (
          msg.includes('touch_last_seen') &&
          (msg.includes('could not find') || msg.includes('does not exist') || error.code === 'PGRST202' || error.code === '42883')
        ) {
          rpcUnavailable = true;
        }
        return null;
      }
      return typeof data === 'string' ? data : new Date().toISOString();
    } catch {
      return null;
    } finally {
      inFlightTouch = null;
    }
  })();

  return inFlightTouch;
}

/**
 * Reset status cache internal (khusus untuk keperluan unit test).
 */
export function resetPresenceTouchStateForTest(): void {
  lastTouchEpochMs = 0;
  inFlightTouch = null;
  rpcUnavailable = false;
}

function isSameCalendarDay(a: Date, b: Date): boolean {
  return (
    a.getFullYear() === b.getFullYear() &&
    a.getMonth() === b.getMonth() &&
    a.getDate() === b.getDate()
  );
}

/**
 * Memformat stempel waktu terakhir aktif menjadi teks relatif & waktu lengkap yang rapi.
 */
export function formatRelativeLastSeen(
  isoTimestamp: string | null | undefined,
  options: { now?: Date; isIndonesian?: boolean } = {}
): {
  label: string;
  shortLabel: string;
  exactTimestampLabel: string | null;
} {
  const isId = options.isIndonesian ?? true;

  if (!isoTimestamp) {
    return {
      label: isId ? 'Belum pernah login' : 'Never logged in',
      shortLabel: isId ? 'Belum pernah login' : 'Never logged in',
      exactTimestampLabel: null
    };
  }

  const targetDate = new Date(isoTimestamp);
  if (Number.isNaN(targetDate.getTime())) {
    return {
      label: isId ? 'Belum pernah login' : 'Never logged in',
      shortLabel: isId ? 'Belum pernah login' : 'Never logged in',
      exactTimestampLabel: null
    };
  }

  const now = options.now ?? new Date();
  const locale = isId ? 'id-ID' : 'en-US';
  const timeFormatted = targetDate.toLocaleTimeString(locale, {
    hour: '2-digit',
    minute: '2-digit',
    hour12: false
  });
  const exactTimestampLabel = targetDate.toLocaleString(locale, {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    hour12: false
  });

  const diffMs = Math.max(0, now.getTime() - targetDate.getTime());
  const diffSeconds = Math.floor(diffMs / 1000);
  const diffMinutes = Math.floor(diffSeconds / 60);
  const diffHours = Math.floor(diffMinutes / 60);

  if (diffSeconds < 60) {
    return {
      label: isId ? 'Terakhir aktif baru saja' : 'Last seen just now',
      shortLabel: isId ? 'Baru saja' : 'Just now',
      exactTimestampLabel
    };
  }

  if (diffMinutes < 60) {
    return {
      label: isId ? `Terakhir aktif ${diffMinutes} menit lalu` : `Last seen ${diffMinutes}m ago`,
      shortLabel: isId ? `${diffMinutes} menit lalu` : `${diffMinutes}m ago`,
      exactTimestampLabel
    };
  }

  if (diffHours < 24 && isSameCalendarDay(targetDate, now)) {
    return {
      label: isId ? `Terakhir aktif ${diffHours} jam lalu` : `Last seen ${diffHours}h ago`,
      shortLabel: isId ? `${diffHours} jam lalu` : `${diffHours}h ago`,
      exactTimestampLabel
    };
  }

  const yesterday = new Date(now);
  yesterday.setDate(now.getDate() - 1);
  if (isSameCalendarDay(targetDate, yesterday)) {
    return {
      label: isId ? `Terakhir aktif kemarin, ${timeFormatted}` : `Last seen yesterday, ${timeFormatted}`,
      shortLabel: isId ? `Kemarin, ${timeFormatted}` : `Yesterday, ${timeFormatted}`,
      exactTimestampLabel
    };
  }

  const diffDays = Math.floor(diffHours / 24);
  if (diffDays >= 2 && diffDays <= 6) {
    return {
      label: isId ? `Terakhir aktif ${diffDays} hari lalu` : `Last seen ${diffDays}d ago`,
      shortLabel: isId ? `${diffDays} hari lalu` : `${diffDays}d ago`,
      exactTimestampLabel
    };
  }

  const includeYear = targetDate.getFullYear() !== now.getFullYear();
  const datePart = targetDate.toLocaleDateString(locale, {
    day: 'numeric',
    month: 'short',
    ...(includeYear ? { year: 'numeric' } : {})
  });

  return {
    label: isId ? `Terakhir aktif ${datePart}, ${timeFormatted}` : `Last seen ${datePart}, ${timeFormatted}`,
    shortLabel: `${datePart}, ${timeFormatted}`,
    exactTimestampLabel
  };
}

/**
 * Menggabungkan sinyal Realtime Presence (online) dan stempel waktu persisten (last_seen_at / recent leave)
 * menjadi satu status tampilan terpadu untuk Direktori Pemustaka.
 */
export function resolveMemberActivityStatus(params: {
  memberId: string;
  lastSeenAt?: string | null;
  onlineUserIds: ReadonlySet<string>;
  recentlyDisconnectedAt?: ReadonlyMap<string, string> | Record<string, string>;
  now?: Date;
  isIndonesian?: boolean;
}): ResolvedMemberStatus {
  const isId = params.isIndonesian ?? true;
  let disconnectedIso: string | undefined;
  const dcMap = params.recentlyDisconnectedAt;
  if (dcMap) {
    if (typeof (dcMap as ReadonlyMap<string, string>).get === 'function') {
      disconnectedIso = (dcMap as ReadonlyMap<string, string>).get(params.memberId);
    } else {
      disconnectedIso = (dcMap as Record<string, string>)[params.memberId];
    }
  }

  // Pilih waktu terakhir yang paling baru antara DB last_seen_at dan event diskoneksi real-time lokal
  let effectiveLastSeen: string | null = null;
  const dbMs = params.lastSeenAt ? new Date(params.lastSeenAt).getTime() : Number.NaN;
  const dcMs = disconnectedIso ? new Date(disconnectedIso).getTime() : Number.NaN;

  if (!Number.isNaN(dbMs) && !Number.isNaN(dcMs)) {
    effectiveLastSeen = dcMs >= dbMs ? disconnectedIso! : params.lastSeenAt!;
  } else if (!Number.isNaN(dbMs)) {
    effectiveLastSeen = params.lastSeenAt!;
  } else if (!Number.isNaN(dcMs)) {
    effectiveLastSeen = disconnectedIso!;
  }

  if (params.onlineUserIds.has(params.memberId)) {
    return {
      kind: 'online',
      label: 'Online',
      shortLabel: 'Online',
      exactTimestampLabel: isId ? 'Sedang aktif saat ini' : 'Currently active now',
      lastSeenIso: effectiveLastSeen
    };
  }

  const formatted = formatRelativeLastSeen(effectiveLastSeen, {
    now: params.now,
    isIndonesian: isId
  });

  return {
    kind: effectiveLastSeen ? 'offline' : 'never',
    label: formatted.label,
    shortLabel: formatted.shortLabel,
    exactTimestampLabel: formatted.exactTimestampLabel,
    lastSeenIso: effectiveLastSeen
  };
}
