import test from 'node:test';
import assert from 'node:assert/strict';
import type { SupabaseClient } from '@supabase/supabase-js';
import {
  INACTIVITY_LOGOUT_MS,
  claimDeviceSession,
  evaluateDeviceSessionRowStatus,
  getOrCreateDeviceId,
  heartbeatDeviceSession,
  isInactivityExpired,
  releaseDeviceSession,
  startDeviceSessionWatch,
  stopDeviceSessionWatch,
  verifyPersistentDeviceSession
} from './deviceSessionService';

test('getOrCreateDeviceId returns a non-empty UUID-like device identifier', () => {
  const id = getOrCreateDeviceId();
  assert.equal(typeof id, 'string');
  assert.ok(id.length >= 8 && id.length <= 128);
});

test('isInactivityExpired enforces 14-day inactivity threshold accurately', () => {
  const now = 1_800_000_000_000;
  assert.equal(isInactivityExpired(null, now), false);
  assert.equal(isInactivityExpired(undefined, now), false);
  assert.equal(isInactivityExpired(now - (INACTIVITY_LOGOUT_MS - 1_000), now), false);
  assert.equal(isInactivityExpired(now - INACTIVITY_LOGOUT_MS, now), true);
  assert.equal(isInactivityExpired(now - (INACTIVITY_LOGOUT_MS + 60_000), now), true);
});

test('evaluateDeviceSessionRowStatus handles active same-browser tabs, intrusion, 14-day expiry, and manual revocations', () => {
  // Same device and matching session nonce -> ok (multi-tab same browser allowed)
  assert.equal(
    evaluateDeviceSessionRowStatus(
      {
        user_id: 'u1',
        active_device_id: 'dev-a',
        session_nonce: 'nonce-1',
        revoked_at: null,
        revocation_reason: null
      },
      'dev-a',
      'nonce-1'
    ),
    'ok'
  );

  // Intrusion attempt triggers intrusion_kicked for Device A
  assert.equal(
    evaluateDeviceSessionRowStatus(
      {
        user_id: 'u1',
        active_device_id: null,
        session_nonce: null,
        revoked_at: '2026-11-19T00:00:00Z',
        revocation_reason: 'intrusion_attempt'
      },
      'dev-a',
      'nonce-1'
    ),
    'intrusion_kicked'
  );

  // 14-day inactivity triggers inactivity_14d
  assert.equal(
    evaluateDeviceSessionRowStatus(
      {
        user_id: 'u1',
        active_device_id: null,
        session_nonce: null,
        revoked_at: '2026-11-19T00:00:00Z',
        revocation_reason: 'inactivity_14d'
      },
      'dev-a',
      'nonce-1'
    ),
    'inactivity_14d'
  );

  // Another active device ID triggers intrusion_kicked
  assert.equal(
    evaluateDeviceSessionRowStatus(
      {
        user_id: 'u1',
        active_device_id: 'dev-b',
        session_nonce: 'nonce-2',
        revoked_at: null,
        revocation_reason: null
      },
      'dev-a',
      'nonce-1'
    ),
    'intrusion_kicked'
  );

  // Manual logout in another tab of the same browser revokes cleanly without intrusion alert
  assert.equal(
    evaluateDeviceSessionRowStatus(
      {
        user_id: 'u1',
        active_device_id: null,
        session_nonce: null,
        revoked_at: '2026-11-19T00:00:00Z',
        revocation_reason: 'manual_logout'
      },
      'dev-a',
      'nonce-1'
    ),
    'revoked'
  );

  // Replaced nonce -> revoked
  assert.equal(
    evaluateDeviceSessionRowStatus(
      {
        user_id: 'u1',
        active_device_id: 'dev-a',
        session_nonce: 'nonce-new',
        revoked_at: null,
        revocation_reason: null
      },
      'dev-a',
      'nonce-old'
    ),
    'revoked'
  );
});

test('verifyPersistentDeviceSession preserves intrusion & 14-day revocation on app reopen and falls back to claim on no_session', async () => {
  const intrusionReopenClient = {
    rpc: async (fn: string) => {
      assert.equal(fn, 'heartbeat_device_session');
      return { data: { valid: false, reason: 'intrusion_attempt' }, error: null };
    }
  } as unknown as SupabaseClient;

  const intrusionRes = await verifyPersistentDeviceSession(intrusionReopenClient, 'dev-a', 'nonce-1');
  assert.equal(intrusionRes.allowed, false);
  assert.equal(intrusionRes.reason, 'intrusion_attempt');

  const expiredReopenClient = {
    rpc: async () => ({ data: { valid: false, reason: 'inactivity_14d' }, error: null })
  } as unknown as SupabaseClient;

  const expiredRes = await verifyPersistentDeviceSession(expiredReopenClient, 'dev-a', 'nonce-1');
  assert.equal(expiredRes.allowed, false);
  assert.equal(expiredRes.reason, 'inactivity_14d');

  let calledFns: string[] = [];
  const fallbackClaimClient = {
    rpc: async (fn: string) => {
      calledFns.push(fn);
      if (fn === 'heartbeat_device_session') {
        return { data: { valid: false, reason: 'no_session' }, error: null };
      }
      return { data: { allowed: true, reason: 'ok', session_nonce: 'nonce-fresh' }, error: null };
    }
  } as unknown as SupabaseClient;

  const freshRes = await verifyPersistentDeviceSession(fallbackClaimClient, 'dev-a', 'nonce-old');
  assert.equal(freshRes.allowed, true);
  assert.equal(freshRes.sessionNonce, 'nonce-fresh');
  assert.deepEqual(calledFns, ['heartbeat_device_session', 'claim_device_session']);
});

test('claimDeviceSession returns allowed, blocked conflict, and rpc_unavailable states accurately', async () => {
  // 1. Allowed
  const allowedClient = {
    rpc: async (fn: string, args: Record<string, unknown>) => {
      assert.equal(fn, 'claim_device_session');
      assert.equal(args.p_device_id, 'dev-a');
      return {
        data: { allowed: true, reason: 'ok', session_nonce: 'nonce-123' },
        error: null
      };
    }
  } as unknown as SupabaseClient;

  const okRes = await claimDeviceSession(allowedClient, 'dev-a');
  assert.equal(okRes.allowed, true);
  assert.equal(okRes.reason, 'ok');
  assert.equal(okRes.sessionNonce, 'nonce-123');

  // 2. Blocked by active other device
  const blockedClient = {
    rpc: async () => ({
      data: { allowed: false, reason: 'active_on_other_device' },
      error: null
    })
  } as unknown as SupabaseClient;

  const blockedRes = await claimDeviceSession(blockedClient, 'dev-b');
  assert.equal(blockedRes.allowed, false);
  assert.equal(blockedRes.reason, 'active_on_other_device');

  // 3. Migration not yet applied (PGRST202) -> graceful fallback
  const missingRpcClient = {
    rpc: async () => ({
      data: null,
      error: { code: 'PGRST202', message: 'Could not find the function public.claim_device_session' }
    })
  } as unknown as SupabaseClient;

  const fallbackRes = await claimDeviceSession(missingRpcClient, 'dev-a');
  assert.equal(fallbackRes.allowed, true);
  assert.equal(fallbackRes.unavailable, true);
});

test('heartbeatDeviceSession and releaseDeviceSession handle server responses accurately', async () => {
  const client = {
    rpc: async (fn: string, args: Record<string, unknown>) => {
      if (fn === 'heartbeat_device_session') {
        assert.equal(args.p_device_id, 'dev-a');
        assert.equal(args.p_session_nonce, 'nonce-1');
        return {
          data: { valid: false, reason: 'intrusion_attempt' },
          error: null
        };
      }
      if (fn === 'release_device_session') {
        assert.equal(args.p_device_id, 'dev-a');
        assert.equal(args.p_reason, 'manual_logout');
        return {
          data: { released: true },
          error: null
        };
      }
      throw new Error(`Unexpected rpc: ${fn}`);
    }
  } as unknown as SupabaseClient;

  const hbRes = await heartbeatDeviceSession(client, 'dev-a', 'nonce-1');
  assert.equal(hbRes.valid, false);
  assert.equal(hbRes.reason, 'intrusion_attempt');

  const released = await releaseDeviceSession(client, 'dev-a', 'manual_logout');
  assert.equal(released, true);
});

test('startDeviceSessionWatch reacts to Realtime intrusion updates and cleans up on stop', async () => {
  let changeHandler: ((payload: Record<string, unknown>) => void) | undefined;
  let removed = false;

  const fakeChannel = {
    on: (_type: string, filter: Record<string, unknown>, cb: (payload: Record<string, unknown>) => void) => {
      assert.equal(filter.table, 'user_active_sessions');
      assert.equal(filter.filter, 'user_id=eq.user-99');
      changeHandler = cb;
      return fakeChannel;
    },
    subscribe: () => fakeChannel
  };

  const fakeClient = {
    channel: (name: string) => {
      assert.equal(name, 'maktabah:device_guard:user-99');
      return fakeChannel;
    },
    removeChannel: async () => {
      removed = true;
    }
  } as unknown as SupabaseClient;

  const events: string[] = [];
  const stop = startDeviceSessionWatch(fakeClient, {
    userId: 'user-99',
    deviceId: 'dev-a',
    sessionNonce: 'nonce-1',
    onSessionRevoked: (kind) => events.push(kind)
  });

  if (!changeHandler) {
    assert.fail('Expected Realtime postgres_changes handler to be registered');
  }
  const triggerChange: (payload: Record<string, unknown>) => void = changeHandler;
  triggerChange({
    eventType: 'UPDATE',
    new: {
      user_id: 'user-99',
      active_device_id: null,
      session_nonce: null,
      revoked_at: '2026-11-19T00:00:00Z',
      revocation_reason: 'intrusion_attempt'
    }
  });

  assert.deepEqual(events, ['intrusion_kicked']);

  stop();
  await stopDeviceSessionWatch(fakeClient);
  assert.equal(removed, true);
});
