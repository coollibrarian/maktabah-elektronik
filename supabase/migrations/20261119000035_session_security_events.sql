-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 35: Session Security Events & Proactive Librarian Monitor
-- Tanggal: 19 November 2026
-- Sifat: Aditif & Non-Destruktif
-- ====================================================================

BEGIN;

-- 1. Tabel log kejadian keamanan sesi (khusus mencatat upaya login perangkat lain)
CREATE TABLE IF NOT EXISTS public.session_security_events (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    target_user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    event_type TEXT NOT NULL DEFAULT 'intrusion_attempt' CHECK (event_type IN ('intrusion_attempt')),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    acknowledged_at TIMESTAMPTZ NULL,
    acknowledged_by UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL
);

COMMENT ON TABLE public.session_security_events IS
  'Log append-only kejadian upaya masuk dari perangkat lain untuk dipantau secara real-time oleh Pustakawan.';

CREATE INDEX IF NOT EXISTS idx_session_security_events_unack
  ON public.session_security_events (occurred_at DESC)
  WHERE acknowledged_at IS NULL;

CREATE INDEX IF NOT EXISTS idx_session_security_events_target_user
  ON public.session_security_events (target_user_id, occurred_at DESC);

ALTER TABLE public.session_security_events REPLICA IDENTITY FULL;

-- 2. Aktifkan Row Level Security (Hanya Pustakawan yang boleh membaca; anon & member ditolak)
ALTER TABLE public.session_security_events ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "session_security_events_select_librarian" ON public.session_security_events;
CREATE POLICY "session_security_events_select_librarian"
    ON public.session_security_events
    FOR SELECT
    TO authenticated
    USING (public.is_librarian());

-- Tidak ada policy INSERT/UPDATE/DELETE client langsung; mutasi hanya via SECURITY DEFINER RPC.

-- 3. Perbarui claim_device_session agar mencatat insiden ke session_security_events saat konflik terjadi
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

        -- Catat kejadian untuk pemantauan real-time Pustakawan
        INSERT INTO public.session_security_events (
            target_user_id,
            event_type,
            occurred_at
        )
        VALUES (
            v_user_id,
            'intrusion_attempt',
            v_now
        );

        RETURN jsonb_build_object(
            'allowed', false,
            'reason', 'active_on_other_device',
            'server_time', v_now
        );
    END IF;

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

-- 4. RPC Pustakawan: menandai peringatan kejadian keamanan sesi sebagai telah ditinjau
CREATE OR REPLACE FUNCTION public.acknowledge_session_security_events(
    p_event_ids BIGINT[] DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_actor_id UUID := auth.uid();
    v_now TIMESTAMPTZ := NOW();
    v_updated INTEGER := 0;
BEGIN
    IF v_actor_id IS NULL OR NOT public.is_librarian() THEN
        RAISE EXCEPTION 'Hanya Pustakawan yang berwenang menandai tinjauan peringatan keamanan sesi.';
    END IF;

    IF p_event_ids IS NULL OR COALESCE(ARRAY_LENGTH(p_event_ids, 1), 0) = 0 THEN
        UPDATE public.session_security_events
        SET acknowledged_at = v_now,
            acknowledged_by = v_actor_id
        WHERE acknowledged_at IS NULL;
    ELSE
        UPDATE public.session_security_events
        SET acknowledged_at = v_now,
            acknowledged_by = v_actor_id
        WHERE acknowledged_at IS NULL
          AND id = ANY(p_event_ids);
    END IF;

    GET DIAGNOSTICS v_updated = ROW_COUNT;

    RETURN jsonb_build_object(
        'acknowledged_count', v_updated,
        'acknowledged_at', v_now
    );
END;
$$;

REVOKE EXECUTE ON FUNCTION public.acknowledge_session_security_events(BIGINT[]) FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.acknowledge_session_security_events(BIGINT[]) FROM anon;
GRANT EXECUTE ON FUNCTION public.acknowledge_session_security_events(BIGINT[]) TO authenticated;

-- 5. Daftarkan tabel ke publikasi supabase_realtime untuk peringatan seketika ke Dashboard Pustakawan
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_publication WHERE pubname = 'supabase_realtime')
       AND NOT EXISTS (
           SELECT 1
           FROM pg_publication_tables
           WHERE pubname = 'supabase_realtime'
             AND schemaname = 'public'
             AND tablename = 'session_security_events'
       )
    THEN
        ALTER PUBLICATION supabase_realtime ADD TABLE public.session_security_events;
    END IF;
END $$;

COMMIT;
