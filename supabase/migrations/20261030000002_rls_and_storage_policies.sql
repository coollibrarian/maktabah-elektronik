-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 02: Row Level Security (RLS) & Storage Policies
-- Versi: 1.0 (Strict Private Catalog & Zero Anonymous Leakage)
-- ====================================================================

-- 1. Fungsi Helper Keamanan untuk Verifikasi Role Pustakawan
CREATE OR REPLACE FUNCTION public.is_librarian()
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
    SELECT EXISTS (
        SELECT 1 FROM public.profiles
        WHERE id = auth.uid() AND role = 'librarian'
    );
$$;

-- 2. Aktifkan RLS pada Seluruh Tabel
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.books ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.my_library ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.favourites ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.book_activity ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ddc_change_history ENABLE ROW LEVEL SECURITY;

-- ====================================================================
-- POLICIES: PROFILES
-- ====================================================================
-- Anon ditolak secara default (tidak ada policy untuk anon)

-- Pengguna terautentikasi dapat melihat profilnya sendiri
CREATE POLICY "profiles_select_own"
    ON public.profiles FOR SELECT
    TO authenticated
    USING (auth.uid() = id);

-- Pustakawan dapat melihat seluruh profil pemustaka untuk administrasi
CREATE POLICY "profiles_select_librarian"
    ON public.profiles FOR SELECT
    TO authenticated
    USING (public.is_librarian());

-- Pemustaka hanya dapat memperbarui data profilnya sendiri
CREATE POLICY "profiles_update_own"
    ON public.profiles FOR UPDATE
    TO authenticated
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- ====================================================================
-- POLICIES: CATEGORIES
-- ====================================================================
-- Seluruh pengguna terautentikasi dapat membaca kategori
CREATE POLICY "categories_select_authenticated"
    ON public.categories FOR SELECT
    TO authenticated
    USING (true);

-- Hanya pustakawan yang dapat menambah, mengubah, atau menghapus kategori
CREATE POLICY "categories_all_librarian"
    ON public.categories FOR ALL
    TO authenticated
    USING (public.is_librarian())
    WITH CHECK (public.is_librarian());

-- ====================================================================
-- POLICIES: BOOKS
-- ====================================================================
-- Pemustaka (member) HANYA dapat membaca buku yang published dan tidak diarsipkan
CREATE POLICY "books_select_member"
    ON public.books FOR SELECT
    TO authenticated
    USING (
        status = 'published' 
        AND deleted_at IS NULL
    );

-- Pustakawan dapat melihat semua buku (draft, published, archived)
CREATE POLICY "books_select_librarian"
    ON public.books FOR SELECT
    TO authenticated
    USING (public.is_librarian());

-- Hanya pustakawan yang dapat menambah buku
CREATE POLICY "books_insert_librarian"
    ON public.books FOR INSERT
    TO authenticated
    WITH CHECK (public.is_librarian());

-- Hanya pustakawan yang dapat memperbarui dan mengarsipkan buku
CREATE POLICY "books_update_librarian"
    ON public.books FOR UPDATE
    TO authenticated
    USING (public.is_librarian())
    WITH CHECK (public.is_librarian());

-- ====================================================================
-- POLICIES: MY LIBRARY
-- ====================================================================
-- Pengguna hanya dapat mengelola koleksi pribadinya sendiri
CREATE POLICY "my_library_select_own"
    ON public.my_library FOR SELECT
    TO authenticated
    USING (auth.uid() = user_id);

CREATE POLICY "my_library_insert_own"
    ON public.my_library FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "my_library_delete_own"
    ON public.my_library FOR DELETE
    TO authenticated
    USING (auth.uid() = user_id);

-- ====================================================================
-- POLICIES: FAVOURITES
-- ====================================================================
-- Pengguna hanya dapat mengelola daftar favorit miliknya sendiri
CREATE POLICY "favourites_select_own"
    ON public.favourites FOR SELECT
    TO authenticated
    USING (auth.uid() = user_id);

CREATE POLICY "favourites_insert_own"
    ON public.favourites FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "favourites_delete_own"
    ON public.favourites FOR DELETE
    TO authenticated
    USING (auth.uid() = user_id);

-- ====================================================================
-- POLICIES: BOOK ACTIVITY & DDC CHANGE HISTORY
-- ====================================================================
-- Hanya pustakawan yang dapat membaca audit aktivitas
CREATE POLICY "book_activity_select_librarian"
    ON public.book_activity FOR SELECT
    TO authenticated
    USING (public.is_librarian());

-- Hanya pustakawan yang dapat membaca riwayat audit DDC
CREATE POLICY "ddc_history_select_librarian"
    ON public.ddc_change_history FOR SELECT
    TO authenticated
    USING (public.is_librarian());

-- Catatan riwayat dibuat oleh trigger, operasi mutasi client ditolak otomatis

-- ====================================================================
-- STORAGE BUCKETS & STORAGE POLICIES
-- ====================================================================
-- 3 Bucket Private sesuai PRD
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES 
    ('book-covers', 'book-covers', false, 5242880, ARRAY['image/jpeg', 'image/png', 'image/webp']),
    ('avatars', 'avatars', false, 2097152, ARRAY['image/jpeg', 'image/png', 'image/webp']),
    ('ebooks-private', 'ebooks-private', false, 52428800, ARRAY['application/pdf'])
ON CONFLICT (id) DO UPDATE
SET public = false;

-- Storage Policies: avatars
CREATE POLICY "avatars_select_authenticated"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'avatars');

CREATE POLICY "avatars_manage_own"
    ON storage.objects FOR ALL
    TO authenticated
    USING (bucket_id = 'avatars' AND (storage.foldername(name))[1] = auth.uid()::text)
    WITH CHECK (bucket_id = 'avatars' AND (storage.foldername(name))[1] = auth.uid()::text);

-- Storage Policies: book-covers
CREATE POLICY "covers_select_authenticated"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'book-covers');

CREATE POLICY "covers_manage_librarian"
    ON storage.objects FOR ALL
    TO authenticated
    USING (bucket_id = 'book-covers' AND public.is_librarian())
    WITH CHECK (bucket_id = 'book-covers' AND public.is_librarian());

-- Storage Policies: ebooks-private
CREATE POLICY "ebooks_select_authenticated"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'ebooks-private');

CREATE POLICY "ebooks_manage_librarian"
    ON storage.objects FOR ALL
    TO authenticated
    USING (bucket_id = 'ebooks-private' AND public.is_librarian())
    WITH CHECK (bucket_id = 'ebooks-private' AND public.is_librarian());
