-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 09: Hak Akses RLS Pengelolaan Pemustaka (Member CRUD) untuk Pustakawan
-- ====================================================================

-- 1. Pastikan RLS Aktif pada profiles
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

-- 2. Policy SELECT:
-- Pemustaka membaca profil sendiri, Pustakawan / Pemilik Proyek dapat membaca seluruh profil pemustaka
DROP POLICY IF EXISTS "profiles_select_own" ON public.profiles;
DROP POLICY IF EXISTS "profiles_select_librarian" ON public.profiles;
DROP POLICY IF EXISTS "profiles_select_authenticated" ON public.profiles;

CREATE POLICY "profiles_select_authenticated"
    ON public.profiles FOR SELECT
    TO authenticated
    USING (
        auth.uid() = id
        OR
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        COALESCE((auth.jwt() -> 'user_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 3. Policy INSERT:
-- User baru dapat memasukkan profilnya sendiri, Pustakawan dapat mendaftarkan profil member baru
DROP POLICY IF EXISTS "profiles_insert_own" ON public.profiles;
DROP POLICY IF EXISTS "profiles_insert_librarian" ON public.profiles;
DROP POLICY IF EXISTS "profiles_insert_authenticated" ON public.profiles;

CREATE POLICY "profiles_insert_authenticated"
    ON public.profiles FOR INSERT
    TO authenticated
    WITH CHECK (
        auth.uid() = id
        OR
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        COALESCE((auth.jwt() -> 'user_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 4. Policy UPDATE:
-- Pemustaka mengubah nama/avatar miliknya sendiri, Pustakawan dapat memperbarui profil member
DROP POLICY IF EXISTS "profiles_update_own" ON public.profiles;
DROP POLICY IF EXISTS "profiles_update_librarian" ON public.profiles;
DROP POLICY IF EXISTS "profiles_update_authenticated" ON public.profiles;

CREATE POLICY "profiles_update_authenticated"
    ON public.profiles FOR UPDATE
    TO authenticated
    USING (
        auth.uid() = id
        OR
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        COALESCE((auth.jwt() -> 'user_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    )
    WITH CHECK (
        auth.uid() = id
        OR
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        COALESCE((auth.jwt() -> 'user_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 5. Policy DELETE:
-- Pustakawan / Pemilik Proyek diizinkan menghapus profil ber-role 'member'
DROP POLICY IF EXISTS "profiles_delete_librarian" ON public.profiles;

CREATE POLICY "profiles_delete_librarian"
    ON public.profiles FOR DELETE
    TO authenticated
    USING (
        role = 'member'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
            OR
            COALESCE((auth.jwt() -> 'user_metadata' ->> 'role') = 'librarian', false)
            OR
            EXISTS (
                SELECT 1 FROM public.profiles 
                WHERE id = auth.uid() AND role = 'librarian'
            )
        )
    );
