-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 01: Database Schema & Baseline Tables
-- Versi: 1.0 (PostgreSQL Relasional)
-- ====================================================================

-- 1. Tabel Profil Pengguna (Terkait langsung dengan auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT,
    display_name TEXT,
    avatar_path TEXT NULL,
    role TEXT NOT NULL DEFAULT 'member' CHECK (role IN ('member', 'librarian')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Index untuk performa lookup profil dan verifikasi role
CREATE INDEX IF NOT EXISTS idx_profiles_role ON public.profiles(role);
CREATE INDEX IF NOT EXISTS idx_profiles_email ON public.profiles(email);

-- 2. Tabel Kategori Buku
CREATE TABLE IF NOT EXISTS public.categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    slug TEXT UNIQUE NOT NULL,
    description TEXT NULL,
    ddc_class_code TEXT NULL,
    parent_id UUID NULL REFERENCES public.categories(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_categories_slug ON public.categories(slug);
CREATE INDEX IF NOT EXISTS idx_categories_parent ON public.categories(parent_id);

-- 3. Tabel Koleksi Buku
CREATE TABLE IF NOT EXISTS public.books (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    title TEXT NOT NULL,
    author TEXT NOT NULL,
    publisher TEXT NULL,
    publication_year INTEGER NULL,
    isbn TEXT NULL,
    description TEXT NULL,
    language TEXT NULL DEFAULT 'id',
    page_count INTEGER NULL,
    category_id UUID NULL REFERENCES public.categories(id) ON DELETE SET NULL,
    cover_path TEXT NULL,
    pdf_path TEXT NULL,
    ddc_number TEXT NULL,
    ddc_subject_label TEXT NULL,
    ddc_status TEXT NOT NULL DEFAULT 'unverified' CHECK (ddc_status IN ('unverified', 'verified', 'rejected')),
    ddc_source_name TEXT NULL,
    ddc_verified_by UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL,
    ddc_verified_at TIMESTAMPTZ NULL,
    status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'published', 'archived')),
    created_by UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL,
    updated_by UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ NULL
);

CREATE INDEX IF NOT EXISTS idx_books_status ON public.books(status);
CREATE INDEX IF NOT EXISTS idx_books_category ON public.books(category_id);
CREATE INDEX IF NOT EXISTS idx_books_ddc_status ON public.books(ddc_status);
CREATE INDEX IF NOT EXISTS idx_books_created_at ON public.books(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_books_search ON public.books USING gin(to_tsvector('indonesian', title || ' ' || author));

-- 4. Tabel Koleksi Pribadi Pemustaka (My Library)
CREATE TABLE IF NOT EXISTS public.my_library (
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    book_id UUID NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
    added_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, book_id)
);

CREATE INDEX IF NOT EXISTS idx_my_library_user ON public.my_library(user_id);

-- 5. Tabel Buku Favorit Pemustaka (Favourites)
CREATE TABLE IF NOT EXISTS public.favourites (
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    book_id UUID NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
    added_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, book_id)
);

CREATE INDEX IF NOT EXISTS idx_favourites_user ON public.favourites(user_id);

-- 6. Tabel Riwayat Aktivitas Katalog (Audit Log Append-Only)
CREATE TABLE IF NOT EXISTS public.book_activity (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id UUID NULL REFERENCES public.books(id) ON DELETE SET NULL,
    actor_id UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL,
    action TEXT NOT NULL,
    changed_fields JSONB NULL,
    summary TEXT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_book_activity_book ON public.book_activity(book_id);
CREATE INDEX IF NOT EXISTS idx_book_activity_created ON public.book_activity(created_at DESC);

-- 7. Tabel Riwayat Perubahan dan Audit DDC
CREATE TABLE IF NOT EXISTS public.ddc_change_history (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id UUID NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
    actor_id UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL,
    actor_name TEXT NULL,
    action TEXT NOT NULL,
    previous_number TEXT NULL,
    new_number TEXT NULL,
    previous_status TEXT NULL,
    new_status TEXT NULL,
    previous_verified_by UUID NULL,
    previous_verified_at TIMESTAMPTZ NULL,
    notes TEXT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_ddc_history_book ON public.ddc_change_history(book_id);
CREATE INDEX IF NOT EXISTS idx_ddc_history_created ON public.ddc_change_history(created_at DESC);

-- ====================================================================
-- TRIGGERS & LOGIC OTOMATIS
-- ====================================================================

-- A. Trigger Pembuatan Profil Otomatis saat Pengguna Mendaftar di Supabase Auth
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    INSERT INTO public.profiles (id, email, display_name, role)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(
            NEW.raw_user_meta_data->>'full_name',
            NEW.raw_user_meta_data->>'display_name',
            split_part(NEW.email, '@', 1)
        ),
        'member' -- Registrasi publik SELALU menghasilkan role member
    )
    ON CONFLICT (id) DO UPDATE
    SET email = EXCLUDED.email;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- B. Trigger Mencegah Perubahan Role oleh Pengguna Biasa dari Client
CREATE OR REPLACE FUNCTION public.prevent_unauthorized_role_change()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    -- Jika role diubah, pastikan hanya superuser/admin dashboard yang melakukannya
    IF OLD.role IS DISTINCT FROM NEW.role THEN
        IF auth.uid() IS NOT NULL AND auth.uid() = OLD.id THEN
            RAISE EXCEPTION 'Pengguna tidak diizinkan mengubah role akun miliknya sendiri!';
        END IF;
    END IF;
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_prevent_role_change ON public.profiles;
CREATE TRIGGER trg_prevent_role_change
    BEFORE UPDATE ON public.profiles
    FOR EACH ROW EXECUTE FUNCTION public.prevent_unauthorized_role_change();

-- C. Trigger Pencatatan Otomatis Aktivitas Buku (Book Activity)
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
    IF TG_OP = 'INSERT' THEN
        action_type := 'created';
        summary_text := 'Buku baru ditambahkan: ' || NEW.title;
        INSERT INTO public.book_activity (book_id, actor_id, action, summary)
        VALUES (NEW.id, current_actor, action_type, summary_text);
    ELSIF TG_OP = 'UPDATE' THEN
        IF OLD.status IS DISTINCT FROM NEW.status THEN
            IF NEW.status = 'published' THEN
                action_type := 'published';
                summary_text := 'Buku diterbitkan ke katalog publik terautentikasi';
            ELSIF NEW.status = 'archived' THEN
                action_type := 'archived';
                summary_text := 'Buku diarsipkan dari katalog';
            ELSE
                action_type := 'status_changed';
                summary_text := 'Status buku diubah menjadi ' || NEW.status;
            END IF;
        ELSIF OLD.deleted_at IS NULL AND NEW.deleted_at IS NOT NULL THEN
            action_type := 'archived';
            summary_text := 'Buku diarsipkan (soft-deleted)';
        ELSIF OLD.deleted_at IS NOT NULL AND NEW.deleted_at IS NULL THEN
            action_type := 'restored';
            summary_text := 'Buku dipulihkan kembali ke katalog';
        ELSE
            action_type := 'metadata_updated';
            summary_text := 'Metadata bibliografi diperbarui';
        END IF;

        INSERT INTO public.book_activity (book_id, actor_id, action, summary)
        VALUES (NEW.id, current_actor, action_type, summary_text);
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_log_book_activity ON public.books;
CREATE TRIGGER trg_log_book_activity
    AFTER INSERT OR UPDATE ON public.books
    FOR EACH ROW EXECUTE FUNCTION public.log_book_lifecycle_activity();
