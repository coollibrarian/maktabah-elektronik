/**
 * Utilitas navigasi & refresh halaman Maktabah Elektronik.
 * Memastikan klik pada logo Arab (مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ) me-refresh halaman
 * dengan mempertahankan sesi tab aktif tanpa dianggap keluar dari browser/aplikasi.
 */
export function triggerMaktabahRefresh(e?: React.MouseEvent) {
  if (e) {
    e.stopPropagation();
  }
  try {
    sessionStorage.setItem('maktabah_manual_refresh', '1');
    sessionStorage.setItem('maktabah_active_tab_session', '1');
    localStorage.removeItem('maktabah_tab_hidden_at');
  } catch {
    // Abaikan jika storage dibatasi
  }
  if (typeof window !== 'undefined') {
    window.location.reload();
  }
}
