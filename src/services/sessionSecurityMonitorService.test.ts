import test from 'node:test';
import assert from 'node:assert/strict';
import type { SupabaseClient } from '@supabase/supabase-js';
import {
  acknowledgeSessionSecurityAlerts,
  fetchUnacknowledgedSessionAlerts,
  formatAlertTimeLabel,
  hydrateSessionSecurityAlert,
  mapRealtimeSubscribeStatus,
  subscribeToSessionSecurityAlerts
} from './sessionSecurityMonitorService';

test('mapRealtimeSubscribeStatus maps Supabase Realtime states cleanly', () => {
  assert.equal(mapRealtimeSubscribeStatus('SUBSCRIBED'), 'connected');
  assert.equal(mapRealtimeSubscribeStatus('CHANNEL_ERROR'), 'reconnecting');
  assert.equal(mapRealtimeSubscribeStatus('TIMED_OUT'), 'reconnecting');
  assert.equal(mapRealtimeSubscribeStatus('CLOSED'), 'disconnected');
  assert.equal(mapRealtimeSubscribeStatus('JOINING'), 'connecting');
});

test('formatAlertTimeLabel formats valid timestamps for today and earlier dates', () => {
  const now = new Date('2026-11-19T12:00:00.000Z');
  const sameDay = formatAlertTimeLabel('2026-11-19T11:30:15.000Z', {
    now,
    isIndonesian: true
  });
  assert.ok(sameDay.startsWith('Hari ini, '));

  const invalid = formatAlertTimeLabel('invalid-date', { now, isIndonesian: false });
  assert.equal(invalid, 'Unknown time');
});

test('fetchUnacknowledgedSessionAlerts hydrates profile info and handles missing schema gracefully', async () => {
  const eventsData = [
    {
      id: 101,
      target_user_id: 'u-member-1',
      event_type: 'intrusion_attempt',
      occurred_at: '2026-11-19T11:00:00.000Z',
      acknowledged_at: null
    },
    {
      id: 102,
      target_user_id: 'u-lib-1',
      event_type: 'intrusion_attempt',
      occurred_at: '2026-11-19T10:45:00.000Z',
      acknowledged_at: null
    }
  ];

  const profilesData = [
    {
      id: 'u-member-1',
      display_name: 'Ahmad Fauzi',
      email: 'ahmad@maktabah.id',
      role: 'member'
    },
    {
      id: 'u-lib-1',
      display_name: 'Ustadz Abdullah',
      email: 'pustakawan@maktabah.id',
      role: 'librarian'
    }
  ];

  const fakeClient = {
    from: (table: string) => {
      if (table === 'session_security_events') {
        return {
          select: () => ({
            is: () => ({
              order: () => ({
                limit: async () => ({ data: eventsData, error: null })
              })
            })
          })
        };
      }
      if (table === 'profiles') {
        return {
          select: () => ({
            in: async (_col: string, ids: string[]) => {
              assert.deepEqual(ids, ['u-member-1', 'u-lib-1']);
              return { data: profilesData, error: null };
            }
          })
        };
      }
      throw new Error(`Unexpected table: ${table}`);
    }
  } as unknown as SupabaseClient;

  const res = await fetchUnacknowledgedSessionAlerts(fakeClient);
  assert.equal(res.alerts.length, 2);
  assert.equal(res.alerts[0].displayName, 'Ahmad Fauzi');
  assert.equal(res.alerts[0].role, 'member');
  assert.equal(res.alerts[1].displayName, 'Ustadz Abdullah');
  assert.equal(res.alerts[1].role, 'librarian');

  // Graceful fallback when migration 35 has not run yet
  const missingTableClient = {
    from: () => ({
      select: () => ({
        is: () => ({
          order: () => ({
            limit: async () => ({
              data: null,
              error: { code: '42P01', message: 'relation "public.session_security_events" does not exist' }
            })
          })
        })
      })
    })
  } as unknown as SupabaseClient;

  const missingRes = await fetchUnacknowledgedSessionAlerts(missingTableClient);
  assert.deepEqual(missingRes.alerts, []);
  assert.equal(missingRes.unavailable, true);
});

test('hydrateSessionSecurityAlert resolves target user profile and acknowledgeSessionSecurityAlerts calls RPC', async () => {
  let calledRpc = '';
  let calledIds: unknown = undefined;

  const fakeClient = {
    from: () => ({
      select: () => ({
        eq: () => ({
          maybeSingle: async () => ({
            data: {
              id: 'u-2',
              display_name: 'Siti Aminah',
              email: 'siti@maktabah.id',
              role: 'member'
            },
            error: null
          })
        })
      })
    }),
    rpc: async (fn: string, args: Record<string, unknown>) => {
      calledRpc = fn;
      calledIds = args.p_event_ids;
      return { data: { acknowledged_count: 1 }, error: null };
    }
  } as unknown as SupabaseClient;

  const hydrated = await hydrateSessionSecurityAlert(fakeClient, {
    id: 55,
    target_user_id: 'u-2',
    event_type: 'intrusion_attempt',
    occurred_at: '2026-11-19T11:30:00.000Z',
    acknowledged_at: null
  });

  assert.equal(hydrated.displayName, 'Siti Aminah');
  assert.equal(hydrated.email, 'siti@maktabah.id');

  const ackRes = await acknowledgeSessionSecurityAlerts(fakeClient, [55]);
  assert.equal(ackRes.ok, true);
  assert.equal(calledRpc, 'acknowledge_session_security_events');
  assert.deepEqual(calledIds, [55]);
});

test('subscribeToSessionSecurityAlerts delivers INSERT/UPDATE events and Realtime connection states', async () => {
  let insertCb: ((payload: Record<string, unknown>) => void) | undefined;
  let updateCb: ((payload: Record<string, unknown>) => void) | undefined;
  let subscribeCb: ((status: string) => void) | undefined;
  let removed = false;

  const fakeChannel = {
    on: (
      _type: string,
      filter: { event: string },
      cb: (payload: Record<string, unknown>) => void
    ) => {
      if (filter.event === 'INSERT') insertCb = cb;
      if (filter.event === 'UPDATE') updateCb = cb;
      return fakeChannel;
    },
    subscribe: (cb: (status: string) => void) => {
      subscribeCb = cb;
      cb('SUBSCRIBED');
      return fakeChannel;
    }
  };

  const fakeClient = {
    channel: () => fakeChannel,
    removeChannel: async () => {
      removed = true;
    }
  } as unknown as SupabaseClient;

  const statuses: string[] = [];
  const insertedIds: number[] = [];
  const updatedIds: number[] = [];

  const cleanup = subscribeToSessionSecurityAlerts(fakeClient, {
    onNewEvent: (row) => insertedIds.push(row.id),
    onUpdatedEvent: (row) => updatedIds.push(row.id),
    onConnectionStatusChange: (st) => statuses.push(st)
  });

  assert.deepEqual(statuses, ['connecting', 'connected']);
  insertCb?.({
    new: {
      id: 77,
      target_user_id: 'u-9',
      event_type: 'intrusion_attempt',
      occurred_at: '2026-11-19T11:55:00.000Z',
      acknowledged_at: null
    }
  });
  updateCb?.({
    new: {
      id: 77,
      target_user_id: 'u-9',
      event_type: 'intrusion_attempt',
      occurred_at: '2026-11-19T11:55:00.000Z',
      acknowledged_at: '2026-11-19T11:56:00.000Z'
    }
  });
  subscribeCb?.('CHANNEL_ERROR');

  assert.deepEqual(insertedIds, [77]);
  assert.deepEqual(updatedIds, [77]);
  assert.deepEqual(statuses, ['connecting', 'connected', 'reconnecting']);

  cleanup();
  assert.equal(removed, true);
});
