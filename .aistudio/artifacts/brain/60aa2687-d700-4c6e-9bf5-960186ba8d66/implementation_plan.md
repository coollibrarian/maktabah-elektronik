# Rencana Implementasi: Solusi E-Book PDF Halaman Kosong / Tidak Terbaca

## 1. Ringkasan Masalah & Tujuan
Beberapa berkas e-book PDF (khususnya buku tebal hasil *scan* atau berkas berukuran besar seperti *Sejarah Dunia yang Disembunyikan* — 633 halaman) menampilkan halaman putih/kosong saat dibuka pada halaman 2 ke atas. Rencana ini menyelesaikan akar masalah teknis pada engine render PDF sekaligus menyediakan mekanisme pemulihan mandiri di toolbar pembaca.

---

## 2. Cakupan Solusi Teknis

### A. Dukungan Decoder Gambar Hasil Scan (`wasmUrl` untuk JBIG2 & JPEG2000/JPX)
- Menambahkan konfigurasi `wasmUrl: https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/wasm/` pada seluruh pemanggilan `pdfjsLib.getDocument(...)` di `src/components/reader/PdfReaderModal.tsx` dan `src/lib/flipbookPageCache.ts`.
- Memastikan halaman PDF yang menggunakan kompresi gambar **JBIG2**, **JPEG2000 (JPX / OpenJPEG)**, maupun font non-standar dapat didekode dengan benar oleh `pdfjs-dist` v6 tanpa menghasilkan kanvas putih.

### B. Perbaikan Race Condition Cache Halaman 1 vs Unduhan PDF Utuh
- **Masalah saat ini:** Ketika Halaman 1 sudah ada di cache lokal (`IndexedDB`), pembaca langsung menyembunyikan *loading* utama sementara berkas PDF utuh (misal 633 halaman) masih diunduh di latar belakang. Saat pengguna membalik ke Halaman 2–3, `pdfDocRef.current` masih `null` sehingga `renderPageToCanvas()` berhenti dan membiarkan halaman putih kosong.
- **Perbaikan:**
  1. Pada `renderPageToCanvas()`, jika halaman belum tersedia di RAM/IndexedDB dan `pdfDocRef.current` masih `null`, fungsi akan **menunggu (`await fetchAndParsePdfDocument()`)** hingga dokumen siap, lalu langsung menggambar halaman tersebut.
  2. Menampilkan **indikator *loading* per lembar halaman** (spinner halus di atas kertas) selama halaman sedang diunduh/dirender agar pengguna tidak melihat halaman putih tanpa keterangan.
  3. Menambahkan fallback **Direct Canvas Render** (menggambar langsung `page.render()` ke elemen `<canvas>` layar) apabila konversi *offscreen blob* gagal.

### C. Deteksi Otomatis & Pembersihan Cache Halaman Kosong (`flipbookPageCache.ts`)
- Menambahkan fungsi inspeksi piksel kanvas (`isCanvasBlankOrCorrupt`) setelah `page.render()` selesai:
  - Memeriksa sampel piksel pada kanvas hasil render. Jika kanvas 100% putih/transparan padahal halaman PDF memiliki konten operator/gambar, hasil render tersebut **ditolak agar tidak disimpan ke IndexedDB** dan dicoba ulang (*retry* dengan skala/pengaturan kompatibilitas).
- Menambahkan mekanisme **Auto-Purge Cache Halaman Kosong**:
  - Memperbarui versi tanda tangan cache (`CACHE_RENDER_VERSION`) dan memvalidasi ukuran blob cache (blob WebP halaman kosong biasanya berukuran sangat kecil/anomali) sehingga halaman putih yang **sudah telanjur tersimpan di browser pada sesi sebelumnya otomatis dibersihkan** dan dirender ulang dari PDF asli.
- Menambahkan **Deduplikasi Render (`inFlightPageRenders`)** dan mengubah *background preload* dari 633 halaman sekaligus menjadi **Windowed Prefetch** (memuat 6 halaman terdekat dari halaman yang sedang dibaca) agar worker PDF.js tidak macet.

### D. Fitur Pemulihan di Toolbar Pembaca (`PdfReaderModal.tsx`)
1. **Tombol Segarkan Halaman & Reset Cache Buku (`RefreshCw`):**
   - Menambahkan tombol di toolbar pembaca (desktop & mobile) untuk **menyegarkan halaman aktif / mereset cache buku ini** (`evictBookPagesCache(book.id)` + render ulang paksa dari dokumen PDF).
2. **Mode Tampilan Ketiga: Mode PDF Standar (`Standar` / `Standard PDF`):**
   - Menambahkan pilihan mode **`PDF Standar`** di samping **`Flipbook 3D`** dan **`Tunggal`**.
   - Mode ini menampilkan dokumen PDF menggunakan penampil PDF standar berbasis Blob URL lokal berautentikasi (aman, tanpa mengekspos URL publik, dan otomatis dibersihkan dengan `URL.revokeObjectURL` saat pembaca ditutup atau sesi berakhir).
   - Sangat berguna sebagai cadangan instan untuk berkas PDF dengan tata letak kompleks atau hasil *scan* ekstrem.
3. **Dukungan Dwibahasa (Indonesia & Inggris):**
   - Seluruh label tombol baru (*Segarkan Halaman / Refresh Page*, *Reset Cache Buku / Reset Book Cache*, *PDF Standar / Standard PDF*, dan status *Memuat halaman... / Rendering page...*) mendukung bahasa Indonesia dan Inggris mengikuti pengaturan bahasa aplikasi.

---

## 3. File yang Akan Diubah
- `src/lib/flipbookPageCache.ts`
  - Konfigurasi `wasmUrl` pada `getDocument()`.
  - Fungsi deteksi kanvas kosong (`isCanvasVisuallyBlank`), validasi ukuran/integritas blob, `CACHE_RENDER_VERSION` untuk pembersihan otomatis cache halaman putih lama, deduplikasi `inFlightPageRenders`, dan fungsi `evictSinglePageCache()`.
- `src/components/reader/PdfReaderModal.tsx`
  - Konfigurasi `wasmUrl` pada `getDocument()`.
  - Sinkronisasi `await fetchAndParsePdfDocument()` di `renderPageToCanvas()` + fallback render langsung ke kanvas layar.
  - State indikator *loading* per halaman (`leftPageRendering`, `rightPageRendering`, `singlePageRendering`).
  - Pengaturan *Windowed Prefetch* agar tidak membebani buku 600+ halaman.
  - Penambahan tombol **Segarkan / Reset Cache Buku** dan opsi mode **PDF Standar** di header/toolbar (desktop & mobile) dengan lokalisasi ID/EN.
- `src/lib/flipbookPageCache.test.ts` (atau unit test terkait)
  - Pengujian unit untuk validasi deteksi kanvas kosong dan pembersihan cache halaman.

---

## 4. Verifikasi & Pengujian
- Menjalankan unit test (`npm test`), pemeriksaan tipe (`lint_applet`), dan build produksi (`compile_applet`).
- Memastikan perlindungan keamanan PDF privat tetap terjaga (Blob URL dibersihkan saat modal ditutup/logout).
