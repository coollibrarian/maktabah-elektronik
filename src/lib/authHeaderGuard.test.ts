import test from 'node:test';
import assert from 'node:assert/strict';
import {
  buildMetadataCleanupPayload,
  hasBloatedAuthMetadata,
  isJwtOrHeaderSizeError,
  purgeLegacyBloatedAuthMetadata
} from './authHeaderGuard.js';

test('isJwtOrHeaderSizeError detects Supabase Storage and gateway header size errors', () => {
  assert.equal(isJwtOrHeaderSizeError('Exceeded maximum allowed HTTP header size'), true);
  assert.equal(isJwtOrHeaderSizeError('Gagal: Exceeded maximum allowed HTTP header size'), true);
  assert.equal(isJwtOrHeaderSizeError('HTTP 431 Request Header Fields Too Large'), true);
  assert.equal(isJwtOrHeaderSizeError('The object exceeded the maximum allowed size'), false);
  assert.equal(isJwtOrHeaderSizeError('Invalid mime type'), false);
});

test('hasBloatedAuthMetadata detects legacy maktabah_literacy_v1 and oversized keys but ignores null or slim metadata', () => {
  assert.equal(
    hasBloatedAuthMetadata({
      user_metadata: {
        full_name: 'Gemini',
        display_name: 'Gemini',
        avatar_url: 'https://lh3.googleusercontent.com/a/short-url',
        maktabah_literacy_v1: null
      }
    }),
    false
  );

  assert.equal(
    hasBloatedAuthMetadata({
      user_metadata: {
        full_name: 'Gemini',
        maktabah_literacy_v1: { dailySummaries: {}, progressMap: {} }
      }
    }),
    true
  );

  assert.equal(
    hasBloatedAuthMetadata({
      user_metadata: {
        full_name: 'Gemini',
        avatar_url: 'data:image/png;base64,' + 'A'.repeat(2000)
      }
    }),
    true
  );

  assert.equal(hasBloatedAuthMetadata({ user_metadata: { full_name: 'Gemini' } }, 'x'.repeat(5000)), true);
});

test('buildMetadataCleanupPayload strips legacy and oversized keys while preserving compact identity fields', () => {
  const payload = buildMetadataCleanupPayload({
    full_name: 'Gemini',
    display_name: 'Gemini',
    email: 'googleindonesia@gmail.com',
    maktabah_literacy_v1: { dailySummaries: { '2026-11-17': { totalMinutes: 20 } } },
    huge_extra_blob: 'B'.repeat(1500)
  });

  assert.deepEqual(payload, {
    maktabah_literacy_v1: null,
    huge_extra_blob: null
  });

  assert.equal(
    buildMetadataCleanupPayload({
      full_name: 'Gemini',
      display_name: 'Gemini',
      maktabah_literacy_v1: null
    }),
    null
  );
});

test('purgeLegacyBloatedAuthMetadata clears legacy payload and refreshes session JWT', async () => {
  const calls: string[] = [];
  let updatedData: Record<string, unknown> | null = null;
  let capturedBackup: Record<string, unknown> | null = null;

  const mockSupabase = {
    auth: {
      updateUser: async (attrs: { data?: Record<string, unknown> }) => {
        calls.push('updateUser');
        updatedData = attrs.data ?? null;
        return { data: { user: null }, error: null };
      },
      refreshSession: async () => {
        calls.push('refreshSession');
        return { data: { session: null, user: null }, error: null };
      }
    }
  } as any;

  const result = await purgeLegacyBloatedAuthMetadata(
    mockSupabase,
    {
      id: 'user-gemini-1',
      user_metadata: {
        full_name: 'Gemini',
        maktabah_literacy_v1: { xpPoints: 120, dailySummaries: {} }
      }
    } as any,
    {
      force: true,
      onBeforeClearLegacySnapshot: (snap) => {
        capturedBackup = snap;
      }
    }
  );

  assert.deepEqual(result, { cleaned: true, refreshed: true });
  assert.deepEqual(calls, ['updateUser', 'refreshSession']);
  assert.deepEqual(updatedData, { maktabah_literacy_v1: null });
  assert.deepEqual(capturedBackup, { xpPoints: 120, dailySummaries: {} });
});
