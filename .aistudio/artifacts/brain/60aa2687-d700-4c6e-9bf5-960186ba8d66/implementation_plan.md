# Maktabah Elektronik v3.0.0 — Pembaruan UX Mobile & Kebijakan Sesi Login Persisten 14 Hari

Pembaruan ini menyederhanakan antarmuka mobile dan pengaturan dengan memusatkan tombol **Logout** khusus di **Pengaturan → Profil & Kartu**, menghapus footer pada layar mobile agar ruang konten lebih lega dan responsif, serta mengubah aturan sesi lintas platform menjadi **login cukup sekali** dengan auto-logout hanya saat pengguna logout manual, terjadi tabrakan login perangkat lain, atau akun tidak aktif selama 14 hari (versi paket tetap `3.0.0`).

---

## User Review & Critical Decisions

> [!IMPORTANT]
> Seluruh keputusan utama berikut telah dikonfirmasi dan akan menjadi acuan implementasi serta perubahan skema database terkait masa aktif sesi perangkat.

- **Aturan Login Persisten Lintas Platform**: Berlaku seragam untuk **semua platform (Web/PWA, Desktop Tauri, dan Android APK)**. Penguncian otomatis 2 menit saat pindah tab/minimize maupun reset sesi saat menutup aplikasi **dihapus sepenuhnya**.
- **Syarat Logout Otomatis & Manual**: Akun hanya keluar jika (1) pengguna menekan **Logout** manual di Pengaturan, (2) terjadi **tabrakan login dari perangkat lain** (*kedua perangkat* langsung dikeluarkan dengan peringatan keamanan), atau (3) akun **tidak aktif >= 14 hari** berturut-turut.
- **Penempatan Eksklusif Tombol Logout**: Tombol Logout dihapus dari **sidebar Desktop**, tab **Tema & Bahasa**, dan tab **Keamanan & Lokal**, sehingga hanya tampil di **Pengaturan → Profil & Kartu** pada mobile maupun desktop.
- **Penghapusan Footer Mobile & Penyesuaian Tata Letak**: Footer resmi disembunyikan total di layar mobile (`< 768px`) untuk Pemustaka maupun Pustakawan, sementara di Tablet/Desktop (`>= 768px`) tetap dipertahankan. Versi aplikasi tetap dipertahankan pada **`3.0.0`**.
- **Persetujuan Skema Supabase**: Penerapan batas sesi perangkat 14 hari pada sisi server membutuhkan 1 skrip *additive SQL migration* baru yang nantinya harus dijalankan melalui Supabase SQL Editor sebelum perilaku server-side aktif penuh.

---

## 1. Overview & Core Concept

- **What It Does**:
  1. Menghilangkan friksi login berulang saat Pemustaka atau Pustakawan keluar dari aplikasi Web, Desktop, atau Android, sekaligus mempertahankan proteksi akun tunggal antarperangkat dan batas kedaluwarsa inaktivitas 14 hari.
  2. Membersihkan tampilan mobile dari elemen berulang (footer deskriptif di bagian bawah setiap halaman dan tombol Logout yang muncul di seluruh tab Pengaturan) agar fokus layar sepenuhnya tertuju pada katalog, rak 3D, statistik, dan pembaca naskah.
- **Target Audience / Persona**:
  - **Pemustaka (`member`)**: Membuka aplikasi berulang kali setiap hari di ponsel atau komputer untuk melanjutkan bacaan tanpa perlu mengetik ulang kredensial selama masih aktif dalam rentang 14 hari.
  - **Pustakawan (`librarian`)**: Mengelola katalog, DDC, anggota, dan memantau insiden keamanan sesi lintas perangkat pada ruang kerja mobile maupun desktop yang bersih.
- **Key Value**: Menggabungkan kenyamanan *login sekali* layaknya aplikasi mobile native dengan disiplin keamanan satu perangkat per akun, sekaligus menambah ruang vertikal bersih ~60px di setiap layar smartphone.

---

## 2. User Experience & Visual Design

### Key User Flows
1. **Masuk Pertama & Pembukaan Ulang Aplikasi (Web / Desktop / Android)**:
   - Pengguna melakukan login email/password atau Google satu kali. Sistem mencatat identitas perangkat persisten, `session_nonce` server, dan stempel waktu aktivitas terakhir (`last_active_at`).
   - Saat aplikasi/browser ditutup lalu dibuka kembali (dalam < 14 hari tanpa logout manual dan tanpa tabrakan perangkat), aplikasi memeriksa validitas sesi secara senyap dan langsung menampilkan dashboard Pemustaka atau Pustakawan.
2. **Mekanisme Peringatan Tabrakan Perangkat Lain**:
   - Jika Akun sedang terikat ke Perangkat A (masih dalam masa aktif 14 hari) dan Perangkat B mencoba masuk menggunakan akun yang sama:
     - **Perangkat B** diblokir di layar masuk dengan pesan *"Akun ini sudah login di device lain"*.
     - **Perangkat A** dicabut sesinya di database (`intrusion_attempt`) dan insiden dicatat untuk Pustakawan; jika Perangkat A sedang terbuka, ia langsung keluar seketika via Realtime; jika sedang tertutup, saat Perangkat A dibuka kembali ia langsung ditolak dan diarahkan ke layar Login dengan peringatan keamanan agar segera login ulang/ganti password.
3. **Kedaluwarsa Inaktivitas 14 Hari**:
   - Setiap pembukaan aplikasi, pemulihan fokus jendela, atau interaksi berkala memperbarui stempel waktu aktivitas lokal dan server. Bila selisih waktu melebihi `14 hari` (`14 × 24 jam`), sesi diakhiri otomatis saat pemeriksaan startup atau heartbeat, lalu pengguna diarahkan ke halaman masuk dengan keterangan sesi kedaluwarsa karena tidak aktif selama 14 hari.
4. **Pengaturan & Logout Terpusat (`Profil & Kartu`)**:
   - Di mobile (`< 1024px`), menu Pengaturan memiliki 3 tab (`Profil & Kartu`, `Tema & Bahasa`, `Keamanan & Lokal`). Kartu/tombol **Keluar dari Akun (Logout)** hanya muncul saat pengguna berada di tab **`Profil & Kartu`**.
   - Di desktop (`>= 1024px`), tombol Logout tidak lagi berada di sidebar navigasi kiri, melainkan hanya berada di dalam kartu **`Profil & Kartu`** pada halaman Pengaturan.
5. **Tata Letak Mobile Tanpa Footer**:
   - Pada viewport `< 768px`, area utama Pemustaka dan Pustakawan berakhir rapi tepat di atas *Bottom Tab Bar* (`56px` + *safe area*), tanpa bar footer horizontal maupun teks deskriptif tambahan seperti yang tampil pada lampiran gambar evaluasi.

### Visual Identity & Theme
- **Aesthetic Direction**: Tenang, editorial modern bernuansa perpustakaan digital Islam klasik — bersih tanpa ornamen status palsu, tanpa *card-in-card* berlebih, dan bebas *pill badge* statis pada metadata.
- **Color Palette & Mood**: Mempertahankan sistem tema tiga mode (`light`, `brown`/Sepia, `dark`) dengan proporsi 60-30-10: kanvas utama krem hangat (`--bg-app: #FAF7F0` / `#F3EDE0` / `#071B12`), permukaan kartu struktural (`--bg-card`), aksen utama hijau zamrud (`--color-emerald-teal: #166554`) dan hijau mint (`--color-vibrant-mint: #2EAF90`), serta warna destruktif merah terkendali (`rose-600`) khusus untuk tindakan Logout dan peringatan keamanan.
- **Typography & Hierarchy**: Pair display/UI `Plus Jakarta Sans` + tipografi Arab `Amiri` untuk logo/naskah dan `font-mono tabular-nums` untuk nomor anggota, statistik halaman, serta metrik rak.
- **Component Styling & Layout**:
  - **15% Mobile Sticky Cap**: Header mobile (`56px`) + *Bottom Tab Bar* (`56px`) di layar smartphone menjaga > 85% tinggi viewport tetap terbuka untuk konten.
  - **Touch Hitbox & Single-Elevation Depth**: Semua tombol aksi termasuk Logout memiliki tinggi minimum `44px` dengan padding seimbang (`py-2.5 px-5`), batas `1px` halus, dan tata letak fleksibel (`100dvh`) tanpa menyisakan ruang kosong di dasar layar saat footer disembunyikan di mobile.
  - **Responsive Shelf Expansion**: Rak arsip kategori 3D di layar smartphone diperluas ke ruang yang ditinggalkan footer agar mengisi tinggi viewport secara proporsional di berbagai ukuran layar HP (`360px` s.d. `430px`+).

### Interactive Feedback & Motion
- Transisi perpindahan tab di Pengaturan dan umpan balik penekanan tombol tetap menggunakan properti *compositor-only* (`transform`, `opacity`, `background-color`) dengan durasi cepat (`<= 150ms`) tanpa kalkulasi layout/reflow pada layar sentuh.
- Layar masuk menampilkan banner peringatan spesifik dan dapat ditutup (*dismissible*) untuk masing-masing kondisi keluar: tabrakan perangkat lain, potensi penyusupan, serta batas tidak aktif 14 hari.

---

## 3. Key Product Decisions & Trade-Offs

- **Decision 1 — Menghilangkan Auto-Lock 2 Menit & Penutupan Aplikasi, Diganti Lease 14 Hari**
  - *Chosen Approach*: Menjadikan sesi Auth Supabase persisten lintas tutup/buka aplikasi di semua platform, disertai pencatatan timestamp aktivitas lokal + perpanjangan TTL kunci perangkat server dari `5 menit` menjadi `14 hari`.
  - *Why*: Mengikuti kebutuhan pengguna agar cukup login sekali saat pertama masuk tanpa harus login ulang setiap kali menutup aplikasi atau berpindah tab sebentar.
  - *Alternatives Considered*: Membatasi sesi persisten hanya untuk Tauri native; ditolak karena pengguna memilih konsistensi di semua platform (Web, Desktop, Android).

- **Decision 2 — Verifikasi Heartbeat sebelum Claim Ulang agar Intrusi Saat Aplikasi Tertutup Tetap Terdeteksi**
  - *Chosen Approach*: Menyimpan `session_nonce` per akun secara lokal dan memanggil verifikasi status sesi (`heartbeat`) terlebih dahulu saat aplikasi dibuka kembali. Hanya jika sesi memang valid (`ok`), masa 14 hari diperpanjang; jika server mencatat `intrusion_attempt` atau `inactivity_14d`, perangkat langsung dikeluarkan sebelum masuk ke dashboard.
  - *Why*: Karena aplikasi kini boleh ditutup sambil tetap dianggap "sedang login", jika ada perangkat lain mencoba login saat Perangkat A sedang tertutup, Perangkat A wajib langsung terdeteksi terkena tabrakan begitu dibuka kembali — bukan malah menimpa status intrusi dengan klaim baru.
  - *Alternatives Considered*: Langsung memanggil `claim` saat buka ulang aplikasi; ditolak karena akan menghapus jejak `revocation_reason = 'intrusion_attempt'` yang ditinggalkan perangkat penyerang.

- **Decision 3 — Pemindahan Tombol Logout Eksklusif ke `Pengaturan → Profil & Kartu`**
  - *Chosen Approach*: Menghapus tombol Logout dari sidebar Desktop serta memastikan di halaman Pengaturan tombol Logout berada dalam kolom/tab `Profil & Kartu` (tersembunyi otomatis pada tab `Tema & Bahasa` dan `Keamanan & Lokal` di mobile).
  - *Why*: Mencegah ketidaksengajaan pengguna menekan Logout saat mengganti tema/bahasa atau melihat pengaturan keamanan/brankas lokal, serta menjaga konsistensi antara Desktop dan Mobile.
  - *Alternatives Considered*: Mempertahankan tombol Logout ganda di sidebar Desktop; ditolak sesuai konfirmasi pengguna agar hanya ada satu titik keluar resmi.

- **Decision 4 — Penyembunyian Footer Khusus Mobile (`< 768px`)**
  - *Chosen Approach*: Menyembunyikan komponen footer di viewport `< 768px` dan menyesuaikan padding bawah kontainer utama serta tinggi rak kategori mobile.
  - *Why*: Pada layar ponsel sudah terdapat *Bottom Tab Bar* tetap; mempertahankan footer di atas tab bar memakan ruang layar ~60px dan menimbulkan kesan penuh sesak di bagian bawah halaman.
  - *Alternatives Considered*: Menghapus footer di Desktop juga; ditolak karena permintaan hanya menargetkan tampilan mobile agar identitas desktop tetap utuh.

---

## 4. Technical Architecture & Data Strategy

### Architecture & Component Diagram
```
┌───────────────────────────────────────────────────────────────────────────┐
│                         Maktabah Elektronik (v3.0.0)                      │
├───────────────────────────────────────────────────────────────────────────┤
│  Session & Security Layer (Web PWA · Tauri Desktop · Tauri Android APK)   │
│  ┌──────────────────────┐    ┌─────────────────────┐    ┌──────────────┐ │
│  │ Persistent Auth Gate │◄──►│ 14-Day Activity &   │◄──►│ Single-Device│ │
│  │ (Reopen Keep-Signed) │    │ Collision Verifier  │    │ Watch + Nonce│ │
│  └──────────┬───────────┘    └──────────┬──────────┘    └──────┬───────┘ │
└─────────────┼───────────────────────────┼──────────────────────┼─────────┘
              │                           │                      │
              ▼                           ▼                      ▼
┌───────────────────────────────────────────────────────────────────────────┐
│                       Supabase PostgreSQL + Realtime                      │
│  • user_active_sessions (TTL = 14 days, revocation_reason CHECK +        │
│    'inactivity_14d')                                                      │
│  • RPC claim_device_session / heartbeat_device_session / release_session  │
│  • session_security_events (Alert real-time ke Pustakawan saat tabrakan)  │
└───────────────────────────────────────────────────────────────────────────┘
              │
              ▼
┌───────────────────────────────────────────────────────────────────────────┐
│                      Responsive Application Shells                        │
│  ┌─────────────────────────────┐    ┌───────────────────────────────────┐ │
│  │ Member & Librarian Shells   │    │ SettingsView (Responsive Columns) │ │
│  │ • Desktop: Sidebar (No      │    │ • Tab 1: Profil & Kartu + LOGOUT  │ │
│  │   Logout) + Footer Visible  │    │ • Tab 2: Tema & Bahasa (No Logout)│ │
│  │ • Mobile: No Footer, Tight  │    │ • Tab 3: Keamanan & Lokal (No Out)│ │
│  │   Bottom Padding + Full     │    └───────────────────────────────────┘ │
│  │   Responsive Shelf Height   │                                          │
│  └─────────────────────────────┘                                          │
└───────────────────────────────────────────────────────────────────────────┘
```

### Data Model & State
- **Tabel `public.user_active_sessions` (Perubahan Aditif)**:
  - Menambah nilai `'inactivity_14d'` pada constraint kolom `revocation_reason` (bersama `'intrusion_attempt'`, `'manual_logout'`, `'password_changed'`).
  - **Lease TTL = `14 days`**: `claim_device_session` mendeteksi perangkat lain sebagai bentrok jika belum dicabut (`revoked_at IS NULL`) dan `last_heartbeat_at >= NOW() - INTERVAL '14 days'`.
  - **Inaktivitas Server**: `heartbeat_device_session` memeriksa apakah `last_heartbeat_at < NOW() - INTERVAL '14 days'`; bila lewat batas, fungsi mencabut sesi (`inactivity_14d`) dan mengembalikan `valid: false, reason: 'inactivity_14d'`.
- **State Klien Persisten (`localStorage`)**:
  - `active_device_id`: identitas perangkat persisten lintas sesi tutup/buka.
  - `device_session_nonce_{userId}`: menyimpan nonce terakhir agar saat aplikasi dibuka ulang klien dapat memvalidasi apakah sesinya masih utuh atau telah dicabut oleh tabrakan perangkat lain saat aplikasi sedang tertutup.
  - `last_active_at_{userId}`: stempel waktu interaksi pengguna terbaru untuk menegakkan batas kedaluwarsa `14 hari` meskipun perangkat dibuka dalam keadaan offline sebelum tersambung ke Supabase.
- **Lock Notice State**:
  - Menambahkan alasan keluar `'inactivity_14d'` pada notifikasi layar masuk, dan membersihkan kondisi lama `tab_timeout_2m` / `browser_closed`.

### Interactive Component & State Mapping
- **Startup & Reopen Auth Flow**:
  - Aplikasi membaca sesi Supabase -> cek batas lokal `14 hari` -> bila offline & `< 14 hari`, izinkan masuk ke dashboard (serta Brankas PDF offline) lalu verifikasi ke server saat koneksi kembali; bila online & memiliki `nonce` lokal, panggil `heartbeat` lebih dulu untuk mendeteksi kemungkinan `intrusion_attempt` / `inactivity_14d` sebelum memperbarui `last_heartbeat_at`; bila belum punya `nonce` lokal (misalnya sesi baru dari callback OAuth), panggil `claim`.
- **Offline Grace & Multi-Platform Consistency**:
  - Karena aplikasi mendukung *Brankas PDF Offline* dan Tauri Mobile/Desktop, mekanisme tutup/buka aplikasi tidak menghapus cache media atau memaksa logout saat perangkat sempat offline dalam rentang `< 14 hari`.
- **Settings View (`mobileSettingsTab`)**:
  - Tab `'profile'` (`Profil & Kartu`) merender kartu identitas/avatar, cetak kartu digital, form profil, dan kartu tombol **Keluar dari Akun (Logout)**.
  - Tab `'appearance'` (`Tema & Bahasa`) dan `'security'` (`Keamanan & Lokal`) merender kontrol masing-masing tanpa kartu Logout di viewport mobile maupun desktop.
- **Responsive Shell & Category Shelf**:
  - Footer disembunyikan di bawah breakpoint tablet (`< 768px`), jarak padding bawah konten mobile disesuaikan agar tepat di atas *Bottom Tab Bar*, dan batas tinggi rak buku 3D mobile dikalibrasi ulang mengikuti tambahan ruang vertikal di berbagai ukuran layar HP.
- **Verifikasi Pengujian Unit**:
  - Menambahkan skenario unit test untuk batas kedaluwarsa inaktivitas `14 hari`, verifikasi status `inactivity_14d`, serta deteksi pencabutan sesi intrusi pada sesi yang dibuka ulang.
