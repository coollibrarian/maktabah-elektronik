-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 10: Otomatis Konfirmasi Email Seluruh Pengguna (Auto-Confirm)
--
-- PERINGATAN KEAMANAN (HIGH-01):
-- BERKAS INI HANYA UNTUK LINGKUNGAN PENGUJIAN / DEVELOPMENT LOKAL (SEED SAMPLE ACCOUNTS).
-- DILARANG KERAS MENERAPKAN SKRIP INI PADA SUPABASE LIVE / PRODUKSI!
-- 
-- Pada lingkungan produksi:
-- 1. Setiap pengguna nyata WAJIB melewati verifikasi email asli Supabase Auth.
-- 2. Memasang trigger auto-confirm pada tabel internal auth.users di produksi
--    dapat membuka celah identity spoofing dan membahayakan akun pengguna nyata.
-- ====================================================================

-- 1. Verifikasi & Konfirmasi Seketika Seluruh Akun Pengguna yang Sudah Ada Saat Ini
UPDATE auth.users
SET email_confirmed_at = COALESCE(email_confirmed_at, NOW())
WHERE email_confirmed_at IS NULL;

-- 2. Buat Fungsi Trigger untuk Memasang Timestamp Konfirmasi Email Secara Otomatis pada Setiap Pendaftaran Baru
CREATE OR REPLACE FUNCTION public.auto_confirm_new_users()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, auth
AS $$
BEGIN
    IF NEW.email_confirmed_at IS NULL THEN
        NEW.email_confirmed_at := NOW();
    END IF;
    RETURN NEW;
END;
$$;

-- 3. Pasang Trigger pada Tabel auth.users
DROP TRIGGER IF EXISTS on_auth_user_created_auto_confirm ON auth.users;

CREATE TRIGGER on_auth_user_created_auto_confirm
    BEFORE INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION public.auto_confirm_new_users();
