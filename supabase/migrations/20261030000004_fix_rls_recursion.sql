-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 04: Perbaikan Kebijakan RLS (plpgsql Non-Inlinable & Safe Definer)
-- ====================================================================

-- 1. Fungsi is_librarian() menggunakan PLPGSQL agar SECURITY DEFINER TIDAK DI-INLINE oleh PostgreSQL
CREATE OR REPLACE FUNCTION public.is_librarian()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_role TEXT;
    v_email TEXT;
BEGIN
    -- Cek email langsung dari sesi JWT
    v_email := LOWER(COALESCE(auth.jwt() ->> 'email', ''));
    
    -- Pemilik proyek selalu dikenali sebagai pustakawan
    IF v_email = 'pustakawanganteng.workspace@gmail.com' THEN
        RETURN TRUE;
    END IF;

    -- Cek klaim metadata sesi
    IF (auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian' 
       OR (auth.jwt() -> 'user_metadata' ->> 'role') = 'librarian' THEN
        RETURN TRUE;
    END IF;

    -- Cek tabel profiles dengan hak SECURITY DEFINER (bypass RLS profiles)
    SELECT role INTO v_role
    FROM public.profiles
    WHERE id = auth.uid();

    IF v_role = 'librarian' THEN
        RETURN TRUE;
    END IF;

    RETURN FALSE;
END;
$$;

-- Berikan izin eksekusi ke role authenticated dan anon
GRANT EXECUTE ON FUNCTION public.is_librarian() TO authenticated;
GRANT EXECUTE ON FUNCTION public.is_librarian() TO anon;

-- 2. Perbaiki Policy Categories (Eksplisit INSERT, UPDATE, DELETE)
DROP POLICY IF EXISTS "categories_all_librarian" ON public.categories;
DROP POLICY IF EXISTS "categories_insert_librarian" ON public.categories;
DROP POLICY IF EXISTS "categories_update_librarian" ON public.categories;
DROP POLICY IF EXISTS "categories_delete_librarian" ON public.categories;

CREATE POLICY "categories_insert_librarian"
    ON public.categories FOR INSERT
    TO authenticated
    WITH CHECK (public.is_librarian());

CREATE POLICY "categories_update_librarian"
    ON public.categories FOR UPDATE
    TO authenticated
    USING (public.is_librarian())
    WITH CHECK (public.is_librarian());

CREATE POLICY "categories_delete_librarian"
    ON public.categories FOR DELETE
    TO authenticated
    USING (public.is_librarian());

-- 3. Perbaiki Policy Books untuk Pustakawan
DROP POLICY IF EXISTS "books_insert_librarian" ON public.books;
DROP POLICY IF EXISTS "books_update_librarian" ON public.books;

CREATE POLICY "books_insert_librarian"
    ON public.books FOR INSERT
    TO authenticated
    WITH CHECK (public.is_librarian());

CREATE POLICY "books_update_librarian"
    ON public.books FOR UPDATE
    TO authenticated
    USING (public.is_librarian())
    WITH CHECK (public.is_librarian());

-- 4. Sinkronkan Akun Pustakawan
UPDATE public.profiles
SET role = 'librarian'
WHERE LOWER(email) = 'pustakawanganteng.workspace@gmail.com';

UPDATE auth.users
SET raw_app_meta_data = COALESCE(raw_app_meta_data, '{}'::jsonb) || '{"role": "librarian"}'::jsonb,
    raw_user_meta_data = COALESCE(raw_user_meta_data, '{}'::jsonb) || '{"role": "librarian"}'::jsonb
WHERE LOWER(email) = 'pustakawanganteng.workspace@gmail.com';

-- 5. Uji Coba Fungsi is_librarian()
SELECT public.is_librarian() AS test_result;
