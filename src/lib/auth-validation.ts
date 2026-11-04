/**
 * Modul validasi otentikasi murni untuk Maktabah Elektronik.
 * Menegakkan standar keamanan input sebelum dikirim ke Supabase Auth.
 */

export interface ValidationResult {
  isValid: boolean;
  error?: string;
}

export function validateEmail(email: string): ValidationResult {
  const trimmed = email.trim();
  if (!trimmed) {
    return { isValid: false, error: 'Email wajib diisi.' };
  }
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  if (!emailRegex.test(trimmed)) {
    return { isValid: false, error: 'Format email tidak valid.' };
  }
  return { isValid: true };
}

export function validatePassword(password: string): ValidationResult {
  if (!password) {
    return { isValid: false, error: 'Password wajib diisi.' };
  }
  if (password.length < 8) {
    return { isValid: false, error: 'Password minimal 8 karakter.' };
  }
  return { isValid: true };
}

export function validateRegistration(
  fullName: string,
  email: string,
  password: string,
  confirmPassword: string
): ValidationResult {
  if (!fullName.trim()) {
    return { isValid: false, error: 'Nama lengkap wajib diisi.' };
  }
  const emailVal = validateEmail(email);
  if (!emailVal.isValid) {
    return emailVal;
  }
  const passVal = validatePassword(password);
  if (!passVal.isValid) {
    return passVal;
  }
  if (password !== confirmPassword) {
    return { isValid: false, error: 'Konfirmasi password tidak cocok.' };
  }
  return { isValid: true };
}

/**
 * Memastikan payload registrasi publik tidak dapat menyuntikkan role librarian.
 */
export function sanitizePublicRole(): 'member' {
  return 'member';
}
