-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 12: Perbaikan Total RLS Profiles Menggunakan Security Definer is_librarian()
-- ====================================================================

-- 1. Pastikan Fungsi public.is_librarian() Dibuat dengan SECURITY DEFINER & Search Path Aman
CREATE OR REPLACE FUNCTION public.is_librarian()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_role TEXT;
    v_email TEXT;
BEGIN
    -- 1. Verifikasi email pemilik proyek langsung dari sesi JWT
    v_email := LOWER(COALESCE(auth.jwt() ->> 'email', ''));
    IF v_email = 'pustakawanganteng.workspace@gmail.com' THEN
        RETURN TRUE;
    END IF;

    -- 2. Verifikasi klaim app_metadata sesi (hanya dapat disetel oleh server/admin Supabase)
    -- PERINGATAN KEAMANAN (CRIT-01): user_metadata TIDAK BOLEH digunakan karena dapat diubah oleh klien!
    IF (auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian' THEN
        RETURN TRUE;
    END IF;

    -- 3. Cek tabel profiles dengan hak SECURITY DEFINER (Bypass RLS profiles dengan schema qualification penuh)
    SELECT role INTO v_role
    FROM public.profiles
    WHERE id = auth.uid();

    IF v_role = 'librarian' THEN
        RETURN TRUE;
    END IF;

    RETURN FALSE;
END;
$$;

-- Cabut seluruh izin eksekusi publik & anon, hanya izinkan akun authenticated
REVOKE EXECUTE ON FUNCTION public.is_librarian() FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.is_librarian() FROM anon;
GRANT EXECUTE ON FUNCTION public.is_librarian() TO authenticated;

-- 2. Hapus Seluruh Policy Lama pada public.profiles secara Dinamis
DO $$ 
DECLARE 
    r RECORD;
BEGIN
    FOR r IN (
        SELECT policyname 
        FROM pg_policies 
        WHERE tablename = 'profiles' AND schemaname = 'public'
    ) 
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON public.profiles;', r.policyname);
    END LOOP;
END $$;

-- 3. Aktifkan RLS pada profiles
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

-- 4. Pasang Policy Profiles yang Bersih & Tanpa Rekursi RLS

-- A. SELECT: Pemustaka membaca profil sendiri, Pustakawan membaca semua profil
CREATE POLICY "profiles_select_authenticated"
    ON public.profiles FOR SELECT
    TO authenticated
    USING (
        auth.uid() = id
        OR
        public.is_librarian()
    );

-- B. INSERT: Pemustaka mengisi profil sendiri, Pustakawan mendaftarkan pemustaka baru
CREATE POLICY "profiles_insert_authenticated"
    ON public.profiles FOR INSERT
    TO authenticated
    WITH CHECK (
        auth.uid() = id
        OR
        public.is_librarian()
    );

-- C. UPDATE: Pemustaka mengubah profil sendiri, Pustakawan mengubah profil pemustaka
CREATE POLICY "profiles_update_authenticated"
    ON public.profiles FOR UPDATE
    TO authenticated
    USING (
        auth.uid() = id
        OR
        public.is_librarian()
    )
    WITH CHECK (
        auth.uid() = id
        OR
        public.is_librarian()
    );

-- D. DELETE: Pustakawan menghapus profil ber-role member
CREATE POLICY "profiles_delete_authenticated"
    ON public.profiles FOR DELETE
    TO authenticated
    USING (
        role = 'member'
        AND
        public.is_librarian()
    );
