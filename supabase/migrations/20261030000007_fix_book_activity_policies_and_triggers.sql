-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 07: Perbaikan Kebijakan RLS book_activity, ddc_change_history, & Trigger Audit
-- ====================================================================

-- 1. Hapus semua policy lama pada tabel book_activity secara dinamis
DO $$ 
DECLARE 
    r RECORD;
BEGIN
    FOR r IN (
        SELECT policyname 
        FROM pg_policies 
        WHERE tablename = 'book_activity' AND schemaname = 'public'
    ) 
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON public.book_activity;', r.policyname);
    END LOOP;
END $$;

-- 2. Hapus semua policy lama pada tabel ddc_change_history secara dinamis
DO $$ 
DECLARE 
    r RECORD;
BEGIN
    FOR r IN (
        SELECT policyname 
        FROM pg_policies 
        WHERE tablename = 'ddc_change_history' AND schemaname = 'public'
    ) 
    LOOP
        EXECUTE format('DROP POLICY IF EXISTS %I ON public.ddc_change_history;', r.policyname);
    END LOOP;
END $$;

-- 3. Aktifkan Row Level Security
ALTER TABLE public.book_activity ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ddc_change_history ENABLE ROW LEVEL SECURITY;

-- 4. Pasang Policy BOOK_ACTIVITY yang Bersih & Anti-Gagal (Append-Only)
-- A. Baca Riwayat Aktivitas (SELECT)
CREATE POLICY "book_activity_allow_select"
    ON public.book_activity FOR SELECT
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

-- B. Tambah Riwayat Aktivitas (INSERT): Pustakawan & Trigger Database
CREATE POLICY "book_activity_allow_insert"
    ON public.book_activity FOR INSERT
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

-- Catatan: Sesuai PRD, UPDATE & DELETE tidak disediakan policy (Append-Only audit log)

-- 5. Pasang Policy DDC_CHANGE_HISTORY yang Bersih & Selaras
CREATE POLICY "ddc_change_history_allow_select"
    ON public.ddc_change_history FOR SELECT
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

CREATE POLICY "ddc_change_history_allow_insert"
    ON public.ddc_change_history FOR INSERT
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

-- 6. Trigger Otomatis Pencatatan Siklus Hidup Buku (Resilient & Non-Blocking)
CREATE OR REPLACE FUNCTION public.log_book_lifecycle_activity()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    current_actor UUID := auth.uid();
    action_type TEXT;
    summary_text TEXT;
BEGIN
    BEGIN
        IF TG_OP = 'INSERT' THEN
            action_type := 'book_created';
            summary_text := 'Buku baru ditambahkan: ' || COALESCE(NEW.title, 'Tanpa Judul');
            INSERT INTO public.book_activity (book_id, actor_id, action, summary, changed_fields)
            VALUES (
                NEW.id, 
                current_actor, 
                action_type, 
                summary_text,
                jsonb_build_object('title', NEW.title, 'author', NEW.author, 'status', NEW.status)
            );
        ELSIF TG_OP = 'UPDATE' THEN
            IF OLD.status IS DISTINCT FROM NEW.status THEN
                IF NEW.status = 'published' THEN
                    action_type := 'book_published';
                    summary_text := 'Buku diterbitkan ke katalog: ' || COALESCE(NEW.title, 'Tanpa Judul');
                ELSIF NEW.status = 'archived' THEN
                    action_type := 'book_archived';
                    summary_text := 'Buku diarsipkan dari katalog: ' || COALESCE(NEW.title, 'Tanpa Judul');
                ELSE
                    action_type := 'book_updated';
                    summary_text := 'Status buku diubah menjadi ' || NEW.status;
                END IF;
            ELSIF OLD.deleted_at IS NULL AND NEW.deleted_at IS NOT NULL THEN
                action_type := 'book_archived';
                summary_text := 'Buku diarsipkan (soft-deleted): ' || COALESCE(NEW.title, 'Tanpa Judul');
            ELSIF OLD.deleted_at IS NOT NULL AND NEW.deleted_at IS NULL THEN
                action_type := 'book_restored';
                summary_text := 'Buku dipulihkan kembali ke katalog: ' || COALESCE(NEW.title, 'Tanpa Judul');
            ELSE
                action_type := 'book_updated';
                summary_text := 'Metadata bibliografi diperbarui: ' || COALESCE(NEW.title, 'Tanpa Judul');
            END IF;

            INSERT INTO public.book_activity (book_id, actor_id, action, summary, changed_fields)
            VALUES (
                NEW.id, 
                current_actor, 
                action_type, 
                summary_text,
                jsonb_build_object('title', NEW.title, 'status', NEW.status)
            );
        END IF;
    EXCEPTION WHEN OTHERS THEN
        -- Catat notice tanpa membatalkan transaksi utama
        RAISE NOTICE 'Gagal mencatat log book_activity secara otomatis: %', SQLERRM;
    END;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_log_book_activity ON public.books;
CREATE TRIGGER trg_log_book_activity
    AFTER INSERT OR UPDATE ON public.books
    FOR EACH ROW EXECUTE FUNCTION public.log_book_lifecycle_activity();

-- 7. Sinkronkan riwayat awal untuk buku yang sudah pernah ditambahkan sebelumnya (seperti Fire & Blood)
INSERT INTO public.book_activity (book_id, actor_id, action, summary, changed_fields, created_at)
SELECT 
    b.id,
    b.created_by,
    'book_created',
    'Buku "' || b.title || '" tercatat di katalog perpustakaan (' || b.status || ')',
    jsonb_build_object('title', b.title, 'author', b.author, 'status', b.status, 'ddc_number', b.ddc_number),
    b.created_at
FROM public.books b
WHERE NOT EXISTS (
    SELECT 1 FROM public.book_activity ba WHERE ba.book_id = b.id
);

-- 8. Verifikasi Policy yang Aktif
SELECT tablename, policyname, cmd, permissive 
FROM pg_policies 
WHERE tablename IN ('book_activity', 'ddc_change_history');
