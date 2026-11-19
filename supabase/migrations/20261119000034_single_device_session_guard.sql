-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 34: Single-Device Session Guard & Intrusion Detection
-- Tanggal: 19 November 2026
-- Sifat: Aditif & Non-Destruktif
-- ====================================================================

BEGIN;

-- 1. Tabel status sesi perangkat aktif per pengguna (1 baris per user_id)
CREATE TABLE IF NOT EXISTS public.user_active_sessions (
    user_id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    active_device_id TEXT NULL,
    session_nonce UUID NULL,
    last_heartbeat_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    revoked_at TIMESTAMPTZ NULL,
    revocation_reason TEXT NULL CHECK (
        revocation_reason IS NULL
        OR revocation_reason IN ('intrusion_attempt', 'manual_logout', 'password_changed')
    ),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE public.user_active_sessions IS
  'Menyimpan kunci sesi perangkat aktif tunggal per akun untuk mendeteksi login dari perangkat/browser lain secara bersamaan.';

CREATE INDEX IF NOT EXISTS idx_user_active_sessions_heartbeat
  ON public.user_active_sessions (last_heartbeat_at DESC);

-- Pastikan payload Realtime UPDATE menyertakan record penuh
ALTER TABLE public.user_active_sessions REPLICA IDENTITY FULL;

-- 2. Aktifkan Row Level Security (Default-deny untuk anon & mutasi client langsung)
ALTER TABLE public.user_active_sessions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "user_active_sessions_select_own" ON public.user_active_sessions;
CREATE POLICY "user_active_sessions_select_own"
    ON public.user_active_sessions
    FOR SELECT
    TO authenticated
    USING (auth.uid() = user_id);

-- Tidak ada policy INSERT/UPDATE/DELETE untuk client; seluruh mutasi melalui RPC SECURITY DEFINER.

-- 3. RPC: claim_device_session(p_device_id TEXT)
-- Mengklaim sesi untuk p_device_id, mengizinkan multi-tab pada device_id yang sama,
-- serta memblokir device_id berbeda bila sesi lain masih aktif dalam 5 menit terakhir.
-- Saat konflik terdeteksi, sesi perangkat lama juga dicabut dengan reason 'intrusion_attempt'.
CREATE OR REPLACE FUNCTION public.claim_device_session(p_device_id TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_device_id TEXT := NULLIF(BTRIM(p_device_id), '');
    v_now TIMESTAMPTZ := NOW();
    v_ttl INTERVAL := INTERVAL '5 minutes';
    v_row public.user_active_sessions%ROWTYPE;
    v_nonce UUID;
BEGIN
    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'Autentikasi diperlukan untuk memverifikasi sesi perangkat.';
    END IF;

    IF v_device_id IS NULL OR LENGTH(v_device_id) > 128 THEN
        RAISE EXCEPTION 'Identitas perangkat (device_id) tidak valid.';
    END IF;

    -- Pastikan baris user_id selalu tersedia sebelum penguncian FOR UPDATE agar bebas race-condition
    INSERT INTO public.user_active_sessions (
        user_id,
        active_device_id,
        session_nonce,
        last_heartbeat_at,
        revoked_at,
        revocation_reason,
        updated_at
    )
    VALUES (
        v_user_id,
        NULL,
        NULL,
        v_now - INTERVAL '10 minutes',
        NULL,
        NULL,
        v_now
    )
    ON CONFLICT (user_id) DO NOTHING;

    SELECT *
    INTO v_row
    FROM public.user_active_sessions
    WHERE user_id = v_user_id
    FOR UPDATE;

    -- Konflik: ada perangkat lain yang masih aktif dalam jendela 5 menit terakhir
    IF v_row.revoked_at IS NULL
       AND v_row.active_device_id IS NOT NULL
       AND v_row.active_device_id <> v_device_id
       AND v_row.last_heartbeat_at >= (v_now - v_ttl)
    THEN
        UPDATE public.user_active_sessions
        SET active_device_id = NULL,
            session_nonce = NULL,
            revoked_at = v_now,
            revocation_reason = 'intrusion_attempt',
            updated_at = v_now
        WHERE user_id = v_user_id;

        RETURN jsonb_build_object(
            'allowed', false,
            'reason', 'active_on_other_device',
            'server_time', v_now
        );
    END IF;

    -- Tab baru pada perangkat/browser yang sama tetap diizinkan dengan nonce yang sama
    IF v_row.revoked_at IS NULL
       AND v_row.active_device_id = v_device_id
       AND v_row.session_nonce IS NOT NULL
       AND v_row.last_heartbeat_at >= (v_now - v_ttl)
    THEN
        v_nonce := v_row.session_nonce;
    ELSE
        v_nonce := gen_random_uuid();
    END IF;

    UPDATE public.user_active_sessions
    SET active_device_id = v_device_id,
        session_nonce = v_nonce,
        last_heartbeat_at = v_now,
        revoked_at = NULL,
        revocation_reason = NULL,
        updated_at = v_now
    WHERE user_id = v_user_id;

    RETURN jsonb_build_object(
        'allowed', true,
        'reason', 'ok',
        'session_nonce', v_nonce,
        'server_time', v_now
    );
END;
$$;

REVOKE EXECUTE ON FUNCTION public.claim_device_session(TEXT) FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.claim_device_session(TEXT) FROM anon;
GRANT EXECUTE ON FUNCTION public.claim_device_session(TEXT) TO authenticated;

-- 4. RPC: heartbeat_device_session(p_device_id TEXT, p_session_nonce UUID)
-- Memperbarui last_heartbeat_at selama sesi perangkat masih sah, atau mengembalikan alasan pencabutan.
CREATE OR REPLACE FUNCTION public.heartbeat_device_session(
    p_device_id TEXT,
    p_session_nonce UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_device_id TEXT := NULLIF(BTRIM(p_device_id), '');
    v_now TIMESTAMPTZ := NOW();
    v_row public.user_active_sessions%ROWTYPE;
BEGIN
    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('valid', false, 'reason', 'unauthenticated');
    END IF;

    IF v_device_id IS NULL THEN
        RETURN jsonb_build_object('valid', false, 'reason', 'invalid_device');
    END IF;

    SELECT *
    INTO v_row
    FROM public.user_active_sessions
    WHERE user_id = v_user_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('valid', false, 'reason', 'no_session');
    END IF;

    IF v_row.revoked_at IS NOT NULL OR v_row.revocation_reason IS NOT NULL THEN
        RETURN jsonb_build_object(
            'valid', false,
            'reason', COALESCE(v_row.revocation_reason, 'revoked'),
            'revoked_at', v_row.revoked_at
        );
    END IF;

    IF v_row.active_device_id IS DISTINCT FROM v_device_id THEN
        RETURN jsonb_build_object('valid', false, 'reason', 'device_mismatch');
    END IF;

    IF p_session_nonce IS NOT NULL AND v_row.session_nonce IS DISTINCT FROM p_session_nonce THEN
        RETURN jsonb_build_object('valid', false, 'reason', 'session_replaced');
    END IF;

    UPDATE public.user_active_sessions
    SET last_heartbeat_at = v_now,
        updated_at = v_now
    WHERE user_id = v_user_id;

    RETURN jsonb_build_object(
        'valid', true,
        'reason', 'ok',
        'server_time', v_now
    );
END;
$$;

REVOKE EXECUTE ON FUNCTION public.heartbeat_device_session(TEXT, UUID) FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.heartbeat_device_session(TEXT, UUID) FROM anon;
GRANT EXECUTE ON FUNCTION public.heartbeat_device_session(TEXT, UUID) TO authenticated;

-- 5. RPC: release_device_session(p_device_id TEXT, p_reason TEXT)
-- Melepaskan kunci sesi secara bersih saat pengguna logout manual atau mengunci sesi.
CREATE OR REPLACE FUNCTION public.release_device_session(
    p_device_id TEXT,
    p_reason TEXT DEFAULT 'manual_logout'
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_user_id UUID := auth.uid();
    v_device_id TEXT := NULLIF(BTRIM(p_device_id), '');
    v_now TIMESTAMPTZ := NOW();
    v_safe_reason TEXT := CASE
        WHEN p_reason IN ('manual_logout', 'password_changed') THEN p_reason
        ELSE 'manual_logout'
    END;
    v_updated INTEGER := 0;
BEGIN
    IF v_user_id IS NULL OR v_device_id IS NULL THEN
        RETURN jsonb_build_object('released', false);
    END IF;

    UPDATE public.user_active_sessions
    SET active_device_id = NULL,
        session_nonce = NULL,
        revoked_at = v_now,
        revocation_reason = v_safe_reason,
        updated_at = v_now
    WHERE user_id = v_user_id
      AND active_device_id = v_device_id
      AND revoked_at IS NULL;

    GET DIAGNOSTICS v_updated = ROW_COUNT;

    RETURN jsonb_build_object(
        'released', v_updated > 0,
        'server_time', v_now
    );
END;
$$;

REVOKE EXECUTE ON FUNCTION public.release_device_session(TEXT, TEXT) FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.release_device_session(TEXT, TEXT) FROM anon;
GRANT EXECUTE ON FUNCTION public.release_device_session(TEXT, TEXT) TO authenticated;

-- 6. Daftarkan tabel ke publikasi supabase_realtime untuk peringatan seketika ke Device A
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_publication WHERE pubname = 'supabase_realtime')
       AND NOT EXISTS (
           SELECT 1
           FROM pg_publication_tables
           WHERE pubname = 'supabase_realtime'
             AND schemaname = 'public'
             AND tablename = 'user_active_sessions'
       )
    THEN
        ALTER PUBLICATION supabase_realtime ADD TABLE public.user_active_sessions;
    END IF;
END $$;

COMMIT;
