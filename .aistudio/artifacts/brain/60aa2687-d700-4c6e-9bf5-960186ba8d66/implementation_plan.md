# Rencana Arsitektur Hybrid Model B — Maktabah Elektronik (Desktop Tauri + Web Aktif)

Rencana ini mengubah **Maktabah Elektronik (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`)** menjadi aplikasi **Hybrid Local-First** yang berjalan serentak sebagai **Aplikasi Desktop Native (Windows/macOS/Linux via Tauri v2)** sekaligus mempertahankan **Web App (Vercel)** dari satu basis kode. File PDF disimpan secara terenkripsi di perangkat lokal setelah unduhan pertama agar konsumsi Storage Egress Supabase Free turun drastis dan pemustaka dapat membaca penuh secara offline.

---

## Tinjauan Pengguna & Keputusan Kritis

> [!IMPORTANT]
> Seluruh keputusan inti di bawah ini telah disesuaikan dengan pilihan Anda. Mohon tinjau ruang lingkup dan batasan teknis sebelum tahap implementasi dimulai.

- **Keputusan Terkonfirmasi 1 — Target Platform Tahap 1**: **Desktop Tauri v2 + Web (Vercel) tetap aktif** berbagi satu basis kode React + TypeScript tanpa memecah proyek.
- **Keputusan Terkonfirmasi 2 — Mekanisme Simpan PDF Lokal**: **Otomatis tersimpan saat buku dibuka pertama kali** ditambah tombol eksplisit **"Simpan Offline"** agar pemustaka dapat mengunduh naskah pilihan sebelum berada di area tanpa internet.
- **Keputusan Terkonfirmasi 3 — Keamanan & Kuota Vault**: File PDF disimpan **terenkripsi lokal (AES-GCM)** terikat ke akun aktif, **tetap aman saat Auto-Lock 2 menit**, **dihapus otomatis saat Logout manual / pencabutan Single-Device / ganti akun**, serta memiliki **batas kuota otomatis (default 1 GB, dapat diatur pengguna)** dengan pembersihan otomatis buku paling lama tidak dibuka (*LRU eviction*).
- **Keputusan Terkonfirmasi 4 — Mode Offline Penuh untuk Buku Tersimpan**: Pemustaka dapat membaca PDF yang sudah tersimpan saat tidak ada internet, sementara perubahan **halaman terakhir**, **bookmark**, dan **durasi baca (*reading streak*)** masuk ke **Antrean Sinkronisasi (*Offline Sync Queue*)** yang otomatis terunggah ke Supabase saat koneksi kembali.

> [!NOTE]
> **Batasan Lingkungan Build Native**: Seluruh kode aplikasi lintas-platform (adapter penyimpanan, *Encrypted Local Vault*, UI tombol Simpan Offline, panel Kelola Penyimpanan, *Offline Sync Queue*, scaffold konfigurasi Tauri v2, serta workflow GitHub Actions) disiapkan langsung di repository ini. Adapun kompilasi biner installer akhir (`.exe` / `.dmg` / `.AppImage`) memerlukan toolchain Rust/Tauri sehingga dijalankan otomatis gratis lewat **GitHub Actions** atau di komputer lokal Anda—sementara versi Web tetap dapat langsung diuji dan di-deploy ke Vercel seperti biasa.

> [!WARNING]
> **Kepatuhan Prinsip Proyek**: Arsitektur tetap memakai **Supabase tunggal** (Auth, PostgreSQL + RLS, 3 Private Buckets, Realtime), tepat **2 role (`member` & `librarian`)**, katalog wajib privat sebelum login, **nol layanan Firebase**, dan **biaya $0** (Supabase Free + Vercel Hobby + distribusi Desktop gratis via GitHub Releases).

---

## 1. Gambaran Umum & Konsep Inti

- **Fungsi Utama**: Menggabungkan katalog perpustakaan privat terpusat (dikelola Pustakawan di Supabase) dengan brankas dokumen PDF terenkripsi lokal (*Encrypted Local Vault*) di perangkat pengguna. Begitu sebuah buku dibuka atau ditandai *Simpan Offline*, file PDF hanya diunduh **satu kali** dan seluruh sesi baca berikutnya berjalan **100% lokal (0 byte Storage Egress)**.
- **Target Pengguna**:
  - **Pemustaka (`member`)**: Membaca kitab/e-book berukuran besar dengan lancar di laptop (Windows/macOS/Linux) maupun browser, termasuk saat perjalanan atau koneksi tidak stabil, tanpa kehilangan progres bacaan dan *reading streak*.
  - **Pustakawan (`librarian`)**: Tetap mengelola katalog, verifikasi DDC, direktori pemustaka, dan laporan resmi dari Desktop maupun Web dengan beban kuota Supabase Free yang sangat hemat.
- **Nilai Utama**:
  1. Memangkas **Storage Egress** untuk pembukaan ulang PDF mendekati **0 byte** pada perangkat yang sama.
  2. Mengatasi keterbatasan cache browser (`IndexedDB` yang sewaktu-waktu dapat dihapus oleh OS/browser) melalui penyimpanan *app-private sandbox* native di Desktop.
  3. Menghadirkan pengalaman membaca offline yang tetap menjaga privasi naskah melalui enkripsi lokal dan pembersihan otomatis saat logout.

---

## 2. Pengalaman Pengguna (UX) & Desain Visual

### Alur Pengguna Utama (*Key User Flows*)

1. **Alur Baca Pertama Kali & Simpan Otomatis**:
   - Pemustaka membuka detail buku atau menekan *Baca Buku*.
   - Sistem memeriksa *Encrypted Local Vault*: karena buku belum tersedia di perangkat, muncul indikator progres ringkas (*"Menyiapkan naskah ke brankas lokal..."*), lalu PDF diunduh sekali, dienkripsi di latar belakang, disimpan ke vault, dan langsung tampil di `PdfReaderModal`.
   - Badge kecil bertanda **Tersimpan Offline** (hijau emerald halus) otomatis aktif pada buku tersebut.
2. **Alur Tombol "Simpan Offline" Eksplisit**:
   - Pada modal Detail Buku (dan kartu buku di *My Library* / *Discover*), tersedia tombol aksi **Simpan Offline** (beserta status ukuran perkiraan atau progres persen saat mengunduh, serta opsi *Batal* dan *Hapus Unduhan Lokal*).
   - Jika kuota vault lokal hampir penuh, sistem otomatis memberi tahu pengguna atau membersihkan buku paling lama tidak dibuka (kecuali buku yang sedang aktif dibaca) sesuai kebijakan kuota.
3. **Alur Baca Tanpa Internet (*Offline Mode*) & Sinkronisasi Otomatis**:
   - Saat internet terputus, *Offline Banner* menampilkan status tenang (*"Mode Offline — Anda tetap dapat membuka buku tersimpan lokal"*).
   - Pemustaka dapat membuka daftar buku yang sudah tersimpan di perangkat, membaca di PDF Reader, berpindah halaman, dan menambah/menghapus *bookmark*.
   - Setiap aksi bacaan dicatat ke *Offline Sync Queue* dengan indikator status sinkronisasi ringan (mis. *"Menunggu koneksi untuk sinkronisasi progres"*).
   - Begitu internet pulih, antrean otomatis terkirim ke Supabase, *reading streak* dan progres lintas perangkat diperbarui, dan notifikasi sukses singkat ditampilkan.
4. **Alur Kelola Penyimpanan Lokal (di Pengaturan)**:
   - Di halaman *Settings*, ditambahkan kartu **Penyimpanan Lokal (Brankas PDF)** yang menampilkan:
     - Bar penggunaan kuota (mis. `245 MB / 1.0 GB terpakai` + jumlah naskah tersimpan).
     - Pilihan batas kuota otomatis (`500 MB`, `1 GB` default, `2 GB`, `5 GB`).
     - Daftar buku tersimpan lengkap dengan ukuran file, tanggal terakhir dibuka, tombol **Hapus dari Perangkat** per buku, dan tombol **Kosongkan Brankas Lokal**.
5. **Alur Keamanan Sesi (Auto-Lock vs Logout Manual vs Revisi PDF)**:
   - **Auto-Lock 2 menit**: Layar dikunci ke Login, kunci memori RAM dihapus, namun brankas terenkripsi di disk tetap dipertahankan untuk pemilik akun yang sama agar login kembali tidak mengunduh ulang PDF.
   - **Logout Manual / Ganti Akun / Intrusion Kick**: Seluruh file & kunci enkripsi brankas milik akun tersebut segera dihapus dari disk.
   - **Pustakawan Mengganti File PDF**: Saat online dan versi `pdf_path` di database berubah, perangkat mendeteksi ketidakcocokan versi, menghapus arsip lokal lama, dan menandai buku siap mengunduh versi revisi terbaru.

### Identitas Visual & Sistem Desain 3D
- **Konsistensi Penuh dengan Maktabah Elektronik**: Tidak merombak estetika yang sudah mapan—tetap mempertahankan wordmark Arab tunggal **`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`**, palet hijau tua (`#0D3222`, `#166554`), aksen emerald/emas/cokelat (`#2EAF90`), dan latar krem hangat (`#FAF7F0`) pada seluruh 3 tema (`light`, `brown`, `dark`).
- **Tipografi**: `Plus Jakarta Sans` untuk UI, `Serif` untuk judul pustaka & metrik kuota, `Amiri` untuk teks Arab, dan `Mono tabular-nums` untuk ukuran MB/GB dan persentase unduhan.
- **Komponen & Gerak Halus**: Tombol *Simpan Offline*, badge status lokal, dan kartu manajemen penyimpanan mengikuti sistem kedalaman 3D taktil (*Tactile Heritage 3D*) dengan kepatuhan penuh pada `prefers-reduced-motion` serta tata letak responsif desktop & mobile.

---

## 3. Keputusan Produk & Trade-Off

- **Keputusan 1 — Satu Basis Kode dengan *Platform Vault Adapter***
  - *Pendekatan*: Memisahkan logika penyimpanan file di belakang satu antarmuka abstrak yang otomatis memilih backend **Tauri Native Filesystem** saat berjalan di Desktop dan **IndexedDB Terenkripsi** saat berjalan di Browser Web.
  - *Alasan*: Menjaga versi Web di Vercel 100% stabil dan identik fiturnya tanpa biaya perawatan dua repository terpisah.
  - *Alternatif yang Ditolak*: Menulis ulang aplikasi Desktop dengan framework terpisah (akan menggandakan usaha dan memecah konsistensi 3D Design System).
- **Keputusan 2 — Enkripsi AES-GCM Berbasis Web Crypto API + Pengelolaan Kunci Per Platform**
  - *Pendekatan*: File PDF dienkripsi menggunakan **AES-256-GCM** (bawaan Web Crypto API) sebelum ditulis ke penyimpanan lokal. Di Desktop Tauri, kunci brankas disimpan pada *OS Keyring* / penyimpanan aman privat aplikasi; di Web, kunci diturunkan secara terikat ke identitas akun & sesi terverifikasi lokal dan langsung dihancurkan saat logout manual.
  - *Alasan*: Naskah privat tidak muncul sebagai file `.pdf` polos di File Explorer sehingga tidak mudah disebarluaskan bebas, namun tetap cepat didekripsi di memori tanpa membebani CPU.
  - *Alternatif yang Ditolak*: Menyimpan file PDF tanpa enkripsi di folder `Downloads` (melanggar prinsip katalog privat PRD).
- **Keputusan 3 — Pembersihan Kuota Otomatis Berbasis *LRU (Least Recently Used)***
  - *Pendekatan*: Setiap entri vault mencatat `lastAccessedAt` dan `sizeBytes`. Saat penambahan buku baru melampaui batas kuota pilihan pengguna (default `1 GB`), buku yang paling lama tidak dibuka (dan bukan yang sedang dibaca) otomatis dibersihkan lebih dulu, kecuali jika pengguna menandainya secara eksplisit (*pinned*) hingga kuota penuh dan pengguna diberi peringatan jelas.
  - *Alasan*: Mencegah penyimpanan laptop/browser penuh diam-diam sekaligus memprioritaskan buku yang aktif dibaca.
- **Keputusan 4 — *Offline Grace Window* 7 Hari untuk Keamanan Katalog Privat**
  - *Pendekatan*: Selama perangkat offline dan pengguna belum logout manual, katalog tersimpan tetap dapat dibaca hingga **7 hari** sejak verifikasi sesi online terakhir. Setelah melewati 7 hari offline, pengguna diminta terhubung sebentar ke internet untuk memvalidasi status sesi & status buku (mis. jika buku sudah diarsipkan pustakawan).
  - *Alasan*: Menyeimbangkan kenyamanan membaca offline dengan kontrol otorisasi katalog privat di sisi server.
- **Keputusan 5 — Alur Google OAuth Desktop via *Deep Link***
  - *Pendekatan*: Menggunakan protokol *deep link* kustom (`maktabah://auth-callback`) di Tauri agar login Google membuka browser sistem standar (patuh kebijakan keamanan Google OAuth) lalu otomatis mengembalikan sesi ke aplikasi Desktop.
  - *Alasan*: WebView bawaan OS ditolak oleh Google OAuth; browser sistem + *deep link* adalah standar resmi paling aman.

---

## 4. Arsitektur Teknis & Strategi Data *(Referensi Teknis)*

### Diagram Arsitektur Hybrid Model B (Desktop Tauri + Web Vercel)

```text
┌────────────────────────────────────────────────────────────────────────────┐
│                   SHARED REACT + TYPESCRIPT UI LAYER                       │
│  ┌──────────────┐  ┌────────────────┐  ┌───────────────┐  ┌─────────────┐  │
│  │ Auth & Gate  │  │ Member / Lib   │  │  PdfReader    │  │  Settings:  │  │
│  │ (Single-Dev  │  │ Shells + Save  │  │  (Flipbook /  │  │  Local      │  │
│  │  + AutoLock) │  │ Offline Button │  │  Single/Std)  │  │  Storage UI │  │
│  └──────┬───────┘  └───────┬────────┘  └───────┬───────┘  └──────┬──────┘  │
└─────────┼──────────────────┼───────────────────┼─────────────────┼─────────┘
          │                  │                   │                 │
          ▼                  ▼                   ▼                 ▼
┌────────────────────────────────────────────────────────────────────────────┐
│                   HYBRID LOCAL-FIRST CORE SERVICES                         │
│  ┌──────────────────────────────┐    ┌──────────────────────────────────┐  │
│  │  Encrypted Local PDF Vault   │    │  Offline Metadata & Sync Queue   │  │
│  │  • AES-256-GCM Encrypt/Decr  │    │  • Snapshot Buku Tersimpan       │  │
│  │  • Versi pdf_path & Hash     │    │  • Antrean: Progress, Bookmarks, │  │
│  │  • Quota Guard + LRU Evict   │    │    Reading Sessions (Streak)     │  │
│  │  • Wipe on Logout/Intrusion  │    │  • Auto-Flush saat Online Pulih  │  │
│  └──────────────┬───────────────┘    └────────────────┬─────────────────┘  │
│                 │                                     │                    │
│     ┌───────────┴────────────┐                        │                    │
│     ▼                        ▼                        │                    │
│  ┌──────────────────┐  ┌────────────────────┐         │                    │
│  │ Desktop Adapter  │  │ Web Adapter        │         │                    │
│  │ (Tauri v2 FS +   │  │ (IndexedDB Vault + │         │                    │
│  │  OS Keyring +    │  │  Web Crypto API)   │         │                    │
│  │  Deep Link Auth) │  │                    │         │                    │
│  └──────────────────┘  └────────────────────┘         │                    │
└───────────────────────────────────────────────────────┼────────────────────┘
                                                        │ HTTPS / WSS
                                                        │ (Hanya JSON Ringan
                                                        │  + Unduh PDF 1×)
                                                        ▼
┌────────────────────────────────────────────────────────────────────────────┐
│                     SUPABASE FREE (SINGLE BACKEND)                         │
│  • Auth & JWT   • PostgreSQL + RLS   • Private Storage   • Realtime Alerts │
└────────────────────────────────────────────────────────────────────────────┘
```

### Model Data & State Lokal

- **Entitas Manifest Vault Lokal (`VaultManifest`)**:
  - `ownerUserId`: mengikat seluruh arsip lokal ke satu pengguna.
  - `quotaLimitBytes`: batas ruang pilihan pengguna (default `1073741824` / 1 GB).
  - `lastOnlineVerifiedAt`: stempel waktu untuk *offline grace window* 7 hari.
  - `entries[]`: daftar buku tersimpan berisi `bookId`, `pdfPathVersion`, `title`, `author`, `coverCached`, `sizeBytes`, `savedMode` (`auto` | `manual_offline`), `savedAt`, `lastAccessedAt`, serta `iv` enkripsi.
- **Entitas Antrean Sinkronisasi (`OfflineSyncQueueItem`)**:
  - `id`, `userId`, `type` (`reading_progress` | `reading_session` | `bookmark_upsert` | `bookmark_delete`), `payload`, `createdAt`, `retryCount`, `status` (`pending` | `syncing` | `failed`).
- **Resolusi Konflik Sinkronisasi**:
  - **Progres halaman (`my_library`)**: *last-write-wins* berdasarkan stempel waktu terbaru (tetap menghormati halaman terjauh bila dibaca di sesi berurutan).
  - **Sesi baca (*reading streak* / `reading_sessions`)**: bersifat *append-only* dengan deduplikasi ID klien sehingga sesi offline tidak terhitung ganda saat *retry*.
  - **Bookmark (`book_bookmarks`)**: operasi *upsert/delete* berurutan sesuai stempel waktu.

### Pemetaan Interaksi Komponen & Alur State

```text
[Klik "Baca" / "Simpan Offline"]
        │
        ▼
 Cek Vault Lokal (bookId + pdfPathVersion cocok?)
   ├── YA  ──▶ Dekripsi AES-GCM di Memori ──▶ Buka PdfReader (0 Egress, Bisa Offline)
   └── TIDAK ─▶ Online?
                 ├── TIDAK ──▶ Tampilkan pesan ramah "Hubungkan internet untuk unduh awal"
                 └── YA    ──▶ Cek Kuota (LRU Evict bila perlu)
                               ──▶ Ambil Signed URL ──▶ Unduh dengan Progress Bar
                               ──▶ Enkripsi & Simpan ke Vault ──▶ Update Badge & Buka

[Aktivitas Saat Offline (Pindah Halaman / Tambah Bookmark / Sesi Baca)]
        │
        ▼
 Simpan ke State UI & Offline Sync Queue (Persisten Lokal)
        │
        ▼ (Event Online Terdeteksi)
 Flush Antrean Berurutan ke Supabase ──▶ Verifikasi Sukses ──▶ Bersihkan Item Terkirim

[Logout Manual / Intrusion Kick / Ganti Akun]
        │
        ▼
 Hapus Kunci Vault + Hapus Seluruh File Terenkripsi + Bersihkan Offline Sync Queue
```

### Tahapan Eksekusi Implementasi (Jika Disetujui)

1. **Fase A — Fondasi Hybrid Lintas Platform (Berjalan Langsung di Web & Siap Desktop)**:
   - Implementasi antarmuka *Platform Runtime & Vault Adapter*, enkripsi lokal AES-256-GCM, *Vault Manifest*, *Quota Guard* (LRU eviction), dan integrasi penuh dengan *Auto-Lock* / *Logout* / *Single-Device Guard*.
   - Integrasi `PdfReaderModal` untuk *auto-save* saat dibuka + tombol eksplisit **Simpan Offline** pada detail & kartu buku.
   - Panel **Kelola Penyimpanan Lokal** di *Settings* (pemakaian kuota, atur batas kuota, hapus per buku, kosongkan brankas).
2. **Fase B — Mode Offline Penuh & *Offline Sync Queue***:
   - Penyimpanan snapshot metadata buku tersimpan agar dapat diakses saat offline dalam batas *grace window* 7 hari.
   - Antrean sinkronisasi otomatis untuk progres bacaan, durasi *reading streak*, dan *bookmark* dengan *auto-flush* saat koneksi pulih.
3. **Fase C — Scaffold Desktop Native Tauri v2 & Pipeline Build Gratis**:
   - Menyiapkan proyek Tauri v2 (`tauri.conf.json`, integrasi plugin filesystem/keyring/deep-link OAuth `maktabah://auth-callback`, dan *Native Vault Adapter*).
   - Menyiapkan workflow **GitHub Actions** untuk membangun installer Desktop (`.exe`/`.dmg`/`.AppImage`) secara otomatis dengan biaya **$0**.
   - Unit test komprehensif untuk enkripsi vault, LRU eviction, validasi versi `pdf_path`, pembersihan saat logout, dan pemrosesan *Offline Sync Queue*.
