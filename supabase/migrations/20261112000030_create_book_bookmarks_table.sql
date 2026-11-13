-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 30: Multi-Page Bookmarks Table & Strict RLS Policies
-- Menyimpan penanda halaman multi-titik & catatan singkat per akun
-- ====================================================================

CREATE TABLE IF NOT EXISTS public.book_bookmarks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  book_id UUID NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
  page_number INTEGER NOT NULL CHECK (page_number >= 1),
  label TEXT NOT NULL DEFAULT '' CHECK (char_length(label) <= 160),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT book_bookmarks_user_book_page_unique UNIQUE (user_id, book_id, page_number)
);

-- Indeks performa daftar bookmark per pengguna dan buku
CREATE INDEX IF NOT EXISTS idx_book_bookmarks_user_book
ON public.book_bookmarks(user_id, book_id, page_number ASC);

-- Trigger pembaruan otomatis kolom updated_at dengan search_path aman
CREATE OR REPLACE FUNCTION public.touch_book_bookmarks_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  NEW.updated_at := NOW();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_book_bookmarks_updated_at ON public.book_bookmarks;
CREATE TRIGGER trg_book_bookmarks_updated_at
BEFORE UPDATE ON public.book_bookmarks
FOR EACH ROW
EXECUTE FUNCTION public.touch_book_bookmarks_updated_at();

-- Aktifkan Row Level Security (Default-Deny untuk anon)
ALTER TABLE public.book_bookmarks ENABLE ROW LEVEL SECURITY;

-- Policy 1: Pengguna terautentikasi hanya dapat membaca bookmark miliknya sendiri
DROP POLICY IF EXISTS "Users can read own book bookmarks" ON public.book_bookmarks;
CREATE POLICY "Users can read own book bookmarks"
ON public.book_bookmarks
FOR SELECT
TO authenticated
USING (auth.uid() = user_id);

-- Policy 2: Pengguna terautentikasi hanya dapat membuat bookmark atas dirinya sendiri untuk buku yang boleh dibaca
DROP POLICY IF EXISTS "Users can insert own book bookmarks" ON public.book_bookmarks;
CREATE POLICY "Users can insert own book bookmarks"
ON public.book_bookmarks
FOR INSERT
TO authenticated
WITH CHECK (
  auth.uid() = user_id
  AND EXISTS (
    SELECT 1
    FROM public.books b
    WHERE b.id = book_id
      AND (
        b.status = 'published'
        OR EXISTS (
          SELECT 1
          FROM public.profiles p
          WHERE p.id = auth.uid()
            AND p.role = 'librarian'
        )
      )
  )
);

-- Policy 3: Pengguna terautentikasi hanya dapat mengubah bookmark miliknya sendiri
DROP POLICY IF EXISTS "Users can update own book bookmarks" ON public.book_bookmarks;
CREATE POLICY "Users can update own book bookmarks"
ON public.book_bookmarks
FOR UPDATE
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);

-- Policy 4: Pengguna terautentikasi hanya dapat menghapus bookmark miliknya sendiri
DROP POLICY IF EXISTS "Users can delete own book bookmarks" ON public.book_bookmarks;
CREATE POLICY "Users can delete own book bookmarks"
ON public.book_bookmarks
FOR DELETE
TO authenticated
USING (auth.uid() = user_id);

-- Berikan hak akses hanya kepada role authenticated (anon ditolak penuh)
REVOKE ALL ON public.book_bookmarks FROM anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.book_bookmarks TO authenticated;

COMMENT ON TABLE public.book_bookmarks IS 'Penanda multi-halaman dan catatan singkat pribadi pemustaka pada naskah PDF';
COMMENT ON COLUMN public.book_bookmarks.label IS 'Judul singkat atau catatan pribadi maksimal 160 karakter';
