# Rencana Perbaikan Render Cover Buku & Profil Member Saat Login (Preloading & Batch Media Pipeline)

Ya, **hal ini sangat bisa dilakukan**—bahkan sangat efektif pada arsitektur Maktabah Elektronik saat ini karena terdapat jendela waktu saat pengguna baru masuk (*login transition*) yang sebelumnya belum dimanfaatkan untuk memuat katalog, profil anggota, *signed URL*, dan aset gambar. Rencana ini menghilangkan jeda *spinner* satu per satu sehingga cover buku dan avatar langsung tampil instan begitu halaman utama terbuka.

---

### Keputusan & Batasan Penting (Review Pemilik Proyek)

> [!IMPORTANT]
> Perubahan ini tetap menjaga penuh aturan keamanan **Authentication Gate** dan **Private Storage**: tidak ada bucket yang dijadikan *public*, tidak ada *signed URL* yang disimpan ke database maupun `localStorage`, dan seluruh *cache* memori dibersihkan otomatis saat *logout* atau sesi berakhir.

- **Keputusan 1 — Cakupan *Preload* Buku Saat Login (Disarankan: Bertahap Terpaginasi)**
  - *Rekomendasi Default*: Saat login, sistem memprioritaskan muat instan seluruh buku yang tampil pada **halaman awal *Discover***, buku **Sedang Dibaca**, ***My Library***, ***Favourites***, serta melakukan *prefetch* latar belakang halaman-halaman katalog berikutnya secara berurutan (hingga ambang aman per sesi, lalu tetap memakai paginasi server untuk halaman jauh bila kelak katalog mencapai ratusan/ribuan buku).
  - *Alasan*: Menjaga waktu siap instan untuk puluhan hingga seratusan buku pertama tanpa membebani kuota bandwidth/egress Supabase Free apabila koleksi tumbuh sangat besar di masa depan.
- **Keputusan 2 — Pemisahan Alur Menurut Peran (*Role*)**
  - Untuk **Pemustaka (`member`)**: Fokus *warmup* pada avatar diri sendiri, katalog *Discover*, *Continue Reading*, *My Library*, *Favourites*, dan *Categories*.
  - Untuk **Pustakawan (`librarian`)**: Fokus *warmup* pada avatar diri sendiri, halaman pertama *Book Management*, daftar kategori, serta halaman pertama *Registered Member Directory* (termasuk seluruh foto profil/avatar anggota yang tampil).

---

### 1. Akar Masalah Saat Ini & Nilai Tambah

Mengapa saat ini cover buku dan foto profil member masih terlihat memuat ulang (*spinner* berputar) setelah login:

1. **Transisi Login Memblokir Pemuatan Data:** Selama animasi pembukaan buku berdurasi ~10 detik berlangsung, area kerja Pemustaka dan Pustakawan belum dipasang (*mounted*). Akibatnya, kueri daftar buku, daftar member, pembuatan *signed URL*, dan unduhan gambar baru dimulai *setelah* animasi selesai.
2. **Permintaan *Signed URL* Satu per Satu (*N+1 Roundtrip*):** Setiap kartu buku dan komponen avatar meminta *signed URL* sendiri-sendiri ke Supabase Storage, bukan dalam satu paket *batch*. Jika ada 20–40 cover dan avatar, browser harus menunggu puluhan permintaan jaringan terpisah.
3. **Unduhan & Dekode Piksel Tertunda (`loading="lazy"`):** Meski *signed URL* sudah diterima, browser menunda pengunduhan dan dekode gambar hingga elemen `<img>` benar-benar masuk ke layar (termasuk saat berpindah tab *Discover* → *My Library* → *Favourites* atau membuka *Members*).
4. **Cache Avatar Belum Terintegrasi:** Cache avatar belum memiliki deduplikasi permintaan yang sedang berjalan (*in-flight deduplication*), belum mendukung *batch signing*, dan belum dibersihkan terpadu saat *logout*.

---

### 2. Pengalaman Pengguna & Perilaku Antarmuka

#### Alur Utama Setelah Perbaikan
1. **Pengguna Login (Email/Password atau Google OAuth):**
   - Sesi tervalidasi dan transisi pembukaan buku mulai berjalan (atau *session restore* langsung masuk).
   - **Di latar belakang secara paralel**, mesin *Session Media Warmup* langsung bekerja: mengambil data buku/profil sesuai peran, membuat *signed URL* dalam satu panggilan *batch*, lalu mengunduh & mendekode piksel gambar ke cache HTTP/memori browser.
2. **Masuk ke Area Pemustaka / Pustakawan:**
   - **Avatar pengguna** di sidebar/header dan pengaturan sudah siap tanpa *spinner*.
   - **Dashboard, Discover, Continue Reading, My Library, Favourites, dan Book Management:** Cover buku langsung tampil utuh pada *frame* pertama tanpa kedipan ikon loading.
   - **Registered Member Directory (Pustakawan):** Foto profil member pada daftar langsung muncul instan sejak halaman dibuka.
3. **Perpindahan Halaman / Filter / Ganti Foto:**
   - Ketika pengguna berpindah ke halaman paginasi berikutnya, grup cover halaman baru juga langsung di-*batch sign* dan di-*preload*.
   - Ketika foto profil atau cover buku diperbarui/diganti, cache *path* terkait diinvalidasi seketika agar gambar baru langsung menggantikan yang lama.
4. **Logout / Auto-Lock / Session Expiry:**
   - Seluruh cache *signed URL* (cover, avatar, maupun snapshot *prefetch* katalog sesi) langsung dihapus bersih dari memori agar tidak ada sisa data privat antar pengguna di perangkat yang sama.

#### Detail Visual & Kondisi Antarmuka
- **Mempertahankan Tata Letak & Identitas Visual Maktabah:** Tidak mengubah struktur grid, palet warna (*Light / Brown / Dark*), kartu 3D, maupun aturan *Authentication Gate*.
- **State Transisi yang Halus:** Kartu yang gambarnya sudah selesai di-*preload* tidak menampilkan *spinner* maupun efek *fade-in* lambat; bagi gambar tanpa `cover_path` atau yang gagal diakses, tetap langsung menampilkan sampul hardcover klasik/inisial nama tanpa jeda loading.

---

### 3. Keputusan Teknis Utama & Pertimbangannya

- **Keputusan 1 — *Batch Signed URL* (`createSignedUrls`) Menggantikan Pemanggilan Satuan**
  - *Pendekatan*: Menambahkan fungsi *batch signing* untuk bucket `book-covers` dan `avatars` dengan batas *chunk* aman (mis. 50 path per request) dan fallback ke pemanggilan individual hanya jika salah satu path gagal.
  - *Alasan*: Mengurangi 20–50 request jaringan paralel saat login menjadi cukup **1–2 HTTP request** per bucket, mempercepat waktu tampil drastis serta menghindari *throttling* koneksi browser.
  - *Alternatif yang ditolak*: Menjadikan bucket Storage sebagai *public* ditolak karena melanggar persyaratan keamanan bahwa seluruh aset buku dan profil wajib privat di balik autentikasi.

- **Keputusan 2 — *Browser Image Decode Warmup* (`Image` + `decode()`) dengan Batas Konkurensi**
  - *Pendekatan*: Setelah *signed URL* tersedia di cache RAM, antrean *preloader* mengunduh gambar hingga batas konkurensi aman (mis. 6 gambar bersamaan) dan memanggil `decode()` secara *best-effort* sebelum UI utama tampil.
  - *Alasan*: Menjamin tidak hanya URL-nya yang siap, tetapi berkas gambar juga sudah berada di cache browser dan siap dilukis (*paint-ready*) ketika komponen di-*mount*.

- **Keputusan 3 — *Warmup* Paralel Saat Login + *Prefetch* Katalog Tanpa Mengorbankan Skalabilitas**
  - *Pendekatan*: Menyimpan hasil kueri awal (*books*, *categories*, *collections*, *members*) di cache memori terikat `userId` selama sesi aktif, lalu komponen *shell* langsung memakai snapshot tersebut secara sinkron saat *mount* sembari tetap menyinkronkan pembaruan terbaru di latar belakang.
  - *Alasan*: Memanfaatkan penuh waktu transisi login sehingga ketika pengguna masuk ke ruang baca atau dashboard, data dan cover buku tidak perlu dimulai dari nol.

---

### 4. Arsitektur Teknis & Alur Data *(Referensi Teknis)*

#### Perbandingan Alur Lama vs Alur Baru

```
SEBELUM (Sekuensial & N+1):
┌─────────┐   ~10 dtk   ┌──────────────┐   Fetch N   ┌────────────────┐   Lazy <img>   ┌──────────────┐
│  Login  │ ──────────▶ │ Shell Mount  │ ──────────▶ │ N× createSigned│ ─────────────▶ │ Download per │
│ Berhasil│  (Kosong)   │ & Query Buku │             │ Url (Terpisah) │  (Saat Scroll) │ Komponen     │
└─────────┘             └──────────────┘             └────────────────┘                └──────────────┘

SESUDAH (Paralel Saat Transisi Login + Batch + Pre-Decode):
┌─────────┐             ┌─────────────────────────────────────────────────────────────┐
│  Login  │ ──┬───────▶ │ Transisi Animasi Buku (~10 dtk) / Pemulihan Sesi            │
│ Berhasil│   │         └─────────────────────────────────────────────────────────────┘
└─────────┘   │
              │ (Berjalan Paralel Segera Setelah Sesi Sah)
              ▼
┌─────────────────────────────────────────────────────────────────────────────────────┐
│ Session Media Warmup Orchestrator (Terikat userId & Role)                           │
│  ├─ 1. Ambil Profil Sendiri + Katalog/Koleksi/Kategori (atau Books & Members)       │
│  ├─ 2. Batch Signed URLs per Bucket: createSignedUrls('book-covers') & ('avatars')  │
│  ├─ 3. Isi Cache RAM Sinkron (Cover Cache, Avatar Cache, Catalog Prefetch Cache)    │
│  └─ 4. Preload & Decode Gambar ke Browser Cache (Konkurensi Terbatas, Max 6)        │
└─────────────────────────────────────────────────────────────────────────────────────┘
              │
              ▼
┌─────────────────────────────────────────────────────────────────────────────────────┐
│ Shell Mount (Member / Librarian): Baca Cache Sinkron → Gambar & Buku Langsung Tampil │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

#### Pemetaan Komponen, State & Siklus Cache

```
┌───────────────────────────┐     ┌──────────────────────────────────┐
│ Auth Lifecycle            │────▶│ Session Media Warmup             │
│ (SignIn / Restore / Out)  │     │ - Triggered only when user!=null │
└───────────────────────────┘     │ - Cleared totally on signOut     │
                                  └───────────────┬──────────────────┘
                                                  │ populates
          ┌───────────────────────────────────────┼───────────────────────────────────────┐
          ▼                                       ▼                                       ▼
┌──────────────────────┐              ┌───────────────────────┐               ┌──────────────────────┐
│ Cover Signed Cache   │              │ Avatar Signed Cache   │               │ Prefetch Data Cache  │
│ + In-Flight Dedup    │              │ + In-Flight Dedup     │               │ (Per userId & Role)  │
└─────────┬────────────┘              └──────────┬────────────┘               └──────────┬───────────┘
          │ sync read                            │ sync read                             │ hydrate
          ▼                                      ▼                                       ▼
┌──────────────────────┐              ┌───────────────────────┐               ┌──────────────────────┐
│ Kartu Buku & Reader  │              │ Komponen Avatar UI    │               │ Shell & Direktori    │
│ Thumbnails           │              │ (Sidebar/Settings/    │               │ Member / Buku        │
│ (Zero-Spinner Render)│              │  Member Directory)    │               │ (Instant Initial UI) │
└──────────────────────┘              └───────────────────────┘               └──────────────────────┘
```

#### Penanganan Kondisi Khusus & Keamanan
- **Kedaluwarsa *Signed URL* (TTL):** *Signed URL* disimpan di RAM dengan masa berlaku ~50 menit (dari TTL server 60 menit). Apabila suatu gambar mengalami `onError` akibat token kadaluarsa atau terputus sementara, komponen otomatis menghapus entri cache path tersebut dan melakukan *re-sign* ulang satu kali secara senyap.
- **Anti Kebocoran Sesi (*Race Condition*):** Setiap pekerjaan *warmup* terikat pada `userId` aktif; jika pengguna berganti akun atau *logout* di tengah proses *preload*, hasil *promise* lama diabaikan dan seluruh cache RAM dikosongkan.
- **Kompatibilitas Offline / Koneksi Lambat:** Jika browser sedang offline atau timeout, *warmup* berhenti aman tanpa memblokir pengguna masuk ke dashboard, dan mekanisme standar komponen tetap siap memuat ulang saat koneksi pulih.
