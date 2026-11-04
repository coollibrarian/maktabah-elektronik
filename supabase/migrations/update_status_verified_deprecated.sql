-- ====================================================================
-- Maktabah Elektronik — Pembaruan Status Master Referensi DDC
-- Deskripsi:
-- 1. Mengubah entri "Tidak digunakan" / "Unassigned" menjadi 'deprecated'
-- 2. Mengubah entri yang sudah memiliki nama/tajuk valid menjadi 'verified'
--    (Dieksekusi bertahap Level 1 s.d. Level 5 agar mematuhi trigger hierarki integritas)
-- ====================================================================

DO $$
DECLARE
    v_deprecated_count INT := 0;
    v_verified_count INT := 0;
    v_level INT;
    v_updated_in_level INT;
BEGIN
    -- 1. Ubah seluruh entri "Tidak digunakan" atau "Unassigned" menjadi 'deprecated'
    --    Sekaligus pastikan is_classifiable = FALSE (tidak boleh dikaitkan ke buku katalog)
    UPDATE public.ddc_references
    SET reference_status = 'deprecated',
        is_classifiable = FALSE,
        content_review_status = 'reviewed',
        updated_at = pg_catalog.now()
    WHERE (
        canonical_heading_id ILIKE '%tidak digunakan%'
        OR canonical_heading_id ILIKE '%unassigned%'
        OR raw_heading_pdf ILIKE '%tidak digunakan%'
        OR raw_heading_pdf ILIKE '%unassigned%'
        OR notes ILIKE '%tidak digunakan%'
    )
    AND reference_status <> 'deprecated';

    GET DIAGNOSTICS v_deprecated_count = ROW_COUNT;
    RAISE NOTICE 'Tahap 1: % entri berhasil diubah menjadi DEPRECATED.', v_deprecated_count;

    -- 2. Ubah seluruh entri yang sudah memiliki nama/tajuk sah menjadi 'verified'
    --    Dijalankan secara berurutan dari Level 1 sampai Level 5
    --    untuk menjamin trigger hierarki integritas (induk harus verified sebelum anak menjadi verified).
    FOR v_level IN 1..5 LOOP
        UPDATE public.ddc_references
        SET reference_status = 'verified',
            content_review_status = 'verified',
            verified_at = COALESCE(verified_at, pg_catalog.now()),
            updated_at = pg_catalog.now()
        WHERE notation_level = v_level
          AND reference_status <> 'verified'
          AND reference_status <> 'deprecated'
          AND canonical_heading_id IS NOT NULL 
          AND TRIM(canonical_heading_id) <> ''
          AND canonical_heading_id NOT ILIKE '%tidak digunakan%'
          AND canonical_heading_id NOT ILIKE '%unassigned%'
          -- Pastikan jika memiliki induk, induknya sudah aktif dan berstatus verified
          AND (
              parent_id IS NULL 
              OR EXISTS (
                  SELECT 1 FROM public.ddc_references p 
                  WHERE p.id = public.ddc_references.parent_id 
                    AND p.reference_status = 'verified'
                    AND p.is_active IS TRUE
              )
          );

        GET DIAGNOSTICS v_updated_in_level = ROW_COUNT;
        v_verified_count := v_verified_count + v_updated_in_level;
        RAISE NOTICE 'Tahap 2 (Level %): % entri berhasil diubah menjadi VERIFIED.', v_level, v_updated_in_level;
    END LOOP;

    RAISE NOTICE '====================================================================';
    RAISE NOTICE 'HASIL AKHIR: % Deprecated, % Verified.', v_deprecated_count, v_verified_count;
    RAISE NOTICE '====================================================================';
END $$;
