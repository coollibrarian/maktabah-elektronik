# Product Requirements Document (PRD)
## Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ

| Atribut Dokumen | Detail |
| --- | --- |
| **Nama Produk** | Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`) |
| **Versi Dokumen** | 2.0 — Comprehensive Production Specification & Strategic Roadmap |
| **Tanggal** | 19 November 2026 |
| **Status** | Aktif (*Single Source of Truth*) |
| **Arsitektur Backend** | Supabase Tunggal (Auth, PostgreSQL + RLS, Private Storage, Realtime) |
| **Arsitektur Frontend** | React 19 + TypeScript + Vite 8 + Tailwind CSS v4 + Three.js + PDF.js + PWA |
| **Hosting & Paket Target** | Vercel Hobby (Frontend Edge) + Supabase Free (Non-Komersial / Portofolio) |
| **Dokumen Pendamping** | `SKILL.md` (Panduan Adaptasi Engineering & Guardrail Proyek) |

---

## Daftar Isi
1. [Ringkasan Eksekutif & Visi Produk](#1-ringkasan-eksekutif--visi-produk)
2. [Analisis Arsitektur Sistem](#2-analisis-arsitektur-sistem)
3. [Spesifikasi Teknis Supabase (Auth, PostgreSQL/RLS, Storage, Realtime)](#3-spesifikasi-teknis-supabase-auth-postgresqlrls-storage-realtime)
4. [Spesifikasi Fungsional Produk (Pemustaka & Pustakawan)](#4-spesifikasi-fungsional-produk-pemustaka--pustakawan)
5. [Panduan UI/UX & 3D Design System](#5-panduan-uiux--3d-design-system)
6. [Arsitektur PDF Reader & Optimasi Egress Supabase Free](#6-arsitektur-pdf-reader--optimasi-egress-supabase-free)
7. [Keandalan, PWA, & Standar Pengujian (QA)](#7-keandalan-pwa--standar-pengujian-qa)
8. [Saran Strategis Skalabilitas Masa Depan & Optimasi Biaya Infrastruktur](#8-saran-strategis-skalabilitas-masa-depan--optimasi-biaya-infrastruktur)

---

## 1. Ringkasan Eksekutif & Visi Produk

**Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`)** adalah platform perpustakaan digital privat modern untuk menyimpan, mengklasifikasikan (berdasarkan *Dewey Decimal Classification* / DDC), memverifikasi, dan menyajikan koleksi naskah klasik serta literatur digital (PDF) secara aman, berkarakter visual tenang-berdimensi, dan hemat kuota infrastruktur.

### 1.1 Masalah yang Diselesaikan
1. **Kebocoran Akses Koleksi Digital**: Banyak aplikasi katalog sederhana mengekspos judul, sampul, atau URL PDF secara publik. Maktabah Elektronik mewajibkan **Authentication Gate 3 Lapis** sehingga katalog sepenuhnya privat.
2. **Standarisasi Klasifikasi Pustaka**: Pengelolaan koleksi tanpa verifikasi DDC otoritatif menyulitkan temu kembali informasi. Sistem ini mengintegrasikan referensi master DDC `000`–`999` (OCLC DDC 23, Perpusnas RI, Kemenag/Depdikbud 2X) lengkap dengan jejak audit verifikasi.
3. **Boros Bandwidth & Egress pada Layanan Cloud Gratis**: Pengunduhan penuh file PDF berukuran puluhan MB dan pemuatan sampul serentak dengan cepat menghabiskan batas Egress `5 GB/bulan` pada Supabase Free. Maktabah Elektronik mengadopsi arsitektur *HTTP Range Streaming*, *Zero-Egress IndexedDB Re-Open*, *Viewport Lazy Loading*, dan kompresi WebP di browser.
4. **Keterlibatan Pemustaka (*Reading Engagement*)**: Menyediakan statistik literasi riil lintas perangkat, *reading streak* berbasis WIB, jenjang *Maratib Al-Qurra'*, *Maktabah Honors*, dan kartu anggota digital ber-QR standar ISO CR80.

### 1.2 Prinsip Arsitektur yang Tidak Boleh Diubah (*Non-Negotiables*)
- **Backend Tunggal Supabase**: Auth, PostgreSQL, Storage, dan Realtime sepenuhnya di Supabase. **Dilarang keras** menambahkan Firebase (Auth, Firestore, Storage, Admin SDK, Cloud Functions) atau backend berbayar tanpa persetujuan eksplisit pemilik proyek.
- **Hanya Dua Role Aplikasi**: `member` (Pemustaka) dan `librarian` (Pustakawan). Tidak ada role `admin` ketiga; operasi administratif infrastruktur (promosi role ke `librarian`, eksekusi SQL migration) dilakukan pemilik proyek via Supabase Dashboard / SQL Editor.
- **Katalog Wajib Privat**: Pengunjung anonim tidak boleh mengakses judul buku, sampul, kategori, statistik, atau PDF baik lewat UI, REST API, maupun Storage.
- **Tanpa Batas Buatan Jumlah Buku**: Tidak boleh ada limitasi buatan (seperti maks 10/100 buku) di kode aplikasi; seluruh tabel dan katalog besar memakai *server-side pagination*.
- **Disiplin Biaya**: Prioritaskan **Supabase Free** + **Vercel Hobby** tanpa mengaktifkan add-on atau layanan berbayar secara sepihak.

---

## 2. Analisis Arsitektur Sistem

### 2.1 Topologi Arsitektur Tingkat Tinggi

```text
+-------------------------------------------------------------------------+
|                    BROWSER / PWA CLIENT (React 19 SPA)                  |
|  Hosting Statis: Vercel Hobby Edge CDN (index.html, JS/CSS, Icons)      |
|                                                                         |
|  [UI Layer]     Auth Gate -> MemberShell | LibrarianShell | PdfReader   |
|  [3D Engine]    interactive3DEffects.ts (CSS 3D) + Three.js Canvases    |
|  [State/Cache]  L1 RAM (mediaPreloadCache, DDC L1)                      |
|                 L2 IndexedDB (PDF Pages, DDC Master 24h)                |
|                 localStorage (Progress/Streak Cache, Top-10, Owner ID)  |
|  [PWA Worker]   Workbox (App Shell CacheFirst | *.supabase.co NetworkOnly)
+------------------------------------+------------------------------------+
                                     | HTTPS / WSS (Anon Publishable Key + User JWT)
                                     v
+-------------------------------------------------------------------------+
|                   SUPABASE BACKEND (Single Platform)                    |
|                                                                         |
|  1. Supabase Auth      : Email/Password, Google OAuth, Recovery, JWT    |
|  2. PostgREST + PG SQL : 18 Tabel Relasional, Triggers, SECURITY DEFINER|
|                          RPCs, Row Level Security (RLS Default-Deny)    |
|  3. Private Storage    : book-covers | avatars | ebooks-private         |
|                          (Akses via Short-Lived Signed URL + Policies)  |
|  4. Supabase Realtime  : Presence (Online Members) & Postgres Changes   |
|                          (Single-Device Revoke & Security Alerts)       |
+-------------------------------------------------------------------------+
```

### 2.2 Pemisahan Lapisan Kode (*Modular Architecture*)
- **Presentasi & Shell (`src/components/`)**:
  - `auth/`: `WelcomeView`, `AuthCardLayout`, `LoginForm`, `Login3DVisual`, `RegisterForm`, `ForgotPasswordForm`, `ResetPasswordForm`.
  - `member/`: `MemberShell`, `MemberDashboardView`, `BookDetailModal`, `DiscoverContinueReadingStrip`, `Member3DBookShelf`.
  - `librarian/`: `LibrarianShell`, `DashboardOverview`, `BookManagement`, `CategoryManagement`, `MemberManagement`, `DdcManagement`, `DdcReaderView`, `DdcReferenceSelectorModal`, `ActivityManagement`, `LibraryReportModal`, `SessionSecurityIndicator`, `DashboardGuide`.
  - `reader/`: `PdfReaderModal`, `ReaderNavigationDrawer`.
  - `3d/` & `common/`: Komponen 3D WebGL/CSS, `BookCoverImage`, `UserAvatar`, `DigitalMemberCard`, `CitationModal`, `SettingsView`, `OfflineIndicator`, `PWAInstallButton`.
- **Layanan Data & Domain (`src/services/`)**:
  - `catalogService.ts` (akses katalog, kategori, DDC, anggota, aktivitas, koleksi, Signed URL).
  - `dashboardService.ts`, `readingProgressService.ts`, `readingStreakService.ts`.
  - `deviceSessionService.ts`, `sessionSecurityMonitorService.ts`, `memberPresenceService.ts`, `sessionWarmupService.ts`.
  - `bookmarkService.ts`, `citationService.ts`, `categoryColorService.ts`, `featuredBooksService.ts`, `memberCardService.ts`.
- **Utilitas Inti & Cache (`src/lib/`)**:
  - `supabase.ts` (satu instance Supabase client terpusat dengan validasi env).
  - `flipbookPageCache.ts`, `mediaPreloadCache.ts`, `persistentCacheOwner.ts`, `imageCompression.ts`, `authHeaderGuard.ts`, `pdf-resilience.ts`, `interactive3DEffects.ts`.
- **Konteks & Hooks (`src/contexts/`, `src/hooks/`)**:
  - `AuthContext`, `ThemeContext`, `LanguageContext`.
  - `useViewportVisibility`, `useOnlineStatus`, `usePWAInstall`.

### 2.3 Arsitektur Cache Multi-Lapis & Kepemilikan Data Lokal
| Lapisan | Teknologi | Isi Data | TTL / Siklus Pembersihan |
| --- | --- | --- | --- |
| **L1 (RAM)** | JS `Map` / `Set` (`mediaPreloadCache`, `ddcClassFullRefsL1Cache`, `flipbookPageCache` RAM) | Signed URL aktif, blob URL gambar, halaman PDF yang sedang tampil, cache referensi DDC | Dihapus saat tab ditutup, **Auto-Lock 2 menit**, atau **Logout manual** |
| **L2 (Persisten Browser)** | `IndexedDB` (`maktabah_flipbook_pages_v*`, `maktabah_ddc_master_cache_v1`) | Render halaman PDF (webp/blob) & metadata buku; referensi master DDC `000`–`999` (TTL 24 jam) | Dipertahankan saat Auto-Lock 2 menit untuk menekan Egress; **dihapus total saat Logout manual atau ganti `user_id`** via `persistentCacheOwner.ts` |
| **L3 (Preferensi & Sinkron)** | `localStorage` / `sessionStorage` | Tema, bahasa, riwayat pencarian cepat, ID Top-10 rak, cache progres/streak yang direkonsiliasi dengan cloud | Tidak pernah menjadi *single source of truth* keamanan atau database utama |
| **Service Worker (PWA)** | Workbox (`vite-plugin-pwa`) | Aset statis App Shell (`js`, `css`, `html`, `svg`, Google Fonts) | Endpoint `*.supabase.co/*` dipaksa **`NetworkOnly`** (0 byte data privat di cache SW) |

---

## 3. Spesifikasi Teknis Supabase (Auth, PostgreSQL/RLS, Storage, Realtime)

### 3.1 Supabase Authentication & Keamanan Sesi
1. **Metode Autentikasi**: Email/Password & Google Sign-In melalui Supabase Auth API resmi (tanpa tabel password kustom).
2. **Alur Registrasi & Perlindungan Role**:
   - Registrasi publik tidak memiliki pilihan role.
   - Trigger `public.handle_new_user()` (`AFTER INSERT ON auth.users`, `SECURITY DEFINER`) otomatis membuat baris `public.profiles` dengan `role = 'member'`.
   - Trigger `public.prevent_unauthorized_role_change()` (`BEFORE UPDATE ON public.profiles`) menolak setiap upaya pengguna mengubah `role` miliknya sendiri dari client.
3. **Pemulihan Kata Sandi**: Menggunakan alur `resetPasswordForEmail` → mode `isRecoveryMode` di `App.tsx` → `ResetPasswordForm` (`supabase.auth.updateUser({ password })`).
4. **Auto-Lock Inaktivitas Tab (2 Menit)**:
   - Saat tab berpindah ke latar belakang/ditutup melebihi 2 menit (`maktabah_lock_reason = 'tab_timeout_2m'`), sesi dikunci dan pengguna diarahkan ke layar Login.
   - Cache RAM & Signed URL segera dicabut; cache halaman PDF di `IndexedDB` dipertahankan bagi pemilik akun yang sama agar login kembali tidak memicu pengunduhan ulang PDF.
5. **Single-Device Session Guard & Deteksi Intrusi Real-Time** (Migration `34` & `35`):
   - Tabel `public.user_active_sessions` (1 baris/pengguna, `REPLICA IDENTITY FULL`, terdaftar di `supabase_realtime`).
   - Tabel `public.session_security_events` (log *append-only* insiden `intrusion_attempt`, `REPLICA IDENTITY FULL`, terdaftar di `supabase_realtime`).
   - **4 RPC `SECURITY DEFINER`** (`SET search_path = ''`, `REVOKE EXECUTE FROM PUBLIC, anon`, `GRANT EXECUTE TO authenticated`):
     - `public.claim_device_session(p_device_id TEXT)`: Menggunakan `FOR UPDATE` row-lock; mengizinkan multi-tab pada `device_id` sama; jika `device_id` berbeda mencoba masuk saat perangkat lama masih aktif dalam TTL 5 menit, sesi lama dicabut (`revocation_reason = 'intrusion_attempt'`), insiden dicatat ke `session_security_events`, dan login perangkat baru ditolak (`allowed: false`).
     - `public.heartbeat_device_session(p_device_id TEXT, p_session_nonce UUID)`: Menjaga sesi tetap aktif dan mendeteksi pencabutan/konflik perangkat.
     - `public.release_device_session(p_device_id TEXT, p_reason TEXT)`: Melepas sesi bersih saat logout manual atau ganti sandi.
     - `public.acknowledge_session_security_events(p_event_ids BIGINT[])`: Khusus `public.is_librarian()` untuk menandai peringatan keamanan sesi telah ditinjau.
6. **Proteksi JWT Header Bloat**:
   - `authHeaderGuard.ts` dan migration `20261118000033_cleanup_jwt_metadata_bloat.sql` menjaga `raw_user_meta_data` tetap minimal agar header `Authorization: Bearer <JWT>` tidak melampaui batas ukuran header HTTP Vercel/Cloudflare (error 431).

### 3.2 Skema Database PostgreSQL (18 Tabel Inti)
Seluruh perubahan skema dikelola secara kronologis & non-destruktif di `supabase/migrations/` (`20261030000001` s.d. `20261119000035`).

| No | Tabel | Kunci Utama & Relasi Penting | Fungsi Utama |
| --- | --- | --- | --- |
| 1 | `public.profiles` | `id UUID PK -> auth.users(id)` | Profil pengguna, `role IN ('member','librarian')`, `avatar_path`, `last_seen_at` |
| 2 | `public.categories` | `id UUID PK`, `parent_id -> categories(id)` | Kategori buku hierarkis, `slug UNIQUE`, `ddc_class_code` |
| 3 | `public.books` | `id UUID PK`, `category_id`, `ddc_reference_id` | Metadata bibliografi (+ `subtitle`, `original_title`, `translator`), `cover_path`, `pdf_path`, `status IN ('draft','published','archived')`, `ddc_status IN ('unverified','verified','rejected')`, `deleted_at` |
| 4 | `public.my_library` | `PK (user_id, book_id)` | Koleksi pribadi pemustaka + `last_read_page`, `last_read_at` |
| 5 | `public.favourites` | `PK (user_id, book_id)` | Daftar buku favorit pemustaka |
| 6 | `public.book_bookmarks` | `id UUID PK`, `(user_id, book_id, page_number)` | Penanda halaman PDF pribadi pemustaka |
| 7 | `public.reading_sessions` | `id UUID PK`, `user_id`, `book_id` | Riwayat durasi & halaman dibaca untuk statistik & *reading streak* |
| 8 | `public.user_achievements` | `user_id`, `badge_id` | Sinkronisasi lencana kehormatan *Maktabah Honors* |
| 9 | `public.book_activity` | `id BIGINT IDENTITY PK`, `book_id`, `actor_id` | Log aktivitas katalog (*append-only* dari client) |
| 10 | `public.ddc_change_history` | `id BIGINT IDENTITY PK`, `book_id`, `actor_id` | Audit riwayat perubahan nomor & status verifikasi DDC (*append-only*) |
| 11–16 | `ddc_sources`, `ddc_documents`, `ddc_references`, `ddc_main_classes`, `ddc_summary_labels`, `ddc_unreconciled_blocks` | Relasional hierarkis (`parent_id`, `source_id`, `document_source_id`) | Master referensi klasifikasi DDC `000`–`999` (OCLC DDC 23, Perpusnas RI, Kemenag 2X) & tabel rekonsiliasi |
| 17 | `public.user_active_sessions` | `user_id UUID PK -> auth.users(id)` | State sesi perangkat tunggal (`active_device_id`, `session_nonce`, `last_heartbeat_at`, `revoked_at`) |
| 18 | `public.session_security_events` | `id BIGINT IDENTITY PK`, `target_user_id` | Insiden upaya masuk dari perangkat lain untuk pemantauan real-time Pustakawan |

### 3.3 Matriks Row Level Security (RLS)
Prinsip dasar: **RLS aktif di 100% tabel publik** dan **default-deny untuk `anon`**.
Untuk mencegah *infinite recursion* pada tabel `profiles`, fungsi helper berikut digunakan lintas policy:
```sql
CREATE OR REPLACE FUNCTION public.is_librarian()
RETURNS BOOLEAN LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian'
  );
$$;
```

| Tabel | `anon` | `member` (`authenticated`) | `librarian` (`is_librarian()`) |
| --- | :---: | --- | --- |
| `profiles` | Ditolak | `SELECT`/`UPDATE` baris sendiri (`auth.uid() = id`; ubah `role` diblokir trigger) | `SELECT` semua profil + manajemen anggota sesuai policy |
| `categories` | Ditolak | `SELECT` saja | `SELECT`, `INSERT`, `UPDATE`, `DELETE` |
| `books` | Ditolak | `SELECT` hanya `status = 'published' AND deleted_at IS NULL` | `SELECT`, `INSERT`, `UPDATE`, `DELETE` semua status |
| `my_library`, `favourites`, `book_bookmarks`, `reading_sessions`, `user_achievements` | Ditolak | `SELECT`/`INSERT`/`UPDATE`/`DELETE` milik sendiri (`auth.uid() = user_id`) | Sama (milik sendiri) + penghapusan relasi saat hapus buku permanen (Migration 27) |
| `book_activity`, `ddc_change_history` | Ditolak | Ditolak | `SELECT` (mutasi `UPDATE`/`DELETE` ditolak; pencatatan via trigger/alur terotorisasi) |
| `user_active_sessions` | Ditolak | `SELECT` baris sendiri; mutasi HANYA via RPC `SECURITY DEFINER` | Sama seperti `member` |
| `session_security_events` | Ditolak | Ditolak | `SELECT` saja; mutasi `acknowledge` HANYA via RPC `SECURITY DEFINER` |

### 3.4 Spesifikasi Supabase Storage (3 Bucket Private)
Seluruh bucket wajib berstatus **`public = false`**. Signed URL tidak pernah disimpan permanen di tabel database.

| Bucket | Status | Konvensi Path | Batas Ukuran & MIME | Kebijakan Akses (`storage.objects`) | Optimasi Upload |
| --- | :---: | --- | --- | --- | --- |
| `book-covers` | **Private** | `{book_id}/cover_{ts}.webp` | ≤ 5 MB (`image/webp`, `image/jpeg`, `image/png`) | `SELECT`: `authenticated`; `INSERT/UPDATE/DELETE`: `is_librarian()` | Auto-kompres WebP browser max `640×960` q0.82 + `cacheControl: '31536000'` |
| `avatars` | **Private** | `{user_id}/{filename}.webp` | ≤ 2 MB (`image/webp`, `image/jpeg`, `image/png`) | `SELECT`: `authenticated`; `ALL`: `(storage.foldername(name))[1] = auth.uid()::text` | Auto-kompres WebP browser max `320×320` q0.82 + `cacheControl: '31536000'` |
| `ebooks-private` | **Private** | `{book_id}/book_{ts}.pdf` | ≤ 50 MB (`application/pdf`, mengikuti kuota paket) | `SELECT`: `authenticated` berhak; `ALL`: `is_librarian()` | `contentType: 'application/pdf'` + `cacheControl: '31536000'` + *orphan cleanup* |

**Aturan Penggantian File Aman (*Upload-Then-Swap*)**:
1. Unggah berkas baru dengan timestamp unik (tidak menimpa path lama secara langsung).
2. Perbarui kolom path di tabel `books` / `profiles`.
3. Jika update DB **berhasil** → hapus berkas lama dari Storage.
4. Jika update DB **gagal** → jalankan kompensasi penghapusan berkas baru agar tidak meninggalkan *orphan file*.

---

## 4. Spesifikasi Fungsional Produk (Pemustaka & Pustakawan)

### 4.1 Gerbang Publik (Tanpa Sesi)
- Rute tersedia: **Welcome**, **Login**, **Register**, **Forgot Password**, **Reset Password**.
- Komposisi kartu autentikasi dua panel (`AuthCardLayout`): panel kiri terang/krem untuk formulir + wordmark Arab `مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`; panel kanan hijau tua dengan visual 3D bertema pustaka (`Login3DVisual`). Pada layar mobile, formulir menjadi fokus utama.
- **Kepatuhan Privasi**: Nol daftar buku, nol sampul, nol angka koleksi pada halaman Welcome.

### 4.2 Area Pemustaka (`MemberShell`)
Menu navigasi: **Dashboard**, **Discover**, **Categories**, **My Library**, **Favourites**, **Settings**, **Logout**.
- **Dashboard Literasi (`MemberDashboardView`)**:
  - Kartu metrik riil (buku selesai, halaman dibaca, jam baca) dengan filter `1d`, `1w`, `1m`, `all` serta modal rincian per buku.
  - **Reading Streak WIB**: target minimal 15 menit (`900 detik`) harian untuk menyalakan obor 3D (`Flame3DCanvas`), proteksi kompensasi 2 hari, tampilan kalender bulanan & *heatmap*.
  - **Maratib Al-Qurra'** (6 jenjang literasi) dan **Maktabah Honors** (3 lencana medali 3D `Medallion3DCanvas`).
  - Strip *Continue Reading*, *Reading Time Reminder*, dan **Kartu Anggota Digital CR80** (`MemberCardModal` dengan QR code & cetak presisi `85.6mm × 54mm`).
- **Discover & Katalog**:
  - Pencarian real-time + riwayat pencarian cepat; filter Kategori, Bahasa (`id`, `en`, `ar`), Kelas Utama DDC (`000`–`900`), Status Baca, dan pengurutan.
  - *Server-side pagination* (`12` item desktop / `4` item mobile) dan strip **Lanjutkan Membaca** (`DiscoverContinueReadingStrip`).
- **Categories, My Library, Favourites, & Detail Buku**:
  - Eksplorasi kategori bergaya rak folder arsip 3D (`Category3DShelfStack` & `CategoryOpenFolderModal`).
  - `BookDetailModal` menampilkan metadata bibliografi lengkap (`subtitle`, `original_title`, `translator`, ISBN, DDC terverifikasi), **Generator Sitasi** (`CitationModal`), tombol simpan koleksi/favorit, dan **Buku Terkait** (`getRelatedBooks`, maksimal 4 hasil terbaik dari 24 kandidat ringkas).
- **Settings (`SettingsView`)**: Ubah nama, unggah avatar WebP, ganti kata sandi, pilih tema (Terang / Cokelat / Gelap), ganti bahasa (ID / EN), dan instalasi PWA.

### 4.3 Area Pustakawan (`LibrarianShell`)
Menu navigasi: **Dashboard**, **Books**, **Categories**, **Members**, **DDC Management**, **Activity History**, **Settings**, **Logout**.
- **Dashboard Overview (`DashboardOverview`)**:
  - 4 Kartu KPI 3D (`Kpi3DCard`) dari query riil database: Buku Aktif (`published` + rincian `draft`/`archived`), Pemustaka (`member`), Kategori, dan DDC Terverifikasi.
  - **Active 3D Catalog Shelf (Top 10)**: Rak 3D interaktif menampilkan maksimal 10 buku unggulan pilihan pustakawan (klik buka PDF/pratinjau sampul).
  - Grafik distribusi kategori, statistik status DDC, 5 aktivitas terbaru, panduan SOP (`DashboardGuide`), **Laporan Resmi & Ekspor** (`LibraryReportModal`: Cetak, PDF, CSV/Excel), dan **Indikator Keamanan Sesi Real-Time** (`SessionSecurityIndicator`).
- **Manajemen Buku (`BookManagement`)**: CRUD lengkap, validasi metadata wajib sebelum `published`, penetapan DDC dari master referensi (`DdcReferenceSelectorModal`), pin/unpin Top 10 rak dashboard, arsip (*soft-delete*) & pulihkan (*restore*).
- **Manajemen Kategori (`CategoryManagement`)**: CRUD kategori, hierarki induk-anak, pemetaan kode kelas DDC, dan pewarnaan folder (`categoryColorService`).
- **Direktori Pemustaka (`MemberManagement`)**: Tabel terpaginasi, indikator **Online Real-Time** (`Supabase Presence`) & `last_seen_at`, pratinjau jenjang *Maratib Al-Qurra'*, dan kartu anggota.
- **Manajemen DDC (`DdcManagement` & `DdcReaderView`)**: Eksplorasi kabinet kartu DDC 3D (`Ddc3DCardCatalogCabinet`), pencarian referensi `000`–`999` ber-cache L1+L2 (TTL 24 jam), verifikasi/penolakan DDC buku beserta sumber otoritatif, dan log `ddc_change_history` (edit bibliografi biasa tidak menghapus status/audit DDC).
- **Riwayat Aktivitas (`ActivityManagement`)**: Tabel log `book_activity` terpaginasi dengan filter aksi dan pratinjau sampul buku terkait.

---

## 5. Panduan UI/UX & 3D Design System

Maktabah Elektronik mengusung bahasa desain **"Tactile Heritage 3D"** — memadukan ketenangan pustaka klasik dengan kedalaman ruang 3D yang halus, terukur, dan tetap mengutamakan keterbacaan tinggi.

### 5.1 Identitas Merek & Tipografi
- **Wordmark**: Hanya menggunakan kaligrafi Arab **`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`** pada komponen `MaktabahLogo` (dilarang menggabungkan logo Latin buatan di area wordmark).
- **Keluarga Huruf**:
  - UI & Teks Utama: `'Plus Jakarta Sans', system-ui, -apple-system, sans-serif`.
  - Judul Pustaka / Editorial: Serif (`font-serif`) untuk judul buku, tajuk utama, dan angka statistik (`tabular-nums`).
  - Kaligrafi & Teks Arab: `.font-arabic` (`'Amiri', 'Traditional Arabic', serif`).
  - Kode DDC / ISBN / Metrik Teknis: `font-mono tabular-nums`.

### 5.2 Sistem Token Warna & 3 Tema (`src/index.css`)
Seluruh antarmuka dikendalikan oleh atribut `data-theme` (`light`, `brown`, `dark`):

| Token / Elemen | Tema Terang (`light` — Default) | Tema Cokelat (`brown` — Perkamen) | Tema Gelap (`dark` — Hutan Malam) |
| --- | --- | --- | --- |
| Latar Aplikasi (`--bg-app`) | `#FAF7F0` (Warm Offwhite) | `#F3EDE0` (Warm Parchment) | `#071B12` (Abyssal Forest) |
| Permukaan Kartu (`--bg-card`) | `#FFFFFF` | `#FAF7F0` | `#0D3222` (Deep Forest) |
| Teks Utama (`--text-main`) | `#0D3222` | `#0D3222` | `#FAF7F0` (Ivory) |
| Teks Sekunder (`--text-muted`) | `#2E5244` | `#2E5244` | `#9CD5C4` (Soft Mint) |
| Warna Primer & Aksen | `#166554` (Emerald Teal) & `#2EAF90` (Vibrant Mint) | `#166554` + aksen emas hangat (`rgba(196,154,71,0.26)`) | `#166554` + kilau mint (`rgba(46,175,144,0.34)`) |
| Ledge / Rim 3D Kartu | Rim putih `0.85`, ledge hijau gelap `0.12` | Rim krem `0.88`, ledge cokelat `0.16` | Rim mint `0.24`, ledge hitam-hutan `0.72` |

### 5.3 Arsitektur Global Interactive 3D Engine (`src/lib/interactive3DEffects.ts`)
Alih-alih memicu re-render React saat kursor bergerak, Maktabah Elektronik menggunakan *DOM-level pointer engine* berbasis `requestAnimationFrame` yang bekerja pada `60fps`:
1. **Pointer Spotlight & Micro-Tilt Terkendali**:
   - Menghitung koordinat relatif kursor dalam persen (`--ui-mx`, `--ui-my`) untuk menampilkan kilau radial `240px` (`--ui-sheen-color`) pada lapisan `::after`.
   - Untuk kartu interaktif di perangkat non-sentuh, menerapkan kemiringan 3D super halus maksimal **±2.2°** (`perspective(1000px) rotateX(--ui-rx) rotateY(--ui-ry) translateY(-3px)`) agar elemen terasa hidup tanpa membuat teks buram atau melelahkan mata.
2. **Kompresi Sentuh Taktil & Touch Ripple**:
   - Saat ditekan (`data-ui-pressed="true"`), kartu dan tombol terkompresi fisik (`translateY(1.5px) scale(0.984)`) diikuti animasi *touch ripple* `360ms` (`data-touch-pulse="true"`).
3. **Zona Pengecualian Wajib (`data-no-3d="true"`)**:
   - Efek 3D global otomatis dinonaktifkan pada elemen `disabled`, kanvas PDF (`.react-pdf__Page`, `canvas`), `#digital-member-card`, `#digital-member-card-render`, serta komponen yang diberi atribut `data-no-3d="true"`.
4. **Aksesibilitas & Mode Cetak (`@media print`)**:
   - Mematuhi `prefers-reduced-motion: reduce` (menonaktifkan tilt & animasi ripple secara otomatis).
   - Saat mencetak (`@media print`), seluruh transformasi 3D, bayangan, sidebar, dan backdrop modal otomatis diratakan menjadi dokumen cetak bersih; kartu anggota otomatis diatur presisi **CR80 (`85.6mm × 54mm`)**.

### 5.4 Katalog Komponen 3D Khusus
| Kategori | Komponen | Teknik Render & Peran UX |
| --- | --- | --- |
| **Objek Buku 3D** | `Book3DCard`, `Css3DBook`, `Librarian3DBook`, `ManuscriptBookCoverThumb` | CSS 3D (`perspective-1000..1400`, `transform-style-3d`) dengan lipatan punggung buku (*spine crease*) dan ketebalan blok kertas; wajib dipadukan `useViewportVisibility` |
| **Transisi & Auth 3D** | `Login3DVisual`, `BookOpeningTransition` | Visual buku & lencana melayang di layar login; animasi buku terbuka pasca-login sambil menjalankan `sessionWarmupService` |
| **Arsip & Klasifikasi 3D** | `Category3DArchiveFolder`, `Category3DShelfStack`, `Ddc3DCardCatalogCabinet` | Metafora fisik folder arsip & laci katalog kartu perpustakaan klasik untuk navigasi kategori dan DDC |
| **WebGL / Three.js (`src/components/3d/`)** | `Bookshelf3DCanvas`, `Interactive3DBook`, `Flame3DCanvas`, `Medallion3DCanvas`, `Stats3DCard` | Visualisasi rak 3D pemustaka, api *reading streak* dinamis, dan medali kehormatan 3D |
| **KPI Interaktif** | `Kpi3DCard` (`DashboardOverview.tsx`) | Tilt pointer dinamis (`±10°/11°` terkendali), sorotan radial, dan *diagonal sweep sheen* saat hover |

### 5.5 Aturan Responsivitas & Standar State UI
- **Breakpoints**: Mobile (`<640px`, 1–2 kolom, tab switcher panel dashboard, single-page PDF reader), Tablet (`640px–1023px`), Desktop (`≥1024px`, sidebar + grid 4 kolom, flipbook 2 halaman).
- **Wajib 4 State Data**: Setiap tampilan data wajib menyediakan **Loading** (skeleton/spinner), **Empty** (pesan jelas + CTA relevan, angka `0` bila belum ada data — dilarang memakai angka dummy), **Error** (pesan ramah + tombol *Coba Lagi*), dan **Success** (toast/notifikasi terkonfirmasi).

---

## 6. Arsitektur PDF Reader & Optimasi Egress Supabase Free

Untuk menjaga penggunaan kuota **Supabase Free (5 GB Egress / bulan)** tetap aman saat menyajikan koleksi e-book PDF, aplikasi menerapkan 2 gelombang optimasi menyeluruh:

### 6.1 Alur Pemuatan PDF Hemat Egress (`PdfReaderModal.tsx`)
1. **Langkah A — Instant Cache Hydration (`IndexedDB`)**:
   - Memuat metadata buku dan halaman yang sudah pernah dirender dari `IndexedDB` lokal.
   - Menjalankan `shouldSkipInitialPdfNetworkFetch({ cachedMeta, cachedPages, targetInitialPage, viewMode })`.
   - Jika halaman target (dan pasangan spread-nya pada mode Flipbook) sudah ada di cache lokal → **BERHENTI DI SINI (`0` Signed URL, `0` byte Storage Egress)**.
2. **Langkah B — On-Demand HTTP Range Streaming (`256 KB`)**:
   - Hanya dipicu jika halaman belum ter-cache, pengguna membuka TOC/Pencarian, atau beralih ke mode Standard.
   - Menggunakan `buildPdfDocumentInitParams({ url })` dengan `rangeChunkSize: 262144`, `disableAutoFetch: true`, `disableRange: false`, `disableStream: false`.
   - Preload latar belakang dibatasi ketat ke **`DEFAULT_BACKGROUND_PRELOAD_PAGES = 4`** halaman terdekat.
   - Perpanjangan Signed URL otomatis hanya aktif jika `activeSignedUrlRef.current` benar-benar terbuka.

### 6.2 Ringkasan Penghematan Storage & Database Egress
| Area | Sumber Pemborosan Awal | Solusi Terimplementasi |
| --- | --- | --- |
| **PDF Re-Open** | Membuka ulang stream PDF & Signed URL tiap buku dibuka | **Zero-Egress IndexedDB Bypass** (`shouldSkipInitialPdfNetworkFetch`) |
| **PDF Background Render** | Preload 20 halaman sekaligus di latar belakang | Diperkecil menjadi **4 halaman terdekat** (`DEFAULT_BACKGROUND_PRELOAD_PAGES = 4`) |
| **Sampul & Avatar** | Unduhan piksel latar belakang pada seluruh item halaman/rak | **`useViewportVisibility` (`IntersectionObserver`)** + `{ waitForPixels: false }` default di seluruh daftar |
| **Ukuran Berkas Upload** | Gambar mentah PNG/JPG beberapa MB tanpa header cache panjang | **Kompresi WebP di browser** (`640×960` / `320×320` q0.82) + `cacheControl: '31536000'` untuk cover, avatar, & PDF |
| **Sync Dashboard Pemustaka** | Sync cloud tiap pindah tab + join `profile` tak terpakai | **Cooldown 120 detik** untuk `focus`/`visibilitychange`, hapus join `profile` & `pdf_path`, `.limit(500)` |
| **Query Katalog & Rak 3D** | Full-table scan `books` di Rak 3D, `reconcileWithDatabase`, dan refetch kategori tiap klik halaman | Query **Top 10 tertarget**, slim `SELECT` + `.limit(24)` di `getRelatedBooks`, **cache TTL 5 menit** kategori di `MemberShell` |

---

## 7. Keandalan, PWA, & Standar Pengujian (QA)

### 7.1 Konfigurasi PWA & Header Keamanan (`vite.config.ts` & `vercel.json`)
- **PWA**: `registerType: 'autoUpdate'`, dukungan *standalone install*, ikon 192/512/maskable, dan `OfflineIndicator`.
- **Privasi Workbox**: Endpoint `https://*.supabase.co/*` diwajibkan `NetworkOnly` agar tidak ada data privat/PDF yang tercache di Service Worker lintas pengguna.
- **HTTP Security Headers (`vercel.json`)**: `X-Content-Type-Options: nosniff`, `X-Frame-Options: SAMEORIGIN`, `Referrer-Policy: strict-origin-when-cross-origin`.

### 7.2 Baseline Pengujian Otomatis & Manual
- **Verifikasi Wajib Setiap Rilis**:
  1. `npm run lint` (`tsc --noEmit`) → 0 error.
  2. `npm run build` (`vite build`) → memastikan bundel produksi sukses dan data staging DDC test (`ddcStagingEntries*.ts`) tidak masuk ke `dist/`.
  3. `npm test` (`tsx --test src/lib/*.test.ts src/services/*.test.ts`) → baseline saat ini **147 unit test lulus** (5 suite) meliputi validasi auth, header guard, cache media/flipbook, kompresi gambar, katalog, sitasi, DDC, presence, streak/progress, single-device guard, session security monitor, dan warmup.
- **Checklist QA Keamanan & Egress Live (Pasca-Deploy)**:
  - Uji akses `anon` ke REST API & private Storage → wajib ditolak.
  - Uji promosi role dari client oleh `member` → wajib ditolak trigger & RLS.
  - Uji login akun yang sama di 2 browser berbeda → perangkat ke-2 ditolak, perangkat ke-1 terputus real-time, indikator muncul di header Dashboard Pustakawan.
  - Uji *DevTools Network*: buka ulang buku PDF yang sudah pernah dibaca → `0` request ke `ebooks-private`.

---

## 8. Saran Strategis Skalabilitas Masa Depan & Optimasi Biaya Infrastruktur

Bagian ini merangkum rekomendasi arsitektur terbaik agar **Maktabah Elektronik** tetap berkelanjutan secara teknis dan finansial dari fase portofolio ( puluhan–ratusan pengguna) hingga fase institusi (ribuan pengguna & puluhan ribu judul).

### 8.1 Matriks Proyeksi Biaya & Strategi Infrastruktur

| Tahap Pertumbuhan | Estimasi Skala | Arsitektur Direkomendasikan | Estimasi Biaya / Bulan | Pemicu Migrasi Tahap Berikutnya |
| --- | --- | --- | --- | --- |
| **Fase 1 (Saat Ini — Portofolio / Komunitas Awal)** | < 100 pengguna aktif, < 500 PDF, Egress < 5 GB/bln | **Supabase Free + Vercel Hobby** + seluruh optimasi Egress Prioritas 1–4 + linearisasi PDF | **$0** | Egress bulanan konsisten > 4 GB/bln atau File Storage > 850 MB |
| **Fase 2 (Skala Menengah — Hemat Biaya Ekstrem)** | 100–2.000 pengguna aktif, > 1.000 PDF, Egress PDF 10–100 GB/bln | **Arsitektur Hybrid**: Tetap pakai **Supabase Free** (Auth + PostgreSQL + RLS + Realtime) + pindahkan bucket `ebooks-private` & `book-covers` ke **Cloudflare R2** (10 GB free storage, **$0 Egress**) via *short-lived presigned URL* dari Supabase Edge Function / Vercel Serverless Function yang memverifikasi JWT & RLS buku | **$0 – $2** | Database > 450 MB, butuh *daily backup* otomatis / PITR, atau kebutuhan SLA komersial |
| **Fase 3 (Skala Institusi / Produksi Penuh)** | > 2.000 pengguna aktif, > 10.000 buku, SLA tinggi | **Supabase Pro** (8 GB DB, 100 GB Storage, 250 GB Egress, daily backups) + **Cloudflare R2** (untuk arsip PDF besar) + **Vercel Pro** (bila diperlukan tim/bandwidth) | **$25 – $45+** | Kebutuhan multi-region atau *compliance* khusus institusi |

> **Catatan Penting**: Migrasi ke Cloudflare R2 (Fase 2) atau upgrade ke Supabase Pro (Fase 3) bersifat opsional dan **hanya dilakukan bila ada persetujuan eksplisit pemilik proyek** saat metrik penggunaan riil membutuhkannya.

### 8.2 Rekomendasi Teknis Prioritas Tinggi (Dampak Maksimal, Biaya $0)

#### A. Jangka Pendek (0–1 Bulan)
1. **Linearisasi PDF (*Fast Web View*) & Kompresi Pra-Unggah**:
   - *Masalah*: PDF hasil pindaian yang tidak terlinearisasi meletakkan tabel *cross-reference* (`xref`) di akhir file dan objek halaman tersebar acak, sehingga `HTTP Range 256 KB` tetap menarik banyak chunk hanya untuk merender halaman 1.
   - *Rekomendasi*: Terapkan SOP pra-unggah menggunakan `qpdf --linearize input.pdf output.pdf` (dan kompresi 150 DPI untuk naskah scan >15 MB). Tambahkan indikator peringatan ukuran file (>15 MB) di formulir unggah `BookManagement` untuk mengingatkan pustakawan.
2. **Pindahkan Agregasi Statistik Dashboard & Hitung Kategori ke PostgreSQL RPC**:
   - *Masalah*: Saat ini `DashboardOverview` masih mengambil seluruh baris `books(category_id, ddc_status)` ke browser untuk dihitung di JavaScript, dan `getCategoriesWithBookCounts` masih memindai seluruh baris buku terbit.
   - *Rekomendasi*: Buat 2 fungsi SQL **`SECURITY INVOKER`** (tetap mematuhi RLS penuh):
     - `public.get_librarian_dashboard_metrics()` → mengembalikan JSON ringkas (< 2 KB) berisi hitungan status buku, distribusi kategori, dan distribusi status DDC langsung dari PostgreSQL.
     - `public.get_published_category_counts()` → mengembalikan `category_id` dan `COUNT(*)` via `GROUP BY` terindeks.
3. **Code-Splitting (`React.lazy`) & Audit Dependensi `package.json`**:
   - Pisahkan chunk berat (`PdfReaderModal`, `LibraryReportModal`, `DdcManagement`, dan kanvas Three.js `src/components/3d/*`) menggunakan `React.lazy` + `Suspense` agar halaman awal (*Welcome/Login/Discover*) memuat jauh lebih cepat di jaringan 3G/4G.
   - Audit dependensi yang tidak dipakai di bundel produksi (misalnya `express`, `@google/genai`, serta duplikasi library ekspor PDF `jspdf` & `html2pdf.js`) untuk memangkas waktu build dan ukuran instalasi.
4. **Penguatan Header Keamanan CSP (`vercel.json`)**:
   - Tambahkan `Content-Security-Policy` yang secara ketat hanya mengizinkan `connect-src` ke `self` + URL proyek Supabase (`https://*.supabase.co`, `wss://*.supabase.co`), `script-src` ke `self` + worker PDF.js resmi, dan `img-src` ke `self`, `blob:`, `data:`, serta Supabase Storage.

#### B. Jangka Menengah (1–3 Bulan)
5. **Debounce Pencarian, Indeks `pg_trgm`, & Normalisasi Harakat Arab**:
   - Tambahkan `debounce` 350 ms pada kotak pencarian Discover agar setiap ketikan tidak menembak PostgREST.
   - Aktifkan ekstensi `pg_trgm` dengan indeks GIN pada `books(title, author)` serta fungsi normalisasi teks Arab (menghapus harakat/tashkil dan menyatukan varian alif/ta marbutah) sehingga pencarian kitab kuning berbahasa Arab tetap akurat walau tanpa harakat.
6. **Pipeline CI/CD & Automated RLS Verification (GitHub Actions)**:
   - Jalankan `npm run lint`, `npm run build`, dan `npm test` otomatis di setiap Pull Request.
   - Tambahkan skrip pengujian integrasi RLS (menggunakan PGlite / Supabase CLI lokal) untuk membuktikan secara otomatis bahwa `anon` dan `member` tidak pernah bisa menembus policy tabel sensitif setelah setiap migration baru.
7. **Audit & Pembersihan *Orphan Files* Storage Berkala**:
   - Sediakan skrip/query audit read-only untuk mendeteksi objek di `book-covers`, `avatars`, dan `ebooks-private` yang tidak lagi memiliki referensi di tabel `books`/`profiles` agar kuota `1 GB File Storage` Supabase Free tetap lega.
8. **Peningkatan Pengalaman Akademik & Aksesibilitas**:
   - Perluas `book_bookmarks` mendukung **Catatan Bacaan Pribadi (*Reading Notes*)** per halaman.
   - Tambahkan tombol ekspor sitasi format **BibTeX (`.bib`)** dan **RIS (`.ris`)** pada `CitationModal`.
   - Tambahkan pintasan keyboard terdokumentasi di `PdfReaderModal` (`←`/`→` halaman, `+`/`-` zoom, `F` fullscreen, `Esc` tutup) serta audit kontras WCAG AA di seluruh 3 tema.

#### C. Jangka Panjang (3–12 Bulan)
9. **Keyset / Cursor Pagination untuk Katalog >10.000 Judul**:
   - Ganti `OFFSET` pagination pada katalog buku dan `book_activity` dengan *cursor-based pagination* (`created_at, id`) agar performa query tetap `O(log N)` pada halaman dalam.
10. **Strategi Backup & Disaster Recovery Otomatis**:
    - Karena paket Supabase Free tidak menyediakan *Point-in-Time Recovery (PITR)*, jadwalkan backup mingguan otomatis (`pg_dump` skema + data tabel inti melalui GitHub Actions terjadwal ke penyimpanan privat terenkripsi) agar metadata katalog, verifikasi DDC, dan histori aktivitas selalu aman.

### 8.3 Daftar *Anti-Patterns* yang Harus Selalu Dihindari
1. Jangan pernah mengubah bucket `ebooks-private`, `book-covers`, atau `avatars` menjadi `public`.
2. Jangan pernah mengaktifkan `waitForPixels: true` pada daftar/tabel katalog atau menghapus `useViewportVisibility` dari komponen sampul/avatar.
3. Jangan pernah menyimpan data besar (riwayat bacaan, array ID buku, gambar base64) di `auth.users.raw_user_meta_data` (memicu *JWT Header Bloat* / error 431).
4. Jangan pernah membuat policy RLS pada `profiles` yang men-query tabel `profiles` secara langsung tanpa `SECURITY DEFINER` (`is_librarian()`).
5. Jangan pernah mengubah Workbox `runtimeCaching` untuk `*.supabase.co/*` dari `NetworkOnly` menjadi strategi cache agar katalog privat tidak pernah bocor antar sesi.
