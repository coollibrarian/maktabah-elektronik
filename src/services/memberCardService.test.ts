import test from 'node:test';
import assert from 'node:assert/strict';
import {
  formatMemberNumber,
  parseMemberNumber,
  generateDeterministicSequence,
  formatCardDate
} from './memberCardService';

test('memberCardService - formatMemberNumber Pemustaka sesuai contoh', () => {
  const result = formatMemberNumber({
    role: 'member',
    createdAt: '2026-11-04T10:00:00.000Z',
    sequence: 1
  });

  assert.equal(result, 'ME-20261104-001');
});

test('memberCardService - formatMemberNumber Pustakawan ME-LIB-NNN', () => {
  const result = formatMemberNumber({
    role: 'librarian',
    createdAt: '2026-10-30T10:00:00.000Z',
    sequence: 1
  });

  assert.equal(result, 'ME-LIB-001');
});

test('memberCardService - deterministik: ID yang sama selalu menghasilkan nomor yang identik', () => {
  const testId = '4f8b9b2c-6a1e-4512-a1f2-89b5c3e80abc';
  const num1 = formatMemberNumber({
    role: 'member',
    createdAt: '2026-11-04T12:00:00Z',
    id: testId
  });

  const num2 = formatMemberNumber({
    role: 'member',
    createdAt: '2026-11-04T12:00:00Z',
    id: testId
  });

  assert.equal(num1, num2);
  assert.match(num1, /^ME-20261104-\d{3}$/);
});

test('memberCardService - deterministik untuk pustakawan', () => {
  const testId = 'librarian-uuid-12345';
  const num1 = formatMemberNumber({
    role: 'librarian',
    id: testId
  });

  const num2 = formatMemberNumber({
    role: 'librarian',
    id: testId
  });

  assert.equal(num1, num2);
  assert.match(num1, /^ME-LIB-\d{3}$/);
});

test('memberCardService - formatCardDate mengubah string/date ke YYYYMMDD', () => {
  assert.equal(formatCardDate('2026-11-04T00:00:00Z'), '20261104');
  assert.equal(formatCardDate('2026-05-15T00:00:00Z'), '20260515');
});

test('memberCardService - parseMemberNumber mengurai nomor anggota dengan benar', () => {
  const parsedMember = parseMemberNumber('ME-20261104-001');
  assert.equal(parsedMember.isValid, true);
  assert.equal(parsedMember.role, 'member');
  assert.equal(parsedMember.dateStr, '20261104');
  assert.equal(parsedMember.sequenceNumber, 1);

  const parsedLib = parseMemberNumber('ME-LIB-005');
  assert.equal(parsedLib.isValid, true);
  assert.equal(parsedLib.role, 'librarian');
  assert.equal(parsedLib.sequenceNumber, 5);

  const invalid = parseMemberNumber('INVALID-123');
  assert.equal(invalid.isValid, false);
  assert.equal(invalid.role, 'unknown');
});

test('memberCardService - generateDeterministicSequence menghasilkan 3 digit', () => {
  const seq1 = generateDeterministicSequence('user-1');
  const seq2 = generateDeterministicSequence('user-2');
  const seqNull = generateDeterministicSequence(null);

  assert.match(seq1, /^\d{3}$/);
  assert.match(seq2, /^\d{3}$/);
  assert.equal(seqNull, '001');
});
