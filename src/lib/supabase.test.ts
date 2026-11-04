import test from 'node:test';
import assert from 'node:assert/strict';
import { validateSupabaseConfig } from './supabase';

test('Supabase config validation: empty values fail gracefully', () => {
  const result = validateSupabaseConfig('', '');
  assert.equal(result.isValid, false);
  assert.equal(result.urlValid, false);
  assert.equal(result.keyValid, false);
  assert.match(result.errorMessage || '', /belum dikonfigurasi/i);
});

test('Supabase config validation: placeholder keys are rejected', () => {
  const result = validateSupabaseConfig('https://xyz.supabase.co', 'your-anon-publishable-key');
  assert.equal(result.isValid, false);
  assert.equal(result.keyValid, false);
});

test('Supabase config validation: service_role key is strictly rejected for frontend security', () => {
  const result = validateSupabaseConfig('https://xyz.supabase.co', 'service_role_secret_token_1234567890');
  assert.equal(result.isValid, false);
  assert.equal(result.keyValid, false);
  assert.match(result.errorMessage || '', /service_role/i);
});

test('Supabase config validation: invalid protocol or non-https is rejected', () => {
  const result = validateSupabaseConfig('http://insecure-supabase.co', 'valid-anon-key-with-long-jwt-format-1234567890');
  assert.equal(result.isValid, false);
  assert.equal(result.urlValid, false);
});

test('Supabase config validation: valid https url and valid anon key pass successfully', () => {
  const result = validateSupabaseConfig('https://maktabah-elektroniyyah.supabase.co', 'sb_anon_key_mock_token_for_validation_testing_12345');
  assert.equal(result.isValid, true);
  assert.equal(result.urlValid, true);
  assert.equal(result.keyValid, true);
  assert.equal(result.errorMessage, undefined);
});
