# Rencana Optimasi Egress Supabase Free — Maktabah Elektronik

Rencana ini menuntaskan masalah pembengkakan Egress Supabase (`6.45 / 5 GB` dengan hanya `0.15 GB` total storage dan `15` pengguna aktif) melalui arsitektur hemat bandwidth secara end-to-end di paket Supabase Free tanpa layanan eksternal berbayar dan tanpa mengorbankan keamanan katalog privat.

---

## User Review & Critical Decisions

> [!IMPORTANT]
> Seluruh keputusan utama arsitektur telah dikonfirmasi oleh pemilik proyek pada tahap klarifikasi sebelumnya dan menjadi dasar mutlak implementasi:

- **Confirmed Decision 1 — Strategi Pemuatan Media (`Lazy Loading`)**: Menghentikan preload massal seluruh sampul buku dan avatar saat login; gambar hanya di-sign dan diunduh secara bertahap sesuai elemen yang terlihat di viewport dan halaman pagination aktif.
- **Confirmed Decision 2 — Kebijakan Cache Lokal Lintas Auto-Lock**: Menyimpan cache halaman PDF dan sampul terkompresi di penyimpanan lokal browser (`IndexedDB` / `Cache`) terisolasi per akun agar tidak mengunduh ulang file saat sesi terkunci otomatis 2 menit atau browser ditutup, dan **hanya menghapus total saat pengguna melakukan Logout manual, terkena pencabutan sesi keamanan (intrusi), atau berganti akun berbeda pada perangkat yang sama**.
- **Confirmed Decision 3 — Kompresi Gambar di Browser Sebelum Upload**: Karena fitur Supabase Image Transformation hanya tersedia di paket Pro berbayar, seluruh unggahan sampul buku dan foto profil (avatar) dikompresi serta di-resize otomatis ke format WebP ringan langsung di browser sebelum dikirim ke Supabase Storage.
- **Confirmed Decision 4 — Ruang Lingkup Paket Gratis**: Seluruh optimasi berjalan 100% di atas arsitektur tunggal Supabase Free + Vercel Hobby tanpa menambah layanan pihak ketiga atau mengaktifkan billing berbayar, serta tetap mempertahankan seluruh bucket Storage (`book-covers`, `avatars`, `ebooks-private`) dalam status **private**.

> [!NOTE]
> **Catatan Operasional Aset Lama**: Untuk berkas sampul berukuran besar yang sudah terlanjur tersimpan di Storage sebelum pembaruan ini, pustakawan akan mendapatkan opsi utilitas kompresi ulang ringan dari panel manajemen buku agar Egress aset lama ikut turun drastis tanpa perlu input ulang metadata buku.

---

## 1. Overview & Core Concept

### Akar Masalah Egress Overload (`6.45 GB` dari `0.15 GB` Storage)
Berdasarkan audit alur transfer data aplikasi saat ini, terdapat **lima penyebab utama** mengapa 15 pengguna menghabiskan lebih dari 6 GB bandwidth dalam satu siklus:

1. **Preload Brutal Setiap Login**: Layanan warmup sesi mengunduh metadata hingga 500 buku sekaligus, membuat Signed URL untuk seluruh sampul katalog (atau 50 sampul + 100 avatar untuk pustakawan), lalu menjalankan `fetch()` piksel ke RAM untuk seluruh gambar walaupun pengguna tidak membuka halaman terkait.
2. **Penghapusan Total Cache Setiap Auto-Lock 2 Menit / Tutup Browser**: Fitur auto-lock memanggil pembersihan menyeluruh terhadap cache Signed URL, Blob RAM, dan `IndexedDB` flipbook. Akibatnya, pengguna yang kembali login beberapa kali sehari harus mengunduh ulang berkas PDF utuh dan seluruh sampul dari awal.
3. **Signed URL Memutus Cache HTTP Browser**: Setiap pembersihan memori membuat token `?token=...` pada Signed URL berubah. Browser menganggap gambar yang sama sebagai URL baru sehingga terus menarik data mentah dari Supabase Storage.
4. **Sampul Resolusi Mentah & Unduhan PDF Utuh**: Sampul beresolusi besar (hingga beberapa MB) dikirim mentah untuk kartu thumbnail kecil, sedangkan pembaca PDF mengunduh 100% isi berkas PDF ke memori sekaligus bahkan ketika pengguna hanya membaca halaman pertama.
5. **Over-Fetching Query & Listener `focus` Tanpa Cooldown**: Perpindahan tab/jendela langsung memicu kueri ulang profil penuh dan statistik lengkap tanpa jeda minimum, ditambah query daftar katalog yang mengambil kolom teks panjang (`select('*')`) dan seluruh baris buku hanya untuk menghitung kategori atau menampilkan pratinjau rak 3D.

### Nilai Utama yang Dihadirkan
- **Penurunan Egress Drastis (Target Penghematan 80%–95%)**: Menekan pemakaian Egress bulanan kembali aman jauh di bawah batas `5 GB` pada paket Supabase Free.
- **Kecepatan Buka Buku & Navigasi Lebih Instan**: Halaman awal katalog dan pembaca PDF terasa jauh lebih ringan pada jaringan seluler maupun desktop tanpa membebani kuota pengguna.
- **Keamanan Katalog Privat Tetap Utuh**: Pengunjung anonim tidak pernah melihat data katalog, dan aset di `IndexedDB` terisolasi oleh gerbang sesi aktif serta dibersihkan pada Logout manual maupun pergantian akun.

---

## 2. User Experience & Visual Design

### Alur Pengguna Utama
1. **Login & Masuk Katalog (Pemustaka / Pustakawan)**:
   - Aplikasi hanya mengambil data ringkas yang dibutuhkan oleh layar aktif (misal 12 buku halaman pertama di Discover atau ringkasan statistik agregat di Dashboard Pustakawan) tanpa mengunduh seluruh isi katalog di latar belakang.
   - Kartu buku di luar layar menampilkan placeholder elegan berpalet krem/hijau tua Maktabah (`#FAF7F0` / `#166554`) dan otomatis memuat sampul WebP ringan begitu mendekati area pandang (`IntersectionObserver`).
2. **Membaca PDF & Mengalami Auto-Lock 2 Menit**:
   - Saat membuka buku baru, PDF Reader mengambil potongan rentang byte (`HTTP Range Requests`) untuk halaman yang sedang dibaca beserta halaman tetangga terdekat, lalu menyimpan hasil render halaman di `IndexedDB` berdasar identitas pengguna.
   - Jika pengguna berpindah tab > 2 menit lalu masuk kembali dengan akun yang sama, buku langsung terbuka dari cache lokal nyaris `0 KB` transfer dari Supabase.
   - Saat pengguna menekan tombol **Logout** manual atau masuk dengan akun berbeda, cache privat di browser langsung dibersihkan secara menyeluruh.
3. **Unggah Sampul / Foto Profil (Pustakawan & Pengaturan Profil)**:
   - Saat memilih file PNG/JPG berukuran besar (misal 3–5 MB), browser langsung mengonversi dan mengecilkan resolusi gambar secara proporsional ke format **WebP terkompresi** (~30–80 KB untuk sampul, ~15–30 KB untuk avatar) dengan pratinjau seketika dan informasi ringkas hasil penghematan ukuran sebelum atau saat disimpan.

### Konsistensi Identitas Visual
- Mempertahankan sepenuhnya bahasa visual Maktabah Elektronik (hijau tua `#166554` / `#0D3222`, krem `#FAF7F0`, emas `#C5A059`, cokelat klasik, dan wordmark Arab `مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`) tanpa mengubah tata letak fungsional yang sudah berjalan baik.
- Indikator status pemuatan sampul dan progres unduhan PDF per-bagian dibuat tenang, bersih, dan responsif untuk desktop, tablet, maupun mobile.

---

## 3. Key Product Decisions & Trade-Offs

- **Decision 1 — Viewport-Driven Lazy Loading vs Background Mass Preload**
  - *Chosen Approach*: Menonaktifkan preload massal seluruh katalog saat login; hanya melakukan batch-signing terbatas untuk item yang tampil di layar aktif dan memanfaatkan `IntersectionObserver` + `loading="lazy"`.
  - *Why*: Menghentikan pemborosan Egress dari puluhan/ratusan sampul yang tidak pernah dilihat oleh pengguna dalam satu sesi singkat.
  - *Trade-Off*: Saat pengguna melakukan scroll cepat ke halaman baru, gambar memerlukan jeda sepersekian detik untuk muncul (diatasi dengan `rootMargin` pre-fetch kecil sekitar 200px sebelum masuk layar).

- **Decision 2 — Cache Lokal Terisolasi Per `userId` vs Penghapusan Total Setiap Auto-Lock**
  - *Chosen Approach*: Memisahkan "Kunci Sesi / Auto-Lock 2 Menit" dari "Pembersihan Cache Media". Cache `IndexedDB` (halaman PDF WebP + blob sampul terkompresi) disimpan dengan kunci pemilik akun (`ownerUserId`) dengan masa berlaku wajar (TTL 7 hari + batas kuota LRU). Cache dibersihkan total **hanya** saat Logout manual, pencabutan sesi keamanan (intrusi/ganti password), atau saat login menggunakan `userId` yang berbeda pada browser yang sama.
  - *Why*: Menjawab akar penyebab pengunduhan ulang paling besar akibat perilaku auto-lock 2 menit/tutup tab tanpa membuka celah akses anonim (seluruh rute dan data tetap terkunci di balik gerbang autentikasi sebelum sesi aktif diverifikasi).
  - *Trade-Off*: Pada perangkat yang dipakai bergantian tanpa klik Logout manual, pengguna berikutnya harus melalui layar Login terlebih dahulu; begitu akun baru berhasil diverifikasi dan ID berbeda terdeteksi, cache pengguna sebelumnya langsung dihapus sebelum UI dirender.

- **Decision 3 — Kompresi Client-Side WebP vs Resize Server-Side / Paket Pro**
  - *Chosen Approach*: Menjalankan pipeline konversi kanvas di browser (`maxWidth` ~640px untuk sampul buku dengan rasio terjaga, ~320px untuk avatar, kualitas WebP `0.82`) sebelum mengunggah ke Supabase Storage, plus batas fallback aman jika browser tidak mendukung encode WebP.
  - *Why*: Gratis 100% di paket Supabase Free dan memangkas ukuran sampul dari hitungan Megabyte menjadi puluhan Kilobyte (~90–97% lebih kecil), sekaligus menurunkan pemakaian File Storage.
  - *Trade-Off*: Proses unggah membutuhkan waktu pemrosesan CPU klien ~100–300ms sebelum request jaringan dikirim, yang jauh lebih cepat dibanding mengunggah file mentah beberapa MB.

- **Decision 4 — PDF HTTP Range Streaming & Persistent Cache vs Full ArrayBuffer Download**
  - *Chosen Approach*: Mengonfigurasi inisialisasi PDF.js dengan parameter `url` Signed URL bertipe streaming (`rangeChunkSize`, `disableAutoFetch: true`, `disableStream: false`) sebagai jalur utama Mode Flipbook/Single agar hanya halaman yang dibaca yang ditarik dari Storage, disertai fallback unduhan aman untuk Mode PDF Standar (iframe/blob) serta penyimpanan cache teks referensi DDC di `IndexedDB` dengan validasi versi.
  - *Why*: Membuka buku PDF setebal puluhan MB untuk membaca beberapa halaman pertama tidak lagi menyedot 100% ukuran file ke kuota Egress.
  - *Trade-Off*: Jika berkas PDF tidak ter-linearisasi (*Fast Web View*), PDF.js tetap memerlukan beberapa chunk awal/akhir untuk tabel xref, tetapi tetap lebih hemat dan tercache secara bertahap.

- **Decision 5 — Query Column Pruning, Server-Side Aggregation & Focus Cooldown**
  - *Chosen Approach*: Mengganti `select('*')` pada daftar katalog dan pratinjau rak 3D dengan proyeksi kolom minimal yang benar-benar tampil; menambahkan throttle/cooldown (misal minimal 60–120 detik) pada sinkronisasi window `focus`/`visibilitychange`; serta membatasi refresh profil otomatis agar tidak berulang setiap pergantian fokus singkat.
  - *Why*: Menekan Egress PostgREST JSON dan jumlah panggilan API berulang secara signifikan.

---

## 4. Technical Architecture & Data Strategy *(Technical Reference)*

### Architecture & Component Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        MAKTABAH ELEKTRONIK FRONTEND                         │
│                                                                             │
│  ┌──────────────────────┐    ┌──────────────────────┐                       │
│  │  Auth & Session Gate │    │ Upload Media Pipeline│                       │
│  │  • Active vs AutoLock│    │ • Resize + WebP      │                       │
│  │  • Manual Logout /   │    │   Compression (<80KB)│                       │
│  │    Account Switch    │    │ • Book Cover & Avatar│                       │
│  └──────────┬───────────┘    └──────────┬───────────┘                       │
│             │                           │                                   │
│             ▼                           ▼                                   │
│  ┌──────────────────────┐    ┌──────────────────────┐                       │
│  │ Viewport Lazy Media  │    │  PDF Reader Engine   │                       │
│  │ • IntersectionObs.   │    │ • HTTP Range Stream  │                       │
│  │ • Visible Batch Sign │    │   (256KB Chunks)     │                       │
│  │ • Cover Blob Store   │    │ • Page WebP Cache    │                       │
│  └──────────┬───────────┘    └──────────┬───────────┘                       │
│             │                           │                                   │
│             ▼                           ▼                                   │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │         User-Scoped Persistent Cache Layer (IndexedDB + LRU)          │  │
│  │  • Cache Keys tied to ownerUserId + path/version (TTL 7 days)         │  │
│  │  • Preserved on 2-min Auto-Lock / Tab Close                           │  │
│  │  • Purged on Manual Logout / Intrusion Kick / Different User Login    │  │
│  └──────────────────────────────────┬────────────────────────────────────┘  │
└─────────────────────────────────────┼───────────────────────────────────────┘
                                      │ Authenticated Requests (Cache Miss Only)
                                      │ + Cooldown-Throttled Focus Sync
                                      ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         SUPABASE FREE BACKEND                               │
│  ┌──────────────────────┐    ┌──────────────────────┐                       │
│  │ PostgREST (Minimal   │    │ Private Storage      │                       │
│  │ Column Projections & │    │ • book-covers (WebP) │                       │
│  │ Paginated Counts)    │    │ • avatars (WebP)     │                       │
│  └──────────────────────┘    │ • ebooks-private     │                       │
│                              │   (206 Partial Range)│                       │
│                              └──────────────────────┘                       │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Data Model & State (Cache Lifecycle)
- **Rekam Pemilik Cache Lokal (`active_cache_owner_id`)**: Menyimpan ID pengguna pemilik cache di `IndexedDB`/storage lokal. Saat login baru terverifikasi, jika ID pengguna berbeda dari pemilik cache sebelumnya, seluruh store cache media (`cover_blobs`, `flipbook_pages`, `ddc_text_cache`) otomatis dibersihkan sebelum merender antarmuka privat.
- **Persistent Cover & Avatar Blob Store (`IndexedDB` + LRU Eviction)**: Menyimpan blob gambar terkompresi yang di-key dengan `storagePath` bersih (bukan Signed URL yang tokennya berubah-ubah), sehingga **Signed URL baru tidak pernah menyebabkan unduhan piksel ulang** selama berkas aslinya di Storage belum berubah path.
- **Persistent Flipbook & DDC Reference Cache**: Menyimpan metadata buku, potongan halaman WebP yang sudah dirender, dan naskah ekstraksi DDC secara persisten lintas auto-lock 2 menit dengan batas jumlah maksimum buku/item (LRU eviction) agar kuota penyimpanan perangkat pengguna tetap aman.
- **Slim Catalog Query DTO**: Pemisahan tipe proyeksi daftar buku (hanya `id`, `title`, `author`, `cover_path`, `ddc_number`, `ddc_status`, `status`, `category_id`, `publication_year`, `page_count`) dari tipe detail buku lengkap (`description`, dll. hanya ditarik saat modal detail dibuka).

### Interactive Component & State Mapping
- **Katalog Pemustaka & Manajemen Buku Pustakawan**: Komponen kartu buku menggunakan pengamat visibilitas (`IntersectionObserver`) untuk memicu antrean batch-sign & load gambar hanya bagi buku yang tampil atau hampir masuk layar.
- **Dashboard Pemustaka & Pustakawan**:
  - Statistik agregat diambil lewat query hitung/agregasi ringan dan rak 3D hanya mengambil maksimal 10 buku unggulan + metadata ringkasnya.
  - Event `focus` dan `visibilitychange` menerapkan timestamp cooldown minimum agar perpindahan cepat antar tab tidak memicu badai kueri `profiles` dan `dashboardService`.
- **Pembaca PDF Interaktif**:
  - Membuka dokumen via streaming range apabila halaman belum tersedia di cache `IndexedDB` lokal; jika seluruh halaman target atau sebagian halaman sudah ada di cache lokal milik pengguna yang sama, kanvas langsung digambar secara instan tanpa menarik byte dari server.
  - Pengalihan ke Mode Standar melakukan unduhan dokumen penuh secara *on-demand* hanya ketika pengguna secara eksplisit memilih mode tersebut dan URL blob lokal tetap dicabut saat pembaca ditutup atau pengguna logout.
- **Form Unggah Buku & Pengaturan Profil**:
  - Menyisipkan utilitas kompresi gambar kanvas sebelum proses unggah ke Storage, menampilkan ukuran awal vs ukuran hasil WebP, serta mempertahankan mekanisme kompensasi pembersihan file orphan jika penulisan metadata database gagal.
  - Menyediakan tombol utilitas opsional di panel Pustakawan untuk mengoptimalkan (mengompresi ulang) sampul buku lama yang masih berukuran besar secara bertahap agar penghematan Egress berlaku juga untuk koleksi terdahulu.
