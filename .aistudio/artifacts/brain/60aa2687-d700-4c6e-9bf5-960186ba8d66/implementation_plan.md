# Rencana UI Refresh — Maktabah Elektronik (Minimalist Modern Digital Library)

## 1. Tujuan & Prinsip Desain
Pembaruan ini memfokuskan penyegaran antarmuka pengguna (**UI/UX Refresh**) di seluruh aplikasi Maktabah Elektronik dengan pendekatan **Minimalist Modern Digital Library**, sambil menjaga sepenuhnya identitas visual asli dan fungsionalitas sistem yang sudah berjalan.

- **Identitas & Warna Asli Tetap Dipertahankan:** Logo kaligrafi Arab (`مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ`) tidak diubah bentuk, tulisan, maupun komposisinya. Palet warna asli (**Hijau Tua**, **Emas/Aksen Mint**, **Cokelat Hangat**, **Hitam**, **Putih Gading**, dan **Krem Hangat**) tetap menjadi identitas tunggal di seluruh mode tema (`Light`, `Brown`, dan `Dark`).
- **Permukaan Tenang & Satu Tingkat Elevasi:** Menghilangkan kartu bertumpuk di dalam kartu (*nested card sandwiches*), bayangan tebal berlebih, efek kilau (*shimmer*), serta animasi memantul (*bounce*) pada notifikasi/tombol. Menggantinya dengan garis batas tipis (`1px`), radius sudut yang seragam, dan ruang kosong (*whitespace*) yang proporsional.
- **Disiplin Tipografi & Zero-Pill Metadata:** Mempertahankan paduan tipografi *editorial serif* (`Amiri`) dan *clean sans* (`Plus Jakarta Sans`), menegakkan `tabular-nums` pada semua angka statistik/halaman/durasi, serta mengganti label pil bertumpuk pada metadata buku dengan pemisah tipografi halus (`·`).
- **Transisi Cepat & Responsif:** Efek *hover* dan transisi dibatasi halus (`<= 200ms`) dan responsif di layar *desktop*, *tablet*, maupun *mobile*.

---

## 2. Arsitektur Tata Letak per Area

### A. Gerbang Autentikasi (Welcome, Login, Register, Lupa Sandi, Reset Sandi)
```
+------------------------------------+------------------------------+
|  [Logo Maktabah Asli]              |  Panel Geometris Tenang      |
|  [Beranda]         [ID | EN | PWA] |  ──────────────────────────  |
|                                    |  Garis Geometris Halus       |
|  Judul Halaman                     |  Ringkasan Katalog Privat    |
|  Subjudul singkat yang tenang      |                              |
|                                    |  • Akses Terautentikasi      |
|  [ Kolom Input Bersih 1px Border ] |  • Naskah Terverifikasi      |
|  [ Tombol Aksi Utama Solid       ] |  • Standar Klasifikasi DDC   |
|  [ Tautan Sekunder               ] |                              |
|                                    |  Hak Cipta © 2026 [Logo]     |
+------------------------------------+------------------------------+
```
- **Panel Kiri (Formulir):** Tata letak lebih lapang, menghapus pil dekoratif dan efek *shimmer* pada tombol, menyeragamkan tinggi dan fokus input (`1px` border halus + focus ring tipis), serta menyajikan pesan keamanan secara ringkas dan menyatu.
- **Panel Kanan (Geometris Minimalis):** Mengganti ornamen partikel mengambang, efek *blur glow* berlapis, dan kartu interaktif bertumpuk dengan latar hijau tua yang tenang, motif garis geometris Islami statis tipis, tipografi hierarki yang jelas, serta daftar fitur ringkas tanpa bayangan berat. Pada layar *mobile*, panel dekoratif diringkas agar formulir menjadi fokus utama.

### B. Area Pemustaka (Discover, Categories, My Library, Favourites, Dashboard, Detail Buku)
```
+--------------+----------------------------------------------------+
| Sidebar      | Bilah Pencarian & Filter Terpadu (Lapang & Sejajar)|
|              | ────────────────────────────────────────────────── |
| [Logo Asli]  | Strip Lanjutkan Membaca (Maks. 4 Kartu Datar)      |
|              |                                                    |
| • Dashboard  | Grid Katalog Buku Editorial Minimalis (2 / 4 Kolom)|
| • Discover   | +------------+ +------------+ +------------+       |
| • Categories | | [Sampul    | | [Sampul    | | [Sampul    |       |
| • My Library | |  Tajam]    | |  Tajam]    | |  Tajam]    |       |
| • Favourites | |  Bookmark/ | |  Bookmark/ | |  Bookmark/ |       |
| ──────────── | |  Favorit]  | |  Favorit]  | |  Favorit]  |       |
| • Settings   | | Judul      | | Judul      | | Judul      |       |
| • Logout     | | Subjudul   | | Subjudul   | | Subjudul   |       |
|              | | Penulis    | | Penulis    | | Penulis    |       |
| [Tema]       | | Kat · Thn  | | Kat · Thn  | | Kat · Thn  |       |
| [Profil]     | +------------+ +------------+ +------------+       |
+--------------+----------------------------------------------------+
```
- **Sidebar & Mobile Header:** Navigasi bersih dengan pemisah tipis, indikator menu aktif yang tenang tanpa bayangan mencolok, serta panel profil dan pemilih tema yang ringkas di bagian bawah.
- **Grid Kartu Buku Editorial Datar (*Discover*, *My Library*, *Favourites*):** Menggantikan kartu 3D berat di grid katalog dengan kartu editorial datar berproporsi bersih: bingkai sampul `3:4` tajam, tombol aksi cepat (Simpan & Favorit) yang tertata rapi di sudut sampul, indikator progres membaca tipis di tepi bawah sampul, serta metadata buku bertingkat rapi (`Kategori · Tahun · DDC`, Judul, Subjudul miring opsional, Penulis).
- **Preview Buku 3D Tetap Dipertahankan pada Modal Detail & Rak Khusus:** Saat pemustaka mengklik buku, **Modal Detail Buku** tetap menampilkan pratinjau **Buku 3D Interaktif** (putar 3D, *drag*, *reset*) di sebelah kiri, dipadukan dengan tabel metadata bibliografi (*definition grid* dengan garis pembatas tipis untuk Penerbit, Tahun, ISBN, Halaman, Bahasa, Penerjemah, Judul Asli, DDC), progres baca, serta rekomendasi *Naskah Serumpun* yang dirapikan.
- **Dashboard Pemustaka & Kategori:** Merapikan padding, kontras, pemisah garis tipis, angka `tabular-nums`, dan konsistensi tombol pada halaman *Dashboard* (termasuk obor/streak, Maqam, lencana, & Rak 3D) serta halaman *Categories* (rak folder arsip 3D) tanpa menghapus fitur atau mengubah data.

### C. Area Pustakawan (Dashboard, Books, Categories, Members, DDC, Activity)
- **Sidebar Gelap Minimalis:** Mempertahankan sidebar hijau gelap `#0D3222` dengan penekanan garis aktif yang bersih, jarak antar item proporsional, dan penyesuaian kontras teks di semua mode tema.
- **Dashboard Pustakawan:** 4 kartu metrik utama dengan elevasi tunggal (garis tipis + hover halus), angka besar `tabular-nums`, grafik batang distribusi kategori dan daftar aktivitas terbaru yang lebih lapang tanpa kartu di dalam kartu, serta bingkai Pratinjau Rak Katalog 3D yang bersih.
- **Manajemen Katalog, Kategori, Pemustaka, DDC, & Aktivitas:** Menyeragamkan bilah filter/pencarian sejajar, merapikan kepadatan baris tabel dan kartu, menyederhanakan badge status dan tombol aksi agar cepat dipindai, serta merapikan tata letak modal formulir Tambah/Edit Buku (termasuk metadata Subjudul, Judul Asli, Penerjemah, dan Bahasa) dalam bahasa Indonesia dan Inggris.

### D. Pembaca PDF & Komponen Bersama (Toolbar Reader, Pengaturan, Footer)
- **Toolbar Pembaca PDF:** Merapikan pengelompokan tombol (Navigasi Mode Flipbook 3D / Tunggal / PDF Standar, Menu Pemulihan Halaman Kosong, Timer Sesi, Audio, Tema Kertas, Daftar Isi/Cari/Bookmark, Kutip, Layar Penuh, Tutup) dengan pembatas tipis yang konsisten serta jarak sentuh nyaman di *mobile* dan *desktop*.
- **Halaman Pengaturan & Footer:** Menyederhanakan kartu profil, kartu anggota digital, pengaturan tema/bahasa, dan formulir ganti kata sandi agar sejajar bersih; serta membuat *footer* lebih ramping dan selaras dengan logo asli.

---

## 3. Batasan Teknis & Keamanan yang Dijaga
1. Tidak ada perubahan pada logika autentikasi Supabase, *route guard* privat, peran (`member` & `librarian`), maupun kebijakan RLS & Storage privat.
2. Tidak ada perubahan pada skema database, migrasi SQL, API layanan katalog/progres/DDC, atau data/sampul/konten PDF buku.
3. Dukungan dwibahasa penuh (**Bahasa Indonesia** dan **Bahasa Inggris**) serta 3 mode tema (**Light**, **Brown**, **Dark**) tetap sinkron dan diuji kontrasnya.

---

## 4. Rencana Verifikasi
Setelah seluruh pembaruan UI diterapkan:
1. Menjalankan rangkaian pengujian unit dan integrasi (`npm test`) untuk memastikan zero regresi fungsional.
2. Menjalankan kompilasi build (`npm run build`) dan pemeriksaan lint (`npm run lint`) untuk memastikan bebas galat sintaks maupun tipe TypeScript.
3. Memeriksa konsistensi tampilan pada viewport *desktop*, *tablet*, dan *mobile*, serta menguji transisi tema (`Light`, `Brown`, `Dark`) dan pergantian bahasa (`ID` / `EN`).
