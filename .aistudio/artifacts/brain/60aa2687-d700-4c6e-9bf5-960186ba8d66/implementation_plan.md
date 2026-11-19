# Rencana Implementasi Mobile Android Native (Tauri v2 Mobile) — Maktabah Elektronik

Menghadirkan aplikasi **Android Native (`.apk`)** untuk **Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`)** menggunakan satu stack **Tauri v2 + React** yang sama dengan versi Desktop dan Web (Vercel), lengkap dengan Brankas PDF Terenkripsi AES-256-GCM di penyimpanan internal Android, pengalaman baca layar sentuh 1 halaman dengan gestur swipe, Bottom Tab Bar ergonomis, serta pipeline build APK gratis via GitHub Actions Releases.

---

## Tinjauan Pengguna & Keputusan Kritis

> [!IMPORTANT]
> Seluruh arah utama Mobile telah dikonfirmasi pada tahap wawancara dan menjadi acuan wajib implementasi. Proyek tetap 100% berbasis **Supabase Free + GitHub Actions Free + Vercel Hobby** tanpa layanan berbayar dan tanpa Firebase.

- **Target OS (Terkonfirmasi)**: **Android APK gratis via GitHub Actions** (mendukung Android 7.0+ / API 24 ke atas, arsitektur `aarch64` & `armv7`).
- **Teknologi Mobile (Terkonfirmasi)**: **Tauri v2 Mobile** — berbagi satu inti Rust & frontend React yang sama dengan aplikasi Desktop yang sudah berjalan.
- **Peningkatan UX Mobile (Terkonfirmasi)**: **PDF Reader 1 halaman sebagai default di HP + gestur swipe pindah halaman + Bottom Tab Bar ergonomis** di area jangkauan ibu jari (*thumb zone*).
- **Distribusi Installer (Terkonfirmasi)**: **Unduh file `.apk` gratis melalui GitHub Releases** (tanpa biaya pendaftaran Google Play Store).
- **Keputusan Default yang Direkomendasikan (Penandatanganan APK)**:
  - Workflow GitHub Actions mendukung **Signed Release APK** (jika pemilik proyek menambahkan *free self-signed keystore* di GitHub Secrets) dan otomatis menyediakan fallback **Universal Installable APK** (signed debug/test key) bila keystore belum disiapkan, sehingga build pertama langsung bisa diunduh dan dipasang di HP Android tanpa hambatan.

> [!NOTE]
> Karena APK didistribusikan langsung lewat GitHub Releases (bukan Google Play Store), saat pemasangan pertama kali Android akan meminta izin standar *"Install unknown apps"* dari browser/File Manager. Ini perilaku normal Android untuk instalasi APK langsung.

---

## 1. Gambaran Umum & Konsep Inti

- **Apa yang Dibangun**:
  - Aplikasi Android Native Maktabah Elektronik yang menyimpan seluruh PDF terenkripsi AES-256-GCM langsung ke direktori privat aplikasi Android (`AppLocalData`), sehingga pemustaka dapat membaca koleksi secara **offline penuh** dengan **0 KB Supabase Egress** pada pembacaan ulang.
  - Antarmuka khusus layar sentuh smartphone (360px–430px) tanpa mengubah atau menyempitkan pengalaman Desktop (1440px) maupun Web Vercel.
- **Target Pengguna & Konteks Penggunaan**:
  - **Pemustaka (`member`)** yang membaca kitab/naskah di perjalanan, kampus, masjid, atau area sinyal lemah menggunakan HP Android satu tangan.
  - **Pustakawan (`librarian`)** yang memantau dashboard, aktivitas, dan katalog secara cepat dari perangkat mobile.
- **Nilai Utama**:
  - Memangkas konsumsi kuota **Supabase Egress** dari pengguna HP (yang biasanya paling sering membuka ulang buku & terkena pembersihan cache browser mobile).
  - Memberikan rasa aplikasi native sejati: navigasi ibu jari di bawah, baca 1 halaman yang tajam & responsif, dukungan tombol *Back* Android, dan sinkronisasi otomatis progres baca serta bookmark ketika internet tersambung kembali.

---

## 2. Pengalaman Pengguna (UX) & Desain Visual Mobile

### Alur Pengguna Utama di Android
1. **Peluncuran & Gate Autentikasi Privat**:
   - Aplikasi terbuka penuh (*edge-to-edge* aman terhadap notch/status bar) menuju Halaman Selamat Datang / Login. Katalog tetap terkunci 3 lapis hingga sesi Supabase valid.
2. **Navigasi Satu Tangan via Bottom Tab Bar**:
   - Setelah masuk sebagai Pemustaka, pengguna langsung menavigasi 5 tujuan utama di area jangkauan ibu jari bagian bawah: **Beranda (Dashboard)**, **Jelajah (Discover)**, **Kategori**, **Koleksi (My Library)**, dan **Pengaturan**. Akses **Favorit** dan **Keluar** tetap mudah dijangkau dari drawer/header ringkas tanpa menambah menu di luar PRD.
   - Pustakawan tetap mendapatkan navigasi mobile ringkas untuk **Dashboard**, **Buku**, **Kategori**, **Pemustaka**, serta drawer untuk **DDC**, **Aktivitas**, dan **Pengaturan**.
3. **Membaca Naskah di HP (1 Halaman + Gestur Sentuh)**:
   - Saat membuka buku di viewport mobile (`< 768px`), **PDF Reader otomatis masuk ke mode 1 halaman (`single`)** yang memaksimalkan lebar layar HP — pengguna tetap bisa beralih ke mode Standar jika diinginkan.
   - **Swipe kiri/kanan** pada kanvas untuk berpindah halaman berikutnya/sebelumnya secara mulus, disertai **pinch-to-zoom** dan **double-tap zoom** (tanpa memicu pindah halaman tidak sengaja saat sedang zoom).
   - **Tap sekali di area tengah** men-toggle bar alat atas/bawah (*immersive reading mode*) agar layar baca lapang tanpa gangguan.
   - Buku otomatis tersimpan terenkripsi ke Brankas Lokal pada pembukaan pertama, atau dapat diunduh lebih dulu lewat tombol **"Simpan Offline"** di Detail Buku.
4. **Tombol Back Android yang Natural**:
   - Menekan tombol *Back* fisik/gestur Android menutup lapisan aktif secara berurutan (Panel Navigasi Pembaca → Modal Sitasi/Kartu → PDF Reader → Detail Buku → Drawer Menu) dan tidak langsung menutup paksa aplikasi secara tiba-tiba.
5. **Mode Offline & Sinkronisasi Otomatis**:
   - Saat sinyal hilang atau Airplane Mode aktif, aplikasi menampilkan katalog naskah tersimpan di Brankas Lokal (dalam masa tenggang 7 hari). Progres halaman, durasi baca, dan bookmark yang diubah saat offline otomatis masuk antrean dan tersinkron ke Supabase begitu terhubung internet.

### Identitas Visual & Ergonomi Layar Sentuh
- **Arah Estetika**: Tenang, berwibawa, bersih, dan hangat — meneruskan identitas **Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`)** tanpa perubahan merek atau ornamen berlebihan.
- **Palet Warna (60-30-10)**:
  - **60% Kanvas Netral**: Putih gading/krem hangat (`#FAF7F0`) pada mode terang, cokelat hangat pada mode sepia, dan hijau-hitam gelap (`#071B12`) pada mode gelap.
  - **30% Permukaan Struktural**: Kartu bersih (`#FFFFFF` / permukaan gelap lembut) dengan garis pemisah tipis (*hairline border*) dan elevasi tunggal.
  - **10% Aksen Aksi**: Hijau tua zamrud (`#166554` / `#0D3222`) dan aksen emas/toska halus (`#2EAF90` / `#C8A04A`) khusus pada tab aktif, tombol aksi utama, dan indikator progres.
- **Tipografi & Hierarki**:
  - Mempertahankan pasangan huruf proyek: **Amiri** (logo & aksen Arab/serif editorial) dan **Plus Jakarta Sans** (antarmuka & bacaan modern), dengan angka tabular (`tabular-nums`) untuk nomor halaman, kuota MB/GB, dan statistik.
  - Metadata kartu buku tampil bersih tanpa tumpukan kapsul/pill berlebihan (*zero-pill discipline*).
- **Standar Ergonomi & Tata Letak Mobile**:
  - **Target Sentuh Minimum**: Seluruh tombol tab, kontrol pembaca, dan baris daftar memiliki bidang sentuh minimal **$44 \times 44\text{px}$** ($48\text{px}$ untuk CTA utama).
  - **Batas Tinggi Elemen Tetap ($\le 15\%$ Viewport)**: Gabungan top bar ringkas (`52px`) dan Bottom Tab Bar (`60px` + `env(safe-area-inset-bottom)`) dijaga ramping agar minimal **85% layar** terbuka untuk katalog dan halaman buku.
  - **Safe-Area Insets**: Dukungan `viewport-fit=cover` serta padding otomatis untuk poni kamera (*notch*) dan bilah gestur bawah Android modern.
  - **Umpan Balik Interaksi ($\le 200\text{ms}$)**: Transisi aktif tab, swipe halaman, indikator progres unduhan offline, serta status *loading*, *empty*, *error*, dan *sync* yang jelas tanpa popup mengganggu.

---

## 3. Keputusan Produk & Trade-Off Utama

- **Keputusan 1: Tauri v2 Mobile (Satu Inti Rust dengan Desktop) vs Capacitor**
  - *Pendekatan Terpilih*: Memperluas proyek Tauri v2 yang sudah ada agar membangun **Desktop (Windows/macOS/Linux)** sekaligus **Android (`.apk`)** dari satu inti Rust.
  - *Alasan*: 7 command Rust Brankas PDF Terenkripsi AES-256-GCM (`AppLocalData`), validasi anti path-traversal, dan handler deep-link `maktabah://auth-callback` langsung dapat dipakai ulang di Android tanpa menulis ulang plugin Java/Kotlin dari nol.
  - *Alternatif yang Ditinggalkan*: Capacitor memerlukan proyek Android terpisah dengan konfigurasi Gradle/plugin JS terpisah dan pemeliharaan dua jembatan native berbeda.

- **Keputusan 2: Penyimpanan Internal Privat Aplikasi Android (`AppLocalData`)**
  - *Pendekatan Terpilih*: Menyimpan berkas `.mkb` terenkripsi dan kunci AES-256-GCM di direktori internal privat aplikasi Android.
  - *Alasan*: Tidak memerlukan permintaan izin penyimpanan eksternal yang ketat di Android 13–15, tidak terlihat di galeri/File Manager publik, dan otomatis bersih saat aplikasi di-uninstall atau pengguna melakukan Logout manual.
  - *Alternatif yang Ditinggalkan*: Folder `Downloads` / penyimpanan publik berisiko membocorkan naskah privat di luar kendali aplikasi.

- **Keputusan 3: Mode Baca Default 1 Halaman (`single`) di Smartphone + Immersive Tap**
  - *Pendekatan Terpilih*: Pada layar `< 768px`, pembaca PDF otomatis menggunakan mode 1 halaman dengan gestur swipe kiri/kanan dan toggle toolbar saat mengetuk tengah layar, sementara tablet/desktop tetap mempertahankan Flipbook 2 halaman.
  - *Alasan*: Spread 2 halaman di layar HP sempit membuat teks terlalu kecil dan memaksa zoom terus-menerus; mode 1 halaman jauh lebih nyaman dibaca sekaligus lebih hemat RAM WebView Android.

- **Keputusan 4: Kuota Default Brankas Mobile `500 MB` (Tetap Dapat Diubah Hingga `5 GB`)**
  - *Pendekatan Terpilih*: Pada perangkat Android/mobile baru, default kuota Brankas Lokal ditetapkan `500 MB` (bukan `1 GB` seperti Desktop), tetap dapat diubah bebas oleh pemustaka di Pengaturan (`500 MB / 1 GB / 2 GB / 5 GB`) dengan pembersihan LRU otomatis.
  - *Alasan*: Ruang penyimpanan internal HP cenderung lebih terbatas dibanding laptop; default `500 MB` cukup menampung puluhan buku terenkripsi tanpa membuat penyimpanan HP cepat penuh.

- **Keputusan 5: Workflow GitHub Actions Terpisah untuk Android APK**
  - *Pendekatan Terpilih*: Memisahkan workflow build **Android APK** dari workflow **Desktop Installers**.
  - *Alasan*: Build Android membutuhkan Android SDK, NDK, Java JDK 17, dan Rust Android targets (`aarch64-linux-android`, `armv7-linux-androideabi`). Pemisahan ini membuat build Desktop tetap cepat (~10 menit) dan memungkinkan rilis atau perbaikan Android secara independen kapan saja (tetap 100% gratis di kuota GitHub Actions).

---

## 4. Arsitektur Teknis & Strategi Data *(Referensi Teknis)*

### Diagram Arsitektur Hybrid 3-Platform (Web + Desktop + Android)

```
┌────────────────────────────────────────────────────────────────────────────┐
│                   ONE REACT + TYPESCRIPT + TAILWIND UI                     │
│  ┌─────────────────────┐  ┌─────────────────────┐  ┌────────────────────┐  │
│  │ MemberShell Mobile  │  │  PdfReaderModal     │  │ Settings & Vault   │  │
│  │ • Bottom Tab Bar    │  │  • Default 1-Page   │  │ • Quota 500MB–5GB  │  │
│  │ • Android Back Hook │  │  • Swipe & Pinch    │  │ • Platform Badge   │  │
│  │ • Offline Catalog   │  │  • Immersive Toggle │  │ • Sync Queue Panel │  │
│  └──────────┬──────────┘  └──────────┬──────────┘  └─────────┬──────────┘  │
└─────────────┼────────────────────────┼───────────────────────┼─────────────┘
              └────────────────────────┼───────────────────────┘
                                       ▼
              ┌────────────────────────────────────────────────┐
              │       Platform Bridge & Encrypted Vault        │
              │  • Runtime Detect: Android / Desktop / Web     │
              │  • AES-256-GCM Encrypt & Decrypt in RAM        │
              │  • LRU Quota Manager & 7-Day Grace Window      │
              │  • Offline Sync Queue (Progress/Session/Mark)  │
              └──────────┬─────────────────────────┬───────────┘
                         │                         │
         ┌───────────────▼──────────────┐   ┌──────▼────────────────────────┐
         │   Tauri v2 Native Core       │   │   Web Browser (Vercel PWA)    │
         │   (Desktop & Android APK)    │   │   • IndexedDB Encrypted Store │
         │   • Rust Vault Commands      │   │   • Service Worker Shell      │
         │   • Android AppLocalData FS  │   └──────────────┬────────────────┘
         │   • Deep-Link Intent Filter  │                  │
         │     (maktabah://auth-callback│                  │
         └───────────────┬──────────────┘                  │
                         └────────────────┬────────────────┘
                                          ▼
              ┌────────────────────────────────────────────────┐
              │           SUPABASE (SINGLE BACKEND)            │
              │  • Auth + RLS + Single-Device Session Guard    │
              │  • PostgreSQL (books, my_library, bookmarks,   │
              │    reading_sessions, profiles, ddc, activity)  │
              │  • 3 Private Buckets (ebooks-private, covers,  │
              │    avatars) — Accessed via Short Signed URLs   │
              └────────────────────────────────────────────────┘
```

### Model Data & State Mobile
- **Deteksi Platform & Identitas Runtime**:
  - Memperluas tipe runtime menjadi tiga status jelas: `android_tauri`, `desktop_tauri`, dan `web`, sehingga UI Pengaturan, kuota default brankas (`500 MB` di Android vs `1 GB` di Desktop/Web), dan perilaku navigasi otomatis menyesuaikan perangkat tanpa konfigurasi manual pengguna.
- **State Navigasi & History Stack Mobile**:
  - Setiap modal/layer aktif (`PdfReaderModal`, `BookDetailModal`, `ReaderNavigationDrawer`, `CitationModal`, `MemberCardModal`, mobile drawer) terdaftar pada penangan *history/back stack* terpusat sehingga tombol Back Android selalu menutup lapisan paling atas terlebih dahulu.
- **Siklus Keamanan Brankas di Android**:
  - Sama ketat dengan Desktop: Auto-Lock 2 menit mempertahankan berkas terenkripsi di `AppLocalData` agar tidak mengunduh ulang; Logout manual, ganti akun, atau deteksi penyusupan perangkat langsung memanggil command Rust untuk memusnahkan seluruh berkas `.mkb`, manifest, antrean offline, dan kunci AES-256-GCM.

### Pemetaan Interaksi Komponen & State
- **Bottom Tab Bar (`MemberShell` Mobile `< 1024px`)**:
  - Mengubah `activeMenu` secara instan (`dashboard`, `discover`, `categories`, `library`, `settings`), otomatis menggulir konten ke atas, menyisakan ruang aman bawah (`pb-20` + safe-area) agar kartu terakhir tidak pernah tertutup tab bar, serta menampilkan lencana jumlah buku tersimpan/offline secara tenang tanpa dot berkedip dekoratif.
- **PDF Reader Mobile (`PdfReaderModal`)**:
  - Mendeteksi viewport mobile saat mount dan memilih `viewMode = 'single'` secara otomatis.
  - Gestur *touch swipe* horizontal (ambang jarak + sudut dominan horizontal, nonaktif saat `textZoom > 1` agar *panning* saat zoom tetap mulus) langsung memicu pindah halaman berikutnya/sebelumnya.
  - Tap ringan pada area baca men-toggle visibilitas bar kontrol atas/bawah (*immersive mode*) dengan transisi cepat ($\le 200\text{ms}$).
- **Pipeline Build Android APK Gratis (GitHub Actions)**:
  - Menyiapkan workflow khusus **Build Android APK (Tauri v2 Mobile)** (`workflow_dispatch` dan tag `android-v*`) yang secara otomatis:
    1. Menyiapkan Node.js 22, Java JDK 17, Android SDK & NDK, serta target Rust Android (`aarch64-linux-android` & `armv7-linux-androideabi`).
    2. Menginstal dependensi frontend (`--legacy-peer-deps`) dan `@tauri-apps/cli@^2`.
    3. Menjalankan inisialisasi Android Tauri (`npx tauri android init --ci`), menanamkan ikon resmi Maktabah Elektronik, dan memastikan `intent-filter` deep-link `maktabah://auth-callback` terpasang.
    4. Mem-build APK rilis (`npx tauri android build --apk`) dengan dukungan signing keystore opsional dari GitHub Secrets (`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`) atau fallback APK siap pasang bila keystore belum diisi.
    5. Mengunggah file `.apk` final ke **GitHub Releases (Draft)** untuk langsung diunduh ke HP Android secara gratis.

### Ringkasan Rencana Verifikasi
- **Otomatis (Lokal)**: Build produksi Vite (`compile_applet`), pemeriksaan tipe TypeScript (`lint_applet`), dan seluruh unit test (`npm test`) termasuk pengujian baru untuk deteksi platform `android_tauri`, kuota default mobile `500 MB`, logika gestur swipe pembaca mobile, serta penangan prioritas tombol Back.
- **CI & Perangkat Nyata (Setelah Push ke GitHub)**: Eksekusi workflow **Build Android APK (Tauri v2 Mobile)** di GitHub Actions dan pengujian pemasangan file `.apk` langsung di HP Android (login, Simpan Offline, baca 1 halaman + swipe saat Airplane Mode, bookmark offline, lalu sinkronisasi ulang saat online).
