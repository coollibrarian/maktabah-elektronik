import test from 'node:test';
import assert from 'node:assert/strict';
import {
  computeDisconnectedUsers,
  extractOnlineUserIds,
  formatRelativeLastSeen,
  resolveMemberActivityStatus
} from './memberPresenceService';

test('extractOnlineUserIds reads user IDs from payload and presence keys across multiple tabs', () => {
  const presenceState = {
    'user-1': [
      { user_id: 'user-1', role: 'member', online_at: '2026-11-17T08:00:00.000Z' },
      { user_id: 'user-1', role: 'member', online_at: '2026-11-17T08:01:00.000Z' }
    ],
    'key-only-user': [{ online_at: '2026-11-17T08:00:00.000Z' }],
    'empty-entry': []
  };

  const result = extractOnlineUserIds(presenceState);
  assert.equal(result.size, 2);
  assert.equal(result.has('user-1'), true);
  assert.equal(result.has('key-only-user'), true);
  assert.equal(result.has('empty-entry'), false);
});

test('computeDisconnectedUsers tracks transitions from online to offline and clears on reconnect', () => {
  const prev = new Set(['u1', 'u2']);
  const next = new Set(['u2', 'u3']);
  const existing = { u3: '2026-11-17T07:50:00.000Z', u4: '2026-11-17T07:00:00.000Z' };
  const disconnectIso = '2026-11-17T08:05:00.000Z';

  const updated = computeDisconnectedUsers(prev, next, existing, disconnectIso);

  assert.equal(updated.u1, disconnectIso);
  assert.equal(updated.u4, '2026-11-17T07:00:00.000Z');
  assert.equal('u2' in updated, false);
  assert.equal('u3' in updated, false);
});

test('formatRelativeLastSeen formats Indonesian and English relative timestamps accurately', () => {
  const now = new Date('2026-11-17T10:00:00.000Z');

  assert.equal(
    formatRelativeLastSeen(null, { now, isIndonesian: true }).label,
    'Belum pernah login'
  );
  assert.equal(
    formatRelativeLastSeen(undefined, { now, isIndonesian: false }).label,
    'Never logged in'
  );

  // 25 detik lalu
  assert.equal(
    formatRelativeLastSeen('2026-11-17T09:59:35.000Z', { now, isIndonesian: true }).label,
    'Terakhir aktif baru saja'
  );
  assert.equal(
    formatRelativeLastSeen('2026-11-17T09:59:35.000Z', { now, isIndonesian: false }).label,
    'Last seen just now'
  );

  // 12 menit lalu
  assert.equal(
    formatRelativeLastSeen('2026-11-17T09:48:00.000Z', { now, isIndonesian: true }).label,
    'Terakhir aktif 12 menit lalu'
  );
  assert.equal(
    formatRelativeLastSeen('2026-11-17T09:48:00.000Z', { now, isIndonesian: false }).label,
    'Last seen 12m ago'
  );

  // 3 jam lalu (hari yang sama)
  assert.equal(
    formatRelativeLastSeen('2026-11-17T07:00:00.000Z', { now, isIndonesian: true }).label,
    'Terakhir aktif 3 jam lalu'
  );

  // 3 hari lalu
  assert.equal(
    formatRelativeLastSeen('2026-11-14T08:00:00.000Z', { now, isIndonesian: false }).label,
    'Last seen 3d ago'
  );
});

test('resolveMemberActivityStatus prioritizes live Online presence, then newest last_seen timestamp, else never', () => {
  const now = new Date('2026-11-17T10:00:00.000Z');
  const onlineUserIds = new Set(['member-online']);
  const recentlyDisconnectedAt = {
    'member-just-left': '2026-11-17T09:59:40.000Z',
    'member-stale-leave': '2026-11-17T09:00:00.000Z'
  };

  // 1. User sedang online (meski last_seen_at lama)
  const onlineStatus = resolveMemberActivityStatus({
    memberId: 'member-online',
    lastSeenAt: '2026-11-10T10:00:00.000Z',
    onlineUserIds,
    recentlyDisconnectedAt,
    now,
    isIndonesian: true
  });
  assert.equal(onlineStatus.kind, 'online');
  assert.equal(onlineStatus.label, 'Online');

  // 2. User baru saja terputus dari presence -> gunakan waktu diskoneksi yang lebih baru dari DB
  const justLeftStatus = resolveMemberActivityStatus({
    memberId: 'member-just-left',
    lastSeenAt: '2026-11-17T09:50:00.000Z',
    onlineUserIds,
    recentlyDisconnectedAt,
    now,
    isIndonesian: true
  });
  assert.equal(justLeftStatus.kind, 'offline');
  assert.equal(justLeftStatus.label, 'Terakhir aktif baru saja');
  assert.equal(justLeftStatus.lastSeenIso, '2026-11-17T09:59:40.000Z');

  // 3. DB last_seen_at lebih baru dari diskoneksi lokal -> DB menang
  const dbNewerStatus = resolveMemberActivityStatus({
    memberId: 'member-stale-leave',
    lastSeenAt: '2026-11-17T09:55:00.000Z',
    onlineUserIds,
    recentlyDisconnectedAt,
    now,
    isIndonesian: false
  });
  assert.equal(dbNewerStatus.kind, 'offline');
  assert.equal(dbNewerStatus.label, 'Last seen 5m ago');

  // 4. Belum pernah login sama sekali
  const neverStatus = resolveMemberActivityStatus({
    memberId: 'member-never',
    lastSeenAt: null,
    onlineUserIds,
    recentlyDisconnectedAt,
    now,
    isIndonesian: true
  });
  assert.equal(neverStatus.kind, 'never');
  assert.equal(neverStatus.label, 'Belum pernah login');
});
