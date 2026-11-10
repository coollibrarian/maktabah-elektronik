# Implementation Plan — Dashboard Pemustaka (Maktabah Literacy & Reading Gamification)

Rancang dan implementasikan menu baru **Dashboard Pemustaka** pada role Member/Pemustaka sebagai pusat aktivitas membaca, statistik literasi, sistem *Reading Streak*, 6 jenjang *Maktabah Mastery Tiers*, kalender mingguan, *Heatmap* konsistensi 12 minggu, lencana kehormatan, serta integrasi langsung dengan *Book Reader* & *PDF Reader*.

---

## User Review & Critical Decisions

> [!IMPORTANT]
> **Keputusan Terkonfirmasi dari Tanya Jawab Pemustaka:**
> 1. **Target Baca Harian Default**: Ditetapkan **15 Menit/Hari** (kebiasaan membaca ringan) dengan opsi penyesuaian fleksibel di Pengaturan.
> 2. **Syarat Validasi Streak Harian**: Membutuhkan durasi aktif minimal **5 Menit** membaca naskah di *Book Reader* atau *PDF Reader* dalam 1 hari kalender lokal (WIB / Asia/Jakarta).
> 3. **Format Kalender Mingguan**: Kalender 7 hari (Senin–Minggu) dengan **ikon api (Reading Flame)**, indikator menit terbaca, dan status keaktifan hari ini.

---

## 1. Overview & Core Concept

- **Tujuan Utama**: Menghadirkan *Personal Literacy Dashboard & Gamified Reading Experience* untuk meningkatkan kedisiplinan dan minat baca pemustaka Maktabah Elektronik.
- **Pengguna Target**: Seluruh pemustaka terdaftar (Role `member`).
- **Nilai Tambah**: Mengubah kebiasaan membaca statis menjadi pengalaman literasi interaktif dengan motivasi visual (*Streak*, *XP*, *Flame Animation*, *Level Badges*, *Heatmap*, dan *DDC Exploration*).

---

## 2. User Experience & Visual Design

### Design Direction & Aesthetics
- **Tema Visual**: *Premium Digital Library + Gamified Literacy Dashboard*.
- **Palet Warna**:
  - *Dominant Canvas*: Warm Cream / Off-White (`#FAF8F5`, `#F5F0E6`) & Crisp White (`#FFFFFF`).
  - *Structural Surfaces*: Deep Forest Green (`#174B35`, `#0E3825`) & Soft Gold (`#D9B76A`).
  - *Activity & Streak Accent*: Flame Orange (`#EA580C`, `#F97316`) & Emerald Glow (`#10B981`).
- **Tipografi**: Judul Display Serif (`Playfair Display` / Klasik Maktabah) dipadukan dengan Monospace `tabular-nums` untuk angka statistik dan waktu.

### Layout & Component Structure (ASCII Architecture)

```
┌──────────────────────────────────────────────────────────────────────────────────┐
│  SIDEBAR MENU USER (Role: Member)                                               │
│  [1. Dashboard]  2. Discover  3. Categories  4. My Library  5. Favourites ...   │
└──────────────────────────────────────────────────────────────────────────────────┘
                                        │
                                        ▼
┌──────────────────────────────────────────────────────────────────────────────────┐
│  SECTION 1: HERO SECTION & READING STREAK                                        │
│  • Personal Greeting: Ahlan wa Sahlan, [Nama Pemustaka] | ID: ME-20261105-XXX    │
│  • Klaim Baca Hari Ini (+1 Streak) Button                                        │
│  • Reading Streak Card (14 Hari Streak, Flame 3D Canvas, XP + Level Badge)       │
│  • Daily Target Progress Bar (12/15 mnt - 80%) & Countdown                       │
│  • Weekly Reading Calendar (7 Hari: Sen-Min with Flame Icons & Minutes)          │
└──────────────────────────────────────────────────────────────────────────────────┘
                                        │
                                        ▼
┌──────────────────────────────────────────────────────────────────────────────────┐
│  SECTION 2: LITERACY STATISTICS GRID (3 Cards)                                   │
│  • [Naskah Selesai Dibaca]  | [Total Halaman Terbaca]  | [Jam Fokus Membaca]    │
└──────────────────────────────────────────────────────────────────────────────────┘
                                        │
                                        ▼
┌──────────────────────────────────────────────────────────────────────────────────┐
│  SECTION 3: IN-PROGRESS ACTIVITIES & CONSISTENCY HEATMAP                         │
│  • Continue Reading (Lanjutkan Membaca Naskah Terakhir with Quick Resume)        │
│  • Reading Consistency Heatmap (Grid 12 Minggu dengan Tooltip Detail Interaktif) │
│  • Lencana Kehormatan Pemustaka (Penjaga Obor, Penjelajah DDC, Level)            │
└──────────────────────────────────────────────────────────────────────────────────┘
                                        │
                                        ▼
┌──────────────────────────────────────────────────────────────────────────────────┐
│  SECTION 4: MAKTABAH MASTERY ROADMAP                                             │
│  • Visual Milestone 6 Jenjang (Pemula Aksara ➔ ... ➔ Sultoni Maktabah)           │
└──────────────────────────────────────────────────────────────────────────────────┘
```

---

## 3. Key Product Decisions & Trade-Offs

### Decision 1: Penambahan Menu Dashboard di Posisi Pertama Sidebar User
- **Pendekatan**: Menjadikan `dashboard` sebagai menu teratas di sidebar `MemberShell.tsx` dan halaman pertama setelah login member.
- **Alasan**: Memberikan sambutan personal dan *overview* konsistensi membaca langsung saat pemustaka masuk ke aplikasi.

### Decision 2: Aturan Validasi Reading Streak & Timezone Asia/Jakarta
- **Pendekatan**: Streak **hanya** bertambah jika pengguna mencatat durasi aktif membaca minimal **5 menit** dalam sehari di *PDF Reader* atau *Book Reader*.
- **Keamanan Data**: Menggunakan batas kalender lokal WIB (`Asia/Jakarta`) agar tidak terjadi penambahan ganda pada tanggal yang sama.

### Decision 3: Enam Jenjang Maktabah Mastery Tiers
1. **🌱 Level 1 — Pemula Aksara (Novice)**: 0–3 hari streak (Soft Green).
2. **📜 Level 2 — Peziarah Naskah (Seeker)**: 4–7 hari streak (Bronze / Warm Gold).
3. **💡 Level 3 — Cendekia Muda (Junior Scholar)**: 8–21 hari streak (Gold).
4. **📖 Level 4 — Khatib Pustaka (Master Reader)**: 22–45 hari streak (Emerald Green).
5. **🏛️ Level 5 — Wali Literasi (Grand Bibliophile)**: 46–90 hari streak (Royal Green / Platinum).
6. **👑 Level 6 — Sultoni Maktabah (Legendary Scroll Keeper)**: 91+ hari streak (Royal Gold).

### Decision 4: Integrasi Lencana Kehormatan (DDC & Obor)
- **Penjaga Obor**: Dinamis mengikuti hari streak berturut-turut.
- **Penjelajah DDC**: Menghitung secara otomatis jumlah bidang notasi DDC unik (seperti `006 AI`, `150 Psikologi`, `330 Ekonomi`) dari naskah yang benar-benar telah dibaca.
- **Level Pemustaka**: Terhubung langsung dengan hasil kalkulasi *Mastery Tier*.

---

## 4. Technical Architecture & Data Strategy

### Technical Components Mapping
- `src/components/member/MemberDashboardView.tsx`: Komponen utama Dashboard Pemustaka.
- `src/components/member/MemberShell.tsx`: Update navigasi sidebar, pendaftaran menu `dashboard`, dan default landing route.
- `src/services/readingStreakService.ts`: Layanan terpusat untuk kalkulasi *streak*, validasi durasi baca 5 menit, penentuan level *Mastery Tiers*, kalender mingguan, *heatmap* 12 minggu, serta lencana DDC.
- `src/services/readingProgressService.ts`: Integrasi pencatatan sesi baca aktif dari *PDF Reader*.

### Backend & Local Sync Strategy
- Menggunakan Supabase database tables (`reading_streaks`, `reading_sessions`, `reading_achievements`) jika tersedia, dengan sinkronisasi *reactive fallback storage* untuk pengalaman offline yang instan.

---

## 5. Verification & Testing Plan

1. **Pengujian Navigasi & Landing Page**:
   - Memastikan `Dashboard` berada di urutan pertama sidebar member dan menjadi landing view otomatis setelah login.
2. **Pengujian Validasi Streak & Reader**:
   - Membuka reader tanpa membaca < 5 menit -> Streak tidak bertambah.
   - Membaca naskah ≥ 5 menit -> Streak bertambah +1 hari, target harian terisi, dan indikator api menyala.
   - Membaca ulang pada hari yang sama -> Tidak memberikan streak ganda.
3. **Pengujian Level & Lencana DDC**:
   - Verifikasi kenaikan jenjang level sesuai rentang hari streak.
   - Verifikasi penambahan bidang DDC unik saat membaca naskah berkategori DDC berbeda.
4. **Build & Automated Test Suite**:
   - Jalankan `compile_applet`, `lint_applet`, dan `npm test -- --run` untuk memastikan seluruh 63+ unit test tetap lulus tanpa regresi.
