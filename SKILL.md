---
name: maktabah-elektronik-engineering
description: Panduan adaptasi teknis, arsitektur, keamanan RLS, penghematan Egress Supabase Free, dan protokol pengujian khusus untuk proyek Maktabah Elektronik (مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ). Wajib dibaca sebelum melakukan perubahan fitur, skema database, Storage, PDF Reader, atau optimasi performa.
version: 2.0
---

# Project Skill: Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`)

Skill ini merangkum seluruh aturan arsitektur, pola implementasi yang telah teruji di lapangan (*battle-tested*), jebakan yang harus dihindari, serta standar verifikasi untuk proyek **Maktabah Elektronik**. Gunakan skill ini bersama **`PRD.md`** sebagai acuan utama setiap kali melanjutkan pengembangan.

---

## 1. Hard Guardrails (Tidak Boleh Dilanggar)

1. **Bahasa & Komunikasi**:
   - Berkomunikasi, melapor, dan menjelaskan kepada pemilik proyek dalam **Bahasa Indonesia** (pertahankan istilah teknis/nama kode dalam bahasa Inggris).
   - Kerjakan **satu tahap/permintaan yang jelas** pada satu waktu; jangan merombak seluruh aplikasi di luar lingkup permintaan.
2. **Backend Tunggal — Supabase Saja**:
   - Gunakan **Supabase** untuk Auth, PostgreSQL + RLS, Private Storage, dan Realtime.
   - **DILARANG KERAS** menambahkan Firebase (Auth, Firestore, Storage, Admin SDK, Cloud Functions) atau backend/layanan berbayar baru tanpa persetujuan eksplisit pemilik proyek.
3. **Hanya Dua Role Aplikasi**:
   - Hanya `member` (Pemustaka) dan `librarian` (Pustakawan). Jangan menambah role `admin` ketiga.
   - Registrasi publik **selalu** menghasilkan `member`. Jangan pernah menerima atau mempercayai kolom `role` dari payload browser.
4. **Katalog Privat 3 Lapis**:
   - Pengunjung tanpa sesi hanya boleh melihat `Welcome`, `Login`, `Register`, `Forgot Password`, dan `Reset Password`.
   - Perlindungan wajib berlapis: (1) Route gate + loading screen di `App.tsx`, (2) RLS *default-deny* untuk `anon`, (3) 3 bucket Storage **private** (`book-covers`, `avatars`, `ebooks-private`).
5. **Disiplin Biaya & Kapasitas**:
   - Targetkan **Supabase Free** (5 GB Egress, 500 MB DB, 1 GB Storage) + **Vercel Hobby**.
   - Jangan memasang batas jumlah buku buatan (seperti `limit 100`) di kode aplikasi; gunakan *server-side pagination*.
   - Jangan mengaktifkan billing/fitur berbayar (seperti Supabase Image Transformation Pro) jika tersedia solusi gratis yang aman (kompresi WebP di browser).
6. **Larangan Operasi Destruktif & Rahasia**:
   - Tanpa persetujuan eksplisit, jangan menjalankan `DROP`, `TRUNCATE`, reset DB, hapus bucket, mass update/delete, ubah role ke `librarian`, atau deploy produksi.
   - Jangan pernah menaruh `service_role` key, database password, atau OAuth client secret di kode frontend atau variabel `VITE_*`.

---

## 2. Peta Arsitektur & Modul Proyek (Anti-Duplikasi)

Periksa modul yang sudah ada sebelum membuat file, hook, atau helper baru:

- **Entry & Routing Guard**: `src/App.tsx`, `src/contexts/AuthContext.tsx`, `src/contexts/ThemeContext.tsx`, `src/contexts/LanguageContext.tsx`.
- **Konfigurasi Supabase Tunggal**: `src/lib/supabase.ts` (satu instance `getSupabaseClient()`, jangan buat client baru di komponen).
- **Layanan Data (`src/services/`)**:
  - `catalogService.ts`: CRUD buku, kategori, DDC, anggota, aktivitas, koleksi (`my_library`, `favourites`), Signed URL single & batch.
  - `dashboardService.ts`: Statistik membaca pemustaka & rekonsiliasi lintas perangkat.
  - `readingProgressService.ts` & `readingStreakService.ts`: Progres halaman, durasi baca, streak WIB (target 15 menit / 900 detik), kompensasi 2 hari, *Maratib Al-Qurra'*, *Maktabah Honors*.
  - `bookmarkService.ts`, `citationService.ts`, `categoryColorService.ts`, `featuredBooksService.ts`, `memberCardService.ts`, `memberPresenceService.ts`.
  - `deviceSessionService.ts`: Single-device session guard (`claim_device_session`, `heartbeat_device_session`, `release_device_session`).
  - `sessionSecurityMonitorService.ts`: Pemantau real-time `session_security_events` untuk Pustakawan.
  - `sessionWarmupService.ts`: Pemanasan sesi login yang aman terhadap *logout race condition*.
- **Utilitas Inti & Cache (`src/lib/`)**:
  - `flipbookPageCache.ts`: Cache halaman PDF di `IndexedDB`, konstanta `PDF_STREAM_CHUNK_SIZE_BYTES = 262144`, `DEFAULT_BACKGROUND_PRELOAD_PAGES = 4`, dan `shouldSkipInitialPdfNetworkFetch`.
  - `mediaPreloadCache.ts`: Cache Signed URL RAM + blob URL untuk `book-covers` & `avatars` (default **tanpa** unduhan piksel latar belakang).
  - `imageCompression.ts`: Kompresi WebP otomatis di browser (`book-cover`: `640×960` q0.82; `avatar`: `320×320` q0.82).
  - `persistentCacheOwner.ts`: Mengikat cache lokal IndexedDB pada `user_id` pemilik dan membersihkan saat logout manual / ganti akun.
  - `authHeaderGuard.ts`: Menjaga ukuran header JWT agar bebas error 431.
  - `pdf-resilience.ts`, `catalog-helpers.ts`, `activity-helpers.ts`, `export-helpers.ts`, `auth-validation.ts`, `translations.ts`.
- **Hooks (`src/hooks/`)**:
  - `useViewportVisibility.ts`: Gerbang `IntersectionObserver` untuk *true viewport lazy loading*.
  - `useOnlineStatus.ts`, `usePWAInstall.ts`.
- **Migrations**: `supabase/migrations/` (urutan kronologis `20261030000001` hingga `20261119000035`).

---

## 3. Database, Migration, & RLS Playbook

### 3.1 Aturan Penulisan Migration
- Simpan setiap perubahan skema sebagai file baru yang **aditif & non-destruktif** di `supabase/migrations/YYYYMMDDNNNNNN_deskripsi.sql`.
- Bungkus perubahan DDL dengan `BEGIN; ... COMMIT;` bila sesuai, gunakan `IF NOT EXISTS` / `CREATE OR REPLACE`.
- Selalu bedakan secara jujur dalam laporan antara: **"file migration dibuat"** vs **"migration sudah dijalankan di Supabase live"**.

### 3.2 Pola RLS Anti-Rekursi & Keamanan RPC
- **Mencegah Rekursi `profiles`**: Jangan pernah menulis subquery `SELECT role FROM public.profiles WHERE id = auth.uid()` langsung di dalam policy tabel `profiles` (akan memicu *infinite recursion*). Selalu gunakan fungsi helper `public.is_librarian()` (`SECURITY DEFINER`).
- **Standar Function `SECURITY DEFINER`**:
  ```sql
  CREATE OR REPLACE FUNCTION public.contoh_rpc(...)
  RETURNS JSONB
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path = ''
  AS $$
  DECLARE
      v_user_id UUID := auth.uid();
  BEGIN
      -- Validasi v_user_id dan role dengan nama objek schema-qualified (public.*)
  END;
  $$;

  REVOKE EXECUTE ON FUNCTION public.contoh_rpc(...) FROM PUBLIC;
  REVOKE EXECUTE ON FUNCTION public.contoh_rpc(...) FROM anon;
  GRANT EXECUTE ON FUNCTION public.contoh_rpc(...) TO authenticated;
  ```
- **Audit Append-Only**: `book_activity`, `ddc_change_history`, dan `session_security_events` tidak boleh memiliki policy `UPDATE`/`DELETE` bebas dari client. Identitas aktor diturunkan dari `auth.uid()`.
- **Kolom Ekstensi Backward-Compatible**: Saat menambahkan kolom baru di `books`, jaga pola fallback (`isMissingExtendedColumnError`) di `catalogService.ts` agar aplikasi tidak crash apabila pemilik proyek belum sempat menjalankan migration terbaru di SQL Editor.

---

## 4. Storage & Egress Budget Playbook (Wajib untuk Supabase Free)

**Storage Egress** adalah penyumbang kuota terbesar pada aplikasi perpustakaan PDF. Setiap fitur baru wajib mematuhi aturan berikut:

1. **PDF Reader (`PdfReaderModal.tsx` & `flipbookPageCache.ts`)**:
   - Wajib menggunakan `buildPdfDocumentInitParams({ url })` dengan `disableAutoFetch: true`, `disableRange: false`, dan `rangeChunkSize: 262144` (`256 KB`).
   - Pertahankan **Zero-Egress Re-Open**: bila `shouldSkipInitialPdfNetworkFetch` bernilai `true` (halaman target/spread sudah di `IndexedDB`), JANGAN meminta Signed URL atau memanggil `fetchAndParsePdfDocument()` sampai pengguna membutuhkan halaman yang belum ter-cache, TOC, pencarian, atau mode Standard.
   - Jangan memperbesar `DEFAULT_BACKGROUND_PRELOAD_PAGES` (tetap `4` halaman sekitar) tanpa bukti beban Egress yang aman.
   - Jangan perpanjang Signed URL di latar belakang jika `activeSignedUrlRef.current` kosong (tidak ada stream PDF aktif).
2. **Gambar Sampul & Avatar**:
   - Setiap komponen penampil sampul/avatar baru **wajib** memakai `useViewportVisibility` (`IntersectionObserver`) sebelum memanggil `ensurePreloadedCoverUrl` / `ensurePreloadedAvatarUrl`.
   - Pada daftar, tabel, kartu, atau rak buku, selalu panggil `batchResolveBookCoverUrls(..., { waitForPixels: false })` atau `batchResolveAvatarUrls(..., { waitForPixels: false })`. Nilai `{ waitForPixels: true }` hanya boleh untuk **1 gambar tunggal** yang baru saja diunggah oleh pengguna di layar aktif.
   - Wajib kompres gambar sampul & avatar ke **WebP** melalui `imageCompression.ts` sebelum upload.
   - Wajib sertakan `cacheControl: '31536000'` pada setiap `.upload(...)` ke `book-covers`, `avatars`, dan `ebooks-private`.
   - Ikuti pola aman penggantian berkas: **Upload file baru → Update path DB → Hapus file lama** (jika update DB gagal, hapus file baru sebagai kompensasi *orphan cleanup*).
3. **Database / PostgREST Egress**:
   - Jangan pernah melakukan `SELECT *` tanpa `.limit()` pada tabel `books`, `reading_sessions`, `book_activity`, atau `profiles`.
   - Gunakan `BOOK_LIST_SELECT_COLUMNS` (slim) untuk daftar/pencarian/rekomendasi; ambil `description` penuh hanya di `getBookById` (detail buku).
   - Gunakan cooldown (minimal 60–120 detik) untuk sinkronisasi otomatis pada event `focus`/`visibilitychange`, dan gunakan cache memori ber-TTL untuk metadata referensi (kategori, bahasa, master DDC).
4. **PWA Service Worker**:
   - Pertahankan aturan `NetworkOnly` pada `vite.config.ts` untuk `^https:\/\/.*\.supabase\.co\/.*`. Jangan pernah mengubahnya menjadi `CacheFirst` atau `StaleWhileRevalidate` demi keamanan katalog privat.

---

## 5. Auth, Single-Device Guard, & Cache Lifecycle Playbook

- **Bedakan Auto-Lock 2 Menit vs Logout Manual**:
  - **Auto-Lock (`tab_timeout_2m`)**: Bersihkan state RAM/memori sensitif dan Signed URL (`clearVolatileMediaCaches()`, `clearVolatileFlipbookRamCache()`), tetapi **pertahankan** cache halaman PDF di `IndexedDB` agar saat pengguna yang sama login lagi, Egress PDF tetap 0.
  - **Logout Manual atau Ganti Akun (`user_id` berbeda)**: Bersihkan total cache memori **dan** `IndexedDB` (`clearAllMediaCaches()`, `clearAllFlipbookCache()`, `persistentCacheOwner`).
- **Jangan Membesarkan JWT**: Jangan menyimpan array buku, riwayat bacaan penuh, atau data besar di `supabase.auth.updateUser({ data: ... })`. Simpan data relasional di tabel PostgreSQL.
- **Bundel Produksi Bersih dari Fixture Test**: Data staging DDC lokal (`ddcStagingEntries*.ts`) hanya boleh dimuat saat lingkungan test Node.js (`NODE_TEST_CONTEXT`), tidak boleh terbundel ke `dist/` produksi.

---

## 6. Protokol Verifikasi & Format Pelaporan

### 6.1 Perintah Verifikasi Wajib Setelah Perubahan Kode
Jalankan seluruh verifikasi berikut (jangan mengklaim hasil tanpa benar-benar mengeksekusinya):
1. `npm run lint` (`tsc --noEmit`) — pastikan 0 error tipe.
2. `npm run build` (`vite build`) — pastikan build produksi sukses.
3. `npm test` — pastikan seluruh unit test lulus (tambahkan unit test baru untuk setiap helper/logika bisnis yang ditambahkan atau diubah).

### 6.2 Kejujuran Status Pengujian
- Laporkan jumlah test aktual yang dijalankan dan lulus.
- Setiap aspek yang tidak bisa dijalankan dari lingkungan lokal (misalnya perubahan pada database Supabase live, grafik Egress Supabase Dashboard, atau uji E2E browser nyata pada akun produksi) wajib ditandai **`NOT TESTED`** beserta alasannya.

### 6.3 Format Laporan Wajib (Bahasa Indonesia)
Setiap selesai satu tahap pekerjaan, akhiri respons dengan 8 poin ringkas:
1. **Status**: selesai / sebagian / terhambat.
2. **Yang dikerjakan**: daftar perubahan nyata.
3. **File berubah**: path file dan fungsi singkat.
4. **Database/Supabase**: SQL disiapkan atau benar-benar dijalankan; tabel/policy/bucket terdampak.
5. **Pengujian**: perintah dan hasil aktual; sebutkan `NOT TESTED` bila belum diuji.
6. **Konfigurasi manual**: langkah yang masih perlu dilakukan pemilik proyek.
7. **Risiko/keputusan**: hanya hal penting yang membutuhkan perhatian.
8. **Langkah berikutnya**: satu tahap terdekat.
