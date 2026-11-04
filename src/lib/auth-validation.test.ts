import test from 'node:test';
import assert from 'node:assert/strict';
import { 
  validateEmail, 
  validatePassword, 
  validateRegistration, 
  sanitizePublicRole 
} from './auth-validation';

test('validateEmail: rejects empty or invalid email', () => {
  assert.equal(validateEmail('').isValid, false);
  assert.equal(validateEmail('invalid-email').isValid, false);
  assert.equal(validateEmail('test@').isValid, false);
  assert.equal(validateEmail('user@domain.com').isValid, true);
});

test('validatePassword: enforces minimum 8 characters', () => {
  assert.equal(validatePassword('').isValid, false);
  assert.equal(validatePassword('12345').isValid, false);
  assert.equal(validatePassword('1234567').isValid, false);
  assert.equal(validatePassword('12345678').isValid, true);
  assert.equal(validatePassword('SecretPass2026!').isValid, true);
});

test('validateRegistration: checks all fields and password match', () => {
  const resultEmptyName = validateRegistration('', 'user@domain.com', 'password123', 'password123');
  assert.equal(resultEmptyName.isValid, false);
  assert.match(resultEmptyName.error || '', /Nama lengkap/i);

  const resultMismatch = validateRegistration('Ahmad', 'user@domain.com', 'password123', 'password456');
  assert.equal(resultMismatch.isValid, false);
  assert.match(resultMismatch.error || '', /Konfirmasi password tidak cocok/i);

  const resultSuccess = validateRegistration('Ahmad Al-Maktabi', 'ahmad@example.com', 'password123', 'password123');
  assert.equal(resultSuccess.isValid, true);
});

test('sanitizePublicRole: strictly returns member regardless of any client context', () => {
  assert.equal(sanitizePublicRole(), 'member');
});

test('role security: public registration cannot produce librarian role', () => {
  const role = sanitizePublicRole();
  assert.notEqual(role, 'librarian');
  assert.equal(role, 'member');
});
