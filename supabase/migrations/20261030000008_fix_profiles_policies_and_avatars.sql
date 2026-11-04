-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 08: Perbaikan Policy Profil & Storage Bucket Avatars
-- ====================================================================

-- 1. Pastikan RLS Aktif pada profiles
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

-- 2. Tambahkan Policy INSERT untuk Profil Sendiri
DROP POLICY IF EXISTS "profiles_insert_own" ON public.profiles;
CREATE POLICY "profiles_insert_own"
    ON public.profiles FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = id);

-- 3. Pastikan Policy UPDATE pada Profil Mengizinkan Pemilik Mengubah Avatar & Nama
DROP POLICY IF EXISTS "profiles_update_own" ON public.profiles;
CREATE POLICY "profiles_update_own"
    ON public.profiles FOR UPDATE
    TO authenticated
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- 4. Sinkronisasikan Seluruh Pengguna Auth yang Belum Memiliki Baris di public.profiles
INSERT INTO public.profiles (id, email, display_name, role)
SELECT 
    u.id,
    u.email,
    COALESCE(
        u.raw_user_meta_data->>'full_name', 
        u.raw_user_meta_data->>'display_name', 
        split_part(u.email, '@', 1)
    ),
    CASE 
        WHEN LOWER(u.email) = 'pustakawanganteng.workspace@gmail.com' THEN 'librarian'
        WHEN u.raw_user_meta_data->>'role' = 'librarian' THEN 'librarian'
        WHEN u.raw_app_meta_data->>'role' = 'librarian' THEN 'librarian'
        ELSE 'member'
    END
FROM auth.users u
ON CONFLICT (id) DO UPDATE
SET 
    email = EXCLUDED.email,
    role = CASE 
        WHEN LOWER(EXCLUDED.email) = 'pustakawanganteng.workspace@gmail.com' THEN 'librarian'
        ELSE public.profiles.role
    END;

-- 5. Konfigurasi Bucket Avatars di Supabase Storage
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
    'avatars', 
    'avatars', 
    false, 
    5242880, 
    ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO UPDATE
SET 
    public = false,
    file_size_limit = 5242880,
    allowed_mime_types = ARRAY['image/jpeg', 'image/png', 'image/webp'];

-- 6. Pasang Storage Policies untuk Bucket Avatars
DROP POLICY IF EXISTS "avatars_select_authenticated" ON storage.objects;
DROP POLICY IF EXISTS "avatars_insert_own" ON storage.objects;
DROP POLICY IF EXISTS "avatars_update_own" ON storage.objects;
DROP POLICY IF EXISTS "avatars_delete_own" ON storage.objects;
DROP POLICY IF EXISTS "avatars_manage_own" ON storage.objects;

-- Baca avatar diperbolehkan untuk seluruh pengguna terautentikasi (agar foto avatar tampil di sidebar & daftar pemustaka)
CREATE POLICY "avatars_select_authenticated"
    ON storage.objects FOR SELECT
    TO authenticated
    USING (bucket_id = 'avatars');

-- Unggah avatar hanya ke folder milik sendiri: avatars/{user_id}/*
CREATE POLICY "avatars_insert_own"
    ON storage.objects FOR INSERT
    TO authenticated
    WITH CHECK (
        bucket_id = 'avatars' 
        AND (storage.foldername(name))[1] = auth.uid()::text
    );

-- Perbarui avatar hanya pada file di folder sendiri
CREATE POLICY "avatars_update_own"
    ON storage.objects FOR UPDATE
    TO authenticated
    USING (
        bucket_id = 'avatars' 
        AND (storage.foldername(name))[1] = auth.uid()::text
    )
    WITH CHECK (
        bucket_id = 'avatars' 
        AND (storage.foldername(name))[1] = auth.uid()::text
    );

-- Hapus avatar lama di folder sendiri
CREATE POLICY "avatars_delete_own"
    ON storage.objects FOR DELETE
    TO authenticated
    USING (
        bucket_id = 'avatars' 
        AND (storage.foldername(name))[1] = auth.uid()::text
    );
