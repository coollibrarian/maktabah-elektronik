# Product Requirements Document (PRD)

## Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ

**Versi:** 1.0  
**Status:** Baseline produk untuk pembangunan dari nol  
**Tanggal:** 30 Oktober 2026  
**Pemilik produk:** Pengelola Maktabah Elektronik  
**Jenis produk:** Aplikasi perpustakaan digital berbasis web  
**Model penggunaan:** Portofolio non-komersial; dimulai dengan sekitar 10 e-book, tanpa batas jumlah buku yang ditanamkan di aplikasi.

---

## 1. Ringkasan Produk

Maktabah Elektronik adalah aplikasi perpustakaan digital yang memungkinkan pemustaka yang sudah terdaftar dan login untuk menemukan, menyimpan, dan membaca koleksi e-book. Pustakawan memiliki area administrasi terpisah untuk mengelola katalog, kategori, data pemustaka, klasifikasi DDC, serta melihat statistik dan riwayat aktivitas koleksi.

**Katalog bersifat privat bagi pengguna terautentikasi.** Pengunjung yang belum login hanya dapat melihat Welcome Page dan halaman autentikasi. Mereka tidak dapat melihat judul, cover, kategori, detail buku, atau data koleksi melalui antarmuka maupun API.

Proyek dibangun ulang dari nol. Tidak ada migrasi data atau kode dari proyek Firebase/Supabase sebelumnya. Supabase menjadi satu-satunya backend agar Authentication, database, dan penyimpanan file berada dalam satu layanan.

### 1.1 Sasaran utama

1. Menyediakan pengalaman perpustakaan digital yang nyaman dan responsif.
2. Memisahkan hak akses Pustakawan dan Pemustaka.
3. Memastikan katalog hanya dapat diakses setelah login.
4. Memungkinkan pustakawan mengelola buku tanpa batas jumlah buatan di tingkat aplikasi.
5. Menyediakan dashboard pustakawan dengan statistik yang berasal dari data aktual.
6. Menyediakan pembaca PDF untuk e-book privat.
7. Mengutamakan keamanan data, file, autentikasi, dan riwayat aktivitas.
8. Mengutamakan layanan gratis selama kuota dan ketentuan layanan masih mencukupi.

### 1.2 Prinsip produk

- **Private by default:** katalog dan file buku tidak tersedia bagi pengunjung anonim.
- **One backend:** Supabase adalah satu-satunya backend.
- **Two roles only:** `librarian` dan `member`.
- **Real data only:** tidak ada angka statistik, akun, atau buku dummy dalam produksi.
- **No artificial catalog cap:** aplikasi tidak membatasi jumlah buku menjadi 10, 100, atau angka tetap lainnya. Kapasitas aktual tetap bergantung pada kuota database dan storage.
- **Auditability:** perubahan katalog dan DDC dicatat dalam riwayat yang tidak dapat diubah oleh klien biasa.
- **Responsive and accessible:** dapat digunakan di desktop, tablet, dan ponsel.

---

## 2. Pengguna dan Role

Aplikasi hanya memiliki dua role.

### 2.1 Pemustaka (`member`)

Pemustaka adalah pengguna yang mendaftar sendiri atau masuk menggunakan akun yang sudah tersedia.

Hak dan fitur:
- Register menggunakan email dan password.
- Login menggunakan email dan password atau Google Sign-In.
- Verifikasi email jika pengaturan Supabase Auth mengaktifkannya.
- Meminta reset password melalui email.
- Mengganti password saat sudah login.
- Mengubah nama tampilan dan foto profil sendiri.
- Melihat katalog dan kategori setelah login.
- Mencari dan memfilter buku.
- Membuka detail buku.
- Menambahkan atau menghapus buku dari My Library.
- Menambahkan atau menghapus buku dari Favourites.
- Membaca PDF yang tersedia dan diizinkan untuk dibaca.
- Logout.

Pemustaka tidak boleh:
- Membuat atau mengubah role menjadi `librarian`.
- Mengelola metadata buku atau kategori.
- Mengakses dashboard pustakawan.
- Mengakses profil pribadi pengguna lain.
- Mengakses file PDF dengan melewati pemeriksaan autentikasi dan hak akses.

### 2.2 Pustakawan (`librarian`)

Pustakawan adalah pengguna yang role-nya diberikan melalui proses administratif tepercaya, bukan melalui formulir registrasi publik.

Hak dan fitur:
- Mengakses dashboard pustakawan.
- Melihat statistik koleksi dan pemustaka.
- Menambah, mengedit, menerbitkan, mengarsipkan, dan memulihkan buku.
- Mengelola kategori.
- Mengelola metadata bibliografi dan klasifikasi DDC.
- Melihat daftar pemustaka dan informasi profil yang diperlukan untuk administrasi.
- Melihat riwayat aktivitas katalog.
- Melihat riwayat perubahan DDC.
- Mengunggah dan mengganti cover serta PDF buku.
- Logout.

Ketentuan role:
- Registrasi publik selalu menghasilkan role `member`.
- Tidak ada pilihan role pustakawan di halaman register.
- Pustakawan awal ditetapkan secara manual melalui Supabase Dashboard/SQL Editor atau mekanisme administratif server-side yang aman.
- `service_role` key tidak boleh berada di browser, repository publik, atau environment variable frontend.
- Pengguna tidak boleh mengubah role sendiri melalui tabel `profiles`.

---

## 3. Alur Autentikasi dan Pembatasan Katalog

### 3.1 Aturan utama

Pengunjung yang belum memiliki sesi autentikasi tidak boleh melihat katalog. Ini harus ditegakkan pada tiga lapisan:

1. **Frontend routing:** halaman privat tidak dirender sebelum sesi diverifikasi.
2. **Database RLS:** role `anon` tidak dapat membaca tabel katalog atau data pengguna.
3. **Storage policies:** role `anon` tidak dapat membaca bucket cover, avatar, atau PDF privat.

Menyembunyikan komponen katalog pada frontend saja tidak dianggap sebagai pengamanan yang cukup.

### 3.2 Halaman publik yang diperbolehkan

Pengunjung tanpa login hanya dapat mengakses:
- Welcome Page.
- Login.
- Register.
- Forgot Password.
- Halaman konfirmasi/reset password sesuai alur Supabase Auth.
- Halaman legal/informasi statis bila kelak dibutuhkan.

Tidak boleh ada judul buku, cover buku, kategori, rekomendasi buku, detail buku, atau statistik katalog pada halaman publik.

### 3.3 Alur halaman

| Kondisi | Tujuan |
|---|---|
| Pengunjung membuka `/` tanpa sesi | Welcome Page |
| Pengunjung membuka `/login` | Halaman Login |
| Pengunjung membuka `/register` | Halaman Register |
| Pengunjung membuka `/discover` tanpa sesi | Redirect ke `/login` |
| Pengunjung membuka detail buku tanpa sesi | Redirect ke `/login` |
| Login berhasil sebagai `member` | `/discover` |
| Login berhasil sebagai `librarian` | `/admin/dashboard` |
| Member membuka dashboard pustakawan | Access denied / redirect ke `/discover` |
| Librarian membuka halaman member | Akses sesuai kebijakan role; default ke dashboard |
| Logout | Bersihkan state privat dan kembali ke Welcome Page |
| Sesi kedaluwarsa | Halaman privat dikunci sampai autentikasi pulih |

### 3.4 Fitur autentikasi

- Email/password registration.
- Email/password login.
- Google Sign-In.
- Email verification sesuai konfigurasi proyek.
- Forgot password dan password recovery.
- Change password saat pengguna sudah login.
- Persistent session melalui Supabase Auth.
- Auth state listener untuk login, logout, token refresh, dan perubahan sesi.
- Loading screen selama status sesi dan role sedang diperiksa.
- Pesan error yang jelas dan tidak membocorkan informasi sensitif.

### 3.5 Pengelolaan profil

Pemustaka dapat mengubah:
- Nama tampilan.
- Foto profil.
- Password melalui Supabase Auth.

Email akun dan role tidak dapat diubah melalui formulir profil biasa. Perubahan email, bila kelak disediakan, harus menggunakan alur verifikasi email Supabase Auth.

---

## 4. Desain dan Pengalaman Pengguna (UI/UX)

### 4.1 Identitas visual

- Nama Arab/logo: **مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ**.
- Identitas logo menggunakan tulisan Arab saja. Jangan membuat logo Latin tambahan.
- Palet: hijau tua, emas, cokelat, hitam, putih gading, dan krem hangat.
- Hindari warna biru dominan pada referensi layar login CryptoBox.
- Gaya: profesional, tenang, modern, bersih, dan tidak dipenuhi efek dekoratif.

Palet awal yang dapat digunakan sebagai design tokens (dapat disesuaikan saat implementasi):

| Token | Warna awal | Penggunaan |
|---|---|---|
| `primary-green` | `#174B35` | Tombol utama, identitas, navigasi aktif |
| `gold` | `#D9B76A` | Aksen, ikon, highlight |
| `warm-cream` | `#F5F0E6` | Latar utama |
| `warm-brown` | `#594A3B` | Teks sekunder/aksen |
| `near-black` | `#211E19` | Teks utama/sidebar |
| `white` | `#FFFFFF` | Form dan kartu |

### 4.2 Welcome Page, Login, Register

Mengikuti referensi layar autentikasi dua panel:
- Satu card besar di tengah layar dengan sudut membulat.
- Panel kiri terang untuk formulir.
- Panel kanan berisi ilustrasi atau pola geometris bertema buku, ilmu pengetahuan, dan perpustakaan.
- Panel dekoratif menggunakan hijau tua dengan aksen emas/cokelat.
- Logo Arab saja ditempatkan di area panel formulir.
- Tidak ada katalog atau cover buku pada Welcome Page.
- Desktop: dua panel berdampingan.
- Mobile: formulir menjadi fokus utama; panel dekoratif boleh diperkecil atau disembunyikan.

**Login:** email, password, show/hide password, remember session bila relevan, forgot password, tombol masuk, tombol Google, tautan ke Register.

**Register:** nama lengkap, email, password, konfirmasi password, tombol buat akun, tautan ke Login. Role tidak ditampilkan dan ditetapkan otomatis sebagai `member`.

### 4.3 Antarmuka Pemustaka

Mengacu pada komposisi referensi BookBase, bukan menyalin merek atau asetnya.

Karakteristik:
- Sidebar kiri yang ringkas.
- Header dengan pencarian.
- Area rekomendasi/koleksi pilihan yang diambil dari data nyata.
- Filter kategori.
- Grid kartu buku dengan cover, judul, penulis, dan informasi singkat.
- Panel detail buku yang dapat dipilih pada layar lebar.
- Tampilan responsif untuk ponsel.

Menu pemustaka:
1. Discover.
2. Categories.
3. My Library.
4. Favourites.
5. Settings.
6. Logout.

Menu yang tidak termasuk: Audio Books, Download/Download Manager, Support, DDC Guide, dan panel lonceng notifikasi.

### 4.4 Dashboard Pustakawan

Mengacu pada referensi dashboard Archivium untuk struktur administrasi, dengan identitas warna Maktabah Elektronik.

Karakteristik:
- Sidebar gelap.
- Latar utama krem hangat.
- Kartu statistik yang ringkas.
- Grafik dan tabel yang dapat dibaca.
- Area aktivitas terbaru/antrean pengelolaan.
- Tidak menggunakan angka atau grafik dummy.

Menu pustakawan:
1. Dashboard.
2. Books.
3. Categories.
4. Members.
5. DDC Management.
6. Activity History.
7. Settings.
8. Logout.

### 4.5 Responsivitas dan aksesibilitas

- Layout desktop, tablet, dan mobile.
- Kontras teks dan tombol memadai.
- Label input jelas dan terhubung dengan input.
- Navigasi keyboard untuk formulir dan menu penting.
- Status loading, error, empty state, dan success state tersedia.
- Grafik memiliki label/tooltip dan ringkasan tekstual.
- Jangan menggunakan animasi berat atau efek yang mengganggu keterbacaan.

---

## 5. Fitur Pemustaka

### 5.1 Discover / Katalog

- Menampilkan buku aktif yang sudah siap dibaca.
- Search berdasarkan judul, penulis, penerbit, ISBN, dan kata kunci relevan.
- Filter kategori dan status DDC bila diperlukan.
- Sorting berdasarkan judul, penulis, terbaru, atau urutan relevan.
- Pagination atau infinite scrolling dengan query database; tidak mengambil seluruh katalog sekaligus.
- Tidak ada batas jumlah buku yang ditanamkan dalam kode.
- Katalog hanya dimuat setelah autentikasi berhasil.

### 5.2 Kartu dan detail buku

Kartu buku minimal menampilkan:
- Cover.
- Judul.
- Penulis.
- Kategori.
- Aksi membuka detail.

Detail buku dapat menampilkan:
- Judul dan penulis.
- Penerbit dan tahun terbit.
- ISBN jika tersedia.
- Deskripsi/sinopsis.
- Kategori.
- Informasi DDC yang pantas ditampilkan kepada pemustaka.
- Jumlah halaman jika tersedia.
- Tombol Read Now.
- Tombol simpan ke My Library.
- Tombol Favorite.

Buku yang belum siap diterbitkan, diarsipkan, atau tidak memiliki file PDF yang valid tidak ditampilkan sebagai buku siap baca untuk pemustaka.

### 5.3 My Library

- Menambahkan buku ke koleksi pribadi.
- Menghapus buku dari koleksi pribadi.
- Menampilkan koleksi milik pengguna yang sedang login saja.
- Mencegah duplikasi pasangan `user_id + book_id`.
- Jika buku diarsipkan pustakawan, buku tidak dapat dibaca lagi; tampilkan status yang sesuai atau sembunyikan dari koleksi aktif tanpa menghapus jejak data pribadi.

### 5.4 Favourites

- Menambah dan menghapus favorit.
- Menampilkan favorit milik pengguna yang sedang login saja.
- Mencegah duplikasi pasangan `user_id + book_id`.

### 5.5 PDF Reader

- PDF diambil dari bucket private setelah pemeriksaan hak akses.
- Signed URL bersifat sementara atau file dibaca sebagai Blob yang terautentikasi.
- Jangan menyimpan signed URL di tabel buku.
- Reader mendukung halaman sebelumnya/berikutnya, halaman pertama/terakhir, input nomor halaman, zoom, fullscreen, dan indikator posisi.
- Desktop dapat menggunakan tampilan dua halaman/flipbook jika performanya memadai.
- Mobile menggunakan tampilan satu halaman yang nyaman.
- Sediakan tema baca terang, sepia/hangat, dan gelap bila layak.
- Tangani file tidak ditemukan, akses ditolak, PDF rusak, dan koneksi terputus dengan pesan yang jelas.
- Signed URL harus dapat diperbarui selama sesi baca bila diperlukan.

---

## 6. Fitur Pustakawan dan Dashboard

### 6.1 Kartu statistik

Statistik minimal:
- Total buku aktif.
- Total pemustaka terdaftar.
- Buku baru ditambahkan dalam periode tertentu.
- Buku diperbarui dalam periode tertentu.
- Buku diarsipkan/dihapus dalam periode tertentu.
- Distribusi buku berdasarkan kategori.
- Status verifikasi DDC.

Semua angka diambil dari database. Bila belum ada data, tampilkan nol dan empty state yang informatif, bukan angka contoh.

### 6.2 Grafik

- Penambahan buku per bulan.
- Update dan pengarsipan buku per bulan.
- Distribusi koleksi berdasarkan kategori.
- Distribusi status DDC.
- Pertumbuhan akun pemustaka dari waktu ke waktu, bila data registrasi tersedia.

Rentang waktu grafik dapat dipilih, misalnya 30 hari, 90 hari, 12 bulan, dan seluruh periode. Periode harus diterapkan melalui query/view/database function yang sesuai.

### 6.3 Pengelolaan buku

- Tambah buku.
- Edit metadata.
- Upload/ganti cover.
- Upload/ganti PDF.
- Mengatur kategori.
- Mengelola data DDC.
- Menyimpan draft sebelum diterbitkan.
- Menerbitkan buku setelah persyaratan metadata dan file terpenuhi.
- Soft delete/archive.
- Restore buku yang diarsipkan.

Tidak ada hard delete rutin dari UI. Penghapusan permanen hanya dapat dilakukan melalui prosedur administratif yang terpisah dan tidak menjadi alur harian.

### 6.4 Form metadata buku

Field yang disarankan:
- Judul (wajib).
- Penulis (wajib).
- Penerbit.
- Tahun terbit.
- ISBN.
- Deskripsi/sinopsis.
- Bahasa.
- Jumlah halaman.
- Kategori.
- Nomor DDC.
- Label subjek DDC.
- Status DDC: `unverified`, `verified`, `rejected`.
- Sumber otoritatif DDC.
- Cover.
- File PDF.

DDC tidak boleh dikarang. Status `verified` harus mencatat pustakawan yang melakukan verifikasi, waktu verifikasi, dan sumber otoritatif. Pustakawan harus dapat mengedit metadata bibliografi tanpa otomatis mengubah catatan verifikasi DDC.

### 6.5 Manajemen pemustaka

- Daftar pemustaka dengan pagination dan pencarian.
- Lihat profil dasar yang diperlukan.
- Tanggal bergabung.
- Status/aktivitas akun jika tersedia dari sumber yang sah.
- Tidak menampilkan password atau token autentikasi.
- Pustakawan tidak boleh melihat atau mengubah password pemustaka.
- Perubahan role tetap melalui jalur administratif tepercaya, bukan dengan mengubah field dari UI daftar anggota.

### 6.6 Activity History

Catat peristiwa katalog:
- Buku dibuat.
- Metadata buku diperbarui.
- Cover/PDF diganti.
- Buku diterbitkan.
- Buku diarsipkan.
- Buku dipulihkan.
- Kategori dikelola.
- DDC diusulkan, diverifikasi, ditolak, atau diperbarui.

Setiap aktivitas minimal mencatat actor ID, jenis tindakan, target buku/kategori, waktu, dan ringkasan perubahan. Catatan audit dibuat melalui database trigger atau mekanisme server-side tepercaya; klien tidak boleh bebas memalsukan actor ID atau mengubah/menghapus riwayat.

---

## 7. Backend dan Arsitektur Teknis

### 7.1 Stack yang ditetapkan

| Lapisan | Teknologi |
|---|---|
| Frontend | React + TypeScript |
| Build tool | Vite |
| Backend platform | Supabase |
| Authentication | Supabase Auth |
| Database | Supabase PostgreSQL |
| File storage | Supabase Storage |
| Data authorization | PostgreSQL Row Level Security (RLS) |
| Storage authorization | Supabase Storage Policies |
| PDF rendering | PDF.js; flipbook opsional setelah uji performa |
| Grafik | Library grafik React yang ringan dan terpelihara |
| Hosting | Vercel Hobby untuk portofolio non-komersial, sesuai ketentuan layanan |

Firebase tidak digunakan pada proyek ini.

### 7.2 Skema tabel awal

Skema berikut adalah baseline konseptual. Nama/tipe kolom final perlu diselaraskan dengan SQL migration yang dibuat sebelum implementasi.

#### `profiles`

- `id uuid primary key references auth.users(id)`.
- `email text` (disinkronkan secara tepercaya dari Auth bila diperlukan untuk daftar pemustaka).
- `display_name text`.
- `avatar_path text null`.
- `role text not null default 'member' check (role in ('member','librarian'))`.
- `created_at timestamptz`.
- `updated_at timestamptz`.

Role tidak boleh diubah oleh pengguna melalui update profil biasa. Profil member dibuat otomatis setelah registrasi melalui trigger tepercaya atau mekanisme server-side.

#### `categories`

- `id uuid primary key`.
- `name text not null`.
- `slug text unique not null`.
- `description text null`.
- `ddc_class_code text null`.
- `parent_id uuid null references categories(id)` untuk hierarki bila diperlukan.
- `created_at timestamptz`.
- `updated_at timestamptz`.

#### `books`

- `id uuid primary key`.
- `title text not null`.
- `author text not null`.
- `publisher text null`.
- `publication_year integer null`.
- `isbn text null`.
- `description text null`.
- `language text null`.
- `page_count integer null`.
- `category_id uuid null references categories(id)`.
- `cover_path text null`.
- `pdf_path text null`.
- `ddc_number text null`.
- `ddc_subject_label text null`.
- `ddc_status text not null default 'unverified' check (ddc_status in ('unverified','verified','rejected'))`.
- `ddc_source_name text null`.
- `ddc_verified_by uuid null references profiles(id)`.
- `ddc_verified_at timestamptz null`.
- `status text not null default 'draft' check (status in ('draft','published','archived'))`.
- `created_by uuid null references profiles(id)`.
- `updated_by uuid null references profiles(id)`.
- `created_at timestamptz`.
- `updated_at timestamptz`.
- `deleted_at timestamptz null` (atau diselaraskan dengan status archived).

Buku hanya boleh berstatus `published` jika metadata wajib lengkap dan cover/PDF yang diwajibkan benar-benar telah berhasil diunggah. Pemeriksaan keberadaan object Storage harus dilakukan secara tepercaya; jangan hanya mengandalkan string path dari browser.

#### `my_library`

- `user_id uuid references profiles(id)`.
- `book_id uuid references books(id)`.
- `added_at timestamptz`.
- Primary key/unique constraint pada `(user_id, book_id)`.

#### `favourites`

- `user_id uuid references profiles(id)`.
- `book_id uuid references books(id)`.
- `added_at timestamptz`.
- Primary key/unique constraint pada `(user_id, book_id)`.

#### `book_activity`

- `id bigint generated identity primary key`.
- `book_id uuid null references books(id)`.
- `actor_id uuid null references profiles(id)`.
- `action text not null`.
- `changed_fields jsonb null`.
- `summary text null`.
- `created_at timestamptz`.

Riwayat dibuat melalui trigger atau fungsi server-side tepercaya. Pengguna biasa tidak boleh mengubah atau menghapus catatan.

#### `ddc_change_history`

- `id bigint generated identity primary key`.
- `book_id uuid not null references books(id)`.
- `actor_id uuid null references profiles(id)`.
- `actor_name text null` (snapshot tampilan, bukan bukti otorisasi).
- `action text not null`.
- `previous_number text null`.
- `new_number text null`.
- `previous_status text null`.
- `new_status text null`.
- `previous_verified_by uuid null`.
- `previous_verified_at timestamptz null`.
- `notes text null`.
- `created_at timestamptz not null`.

Catatan DDC bersifat append-only untuk operasi aplikasi. Trigger mengisi actor dari sesi terautentikasi, bukan mempercayai actor ID bebas dari payload klien. Riwayat lama tidak boleh diubah/dihapus melalui UI pustakawan.

### 7.3 Hubungan utama

- Satu `profile` berasal dari satu `auth.users`.
- Satu buku dapat mempunyai satu kategori utama pada MVP.
- Satu pemustaka dapat menyimpan banyak buku pada `my_library`.
- Satu pemustaka dapat mempunyai banyak favorit pada `favourites`.
- Satu buku dapat mempunyai banyak catatan `book_activity` dan `ddc_change_history`.

Jika kebutuhan multi-kategori muncul, tambahkan tabel junction `book_categories` pada iterasi berikutnya, bukan membuat array kategori tanpa relasi.

---

## 8. Supabase Storage

Tiga bucket dibuat:

| Bucket | Akses | Tujuan |
|---|---|---|
| `book-covers` | Private | Sampul buku |
| `avatars` | Private | Foto profil |
| `ebooks-private` | Private | File PDF |

### 8.1 Konvensi path

- Cover: `book-covers/{book_id}/{filename}`.
- PDF: `ebooks-private/{book_id}/{filename}.pdf`.
- Avatar: `avatars/{user_id}/{filename}`.

Path disimpan dalam tabel; URL signed tidak disimpan sebagai URL permanen.

### 8.2 Kebijakan file

- Pengguna anon tidak dapat membaca file.
- Pengguna authenticated hanya dapat membaca cover/ebook setelah kebijakan akses terpenuhi.
- Hanya librarian yang dapat upload, mengganti, atau menghapus cover dan PDF buku.
- Member hanya dapat upload, mengganti, dan menghapus avatar miliknya sendiri.
- Pustakawan dapat melihat avatar yang dibutuhkan untuk administrasi anggota, sesuai policy.
- Validasi MIME type dan ukuran file wajib dilakukan di frontend dan Storage policy/configuration sejauh didukung.
- Upload memakai nama/path unik agar file lama tidak tertimpa secara tidak sengaja.
- Jika metadata database gagal disimpan setelah upload, sediakan kompensasi penghapusan file orphan yang aman.
- Penggantian file: unggah file baru dan simpan path baru dahulu; file lama baru dihapus setelah commit metadata berhasil.

Ukuran awal aplikasi yang disarankan (dapat disesuaikan dengan batas proyek): cover maksimum sekitar 5 MB dan PDF maksimum sekitar 50 MB. Batas akhir harus disesuaikan dengan paket dan konfigurasi Storage yang benar-benar aktif.

---

## 9. Kebijakan Keamanan dan RLS

### 9.1 Prinsip umum

- RLS aktif pada semua tabel yang dapat diakses melalui Supabase API.
- Tidak ada tabel katalog yang dapat dibaca oleh role `anon`.
- Role UI tidak pernah dianggap sebagai satu-satunya lapisan otorisasi.
- Role `member`/`librarian` disimpan dan dikelola secara tepercaya.
- Gunakan Supabase publishable key/anon key hanya di frontend bersama RLS yang benar.
- `service_role` key hanya boleh digunakan di lingkungan administratif/server yang terlindungi.
- Validasi input di database, bukan hanya di komponen React.
- Fungsi `SECURITY DEFINER`, jika dipakai, harus memiliki `search_path` yang aman dan hak minimum.

### 9.2 Matriks akses awal

| Resource | Anon | Member | Librarian |
|---|---:|---:|---:|
| Welcome/login/register statis | Boleh | Boleh | Boleh |
| `books` aktif/published | Tidak | Baca | Baca/tulis/arsip/pulihkan |
| `books` draft/archived | Tidak | Tidak | Baca/tulis |
| `categories` | Tidak | Baca | Baca/tulis |
| `profiles` | Tidak | Profil sendiri | Baca profil dasar anggota |
| `my_library` | Tidak | Milik sendiri | Akses administratif hanya bila benar-benar diperlukan |
| `favourites` | Tidak | Milik sendiri | Tidak perlu akses default |
| `book_activity` | Tidak | Tidak | Baca |
| `ddc_change_history` | Tidak | Tidak (MVP) | Baca |
| Storage cover/PDF | Tidak | Sesuai hak baca buku | Baca/tulis sesuai tugas |
| Storage avatar | Tidak | Sesuai policy authenticated | Baca untuk administrasi; tidak otomatis boleh mengganti avatar orang lain |

### 9.3 Keamanan role

- Trigger pembuatan profile memberi `member` sebagai default.
- Tidak ada endpoint publik untuk menetapkan `librarian`.
- Role librarian ditetapkan melalui Dashboard/SQL Editor sebagai tindakan pemilik proyek atau fungsi administratif tepercaya.
- Update profil oleh pemilik hanya boleh mengubah display name, avatar path, dan kolom profil non-sensitif yang disetujui.
- Perubahan role dari browser ditolak oleh RLS/trigger.

### 9.4 Keamanan PDF

- Bucket `ebooks-private` selalu private.
- Pengguna harus login dan memenuhi hak baca buku sebelum file diakses.
- Aplikasi menghasilkan signed URL sementara setelah otorisasi atau mengunduh sebagai Blob terautentikasi.
- Signed URL tidak dicatat di tabel `books`, log publik, atau analitik.
- Logout menghapus state reader dan URL sementara dari aplikasi.

---

## 10. Dashboard Analytics dan Definisi Statistik

Definisi statistik harus konsisten dan terdokumentasi:

- **Total koleksi aktif:** jumlah buku dengan status `published` dan belum diarsipkan.
- **Total pemustaka:** jumlah profile dengan role `member` yang tidak dihapus/nonaktif sesuai skema akun.
- **Buku baru:** jumlah aktivitas `created` dalam rentang tanggal yang dipilih.
- **Buku diperbarui:** jumlah aktivitas `updated` dalam rentang tanggal.
- **Buku diarsipkan:** jumlah aktivitas `archived` dalam rentang tanggal.
- **Distribusi kategori:** jumlah buku aktif per kategori.
- **Status DDC:** jumlah buku aktif berdasarkan `unverified`, `verified`, dan `rejected`.
- **Riwayat aktivitas:** daftar event terbaru dengan actor, action, target, dan timestamp.

Perhitungan harus menggunakan query, view, atau RPC database yang sesuai. Jangan menghitung statistik hanya dari halaman yang kebetulan sedang dimuat di browser.

---

## 11. Kebutuhan Non-Fungsional

### 11.1 Performa

- Query katalog menggunakan pagination dan indeks yang relevan.
- Pencarian tidak mengambil seluruh data ke browser.
- Cover menggunakan ukuran/format yang efisien.
- PDF dimuat sesuai kebutuhan reader; hindari merender seluruh halaman besar sekaligus jika tidak diperlukan.
- Statistik menggunakan query agregasi yang efisien.

### 11.2 Keandalan data

- Setiap buku memiliki UUID stabil.
- Relasi menggunakan foreign key.
- Operasi upload dan update metadata menangani kegagalan parsial.
- Soft delete lebih diutamakan daripada hard delete.
- Aktivitas dan audit disimpan secara terpisah dari data buku utama.
- Backup manual dilakukan sebelum perubahan skema besar atau perubahan data massal.

### 11.3 Privasi

- Email dan profil pemustaka tidak tersedia untuk publik.
- Jangan menyimpan password di database aplikasi.
- Jangan memasukkan token, password, service role key, atau secret ke log.
- Data personal hanya terlihat oleh pemilik dan pustakawan sesuai kebutuhan operasional.

### 11.4 Ketersediaan dan biaya

- Mulai dengan Supabase Free dan Vercel Hobby untuk portofolio non-komersial, selama sesuai ketentuan masing-masing layanan.
- Jangan mengaktifkan billing/upgrade tanpa persetujuan pemilik proyek.
- Tidak ada batas jumlah buku buatan di aplikasi, tetapi kapasitas database, storage, egress, dan kuota Auth tetap mengikuti paket layanan.
- Proyek gratis dapat memiliki keterbatasan tidur/penjedaaan, performa, backup, dan kuota. Periksa status dan ketentuan paket sebelum penggunaan publik.

---

## 12. Teknologi Frontend dan Struktur Implementasi

### 12.1 Environment variables

Frontend hanya boleh menggunakan konfigurasi publik yang memang dirancang untuk browser, misalnya:

- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_PUBLISHABLE_KEY` (atau anon key sesuai tipe key proyek)

Dilarang menggunakan:
- `service_role` key.
- Database password.
- Secret OAuth.
- Server private key.

Semua secret administratif harus disimpan di lingkungan server/administratif yang tepat, bukan di bundle Vite.

### 12.2 Route map konseptual

**Public/auth routes:**
- `/` — Welcome Page.
- `/login` — Login.
- `/register` — Register.
- `/forgot-password` — Forgot Password.
- `/reset-password` — Password Recovery.

**Member routes:**
- `/discover` — Katalog.
- `/categories` — Kategori.
- `/books/:id` — Detail buku.
- `/my-library` — Koleksi pribadi.
- `/favourites` — Favorit.
- `/reader/:id` — PDF Reader.
- `/settings` — Profil/password.

**Librarian routes:**
- `/admin/dashboard` — Dashboard statistik.
- `/admin/books` — Pengelolaan buku.
- `/admin/books/new` — Tambah buku.
- `/admin/books/:id/edit` — Edit buku.
- `/admin/categories` — Kategori.
- `/admin/members` — Daftar pemustaka.
- `/admin/ddc` — Pengelolaan DDC.
- `/admin/activity` — Riwayat aktivitas.
- `/admin/settings` — Pengaturan profil pustakawan.

Semua route selain public/auth wajib melewati pemeriksaan session dan role.

---

## 13. Tahapan Implementasi

Pengerjaan dilakukan bertahap agar fondasi keamanan dan database tidak perlu dibongkar ulang.

### Phase 0 — Project setup

- Buat Supabase project baru.
- Buat aplikasi React + TypeScript + Vite.
- Siapkan environment variables.
- Hubungkan Supabase client.
- Jangan membuat data dummy.

**Exit criteria:** aplikasi berjalan lokal dan dapat menghubungi Supabase tanpa secret di frontend.

### Phase 1 — Database dan keamanan

- Buat SQL migrations untuk tabel.
- Tambahkan relasi, constraints, indeks.
- Aktifkan RLS.
- Buat policies member/librarian.
- Buat trigger profil dan audit.
- Buat private Storage buckets dan policies.
- Tetapkan akun pustakawan awal secara manual.

**Exit criteria:** tes anon ditolak; member dan librarian mempunyai hak sesuai matriks.

### Phase 2 — Welcome, Auth, dan role routing

- Buat Welcome Page desain dua panel.
- Login, register, Google Sign-In.
- Email verification dan password recovery.
- Change password dan update profil/avatar.
- Route guard dan redirect berdasarkan role.

**Exit criteria:** katalog tidak bisa diakses sebelum login; registrasi publik selalu role member.

### Phase 3 — Katalog pemustaka

- Discover, search, filter, category.
- Detail buku.
- My Library dan Favourites.
- Empty/loading/error states.

**Exit criteria:** semua data berasal dari database; tidak ada buku dummy; akses anon ditolak di API.

### Phase 4 — Dashboard pustakawan

- Statistik dan grafik.
- Book CRUD.
- Upload cover/PDF.
- Categories management.
- Members list.
- DDC management.
- Activity history.
- Soft delete dan restore.

**Exit criteria:** statistik mencerminkan data database; setiap mutasi penting tercatat.

### Phase 5 — PDF Reader dan pengujian

- Reader PDF.
- Otorisasi akses file.
- Signed URL sementara/Blob.
- Reader controls dan responsive behavior.
- Tes sesi berakhir, file hilang, akses ditolak, dan upload gagal.

**Exit criteria:** member yang sah dapat membaca PDF; anon dan member tanpa hak tidak dapat mengambil file.

### Phase 6 — Deployment

- Siapkan environment variables di Vercel.
- Konfigurasi redirect URL Supabase Auth untuk domain preview/production.
- Build dan deploy.
- Uji login, callback OAuth, route guard, Storage, dan PDF di domain produksi.

**Exit criteria:** aplikasi dapat digunakan di domain deploy tanpa secret terekspos dan semua akses tetap melalui RLS.

---

## 14. Kriteria Penerimaan (Acceptance Criteria)

### 14.1 Authentication gate

- [ ] Pengunjung anonim hanya melihat Welcome Page dan halaman autentikasi.
- [ ] Pengunjung anonim tidak dapat membaca `books` atau `categories` melalui Supabase API.
- [ ] Pengunjung anonim tidak dapat mengambil cover/avatar/PDF dari private Storage.
- [ ] URL detail buku dan reader mengalihkan pengguna anonim ke Login.
- [ ] Sesudah logout, halaman privat tidak lagi dapat digunakan.

### 14.2 Registration dan account management

- [ ] Registrasi email/password berhasil.
- [ ] Google Sign-In berhasil setelah OAuth dikonfigurasi.
- [ ] Registrasi publik selalu menghasilkan role `member`.
- [ ] Member tidak dapat mengubah role menjadi `librarian`.
- [ ] Forgot/reset password bekerja.
- [ ] Member dapat mengganti password saat login.
- [ ] Member dapat mengganti nama dan foto profil sendiri.
- [ ] Member tidak dapat mengubah profil pengguna lain.

### 14.3 Member catalog

- [ ] Member dapat mencari dan memfilter buku.
- [ ] Member dapat melihat detail buku aktif.
- [ ] Member dapat mengelola My Library miliknya.
- [ ] Member dapat mengelola Favourites miliknya.
- [ ] Member tidak dapat menambah, mengubah, mengarsipkan, atau menghapus buku.
- [ ] Katalog memakai pagination dan tidak dibatasi jumlah 10 buku.

### 14.4 Librarian dashboard

- [ ] Librarian dapat membuka dashboard.
- [ ] Member tidak dapat membuka dashboard.
- [ ] Statistik dihitung dari data aktual.
- [ ] Grafik penambahan, update, pengarsipan, kategori, dan status DDC tampil sesuai data.
- [ ] Librarian dapat mengelola buku dan kategori.
- [ ] Librarian dapat melihat daftar pemustaka yang diizinkan.
- [ ] Perubahan buku dicatat dalam activity history.
- [ ] Pengarsipan dapat dipulihkan.

### 14.5 DDC dan audit

- [ ] Mendukung status `unverified`, `verified`, dan `rejected`.
- [ ] DDC `verified` memerlukan nomor, sumber, actor, dan waktu verifikasi yang sah.
- [ ] DDC tidak boleh diberi nomor palsu sebagai hasil verifikasi.
- [ ] Edit metadata biasa tidak mengubah riwayat DDC.
- [ ] Catatan DDC lama tidak dapat diubah/dihapus oleh klien biasa.
- [ ] Verifikasi ulang menghasilkan catatan audit baru.

### 14.6 Storage dan PDF

- [ ] Cover/PDF hanya dapat diunggah librarian.
- [ ] Avatar hanya dapat dikelola pemiliknya.
- [ ] PDF bucket private.
- [ ] Signed URL tidak disimpan permanen di database.
- [ ] Member tanpa sesi tidak dapat mengakses file.
- [ ] File yang gagal diunggah tidak membuat buku terbit tanpa aset yang diwajibkan.
- [ ] Reader bekerja di desktop dan mobile.

### 14.7 Deployment dan keamanan

- [ ] Tidak ada service role key di frontend atau repository.
- [ ] RLS aktif pada seluruh tabel yang terekspos.
- [ ] Storage policies diuji.
- [ ] OAuth redirect URLs benar.
- [ ] Build Vite sukses.
- [ ] Vercel environment variables tidak memuat secret administratif.

---

## 15. Di Luar Cakupan (Out of Scope)

Untuk MVP, hal berikut tidak dibangun kecuali diminta secara terpisah:
- Firebase atau sinkronisasi Firebase–Supabase.
- Migrasi data dari proyek lama.
- Audio books.
- Download manager untuk mengunduh seluruh koleksi PDF.
- Katalog publik tanpa login.
- Pembayaran, langganan, atau e-commerce.
- Forum, chat, komentar sosial, dan komunitas.
- Sistem peminjaman fisik dan denda.
- Multi-cabang perpustakaan.
- Integrasi sistem kampus/perpustakaan eksternal.

---

## 16. Risiko, Ketergantungan, dan Keputusan Terbuka

| Topik | Risiko/ketergantungan | Tindakan |
|---|---|---|
| Free-tier quota | Database, storage, bandwidth, dan Auth memiliki kuota | Pantau penggunaan; jangan menjanjikan kapasitas tanpa batas fisik |
| Supabase project pause | Proyek Free dapat memiliki kebijakan pause/inactivity | Terima batasan untuk portofolio; cek status project secara berkala |
| Google OAuth | Memerlukan konfigurasi provider, consent, dan redirect URL | Konfigurasikan sebelum uji login produksi |
| Role librarian awal | Tidak boleh dibuat dari registrasi publik | Tetapkan secara manual melalui jalur administratif aman |
| PDF privat | Signed URL dapat dibagikan selama masih berlaku | Masa berlaku singkat dan jangan simpan URL di database |
| Audit history | Perubahan dari browser tidak boleh memalsukan actor | Database trigger/RLS, append-only policies |
| Kesiapan buku | Metadata tanpa file tidak boleh muncul sebagai siap baca | Draft/published gate dan pemeriksaan object Storage |
| Statistik dashboard | Query besar dapat mahal/lambat | Index, agregasi, view/RPC yang efisien |
| Backups | Free plan mungkin memiliki batas backup | Backup manual sebelum perubahan besar |

### Keputusan yang sudah ditetapkan

1. Backend tunggal: Supabase.
2. Frontend: React + TypeScript + Vite.
3. Hosting: Vercel untuk portofolio non-komersial.
4. Role: `librarian` dan `member` saja.
5. Katalog wajib login.
6. Registrasi publik hanya untuk member.
7. PDF disimpan di private Storage.
8. UI mengikuti referensi BookBase, Archivium, dan layout login dua panel dengan warna merek Maktabah Elektronik.
9. Tidak ada data dummy dan tidak ada batas jumlah buku buatan di tingkat aplikasi.
10. Tidak ada migrasi dari proyek lama.

### Keputusan yang perlu dibuat saat implementasi

- Apakah satu buku hanya memiliki satu kategori atau dapat memiliki banyak kategori. MVP saat ini menggunakan satu kategori utama.
- Apakah konfirmasi email wajib sebelum sesi katalog diberikan. Rekomendasi: aktifkan verifikasi email.
- Batas ukuran final PDF/cover setelah memeriksa konfigurasi dan paket Storage aktif.
- Apakah pemustaka boleh melihat riwayat baca. Tidak wajib untuk MVP.
- Apakah dashboard menampilkan statistik aktivitas baca; hanya ditambahkan jika event baca benar-benar direkam.

---

## 17. Instruksi Kerja untuk AI Coding Agent

Dokumen ini menjadi sumber kebutuhan produk utama. Saat mengimplementasikan:

1. Baca PRD ini sebelum membuat atau mengubah fitur.
2. Implementasikan per fase, jangan membuat seluruh aplikasi sekaligus dalam satu perubahan besar.
3. Jangan membuat Firebase project, Firebase SDK, Firestore, atau Firebase Storage.
4. Jangan membuat data dummy/seed buku untuk produksi.
5. Jangan menampilkan katalog kepada pengguna anonim.
6. Jangan menaruh service role key di frontend.
7. Jangan mengubah keputusan role dan security tanpa menjelaskan dampaknya.
8. Gunakan SQL migration yang dapat ditinjau dan diulang dengan aman.
9. Buat tes RLS dan Storage untuk skenario allowed dan denied.
10. Setelah setiap fase, laporkan file yang dibuat/diubah, tes yang dijalankan, hasilnya, dan pekerjaan yang belum selesai.
11. Jangan mengaktifkan billing atau paket berbayar tanpa persetujuan eksplisit pemilik proyek.
12. Bila kebutuhan belum jelas, tandai sebagai keputusan terbuka; jangan mengarang perilaku produk.

---

## 18. Ringkasan MVP

MVP Maktabah Elektronik dianggap selesai ketika:

- Pengunjung anonim hanya melihat halaman Welcome/Login/Register.
- Pemustaka dapat mendaftar, login, memperbarui password, dan mengganti foto profil.
- Pemustaka dapat mencari, melihat, menyimpan, memfavoritkan, dan membaca e-book.
- Pustakawan memiliki dashboard statistik yang nyata dan dapat mengelola buku, kategori, anggota, DDC, serta riwayat aktivitas.
- Semua data dan file dilindungi RLS dan Storage policies.
- PDF tetap private dan hanya dapat dibaca pengguna yang terautentikasi serta berhak.
- Aplikasi responsif dan dapat di-deploy ke Vercel.
- Tidak ada ketergantungan Firebase dan tidak ada migrasi dari sistem sebelumnya.

**Arah produk:** bangun fondasi Supabase yang aman terlebih dahulu, lalu autentikasi, lalu dashboard/katalog, lalu PDF reader, dan terakhir deployment. Jangan mengulang kompleksitas migrasi proyek lama.
