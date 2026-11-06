-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 25: Ekstensi Memori Membaca (Resume Reading Progress)
-- Menambahkan kolom penanda halaman terakhir dibaca pada tabel my_library
-- ====================================================================

-- 1. Tambahkan kolom last_read_page dan last_read_at pada public.my_library
ALTER TABLE public.my_library
ADD COLUMN IF NOT EXISTS last_read_page INT NULL DEFAULT 1,
ADD COLUMN IF NOT EXISTS last_read_at TIMESTAMPTZ NULL DEFAULT NOW();

-- 2. Indeks untuk mempercepat pengurutan naskah yang baru-baru ini dibaca
CREATE INDEX IF NOT EXISTS idx_my_library_last_read_at 
ON public.my_library(user_id, last_read_at DESC);

-- 3. Komentar Kolom Dokumentasi
COMMENT ON COLUMN public.my_library.last_read_page IS 'Nomor halaman terakhir yang dibaca oleh pemustaka untuk naskah ini';
COMMENT ON COLUMN public.my_library.last_read_at IS 'Waktu terakhir pemustaka membaca atau membuka naskah ini';
