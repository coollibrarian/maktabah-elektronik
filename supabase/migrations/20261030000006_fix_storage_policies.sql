-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُONِيَّةٌ
-- Migration 06: Pembersihan & Perbaikan Total Kebijakan Supabase Storage
-- (Mengatasi "new row violates row-level security policy" pada upload cover & PDF)
-- ====================================================================

-- 1. Hapus SEMUA policy lama pada storage.objects secara dinamis
DO $$ 
DECLARE 
    r RECORD;
BEGIN
    FOR r IN (
        SELECT policyname 
        FROM pg_policies 
        WHERE tablename = 'objects' AND schemaname = 'storage'
    ) 
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON storage.objects;', r.policyname);
    END LOOP;
END $$;

-- 2. Pastikan ketiga bucket private terdaftar
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES 
    ('book-covers', 'book-covers', false, 5242880, ARRAY['image/jpeg', 'image/png', 'image/webp']),
    ('avatars', 'avatars', false, 2097152, ARRAY['image/jpeg', 'image/png', 'image/webp']),
    ('ebooks-private', 'ebooks-private', false, 52428800, ARRAY['application/pdf'])
ON CONFLICT (id) DO UPDATE
SET public = false;

-- 3. POLICIES: BOOK-COVERS (Sampul Buku)
-- A. Baca Sampul (SELECT): Terbuka untuk semua user terautentikasi
CREATE POLICY "storage_covers_select"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'book-covers');

-- B. Unggah Sampul (INSERT): Khusus Pustakawan / Email Pemilik
CREATE POLICY "storage_covers_insert"
    ON storage.objects FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'book-covers'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    );

-- C. Perbarui Sampul (UPDATE)
CREATE POLICY "storage_covers_update"
    ON storage.objects FOR UPDATE
    TO authenticated
    USING (
        bucket_id = 'book-covers'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    )
    WITH CHECK (
        bucket_id = 'book-covers'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    );

-- D. Hapus Sampul (DELETE)
CREATE POLICY "storage_covers_delete"
    ON storage.objects FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'book-covers'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    );

-- 4. POLICIES: EBOOKS-PRIVATE (Naskah PDF)
-- A. Baca E-Book (SELECT): Terbuka untuk semua user terautentikasi
CREATE POLICY "storage_ebooks_select"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'ebooks-private');

-- B. Unggah E-Book (INSERT): Khusus Pustakawan / Email Pemilik
CREATE POLICY "storage_ebooks_insert"
    ON storage.objects FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'ebooks-private'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    );

-- C. Perbarui E-Book (UPDATE)
CREATE POLICY "storage_ebooks_update"
    ON storage.objects FOR UPDATE
    TO authenticated
    USING (
        bucket_id = 'ebooks-private'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    )
    WITH CHECK (
        bucket_id = 'ebooks-private'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    );

-- D. Hapus E-Book (DELETE)
CREATE POLICY "storage_ebooks_delete"
    ON storage.objects FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'ebooks-private'
        AND (
            LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
            OR
            EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'librarian')
        )
    );

-- 5. POLICIES: AVATARS (Foto Profil)
CREATE POLICY "storage_avatars_select"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'avatars');

CREATE POLICY "storage_avatars_manage"
    ON storage.objects FOR ALL
    TO authenticated
    USING (
        bucket_id = 'avatars' 
        AND (storage.foldername(name))[1] = auth.uid()::text
    )
    WITH CHECK (
        bucket_id = 'avatars' 
        AND (storage.foldername(name))[1] = auth.uid()::text
    );

-- 6. Tampilkan Policy Aktif pada Storage untuk Verifikasi
SELECT policyname, cmd, permissive 
FROM pg_policies 
WHERE tablename = 'objects' AND schemaname = 'storage';
