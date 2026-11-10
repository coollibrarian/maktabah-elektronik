-- Migration: 20261109000027_create_user_achievements_table.sql
-- Description: Create user_achievements table for Maktabah Honors system with persistent status and metadata

CREATE TABLE IF NOT EXISTS public.user_achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  achievement_key TEXT NOT NULL CHECK (achievement_key IN ('torch_keeper', 'ddc_explorer', 'manuscript_finisher')),
  achievement_status TEXT NOT NULL DEFAULT 'LOCKED' CHECK (achievement_status IN ('LOCKED', 'IN_PROGRESS', 'UNLOCKED')),
  unlocked_at TIMESTAMPTZ,
  metadata JSONB DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT timezone('utc'::text, now()),
  CONSTRAINT user_achievements_user_key_unique UNIQUE (user_id, achievement_key)
);

-- Index performa pencarian achievement per user
CREATE INDEX IF NOT EXISTS idx_user_achievements_user_id ON public.user_achievements(user_id);
CREATE INDEX IF NOT EXISTS idx_user_achievements_key ON public.user_achievements(achievement_key);

-- Aktifkan Row Level Security (RLS)
ALTER TABLE public.user_achievements ENABLE ROW LEVEL SECURITY;

-- Policy 1: Pemustaka terautentikasi dapat melihat achievement miliknya sendiri
CREATE POLICY "Users can read own achievements"
  ON public.user_achievements
  FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

-- Policy 2: Pemustaka terautentikasi dapat menyimpan/memperbarui achievement miliknya sendiri
CREATE POLICY "Users can insert own achievements"
  ON public.user_achievements
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own achievements"
  ON public.user_achievements
  FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Policy 3: Pustakawan dapat melihat achievement seluruh pemustaka untuk audit analitik
CREATE POLICY "Librarians can read all achievements"
  ON public.user_achievements
  FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.profiles
      WHERE profiles.id = auth.uid()
      AND profiles.role = 'librarian'
    )
  );

-- Berikan hak akses tabel ke authenticated role
GRANT SELECT, INSERT, UPDATE ON public.user_achievements TO authenticated;
