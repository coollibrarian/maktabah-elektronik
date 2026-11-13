# Peningkatan Navigasi & Penemuan Koleksi Pemustaka (Discover & My Library)

Rencana ini menyempurnakan alur penjelajahan katalog Pemustaka pada halaman **Discover** dan **My Library** agar pencarian naskah berskala besar tetap cepat, terstruktur, dan responsif di desktop maupun mobile. Seluruh komponen tetap menggunakan Supabase sebagai satu-satunya backend (query terpaginasi + sinkronisasi progres baca) dengan identitas visual hijau tua, mint-emas, dan krem khas Maktabah Elektronik.

---

### User Review & Critical Decisions

> [!IMPORTANT]
> Pilihan desain utama berikut telah dikonfirmasi pada tahap klarifikasi dan menjadi acuan implementasi.

- **Filter Tambahan Discover**: Menggunakan filter **Bahasa**, **Kelas DDC Utama (000–900)**, dan **Status Baca**, mendampingi pencarian teks serta filter kategori yang sudah ada.
- **Kapasitas Pagination Desktop Discover**: **12 buku per halaman (grid 3 baris × 4 kolom)** di desktop (`>= 1024px`), dengan mempertahankan tata letak **4 buku per halaman (2 × 2)** pada mobile/tablet.
- **Tab Status Baca My Library**: Menyediakan 4 status lengkap — **Semua**, **Belum Dibaca**, **Sedang Dibaca**, dan **Selesai** — beserta hitungan jumlah naskah per tab.
- **Perilaku Strip Lanjutkan Membaca**: Menampilkan **strip horizontal ringkas maksimal 4 buku aktif** di puncak Discover, dan **otomatis tersembunyi** saat pencarian atau filter/pengurutan non-default sedang aktif agar hasil pencarian tetap menjadi fokus utama.

---

### 1. Overview & Core Concept

- **What It Does**:
  1. **Pengurutan & Filter Tambahan di Discover**: Pemustaka dapat mengurutkan koleksi (*Terbaru*, *Judul A–Z*, *Judul Z–A*, *Tahun Terbit Terbaru*, *Tahun Terbit Terlama*, *Notasi DDC*) serta menyaring berdasarkan *Bahasa*, *Kelas DDC Utama (000–900)*, dan *Status Baca* (*Semua*, *Belum Dibaca*, *Sedang Dibaca*, *Selesai*).
  2. **Pagination Desktop Discover**: Menghapus batas statis 50 buku di frontend dan menggantinya dengan *server-side pagination* sebesar **12 buku per halaman** di desktop (4 di mobile/tablet), lengkap dengan tombol halaman bernomor, indikator rentang data (`Menampilkan 1–12 dari N buku`), serta gulir otomatis ke atas grid saat berpindah halaman.
  3. **Filter Status Baca pada My Library**: Menambahkan bar tab interaktif (*Semua*, *Belum Dibaca*, *Sedang Dibaca*, *Selesai*) di atas Rak 3D *My Library* agar pemustaka dapat memilah koleksi tersimpan berdasarkan progres bacanya.
  4. **Strip Lanjutkan Membaca di Puncak Discover**: Menempatkan baris akses cepat berisi maksimal 4 buku yang sedang dibaca (`page >= 1` dan belum 100% selesai) di bagian paling atas Discover untuk melanjutkan baca hanya dengan satu ketukan.

- **Target Audience / Persona**: Pemustaka (*member*) Maktabah Elektronik yang menjelajahi puluhan hingga ratusan koleksi naskah pada perangkat desktop maupun ponsel.
- **Key Value**: Memangkas waktu menemukan kitab/buku relevan, menghindari pemuatan seluruh katalog sekaligus, serta menjaga kontinuitas membaca langsung dari halaman katalog utama.

---

### 2. User Experience & Visual Design

- **Key User Flows**:
  1. **Melanjutkan Bacaan dari Puncak Discover**: Pemustaka membuka menu *Discover* → melihat strip *Lanjutkan Membaca* (hingga 4 buku aktif diurutkan dari waktu baca terakhir) → mengetuk kartu untuk langsung membuka PDF Reader pada halaman terakhir atau membuka detail buku. Saat pengguna mengetik di kolom cari atau mengaktifkan filter apa pun, strip ini menyusut/hilang dengan mulus sehingga hasil saringan langsung terlihat tanpa perlu scroll tambahan.
  2. **Menyaring & Mengurutkan Katalog Discover**: Pengguna memilih kategori, bahasa, kelas DDC utama (mis. `200 - Agama`), status baca, atau urutan (*Judul A–Z*, *DDC 000–999*, dsb.) melalui bilah kontrol ringkas di bawah pencarian → daftar buku dimuat ulang dari halaman 1 → tombol **Reset Filter** muncul hanya ketika ada filter/urutan aktif.
  3. **Navigasi Halaman Desktop (12 Buku/Halaman)**: Di bagian bawah grid 4 kolom desktop tersedia bilah pagination rapi (`Sebelumnya`, nomor halaman `1 2 3 ...`, `Selanjutnya`, serta ringkasan jumlah buku dengan angka `tabular-nums`).
  4. **Memilah Koleksi di My Library**: Pengguna membuka *My Library* → melihat 4 tab status baca dengan hitungan real-time (`Semua (12) · Belum Dibaca (5) · Sedang Dibaca (4) · Selesai (3)`) → mengetuk tab memfilter buku pada Rak 3D secara instan. Jika tab tertentu kosong (mis. belum ada buku *Selesai*), tampil *empty state* kontekstual dengan tombol untuk kembali ke tab *Semua*.

- **Visual Identity & Theme**:
  - *Aesthetic Direction*: Editorial akademik tenang, rapi, dan bersih selaras dengan *workspace* perpustakaan Maktabah Elektronik yang mendukung tiga tema (*Terang*, *Sepia/Cokelat*, *Gelap*).
  - *Color Palette & Mood*: Kanvas utama krem hangat (`#FAF7F0`), permukaan struktural putih bersih (`#FFFFFF`) dengan garis tepi tipis 1px (`border-[#2EAF90]/25`), aksen utama hijau zamrud tua (`#166554`) dan mint-emas (`#2EAF90`) khusus untuk tombol aksi aktif, tab terpilih, dan indikator halaman aktif.
  - *Typography & Hierarchy*: Judul bagian menggunakan serif editorial (`font-serif`), kontrol filter dan label menggunakan sans-serif bersih satu baris (`whitespace-nowrap shrink-0`), serta seluruh penghitung jumlah, nomor halaman, tahun, dan notasi DDC memakai `font-mono tabular-nums`.
  - *Component Styling & Zero-Pill Discipline*:
    - Tidak memakai *pill/capsule* dekoratif pada metadata statis kartu atau jumlah hasil; metadata memakai teks bersih dengan pemisah tipografis (`·`).
    - Kontrol filter dan tab status menggunakan *segmented tab buttons* dan *select dropdown* sejajar satu level elevasi (`border` halus tanpa kartu bertumpuk di dalam kartu).
    - Pada mobile (`< 640px`), bar filter dapat digeser atau dibungkus rapi tanpa memicu scroll horizontal halaman utama, dan kontrol tetap memiliki tinggi target sentuh minimal `40px–44px`.

- **Interactive Feedback & Motion**:
  - Transisi antar tab dan kartu menggunakan properti compositor (`opacity`, `transform`) berdurasi `<= 200ms` dengan kepatuhan `prefers-reduced-motion`.
  - Kondisi *loading* menampilkan *skeleton grid* berdimensi identik agar tata letak tidak meloncat (*layout shift*).
  - Kondisi *error* koneksi/query menampilkan pesan yang jelas dengan tombol *Muat Ulang*, dan *empty state* terfilter selalu menyediakan tombol satu-klik *Bersihkan Filter*.

---

### 3. Key Product Decisions & Trade-Offs

- **Decision 1: Server-Side Pagination + Sinkronisasi Filter Status Baca**
  - *Chosen Approach*: Query utama Discover dijalankan langsung di Supabase menggunakan `.range(from, to)` dan `count: 'exact'` untuk halaman berukuran **12 buku** di desktop (dan **4 buku** di mobile/tablet), termasuk filter *Kategori*, *Bahasa*, *Kelas DDC Utama*, serta pengurutan kolom database (`created_at`, `title`, `publication_year`, `ddc_number`). Ketika filter *Status Baca* aktif (`unread`, `in_progress`, `completed`), ID buku yang sudah memiliki progres diambil dari peta progres terhidrasi pengguna (`readingProgressMap`) lalu diteruskan ke query Supabase (`.in('id', ids)` atau `.not('id', 'in', ...)`).
  - *Why*: Menjaga query tetap terpaginasi di database (tidak pernah memuat seluruh katalog sekaligus ke memori browser saat koleksi mencapai ratusan/ribuan buku) sekaligus memastikan jumlah halaman dan hitungan total buku tetap akurat 100%.
  - *Alternatives Considered*: Mengambil 500–1000 buku ke client lalu memfilter/memaginasi di browser ditolak karena melanggar prinsip *server-side pagination* dan membebani bandwidth pada kuota gratis.

- **Decision 2: Cakupan Filter Bahasa & Kelas DDC Utama**
  - *Chosen Approach*: Kelas DDC Utama menggunakan 10 kelas standar Dewey (`000`–`900`, termasuk pengelompokan notasi Islam Indonesia `2X...` ke rumpun `200 - Agama`). Opsi *Bahasa* diturunkan secara dinamis dari daftar nilai bahasa buku terbit yang tersedia di katalog (plus normalisasi label rapi seperti *Indonesia*, *Arab*, *Inggris*), sehingga tidak muncul opsi bahasa kosong yang selalu menghasilkan 0 hasil.
  - *Why*: Menghindari kebingungan pemustaka saat memilih filter bahasa yang kebetulan belum memiliki koleksi, sekaligus kompatibel penuh dengan aturan DDC perpustakaan Indonesia.
  - *Alternatives Considered*: *Hardcode* daftar 15 bahasa tetap ditolak karena rawan menampilkan pilihan kosong.

- **Decision 3: Definisi Status Baca Konsisten antara Strip, Discover, dan My Library**
  - *Chosen Approach*: Memusatkan logika klasifikasi status baca ke fungsi helper murni tunggal:
    - **Belum Dibaca (`unread`)**: Tidak ada catatan progres, atau progres `<= 1` halaman dengan `progressPercent < 1` dan `isCompleted !== true`.
    - **Sedang Dibaca (`in_progress`)**: Sudah dibuka/dibaca (`page >= 1` dengan catatan progres aktif) dan belum selesai (`!isCompleted` dan `progressPercent < 100`).
    - **Selesai (`completed`)**: `isCompleted === true` atau `progressPercent >= 100`.
  - *Why*: Satu sumber kebenaran memastikan angka pada *My Library*, filter *Discover*, dan strip *Lanjutkan Membaca* selalu konsisten serta mudah diuji dengan unit test.
  - *Alternatives Considered*: Logika kondisi terpisah di setiap komponen ditolak karena rentan tidak sinkron (mis. kasus buku 1 halaman atau buku yang baru selesai 100%).

- **Decision 4: Strip Lanjutkan Membaca Terintegrasi Data Nyata**
  - *Chosen Approach*: Sumber buku untuk strip di puncak Discover mengambil data dari progres aktif pengguna yang dicocokkan dengan metadata buku berstatus `published` (mengambil hingga 4 buku terbaru berstatus `in_progress`), tanpa menambah tabel atau panggilan AI baru.
  - *Why*: Memanfaatkan mekanisme `readingProgressService` lintas perangkat yang sudah tersinkron dengan tabel `my_library` dan `reading_sessions`.

---

### 4. Technical Architecture & Data Strategy *(Technical Reference)*

- **Architecture & Component Diagram**:

```text
┌─────────────────────────────────────────────────────────────────────────┐
│                          Supabase PostgreSQL                            │
│  ┌──────────────────────┐    ┌───────────────────────────────────────┐  │
│  │        books         │    │  my_library & reading_sessions (RLS)  │  │
│  │ (published catalog,  │    │  (personal collection + last page +   │  │
│  │  ddc_number, lang)   │    │   reading progress hydration)         │  │
│  └──────────┬───────────┘    └───────────────────┬───────────────────┘  │
└─────────────┼────────────────────────────────────┼──────────────────────┘
              │ Query terpaginasi (12 / 4)         │ Sync progres & koleksi
              ▼                                    ▼
┌─────────────────────────────┐      ┌────────────────────────────────────┐
│      Catalog Data Layer     │      │    Reading Progress & Helper       │
│ - Filter: category, lang,   │      │ - Klasifikasi status baca          │
│   ddcMainClass, id set      │      │   (unread / in_progress / completed│
│ - Sort: newest, title,      │      │ - Ekstraksi daftar bahasa unik     │
│   year, ddc_number          │      │ - Filter 4 buku Lanjutkan Membaca  │
└─────────────┬───────────────┘      └─────────────────┬──────────────────┘
              │                                        │
              └───────────────────┬────────────────────┘
                                  ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                        Member Workspace Shell                           │
│                                                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │ Discover View                                                     │  │
│  │  ├── Search Bar + Category + Language + DDC Class + Read Status   │  │
│  │  │   + Sort Selector + Conditional Reset Button                   │  │
│  │  ├── Continue Reading Strip (Max 4 active, hidden when filtered)  │  │
│  │  ├── Responsive Book Grid:                                        │  │
│  │  │     • Desktop (>= 1024px): 12 items/page (3x4) + Numbered Pager│  │
│  │  │     • Mobile/Tablet (< 1024px): 4 items/page (2x2) + Pager     │  │
│  │  └── Loading Skeleton / Filtered Empty State / Error Recovery     │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │ My Library View                                                   │  │
│  │  ├── Status Filter Tabs: Semua | Belum Dibaca | Sedang | Selesai  │  │
│  │  ├── 3D Personal Bookshelf (receives filtered library books)      │  │
│  │  └── Filtered Empty State (reset back to "Semua")                 │  │
│  └───────────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────────┘
```

- **Data Model & State**:
  - Tidak memerlukan perubahan skema database atau file SQL migration baru karena seluruh kolom filter (`language`, `ddc_number`, `publication_year`, `title`, `created_at`, `status`) sudah tersedia pada tabel `books` dengan indeks dan RLS existing.
  - State baru pada area *Discover*:
    - `selectedLanguage` (`'all' | string`)
    - `selectedDdcClass` (`'all' | '0' | ... | '9'`)
    - `selectedReadStatus` (`'all' | 'unread' | 'in_progress' | 'completed'`)
    - `sortBy` (`'newest' | 'title_asc' | 'title_desc' | 'year_desc' | 'year_asc' | 'ddc_asc'`)
    - `totalDiscoverCount` (jumlah total buku hasil query server-side untuk perhitungan halaman akurat)
    - `isDesktopViewport` (`>= 1024px` untuk menentukan ukuran halaman `12` vs `4`, mereset ke halaman `1` secara aman apabila total halaman berubah)
  - State baru pada area *My Library*:
    - `libraryReadStatusFilter` (`'all' | 'unread' | 'in_progress' | 'completed'`)

- **Interactive Component & State Mapping**:
  - Perubahan pada salah satu input filter, pencarian, atau pengurutan di *Discover* otomatis mereset nomor halaman aktif ke `1` dan memicu query ulang terpaginasi (`pageSize = 12` di desktop, `pageSize = 4` di mobile/tablet).
  - Klik nomor halaman / `Sebelumnya` / `Selanjutnya` di pagination desktop memperbarui `discoverPage`, memuat halaman target dari Supabase (plus batch *signed URL* sampul untuk buku di halaman tersebut), dan menggulirkan kontainer utama ke puncak *Discover*.
  - Klik buku di **Strip Lanjutkan Membaca** langsung memanggil handler buka PDF Reader pada halaman terakhir (`startPage = progress.page`), sedangkan mengetuk tombol info membuka modal detail buku.
  - Perubahan tab pada **My Library** memfilter `displayedLib` menggunakan fungsi klasifikasi status baca murni dan memperbarui daftar buku yang dikirim ke Rak 3D secara reaktif setiap kali progres baca bertambah di PDF Reader.
  - Cakupan pengujian unit ditambahkan untuk: helper klasifikasi status baca, pemfilteran *My Library*, pembentukan rentang notasi DDC (`000`–`999` + `2X`), penyusunan daftar buku *Lanjutkan Membaca* (maks 4 & terurut terbaru), serta kalkulasi pagination `pageSize = 12`.
