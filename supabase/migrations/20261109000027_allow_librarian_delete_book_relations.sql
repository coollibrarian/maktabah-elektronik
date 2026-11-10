-- Migration: Izinkan Pustakawan Menghapus Relasi Buku & Menghapus Permanen Buku
-- Mengatasi kegagalan RLS saat Pustakawan menghapus permanen buku yang tersimpan di my_library, favourites, atau reading_sessions pemustaka lain.

-- 1. Policy DELETE pada my_library untuk Pustakawan & Pemilik
DROP POLICY IF EXISTS "my_library_delete_own" ON public.my_library;
DROP POLICY IF EXISTS "my_library_delete_librarian" ON public.my_library;
CREATE POLICY "my_library_delete_librarian"
    ON public.my_library FOR DELETE
    TO authenticated
    USING (
        auth.uid() = user_id
        OR LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 2. Policy DELETE pada favourites untuk Pustakawan & Pemilik
DROP POLICY IF EXISTS "favourites_delete_own" ON public.favourites;
DROP POLICY IF EXISTS "favourites_delete_librarian" ON public.favourites;
CREATE POLICY "favourites_delete_librarian"
    ON public.favourites FOR DELETE
    TO authenticated
    USING (
        auth.uid() = user_id
        OR LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 3. Policy DELETE pada reading_sessions untuk Pustakawan & Pemilik
DROP POLICY IF EXISTS "reading_sessions_delete_own" ON public.reading_sessions;
DROP POLICY IF EXISTS "reading_sessions_delete_librarian" ON public.reading_sessions;
CREATE POLICY "reading_sessions_delete_librarian"
    ON public.reading_sessions FOR DELETE
    TO authenticated
    USING (
        auth.uid() = user_id
        OR LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );

-- 4. Policy DELETE pada ddc_change_history untuk Pustakawan
DROP POLICY IF EXISTS "ddc_change_history_delete_librarian" ON public.ddc_change_history;
CREATE POLICY "ddc_change_history_delete_librarian"
    ON public.ddc_change_history FOR DELETE
    TO authenticated
    USING (
        LOWER(COALESCE(auth.jwt() ->> 'email', '')) = 'pustakawanganteng.workspace@gmail.com'
        OR COALESCE((auth.jwt() -> 'app_metadata' ->> 'role') = 'librarian', false)
        OR EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() AND role = 'librarian'
        )
    );
