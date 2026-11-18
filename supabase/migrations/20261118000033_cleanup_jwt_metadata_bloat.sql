-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 33: Pembersihan Metadata JWT Berlebih pada auth.users
-- Tanggal: 18 November 2026
-- Sifat: Aman, Non-Destruktif (hanya menghapus key legacy maktabah_literacy_v1
--        dari raw_user_meta_data yang membengkakkan header Authorization JWT)
-- ====================================================================

BEGIN;

-- Hapus key 'maktabah_literacy_v1' dari auth.users.raw_user_meta_data
-- agar JWT access_token tetap ramping di bawah batas HTTP header Supabase Storage.
UPDATE auth.users
SET raw_user_meta_data = raw_user_meta_data - 'maktabah_literacy_v1'
WHERE raw_user_meta_data ? 'maktabah_literacy_v1';

COMMIT;
