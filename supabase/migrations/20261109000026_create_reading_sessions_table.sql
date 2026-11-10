-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 26: Reading Sessions Table & RLS Policies
-- Menyimpan sesi membaca aktif dan durasi fokus per pengguna
-- ====================================================================

CREATE TABLE IF NOT EXISTS public.reading_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    book_id UUID NOT NULL REFERENCES public.books(id) ON DELETE CASCADE,
    pages_read INTEGER NOT NULL DEFAULT 0,
    duration_minutes NUMERIC(6,2) NOT NULL DEFAULT 0,
    duration_seconds INTEGER NOT NULL DEFAULT 0,
    is_completed BOOLEAN NOT NULL DEFAULT false,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Indeks untuk query performa per pengguna dan rentang tanggal
CREATE INDEX IF NOT EXISTS idx_reading_sessions_user_created 
ON public.reading_sessions(user_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_reading_sessions_book 
ON public.reading_sessions(book_id);

-- Aktifkan Row Level Security (RLS)
ALTER TABLE public.reading_sessions ENABLE ROW LEVEL SECURITY;

-- Policy 1: Pengguna hanya dapat membaca riwayat sesi membaca miliknya sendiri, pustakawan dapat membaca semua
DROP POLICY IF EXISTS "Users can read own reading sessions" ON public.reading_sessions;
CREATE POLICY "Users can read own reading sessions"
ON public.reading_sessions
FOR SELECT
TO authenticated
USING (
    auth.uid() = user_id 
    OR EXISTS (
        SELECT 1 FROM public.profiles 
        WHERE id = auth.uid() AND role = 'librarian'
    )
);

-- Policy 2: Pengguna hanya dapat mencatat sesi membaca atas namanya sendiri
DROP POLICY IF EXISTS "Users can insert own reading sessions" ON public.reading_sessions;
CREATE POLICY "Users can insert own reading sessions"
ON public.reading_sessions
FOR INSERT
TO authenticated
WITH CHECK (
    auth.uid() = user_id
);

-- Komentar dokumentasi tabel
COMMENT ON TABLE public.reading_sessions IS 'Catatan sesi membaca aktif pemustaka dari Book Reader dan PDF Reader';
COMMENT ON COLUMN public.reading_sessions.duration_seconds IS 'Durasi aktif membaca dalam hitungan detik';
COMMENT ON COLUMN public.reading_sessions.duration_minutes IS 'Durasi aktif membaca dalam hitungan menit';
