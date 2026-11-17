-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 32: Status Kehadiran Real-Time & Waktu Terakhir Aktif (last_seen_at)
-- Tanggal: 17 November 2026
-- Sifat: Aditif & Non-Destruktif
-- ====================================================================

BEGIN;

-- 1. Tambah kolom last_seen_at (nullable) pada public.profiles
ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS last_seen_at TIMESTAMPTZ NULL;

COMMENT ON COLUMN public.profiles.last_seen_at IS
  'Waktu terakhir pengguna aktif atau masuk ke sesi aplikasi (diperbarui melalui RPC touch_last_seen memakai jam server).';

-- 2. Index untuk sorting/query waktu terakhir aktif
CREATE INDEX IF NOT EXISTS idx_profiles_last_seen_at
  ON public.profiles (last_seen_at DESC NULLS LAST);

-- 3. Backfill satu kali yang aman dari auth.users.last_sign_in_at bagi pengguna lama yang sudah pernah login
UPDATE public.profiles p
SET last_seen_at = u.last_sign_in_at
FROM auth.users u
WHERE p.id = u.id
  AND p.last_seen_at IS NULL
  AND u.last_sign_in_at IS NOT NULL;

-- 4. RPC Server-Side Aman untuk memperbarui last_seen_at milik auth.uid() menggunakan NOW()
CREATE OR REPLACE FUNCTION public.touch_last_seen()
RETURNS TIMESTAMPTZ
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_now TIMESTAMPTZ := NOW();
BEGIN
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'Autentikasi diperlukan untuk memperbarui waktu terakhir aktif.';
    END IF;

    UPDATE public.profiles
    SET last_seen_at = v_now
    WHERE id = v_user_id;

    RETURN v_now;
END;
$$;

REVOKE EXECUTE ON FUNCTION public.touch_last_seen() FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.touch_last_seen() FROM anon;
GRANT EXECUTE ON FUNCTION public.touch_last_seen() TO authenticated;

-- 5. Daftarkan public.profiles ke publikasi supabase_realtime (bila tersedia) agar pembaruan last_seen_at tersinkron langsung
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_publication WHERE pubname = 'supabase_realtime')
       AND NOT EXISTS (
           SELECT 1
           FROM pg_publication_tables
           WHERE pubname = 'supabase_realtime'
             AND schemaname = 'public'
             AND tablename = 'profiles'
       )
    THEN
        ALTER PUBLICATION supabase_realtime ADD TABLE public.profiles;
    END IF;
END $$;

COMMIT;
