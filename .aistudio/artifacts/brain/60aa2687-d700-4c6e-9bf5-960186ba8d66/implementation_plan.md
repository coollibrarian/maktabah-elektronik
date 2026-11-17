# Pembaruan Status Direktori Pemustaka: Real-Time Online & Waktu Terakhir Aktif

Rencana ini mengubah indikator status statis **"Aktif" / "Active"** pada seluruh tampilan *Registered Member Directory* (tabel desktop, kartu mobile/tablet, dan modal detail pemustaka) menjadi status kehadiran **real-time**: menampilkan **Online** ketika pemustaka sedang aktif masuk dalam sesi aplikasi, dan menampilkan **waktu terakhir aktif / terakhir login** secara otomatis ketika pemustaka sedang tidak aktif (*offline*). Seluruh mekanisme dirancang sepenuhnya di atas arsitektur tunggal **Supabase** (Realtime Presence + PostgreSQL) tanpa menambahkan layanan backend pihak ketiga.

## User Review & Critical Decisions

> [!IMPORTANT]
> Mohon tinjau tiga keputusan berikut sebelum eksekusi dimulai, terutama terkait perubahan skema database live di Supabase:

- **1. Perubahan Skema Database (SQL Migration Aditif)**:
  - Agar waktu terakhir aktif tersimpan permanen di seluruh perangkat dan tidak hilang saat tidak ada pengguna yang online, diperlukan penambahan kolom baru `last_seen_at` (`TIMESTAMPTZ`, nullable) pada tabel profil pengguna beserta fungsi RPC server-side (`touch_last_seen`) yang hanya memperbarui waktu milik pengguna yang sedang login (`auth.uid()`) memakai waktu server (`NOW()`).
  - **Catatan Kebijakan Database**: Saat tahap eksekusi disetujui nanti, file migrasi SQL akan disiapkan secara terstruktur, namun **tidak akan otomatis mengubah database live** sebelum Anda menjalankannya di Supabase SQL Editor (atau memberi persetujuan eksplisit). Sebelum migrasi dijalankan, status `Online` tetap bekerja melalui Realtime Presence, sedangkan kolom `last_seen_at` akan memerlukan kolom database tersebut agar riwayat offline tampil penuh.
- **2. Data Historis Pemustaka yang Sudah Ada (Backfill Opsional)**:
  - **Rekomendasi**: Sertakan langkah *backfill* satu kali yang aman di migrasi SQL untuk mengisi `last_seen_at` dari data waktu login terakhir autentikasi Supabase yang sudah tercatat bagi anggota lama, sedangkan akun yang benar-benar belum pernah login (`NULL`) akan menampilkan **"Belum pernah login"** / **"Never logged in"**.
  - *Alternatif*: Biarkan seluruh akun lama bernilai `NULL` hingga mereka login kembali setelah fitur ini dirilis.
- **3. Perilaku Multi-Tab & Idle Lock**:
  - **Rekomendasi**: Kehadiran `Online` dikelompokkan berdasarkan ID pengguna pada saluran *Realtime Presence*. Jika pemustaka membuka dua tab lalu menutup salah satunya, statusnya tetap `Online` hingga seluruh tab aktif ditutup, sesi dikunci (*auto-lock* idle), atau pemustaka menekan **Logout**. Saat terputus, status otomatis bergeser menjadi *"Terakhir aktif baru saja"* → *"Terakhir aktif X menit lalu"*.

---

## 1. Overview & Core Concept

- **What It Does**:
  - Mengganti label statis `Active` / `Aktif` di *Registered Member Directory* dengan status kehadiran dinamis dua lapis:
    1. **Saat Aktif (Real-Time)**: Menampilkan indikator **Online** secara langsung tanpa perlu memuat ulang halaman (*live sync* ketika pemustaka masuk, keluar, atau menutup peramban).
    2. **Saat Tidak Aktif (Offline)**: Menampilkan informasi kapan pemustaka terakhir kali aktif/login dalam format ringkas yang mudah dipindai (misalnya *"Terakhir aktif 5 menit lalu"*, *"Terakhir aktif Kemarin, 14:20"*, atau *"Belum pernah login"*), disertai tanggal dan jam lengkap saat kursor diarahkan (*tooltip*).
- **Target Audience / Persona**: Pustakawan (*Librarian*) yang memantau keaktifan pemustaka di direktori anggota dari desktop, tablet, maupun ponsel.
- **Key Value**: Memberikan visibilitas nyata terhadap aktivitas pemustaka yang sedang mengakses perpustakaan digital sekaligus menjaga akurasi histori kapan terakhir seorang anggota tercatat aktif.

---

## 2. User Experience & Visual Design

- **Key User Flows**:
  1. **Pemustaka Masuk ke Aplikasi**:
     - Begitu sesi pemustaka terverifikasi, aplikasi mencatat jejak waktu aktif ke server dan mendaftarkan sesi ke saluran *Realtime Presence*.
     - Pada layar Pustakawan yang sedang membuka *Registered Member Directory*, status pemustaka tersebut seketika berubah menjadi **Online** tanpa tombol refresh.
  2. **Pemustaka Aktif Membaca / Berpindah Halaman**:
     - Selama tab aktif digunakan, pembaruan waktu aktif berjalan berkala secara senyap (*throttled heartbeat*, misalnya tiap ~60 detik dan saat tab kembali aktif) sehingga catatan *last seen* tetap akurat bila koneksi terputus mendadak.
  3. **Pemustaka Logout, Sesi Terkunci, atau Menutup Browser**:
     - Sinyal *Presence* dilepas saat logout atau otomatis putus ketika koneksi WebSocket berakhir.
     - Direktori Pustakawan langsung memperbarui status anggota tersebut dari **Online** menjadi **Terakhir aktif baru saja**, lalu penghitung waktu relatif di antarmuka terus memperbarui labelnya (*1 menit lalu*, *5 menit lalu*, dan seterusnya) setiap menit secara halus.
  4. **Konsistensi di Seluruh Tampilan Direktori**:
     - **Tabel Desktop**: Kolom *Status* menggantikan `Active` dengan badge ringkas `Online` atau teks bersih waktu terakhir aktif dengan angka sejajar (`tabular-nums`).
     - **Kartu Mobile & Tablet**: Area status pada setiap kartu pemustaka menampilkan status real-time yang sama dengan tata letak tetap ringkas dan tidak melebar.
     - **Modal Detail Pemustaka**: Menampilkan status kehadiran langsung beserta tanggal dan waktu lengkap terakhir aktif.

- **Visual Identity & Theme**:
  - Mempertahankan penuh palet Maktabah Elektronik (`#0D3222`, `#166554`, `#2EAF90`, `#FAF7F0`) dan mendukung penuh pergantian bahasa **ID / EN**.
  - **Aturan Visual Status**:
    - **Online**: Titik hijau zamrud hidup (*emerald pulse dot* — khusus dibatasi untuk status koneksi real-time nyata) disertai teks tebal **Online** berwarna hijau Maktabah.
    - **Offline (`Last seen`)**: Ikon jam minimalis netral (`slate/muted`) + teks terpotong rapi seperti *"Terakhir aktif 12 menit lalu"* (ID) / *"Last seen 12m ago"* (EN) dengan *tooltip* berisi stempel waktu penuh (mis. `17 Nov 2026, 14:22 WIB`).
    - **Belum Pernah Login**: Teks netral redup *"Belum pernah login"* / *"Never logged in"*.
  - Menghindari penambahan *pill* dekoratif berlebihan agar tabel tetap tenang, mudah dibaca, dan proporsional seperti tampilan saat ini.

---

## 3. Key Product Decisions & Trade-Offs

- **Keputusan 1: Kombinasi Supabase Realtime Presence + Kolom `last_seen_at` (Dua Lapis)**
  - *Pendekatan Terpilih*: Menggunakan **Supabase Realtime Presence** untuk status `Online` detik-demi-detik dan kolom **`last_seen_at` di PostgreSQL** untuk status *last seen* saat *offline*.
  - *Alasan*: Mengandalkan tabel database saja (*polling* selisih 2–5 menit) sering telat mendeteksi pengguna yang sudah menutup browser dan membebani kueri berulang. Sebaliknya, mengandalkan *Presence* saja tidak bisa mengingat kapan pengguna *offline* terakhir login kemarin. Menggabungkan keduanya memberi akurasi instan tanpa beban database berlebih.
  - *Alternatif yang Ditolak*: Simulasi status online berbasis perkiraan lokal atau polling tabel setiap 5 detik. Ditolak karena boros kueri dan kurang akurat saat pengguna menutup tab mendadak.

- **Keputusan 2: Pembaruan `last_seen_at` Melalui RPC Server-Side dengan `NOW()`**
  - *Pendekatan Terpilih*: Menyediakan fungsi database terkurung (*SECURITY DEFINER* dengan `search_path` aman, khusus peran terautentikasi) yang otomatis memakai `auth.uid()` dan jam server `NOW()` untuk mencatat `last_seen_at`, serta tidak memicu perubahan palsu pada data sensitif peran/identitas.
  - *Alasan*: Mencegah manipulasi stempel waktu dari browser klien, menghindari kegagalan izin RLS apabila pembaruan kolom profil diperketat di masa depan, serta menjaga integritas catatan audit.

- **Keputusan 3: Tetap Menghormati Kebijakan Keamanan Katalog Privat**
  - *Pendekatan Terpilih*: Saluran *Presence* dan pencatatan waktu aktif hanya diinisialisasi setelah autentikasi berhasil (`session` valid). Pengunjung anonim sebelum login tidak pernah terhubung ke saluran direktori maupun membaca data kehadiran anggota.
  - *Alasan*: Seluruh data pemustaka wajib tetap tertutup bagi pengunjung anonim sesuai aturan gerbang autentikasi dan RLS proyek.

---

## 4. Technical Architecture & Data Strategy *(Technical Reference)*

```
┌─────────────────────────────────────────────────────────────────────────┐
│  Sesi Pengguna Terautentikasi (Auth Provider)                           │
│  • Login / Resume Tab  ──▶ Join & Track Supabase Realtime Presence      │
│  • Heartbeat Terbatas  ──▶ Panggil RPC touch_last_seen() (~60 detik)    │
│  • Logout / Idle Lock / Close Tab ──▶ Untrack Presence & Flush LastSeen │
└───────────────────────────────┬─────────────────────────────────────────┘
                                │
          ┌─────────────────────┴─────────────────────┐
          ▼                                           ▼
┌───────────────────────────────────┐ ┌───────────────────────────────────┐
│  Supabase Realtime Channel        │ │  PostgreSQL: public.profiles      │
│  (Presence: maktabah:online)      │ │  + last_seen_at TIMESTAMPTZ       │
│  • Deteksi join/leave real-time   │ │  + RPC touch_last_seen() [NOW()]  │
│  • Terkelompok per user_id        │ │  + Realtime UPDATE event / sync   │
└─────────────────┬─────────────────┘ └─────────────────┬─────────────────┘
                  │                                     │
                  └──────────────────┬──────────────────┘
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│  Direktori Pemustaka (Halaman Pustakawan)                               │
│  • Gabungkan live onlineUserIds + member.last_seen_at                   │
│  • Jika ada di onlineUserIds  ──▶ Status: Online (dot hijau live)       │
│  • Jika offline & ada waktu   ──▶ Status: Terakhir aktif [relatif]      │
│  • Jika offline & null        ──▶ Status: Belum pernah login            │
│  • Timer UI tiap 30–60 detik memperbarui teks relatif ("X menit lalu")  │
│  • Render seragam di Kartu Mobile, Tabel Desktop, dan Modal Detail      │
└─────────────────────────────────────────────────────────────────────────┘
```

- **Alur Data & Pengujian yang Direncanakan**:
  - **Layanan Kehadiran Terpusat**: Modul khusus akan mengelola penyambungan kanal *Presence*, pembersihan saat logout/session habis, serta pemformat waktu relatif dwibahasa (`ID`/`EN`) dengan penanganan zona waktu yang konsisten.
  - **Sinkronisasi Tabel & Pemutakhiran UI**: Saat halaman direktori terbuka, pustakawan menerima pembaruan *Presence* (`sync`, `join`, `leave`) dan pembaruan profil secara langsung, serta memiliki *fallback* aman apabila jaringan *WebSocket* sempat terputus.
  - **Rencana Verifikasi**: Setelah implementasi dan migrasi dijalankan, pengujian akan mencakup unit test pemformat waktu relatif & resolusi status (`online` vs `last_seen_at` vs `null`), pemeriksaan `npm run build` dan `lint`, serta uji alur nyata login–buka direktori–tutup sesi.
