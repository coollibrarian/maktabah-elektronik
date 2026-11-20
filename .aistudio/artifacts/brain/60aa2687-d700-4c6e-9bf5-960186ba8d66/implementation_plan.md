# Rencana Pembaruan Maktabah Elektronik v3.0 (Mobile UX, Navigasi Pembaca & Stabilitas Sesi)

Pembaruan **Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`) v3.0** menyempurnakan pengalaman layar sentuh di Android Native & Web Mobile secara menyeluruh: memperbaiki form pemulihan kata sandi dari email, menuntaskan bug penutupan buku pada laci navigasi naskah, merapikan header serta navigasi bawah Pemustaka & Pustakawan tanpa menu hamburger, menghaluskan animasi sentuh bebas lag, memastikan rak kategori mengisi layar mobile secara proporsional, menyatukan terjemahan penuh Bahasa Indonesia & Inggris, serta menghilangkan kedipan ke halaman login saat refresh halaman.

---

## Tinjauan Pengguna & Keputusan Kritis

> [!IMPORTANT]
> Seluruh keputusan tata letak mobile dan perilaku sesi pada rilis v3.0 telah dikonfirmasi oleh pemilik proyek dan menjadi acuan wajib implementasi tanpa mengubah arsitektur tunggal **Supabase** (`Auth`, `PostgreSQL + RLS`, `Storage`), tanpa Firebase, serta tetap menjaga 2 role (`member`, `librarian`) dan 100% layanan tier gratis.

- **Akses DDC Management & Activity History di Mobile Pustakawan (Terkonfirmasi)**: Karena menu hamburger mobile dihapus dan tombol bawah ke-5 diubah menjadi **Pengaturan / Settings**, akses cepat menuju **Manajemen DDC** dan **Riwayat Aktivitas** ditempatkan sebagai **kartu pintasan khusus di halaman Beranda Pustakawan (`DashboardOverview`)**.
- **Pengatur Tema di Header Mobile Pemustaka (Terkonfirmasi)**: Di sisi kanan header mobile (di samping ikon Suka / Favourites), pengaturan mode **Terang — Sepia (Coklat) — Gelap** menggunakan **1 tombol siklus ganti mode sekali ketuk** agar header tetap ringkas dan lapang.
- **Penempatan Tombol Keluar / Logout di Mobile (Terkonfirmasi)**: Karena drawer menu hamburger ditiadakan di mobile baik untuk Pemustaka maupun Pustakawan, tombol **Keluar / Logout** ditempatkan secara jelas dan aman di dalam halaman **Pengaturan (`SettingsView`)**.
- **Perilaku Refresh Halaman pada Sesi Aktif (Terkonfirmasi)**: Saat pengguna me-refresh halaman (F5, tarik layar WebView, atau klik logo), **sesi tetap bertahan di dashboard tanpa berkedip ke halaman Login**, sementara penutupan tab/aplikasi, batas idle tab **2 menit**, atau tombol **Keluar** tetap mengunci sesi ke gerbang autentikasi.

---

## 1. Gambaran Umum & Konsep Inti

- **Apa yang Diperbaiki & Ditingkatkan pada v3.0**:
  1. **Alur Pemulihan Kata Sandi Email yang Andal**: Memastikan tautan pemulihan kata sandi yang diklik dari email (baik di Web Vercel maupun diarahkan ke Desktop/Android Tauri) langsung membuka **Form Atur Kata Sandi Baru** tanpa tergelincir masuk ke dashboard atau tertolak oleh pengecekan sesi tab.
  2. **Stabilitas Laci Navigasi Pembaca PDF (`Daftar Isi`, `Cari Naskah`, `Bookmark`)**: Memperbaiki bug di mana menekan tombol tutup `(X)` atau mengetuk hasil pencarian kata pada mode mobile justru menutup total pembaca PDF dan melempar pengguna kembali ke beranda.
  3. **Header Mobile Ringkas Bebas Hamburger (`MemberShell` & `LibrarianShell`)**: Menghilangkan tombol hamburger yang redundan karena navigasi utama sudah berada di bilah tab bawah (*bottom tab bar*).
  4. **Pustakawan Mobile Bottom Bar Terlokalisasi**: Mempertahankan `Beranda, Buku, Kategori, Anggota` dan mengubah tombol ke-5 `Lainnya` menjadi **`Pengaturan` / `Settings`** yang mengikuti bahasa pilihan pengguna.
  5. **Animasi & Respons Sentuh Halus (60fps)**: Menghilangkan delay/patah-patah saat mengetuk kartu, tombol, maupun berpindah tab di smartphone dengan membatasi efek khusus pointer mouse desktop agar tidak memicu reflow paksa atau transisi non-kompositor di layar sentuh.
  6. **Rak Kategori Mobile Responsif Penuh**: Menyesuaikan tinggi dan fleksibilitas rak folder 3D di mobile agar memenuhi area layar secara proporsional di berbagai rasio HP (kecil hingga tinggi) tanpa menyisakan ruang kosong besar di bawahnya dan tanpa bertabrakan dengan bilah bawah.
  7. **Audit Total Terjemahan ID / EN**: Memastikan 100% menu, header, tab bawah, tombol aksi, form autentikasi, pembaca PDF, laci navigasi, hingga modal pustakawan berubah sempurna mengikuti bahasa Indonesia atau Inggris.
  8. **Refresh Halaman Mulus Tanpa Kedipan Login**: Menjaga kontinuitas dashboard ketika browser atau WebView di-refresh.

- **Target Pengguna & Nilai Utama**:
  - **Pemustaka (`member`)** mendapatkan pengalaman membaca yang mulus, pencarian kata dalam naskah yang langsung melompat ke halaman target tanpa keluar buku, header super bersih, dan respons sentuhan instan seperti aplikasi native.
  - **Pustakawan (`librarian`)** memperoleh navigasi mobile yang rapi dengan akses langsung ke `Pengaturan`, pintasan cepat `DDC` dan `Aktivitas` dari Beranda, serta konsistensi bahasa di seluruh layar administrasi.

---

## 2. Pengalaman Pengguna (UX) & Desain Visual

### Alur Pengguna Utama v3.0
1. **Alur Lupa & Perbaikan Kata Sandi dari Email**:
   - Pengguna meminta pemulihan kata sandi di halaman *Forgot Password* (`AuthCardLayout` → `ForgotPasswordForm`).
   - Saat pengguna mengetuk tautan pemulihan dari inbox email (mendukung implicit hash `#type=recovery`, PKCE `?code=...` dengan penanda recovery yang terjaga, maupun deep-link native `maktabah://auth-callback`), sistem langsung mengenali status pemulihan (*recovery mode*) dan menampilkan **Form Perbaikan Kata Sandi Baru** (`ResetPasswordForm`) lengkap dengan input kata sandi baru, konfirmasi kata sandi, toggle lihat/sembunyikan sandi, validasi kekuatan sandi minimal 8 karakter, serta umpan balik error jika tautan sudah kedaluwarsa.
   - Setelah kata sandi baru berhasil disimpan ke Supabase Auth, sistem membersihkan mode pemulihan secara aman dan mengarahkan pengguna kembali masuk atau langsung terautentikasi sesuai gerbang keamanan perangkat tunggal.

2. **Alur Laci Navigasi Pembaca PDF di Mobile (`PdfReaderModal` & `ReaderNavigationDrawer`)**:
   - Saat membaca buku lalu membuka laci **Daftar Isi / Cari Naskah / Bookmark**:
     - Mengetuk tombol **`(X)`** hanya menutup laci navigasi (`navDrawerOpen = false`) dan pengguna tetap bertahan pada halaman PDF yang sedang dibaca.
     - Mengetuk salah satu **hasil pencarian kata**, **item Daftar Isi**, atau **Bookmark** langsung memindahkan kanvas PDF ke nomor halaman tujuan (dan menyoroti kata kunci bila tersedia), menutup laci secara halus di mobile agar halaman langsung terlihat penuh, dan **sama sekali tidak keluar dari buku**.
     - Menekan tombol *Back* fisik Android menutup laci terlebih dahulu; menekan *Back* sekali lagi saat laci sudah tertutup barulah menutup `PdfReaderModal`.

3. **Desain Ulang Header & Bottom Bar Mobile**:
   - **Header Mobile Pemustaka** (`< 768px`, tinggi ringkas `56px` + `pt-safe`):
     - **Kiri**: Logo kaligrafi Arab resmi `مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ` (tap untuk memuat ulang halaman).
     - **Kanan**: Hanya **2 tombol ergonomi sentuh** ($\ge 40 \times 40\text{px}$): tombol **Suka / Favourites** (ikon hati, menyala hijau zamrud saat berada di menu Favorit) dan **1 tombol siklus tema** (*Terang / Sepia / Gelap*) sekali ketuk dengan ikon jelas serta *tooltip/aria-label* terlokalisasi. Tombol hamburger dan drawer samping mobile dihapus.
   - **Header & Bottom Bar Mobile Pustakawan** (`< 768px`):
     - **Header Atas**: Tombol hamburger kanan atas dihapus; menyisakan Logo Arab di kiri dan pengatur mode tema ringkas di kanan.
     - **Bottom Tab Bar (5 Kolom Seimbang, Tinggi `56px` + `pb-safe`)**: **`Beranda` (`Home`)**, **`Buku` (`Books`)**, **`Kategori` (`Categories`)**, **`Anggota` (`Members`)**, dan **`Pengaturan` (`Settings`)** yang labelnya otomatis mengikuti kamus Bahasa Indonesia / Inggris.
     - **Pintasan di Beranda Pustakawan (`DashboardOverview`)**: Di bawah kartu statistik ringkas (atau di bagian kartu pintasan mobile), Pustakawan dapat mengetuk kartu pintasan **Klasifikasi DDC** dan **Riwayat Aktivitas** untuk langsung berpindah ke halaman masing-masing dengan 1 ketukan.
   - **Tombol Keluar (`Logout`) di Halaman Pengaturan (`SettingsView`)**:
     - Baik Pemustaka maupun Pustakawan memiliki kartu/tombol **Keluar dari Akun (`Logout`)** berdesain tegas dan aman di tab Keamanan / bagian bawah Pengaturan agar tetap dapat keluar dari sesi secara sadar kapan saja (memicu pencabutan kunci sesi perangkat, pembersihan brankas privat, dan kembali ke Halaman Selamat Datang).

4. **Rak Kategori Mobile yang Memenuhi Layar Secara Proporsional**:
   - Di halaman **Kategori** mobile Pemustaka, kontainer rak arsip 3D mengadopsi tata letak fleksibel tinggi penuh yang menghitung ruang tersedia di antara header atas, judul halaman, dan bilah tab bawah (`100dvh` dikurangi chrome tetap dan *safe-area*).
   - Jumlah tingkat/tinggi baris rak menyesuaikan ruang vertikal sehingga bagian kayu rak terlihat hampir memenuhi tinggi layar HP secara elegan pada layar kecil (360×640), standar (390×844), maupun layar panjang (430×932), tanpa terpotong tab bawah dan tanpa menyisakan area kosong berlebih di bawah rak.

5. **Refresh Halaman Mulus Tanpa Kedipan ke Login**:
   - Ketika halaman di-refresh (`F5` / tarik muat ulang), browser mempertahankan sesi tab aktif (`sessionStorage`) dan menunda keputusan tampilan di belakang layar splash/pemeriksaan sesi sampai validasi Supabase selesai. Pengguna langsung kembali melihat shell dashboard atau katalog tempat ia berada, tanpa sempat melihat kedipan formulir Login maupun Halaman Selamat Datang.
   - Sebaliknya, ketika tab/aplikasi benar-benar **ditutup** (yang otomatis menghapus `sessionStorage`), **berpindah tab > 2 menit**, atau pengguna menekan **Logout**, gerbang 3 lapis langsung mengunci dan memulai dari halaman publik yang sesuai.

### Identitas Visual, Ergonomi & Kelancaran Gerak
- **Palet Warna (60-30-10)**: Mempertahankan putih gading/krem hangat (`#FAF7F0`), kertas sepia (`#F3EDE0`), dan hijau-hitam gelap (`#071B12`) sebagai 60% kanvas; kartu bersih dengan garis batas halus sebagai 30% struktur; serta hijau zamrud tua (`#166554` / `#0D3222`) dan mint/emas halus (`#2EAF90`) sebagai 10% aksen.
- **Tipografi**: Mempertahankan pasangan **Amiri** (logo & judul editorial) + **Plus Jakarta Sans** (antarmuka & metadata) dengan angka tabular (`tabular-nums`).
- **Kinerja Animasi Mobile ($\le 150\text{ms}$, Bebas Layout Reflow)**:
  - Menonaktifkan efek *tilt* mouse 3D, listener `pointermove` global, dan animasi riak CSS yang memicu *synchronous layout reflow* (`offsetWidth` / `getBoundingClientRect`) pada perangkat layar sentuh (`pointer: coarse` / `< 768px`).
  - Membatasi transisi komponen mobile hanya pada properti kompositor GPU (`transform` dan `opacity`) dengan kurva lembut `cubic-bezier(0.22, 1, 0.36, 1)` berdurasi singkat `120–160ms`, menghapus sticky `:hover` lift di layar sentuh, dan menghilangkan jeda gulir halus paksa saat berpindah menu.

---

## 3. Keputusan Produk & Trade-Off Utama

- **Keputusan 1: Memperbaiki Sinkronisasi Stack Tombol Back vs Penutupan UI Secara Deterministik**
  - *Pendekatan Terpilih*: Membedakan secara eksplisit antara penutupan layer lewat tombol UI `(X)` / klik hasil pencarian (yang melakukan *cleanup* state React + membersihkan entri history miliknya sendiri) dengan penekanan tombol *Back* Android fisik. Ketika `useMobileBackHandler` memanggil `window.history.back()` sebagai pembersih entri history akibat penutupan UI, event `popstate` asinkron pasangannya **dilewati/diredam oleh token identitas layer** sehingga tidak merembet menutup `PdfReaderModal` di bawahnya.
  - *Mengapa*: Bug keluar buku terjadi karena `unregister(layerId)` berjalan sinkron saat unmount laci, lalu `window.history.back()` memicu `popstate` asinkron satu tick setelahnya dan menghantam layer induk (`PdfReaderModal`). Solusi token deterministik ini menuntaskan masalah untuk seluruh modal bersarang (`ReaderNavigationDrawer`, `CitationModal`, `BookDetailModal`) sekaligus.
  - *Alternatif yang Ditinggalkan*: Mematikan hook Back Android di laci navigasi (buruk karena tombol Back fisik HP akan langsung menutup seluruh buku saat laci sedang dibuka).

- **Keputusan 2: Mengandalkan Siklus Hidup Alami `sessionStorage` untuk Refresh vs Tutup Aplikasi**
  - *Pendekatan Terpilih*: Berhenti menghapus penanda sesi tab aktif di event `beforeunload` / `pagehide`, karena event tersebut juga terpanggil saat **refresh halaman biasa**. Di web modern dan Android WebView, `sessionStorage` secara alami **bertahan saat refresh tab yang sama** dan **otomatis terhapus saat tab/jendela/aplikasi ditutup** — dikombinasikan dengan timer latar `2 menit` (`visibilitychange`) dan penjaga sesi perangkat tunggal di database.
  - *Mengapa*: Menjaga keamanan agar menutup browser/aplikasi dan idle > 2 menit tetap wajib login ulang, sekaligus menghilangkan pemicu palsu yang menyebabkan kedipan ke halaman Login saat pengguna hanya menekan refresh.
  - *Alternatif yang Ditinggalkan*: Mempertahankan `beforeunload` dengan pengecualian logo Arab saja (membuat refresh bawaan browser atau pull-to-refresh WebView selalu memutus sesi dan berkedip ke Login).

- **Keputusan 3: Memisahkan Interaksi Efek 3D Desktop (`pointer: fine`) vs Mobile (`pointer: coarse`)**
  - *Pendekatan Terpilih*: Efek *pointer spotlight*, pengukuran koordinat sentuh paksa, dan transisi `box-shadow`/`filter` berat hanya aktif pada perangkat desktop dengan hover presisi, sementara perangkat mobile menggunakan umpan balik tekan cepat berbasis `transform: scale3d(...)` + `opacity` berakselerasi GPU.
  - *Mengapa*: WebView Android dan browser HP mengalami *frame drop* saat setiap ketukan memaksa penghitungan ulang layout (`offsetWidth`) dan animasi *paint* ulang bayangan/gradient di banyak kartu sekaligus.

- **Keputusan 4: Penyaluran Pemulihan Kata Sandi Lintas PKCE & Implicit Flow**
  - *Pendekatan Terpilih*: Menandai intent pemulihan secara eksplisit pada URL callback (`redirectTo` dengan parameter recovery + fallback penanda recovery sementara di storage lokal saat permintaan reset dikirim) sekaligus mengenali `PASSWORD_RECOVERY` pada `onAuthStateChange` maupun callback `code` / `token_hash` / deep-link native agar `isRecoveryMode` selalu aktif sebelum rute dashboard sempat merender.
  - *Mengapa*: Supabase PKCE kadang mengarahkan balik dengan `?code=...` atau menukar sesi terlebih dahulu sebelum event terpisah selesai diproses; penandaan eksplisit menjamin Form Perbaikan Kata Sandi selalu tampil dengan benar dan pesan error tautan kedaluwarsa tersampaikan jelas.

---

## 4. Arsitektur Teknis & Strategi Data *(Referensi Teknis)*

### Diagram Alur Komponen, Sesi & Penanganan Layer v3.0

```
┌────────────────────────────────────────────────────────────────────────────┐
│                        AUTH & REFRESH LIFECYCLE                            │
│                                                                            │
│  [Page Load / Refresh] ──► AuthContext (checkingSession Splash, NO blink)  │
│         │                                                                  │
│         ├──► Recovery Signal? (?type=recovery / PASSWORD_RECOVERY / Link)  │
│         │         └──► AuthCardLayout ──► ResetPasswordForm (New Pass)     │
│         │                                                                  │
│         ├──► Valid Tab Session (sessionStorage alive & idle < 2m & Valid)? │
│         │         └──► Stay Smoothly in MemberShell / LibrarianShell       │
│         │                                                                  │
│         └──► Tab Closed / Idle >= 2m / Explicit Logout?                    │
│                   └──► 3-Layer Auth Gate ──► Welcome / Login Screen        │
└───────────────────────────────────────┬────────────────────────────────────┘
                                        │ Authenticated Session
              ┌─────────────────────────┴──────────────────────────┐
              ▼                                                    ▼
┌───────────────────────────────────────────┐  ┌─────────────────────────────┐
│        MEMBER MOBILE SHELL (< 768px)      │  │   LIBRARIAN MOBILE SHELL    │
│  • Header: Logo [Kiri] | ♥ + Siklus Tema  │  │  • Header: Logo | Tema      │
│  • Bottom 5 Tabs: Home, Discover, Topics, │  │    (Tanpa Hamburger)        │
│    Library, Settings (ID/EN Synced)       │  │  • Bottom 5 Tabs:           │
│  • Category Shelf: Flex 100dvh Viewport   │  │    Beranda, Buku, Kategori, │
│    Proportional Height (No Blank Gap)     │  │    Anggota, Pengaturan      │
│  • SettingsView: Profil + Bahasa + Logout │  │  • DashboardOverview:       │
└───────────────────┬───────────────────────┘  │    Kartu Pintasan DDC & Log │
                    │ Buka Buku PDF            │  • SettingsView: + Logout   │
                    ▼                          └─────────────────────────────┘
┌────────────────────────────────────────────────────────────────────────────┐
│              PDF READER & ANDROID BACK STACK CONTROLLER                    │
│                                                                            │
│  Stack Layer [Prioritas 30]: PdfReaderModal                                │
│  Stack Layer [Prioritas 40]: ReaderNavigationDrawer (TOC / Search / Mark)  │
│                                                                            │
│  • Klik (X) atau Hasil Pencarian Kata ──► Tutup Drawer [40] secara UI      │
│       └──► Programmatic history.back() dibubuhi suppression token          │
│       └──► Event popstate TIDAK menutup PdfReaderModal [30] ──► Lompat Hal │
│  • Tombol Back Fisik Android ──► Pop Top Layer [40] dulu, baru [30]        │
└────────────────────────────────────────────────────────────────────────────┘
```

### Model Data & State Kunci yang Diperbarui
- **State Pemulihan Kata Sandi (`AuthContext`)**:
  - Mendeteksi secara konsisten mode recovery dari tiga jalur: parameter URL (`type=recovery`), event resmi Supabase `PASSWORD_RECOVERY`, serta deep-link `maktabah://auth-callback`. Memastikan `isRecoveryMode` tidak tertimpa oleh event `SIGNED_IN` atau pengecekan tab tertutup, sehingga `ResetPasswordForm` tampil utuh sampai pembaruan sandi berhasil atau pengguna membatalkan secara eksplisit.
- **State Kontinuitas Refresh (`AuthContext` & `App`)**:
  - Menghilangkan penghapusan paksa penanda sesi tab pada `beforeunload`/`pagehide` agar refresh F5/pull-to-refresh tidak dianggap keluar aplikasi.
  - Selama `isLoading === true`, gerbang awal menampilkan layar pemeriksa sesi yang tenang (`checkingSession`) dan mempertahankan kondisi transisi tanpa merender rute publik `Welcome`/`Login` secara prematur.
- **Tumpukan Navigasi Mobile (`MobileBackStack` & `useMobileBackHandler`)**:
  - Menambah mekanisme *suppression token* (penghitung/ID penutupan terprogram) setiap kali layer ditutup lewat tombol antarmuka `(X)` atau aksi internal (seperti memilih halaman dari hasil pencarian kata atau daftar isi), agar `window.history.back()` yang menyertainya hanya menyelaraskan riwayat URL browser dan tidak memicu penutupan layer di bawahnya (`PdfReaderModal`).
- **Kamus & State Bahasa (`LanguageContext` + `translations`)**:
  - Menyeragamkan seluruh string UI baru dan lama (header mobile, tombol siklus tema *Terang/Sepia/Gelap*, bilah navigasi bawah Pemustaka & Pustakawan termasuk `Pengaturan`/`Settings`, pintasan `DDC` & `Aktivitas` di Beranda Pustakawan, tombol `Logout` di `SettingsView`, kontrol laci `PdfReaderModal`, serta label form `Auth` dan modal manajemen) agar 100% mengikuti perubahan bahasa `id` dan `en` secara instan.

### Pemetaan Interaksi Komponen & Verifikasi
- **Interaksi Header & Tab Bawah Mobile (`MemberShell`, `LibrarianShell`, `SettingsView`)**:
  - Ketuk ikon Hati di header mobile Pemustaka langsung mengarahkan ke tampilan `Favourites`.
  - Ketuk tombol siklus tema di header mobile menggilir `light` → `brown` (Sepia) → `dark` → `light` dan menyimpan preferensi ke `ThemeContext`.
  - Ketuk tab ke-5 Pustakawan (`Pengaturan`/`Settings`) langsung membuka `SettingsView` dengan tombol **Keluar / Logout** yang mudah dijangkau.
  - Ketuk kartu pintasan **DDC** atau **Aktivitas** pada Beranda Pustakawan langsung mengarahkan ke masing-masing modul tanpa perlu drawer samping.
- **Interaksi Rak Kategori Mobile (`MemberShell` + `Category3DShelfStack`)**:
  - Menggunakan tata letak flex vertikal (`flex-1 min-h-0`) dengan tinggi rak responsif berbasis `dvh` dan ruang aman bawah agar rak kategori memenuhi layar HP secara proporsional di seluruh ukuran perangkat.
- **Rencana Pengujian & Verifikasi**:
  - Pengujian unit terotomatisasi mencakup skenario `useMobileBackHandler` (menutup laci via UI `(X)` maupun klik hasil pencarian tetap mempertahankan `PdfReaderModal`, sedangkan `popstate` fisik hanya menutup lapisan teratas), kelengkapan pasangan kunci kamus `id` & `en` di `translations`, serta logika alur refresh vs timeout/tutup tab di sesi autentikasi.
  - Verifikasi build produksi Vite (`compile_applet`), pemeriksaan TypeScript (`lint_applet`), seluruh unit test (`npm test`), serta pemeriksaan langsung di antarmuka dev browser pada viewport mobile (360×640, 390×844, 430×932) dan desktop.
