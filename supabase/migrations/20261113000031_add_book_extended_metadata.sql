-- Migration 31: Penambahan Metadata Bibliografi Buku (Subjudul, Judul Asli, Penerjemah) & Standarisasi Bahasa
-- Tanggal: 13 November 2026
-- Sifat: Aditif & Non-Destruktif (seluruh kolom baru bersifat NULLABLE / opsional agar buku eksisting tetap valid)

BEGIN;

-- 1. Tambahkan kolom opsional baru pada tabel public.books
ALTER TABLE public.books
  ADD COLUMN IF NOT EXISTS subtitle TEXT,
  ADD COLUMN IF NOT EXISTS original_title TEXT,
  ADD COLUMN IF NOT EXISTS translator TEXT;

-- 2. Dokumentasi kolom untuk katalog bibliografi Maktabah Elektronik
COMMENT ON COLUMN public.books.subtitle IS 'Subjudul buku / anak judul naskah (opsional, dapat dikurasi manual oleh Pustakawan)';
COMMENT ON COLUMN public.books.original_title IS 'Judul asli naskah apabila buku merupakan karya terjemahan (opsional)';
COMMENT ON COLUMN public.books.translator IS 'Nama penerjemah naskah apabila buku merupakan karya terjemahan (opsional)';
COMMENT ON COLUMN public.books.language IS 'Kode bahasa naskah terstandarisasi: id (Bahasa Indonesia), en (Bahasa Inggris), ar (Bahasa Arab)';

-- 3. Normalisasi nilai language lama ke kode standar ('id', 'en', 'ar') tanpa mengubah nilai yang sudah valid
UPDATE public.books
SET language = 'id'
WHERE language IS NULL
   OR LOWER(BTRIM(language)) IN ('id', 'ind', 'indonesia', 'indonesian', 'bahasa indonesia', '');

UPDATE public.books
SET language = 'en'
WHERE LOWER(BTRIM(language)) IN ('en', 'eng', 'english', 'inggris', 'bahasa inggris');

UPDATE public.books
SET language = 'ar'
WHERE LOWER(BTRIM(language)) IN ('ar', 'ara', 'arab', 'arabic', 'bahasa arab');

-- 4. Indeks pencarian untuk mempercepat filter bahasa dan pencarian metadata tambahan
CREATE INDEX IF NOT EXISTS idx_books_language ON public.books (language);
CREATE INDEX IF NOT EXISTS idx_books_subtitle ON public.books (subtitle) WHERE subtitle IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_books_original_title ON public.books (original_title) WHERE original_title IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_books_translator ON public.books (translator) WHERE translator IS NOT NULL;

COMMIT;
