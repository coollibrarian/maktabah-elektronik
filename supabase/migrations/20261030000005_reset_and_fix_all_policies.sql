-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 05: Reset & Pembersihan Total Seluruh Policy Categories & Books
-- ====================================================================

-- 1. Hapus SEMUA policy lama pada tabel categories secara dinamis
DO $$ 
DECLARE 
    r RECORD;
BEGIN
    FOR r IN (
        SELECT policyname 
        FROM pg_policies 
        WHERE tablename = 'categories' AND schemaname = 'public'
    ) 
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON public.categories;', r.policyname);
    END LOOP;
END $$;

-- 2. Hapus SEMUA policy lama pada tabel books secara dinamis
DO $$ 
DECLARE 
    r RECORD;
BEGIN
    FOR r IN (
        SELECT policyname 
        FROM pg_policies 
        WHERE tablename = 'books' AND schemaname = 'public'
    ) 
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON public.books;', r.policyname);
    END LOOP;
END $$;

-- 3. Aktifkan RLS pada categories dan books
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.books ENABLE ROW LEVEL SECURITY;

-- 4. Pasang Policy CATEGORIES yang Bersih & Anti Gagal
-- A. Baca Kategori: Terbuka untuk semua user terautentikasi (member & librarian)
CREATE POLICY "categories_allow_select"
    ON public.categories FOR SELECT
    TO authenticated
    USING (true);

-- B. Tambah Kategori (INSERT): Diizinkan jika role librarian ATAU email pemilik proyek
CREATE POLICY "categories_allow_insert"
    ON public.categories FOR INSERT
    TO authenticated
    WITH CHECK (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- C. Perbarui Kategori (UPDATE)
CREATE POLICY "categories_allow_update"
    ON public.categories FOR UPDATE
    TO authenticated
    USING (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    )
    WITH CHECK (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- D. Hapus Kategori (DELETE)
CREATE POLICY "categories_allow_delete"
    ON public.categories FOR DELETE
    TO authenticated
    USING (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 5. Pasang Policy BOOKS yang Bersih & Selaras
-- A. Baca Buku: Member hanya buku published; Pustakawan semua buku
CREATE POLICY "books_allow_select"
    ON public.books FOR SELECT
    TO authenticated
    USING (
        (status = 'published' AND deleted_at IS NULL)
        OR
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- B. Tambah Buku (INSERT)
CREATE POLICY "books_allow_insert"
    ON public.books FOR INSERT
    TO authenticated
    WITH CHECK (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- C. Perbarui Buku (UPDATE)
CREATE POLICY "books_allow_update"
    ON public.books FOR UPDATE
    TO authenticated
    USING (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    )
    WITH CHECK (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- D. Hapus Buku (DELETE)
CREATE POLICY "books_allow_delete"
    ON public.books FOR DELETE
    TO authenticated
    USING (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR
        COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 6. Pastikan Baris Profil Akun Anda Ada & Role Terpasang
INSERT INTO public.profiles (id, email, display_name, role)
SELECT 
    id, 
    email, 
    COALESCE(raw_user_meta_data->>'full_name', 'Pustakawan'), 
    'librarian'
FROM auth.users
WHERE LOWER(email) = 'pustakawanganteng.workspace@gmail.com'
ON CONFLICT (id) DO UPDATE
SET role = 'librarian', email = EXCLUDED.email;

-- 7. Tampilkan Daftar Policy Aktif untuk Verifikasi
SELECT policyname, cmd, permissive 
FROM pg_policies 
WHERE tablename = 'categories';
