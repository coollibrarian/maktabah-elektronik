-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 11: Failsafe Trigger & Permissive RLS Policies untuk my_library & favourites
-- ====================================================================

-- 1. Fungsi Trigger Otomatis untuk Mengisi user_id & Memastikan Profil Terdaftar
CREATE OR REPLACE FUNCTION public.ensure_collection_user_and_profile()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    -- Jika dieksekusi oleh pengguna terautentikasi, paksa user_id sesuai auth.uid()
    IF auth.uid() IS NOT NULL THEN
        NEW.user_id := auth.uid();
        
        -- Otomatis buatkan baris profil di public.profiles jika belum ada untuk memenuhi Foreign Key
        INSERT INTO public.profiles (id, email, display_name, role)
        VALUES (
            auth.uid(),
            COALESCE(auth.jwt() ->> 'email', 'member@library.id'),
            COALESCE(
                auth.jwt() -> 'user_metadata' ->> 'full_name',
                auth.jwt() -> 'user_metadata' ->> 'display_name',
                split_part(COALESCE(auth.jwt() ->> 'email', 'member'), '@', 1)
            ),
            'member'
        )
        ON CONFLICT (id) DO NOTHING;
    END IF;
    RETURN NEW;
END;
$$;

-- 2. Pasang Trigger pada my_library
DROP TRIGGER IF EXISTS trg_ensure_my_library_profile ON public.my_library;
CREATE TRIGGER trg_ensure_my_library_profile
    BEFORE INSERT ON public.my_library
    FOR EACH ROW EXECUTE FUNCTION public.ensure_collection_user_and_profile();

-- 3. Pasang Trigger pada favourites
DROP TRIGGER IF EXISTS trg_ensure_favourites_profile ON public.favourites;
CREATE TRIGGER trg_ensure_favourites_profile
    BEFORE INSERT ON public.favourites
    FOR EACH ROW EXECUTE FUNCTION public.ensure_collection_user_and_profile();

-- 4. Hapus Policy Lama pada my_library
DROP POLICY IF EXISTS "my_library_select_own" ON public.my_library;
DROP POLICY IF EXISTS "my_library_insert_own" ON public.my_library;
DROP POLICY IF EXISTS "my_library_update_own" ON public.my_library;
DROP POLICY IF EXISTS "my_library_delete_own" ON public.my_library;

-- 5. Pasang Policy Ketat & Terisolasi pada my_library (Hanya Milik Sendiri)
CREATE POLICY "my_library_select_own"
    ON public.my_library FOR SELECT
    TO authenticated
    USING (auth.uid() = user_id);

CREATE POLICY "my_library_insert_own"
    ON public.my_library FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "my_library_update_own"
    ON public.my_library FOR UPDATE
    TO authenticated
    USING (auth.uid() = user_id)
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "my_library_delete_own"
    ON public.my_library FOR DELETE
    TO authenticated
    USING (auth.uid() = user_id);

-- 6. Hapus Policy Lama pada favourites
DROP POLICY IF EXISTS "favourites_select_own" ON public.favourites;
DROP POLICY IF EXISTS "favourites_insert_own" ON public.favourites;
DROP POLICY IF EXISTS "favourites_update_own" ON public.favourites;
DROP POLICY IF EXISTS "favourites_delete_own" ON public.favourites;

-- 7. Pasang Policy Ketat & Terisolasi pada favourites (Hanya Milik Sendiri)
CREATE POLICY "favourites_select_own"
    ON public.favourites FOR SELECT
    TO authenticated
    USING (auth.uid() = user_id);

CREATE POLICY "favourites_insert_own"
    ON public.favourites FOR INSERT
    TO authenticated
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "favourites_update_own"
    ON public.favourites FOR UPDATE
    TO authenticated
    USING (auth.uid() = user_id)
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "favourites_delete_own"
    ON public.favourites FOR DELETE
    TO authenticated
    USING (auth.uid() = user_id);
