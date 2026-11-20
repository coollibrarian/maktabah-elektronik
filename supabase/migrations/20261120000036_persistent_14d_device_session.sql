-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 36: Persistent 14-Day Single-Device Session Policy
-- Tanggal: 20 November 2026
-- Sifat: Aditif & Non-Destruktif
-- ====================================================================

BEGIN;

-- 1. Izinkan alasan pencabutan 'inactivity_14d' pada user_active_sessions
DO $$
DECLARE
    v_constraint_name TEXT;
BEGIN
    SELECT conname
    INTO v_constraint_name
    FROM pg_constraint
    WHERE conrelid = 'public.user_active_sessions'::regclass
      AND contype = 'c'
      AND pg_get_constraintdef(oid) LIKE '%revocation_reason%';

    IF v_constraint_name IS NOT NULL THEN
        EXECUTE format(
            'ALTER TABLE public.user_active_sessions DROP CONSTRAINT %I',
            v_constraint_name
        );
    END IF;
END $$;

ALTER TABLE public.user_active_sessions
    ADD CONSTRAINT user_active_sessions_revocation_reason_check
    CHECK (
        revocation_reason IS NULL
        OR revocation_reason IN ('intrusion_attempt', 'manual_logout', 'password_changed', 'inactivity_14d')
    );

-- 2. Perbarui claim_device_session:
--    Lease sesi aktif diperpanjang menjadi 14 hari agar pengguna cukup login sekali dan tetap
--    masuk saat keluar/menutup aplikasi, sekaligus tetap mendeteksi tabrakan login perangkat lain
--    selama masa aktif 14 hari tersebut.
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
    v_ttl INTERVAL := INTERVAL '14 days';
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
        v_now - INTERVAL '15 days',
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

    -- Konflik: ada perangkat lain yang masih memegang sesi aktif dalam 14 hari terakhir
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

-- 3. Perbarui heartbeat_device_session:
--    Jika pengguna tidak aktif >= 14 hari, cabut sesi dengan alasan 'inactivity_14d'.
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
    v_ttl INTERVAL := INTERVAL '14 days';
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

    IF v_row.last_heartbeat_at < (v_now - v_ttl) THEN
        UPDATE public.user_active_sessions
        SET active_device_id = NULL,
            session_nonce = NULL,
            revoked_at = v_now,
            revocation_reason = 'inactivity_14d',
            updated_at = v_now
        WHERE user_id = v_user_id;

        RETURN jsonb_build_object(
            'valid', false,
            'reason', 'inactivity_14d',
            'revoked_at', v_now
        );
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

-- 4. Perbarui release_device_session untuk mendukung alasan 'inactivity_14d'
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
        WHEN p_reason IN ('manual_logout', 'password_changed', 'inactivity_14d') THEN p_reason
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

COMMIT;
