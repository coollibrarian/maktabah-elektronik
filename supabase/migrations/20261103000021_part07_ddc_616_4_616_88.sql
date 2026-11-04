-- ====================================================================
-- Maktabah Elektronik — DDC 616.4–616.88 (Penyakit Endokrin, Infeksi, Kulit & Gangguan Saraf) (Bagian 07 dari 24)
-- Total Entri: 112
-- ====================================================================

DO $$
DECLARE
    v_src_id UUID;
    v_doc_id UUID;
    v_inserted_count INT := 0;
    v_skipped_count INT := 0;
BEGIN
    -- 1. Verifikasi Keberadaan Sumber Otoritas OCLC_DDC23
    SELECT id INTO v_src_id 
    FROM public.ddc_sources 
    WHERE source_code = 'OCLC_DDC23' AND authority_scope = 'international_standard' AND edition_or_version = '23';

    IF v_src_id IS NULL THEN
        RAISE EXCEPTION 'GAGAL IMPOR DDC: Sumber otoritas OCLC_DDC23 edisi 23 tidak ditemukan di public.ddc_sources.';
    END IF;

    -- 2. Ambil ID Dokumen Kompilasi PDF
    SELECT id INTO v_doc_id 
    FROM public.ddc_documents 
    WHERE document_code = 'DDC_COMPILATION_PDF_000_900';

    -- 3. Impor Baris demi Baris Sesuai Tingkat Hierarki (Level 2 -> 3 -> 4 -> 5)
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.4',
            'Penyakit pada Sistem Endokrin, Endokrinologi',
            NULL,
            '616.4 Penyakit pada Sistem Endokrin, Endokrinologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Endokrinologi: cabang ilmu kedokteran yang berhubungan dengan kelainan endokrin dan sistem sekresi."},{"type":"note","text":"Karya komprehensif tentang penyakit pada sistem kelenjar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":59,"raw_title":"616.4 Penyakit pada Sistem Endokrin, Endokrinologi"}]'::jsonb,
            59,
            'Endokrinologi: cabang ilmu kedokteran yang berhubungan dengan kelainan endokrin dan sistem sekresi.
Karya komprehensif tentang penyakit pada sistem kelenjar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.5',
            'Penyakit pada Integumen, Dermatologi, Penyakit Kulit',
            NULL,
            '616.5 Penyakit pada Integumen, Dermatologi, Penyakit Kulit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Dermatologi: ilmu penyakit kulit."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.5 Penyakit pada Integumen, Dermatologi, Penyakit Kulit"}]'::jsonb,
            60,
            'Dermatologi: ilmu penyakit kulit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.6',
            'Penyakit pada Sistem Genitalia, Urologi',
            NULL,
            '616.6 Penyakit pada Sistem Genitalia, Urologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Urologi: cabang ilmu kedokteran yang mempelajari fungsi organ ekskresi, reproduksi dan fungsi air seni."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.6 Penyakit pada Sistem Genitalia, Urologi"}]'::jsonb,
            62,
            'Urologi: cabang ilmu kedokteran yang mempelajari fungsi organ ekskresi, reproduksi dan fungsi air seni.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.7',
            'Penyakit pada Sistem Muskuloskeletal, Ortopedi',
            NULL,
            '616.7 Penyakit pada Sistem Muskuloskeletal, Ortopedi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ortopedi: ilmu penyakit tulang."},{"type":"note","text":"Karya komprehensif tentang ortopedi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.7 Penyakit pada Sistem Muskuloskeletal, Ortopedi"}]'::jsonb,
            64,
            'Ortopedi: ilmu penyakit tulang.
Karya komprehensif tentang ortopedi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8',
            'Penyakit-penyakit pada Sistem Saraf',
            NULL,
            '616.8 Penyakit-penyakit pada Sistem Saraf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Neuropsikiatri, neurologi, penyakit pada otak masuk ke kelas ini."},{"type":"note","text":"Neuropsikiatri: ilmu tentang kelainan jiwa yang disebabkan oleh saraf."},{"type":"note","text":"Neurologi: ilmu yang mempelajari susunan saraf dan kelainannya."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.8 Penyakit-penyakit pada Sistem Saraf"}]'::jsonb,
            65,
            'Neuropsikiatri, neurologi, penyakit pada otak masuk ke kelas ini.
Neuropsikiatri: ilmu tentang kelainan jiwa yang disebabkan oleh saraf.
Neurologi: ilmu yang mempelajari susunan saraf dan kelainannya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.41',
            'Penyakit pada Limpa Kecil dan Tulang Sumsum, Penyakit pada Hematopoietik',
            NULL,
            '616.41 Penyakit pada Limpa Kecil dan Tulang Sumsum, Penyakit pada Hematopoietik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":59,"raw_title":"616.41 Penyakit pada Limpa Kecil dan Tulang Sumsum, Penyakit pada Hematopoietik"}]'::jsonb,
            59,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.42',
            'Penyakit pada Sistem Limpa',
            NULL,
            '616.42 Penyakit pada Sistem Limpa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":59,"raw_title":"616.42 Penyakit pada Sistem Limpa"}]'::jsonb,
            59,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.43',
            'Penyakit pada Kelenjar Gondok',
            NULL,
            '616.43 Penyakit pada Kelenjar Gondok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.43 Penyakit pada Kelenjar Gondok"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.44',
            'Penyakit pada Kelenjar Tiroid dan Kelenjar Anak Ginjal, Penyakit pada Tiroid Kecil, Penyakit pada Paratiroid',
            NULL,
            '616.44 Penyakit pada Kelenjar Tiroid dan Kelenjar Anak Ginjal, Penyakit pada Tiroid Kecil, Penyakit pada Paratiroid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.44 Penyakit pada Kelenjar Tiroid dan Kelenjar Anak Ginjal, Penyakit pada Tiroid Kecil, Penyakit pada Paratiroid"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.45',
            'Penyakit pada Kelenjar Adrenalin',
            NULL,
            '616.45 Penyakit pada Kelenjar Adrenalin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.45 Penyakit pada Kelenjar Adrenalin"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.46',
            'Penyakit pada Islands of Langerhans',
            NULL,
            '616.46 Penyakit pada Islands of Langerhans',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.46 Penyakit pada Islands of Langerhans"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.47',
            'Penyakit pada Kelenjar Pituitari',
            NULL,
            '616.47 Penyakit pada Kelenjar Pituitari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.47 Penyakit pada Kelenjar Pituitari"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.48',
            'Hipersplenisme, Gangguan Poliglanduler',
            NULL,
            '616.48 Hipersplenisme, Gangguan Poliglanduler',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.48 Hipersplenisme, Gangguan Poliglanduler"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.49',
            'Penyakit pada Payudara Laki-laki',
            NULL,
            '616.49 Penyakit pada Payudara Laki-laki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit pada Integumen"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.49 Penyakit pada Payudara Laki-laki"}]'::jsonb,
            60,
            'Penyakit pada Integumen'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.51',
            'Radang Kulit',
            NULL,
            '616.51 Radang Kulit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Eksim masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.51 Radang Kulit"}]'::jsonb,
            61,
            'Eksim masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.52',
            'Penyakit Kulit yang Disebabkan Virus dan Bakteri',
            NULL,
            '616.52 Penyakit Kulit yang Disebabkan Virus dan Bakteri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Psoriasis masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyakit herpes pada kulit, campak, bisul, gudik, impetigo."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular karena virus; kelaskan di 616.91."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular karena virus herpes; kelaskan di 616.9112."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular karena infeksi bakteri; kelaskan di 616.92."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.52 Penyakit Kulit yang Disebabkan Virus dan Bakteri"}]'::jsonb,
            61,
            'Psoriasis masuk ke kelas ini.
Begitu juga penyakit herpes pada kulit, campak, bisul, gudik, impetigo.
Jangan digunakan untuk penyakit menular karena virus; kelaskan di 616.91.
Jangan digunakan untuk penyakit menular karena virus herpes; kelaskan di 616.9112.
Jangan digunakan untuk penyakit menular karena infeksi bakteri; kelaskan di 616.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.53',
            'Penyakit Kelenjar Lemak',
            NULL,
            '616.53 Penyakit Kelenjar Lemak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Jerawat, bintik hitam pada wajah, jerawat pada punggung, seborrhea masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.53 Penyakit Kelenjar Lemak"}]'::jsonb,
            61,
            'Jerawat, bintik hitam pada wajah, jerawat pada punggung, seborrhea masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.54',
            'Pertumbuhan Kulit yang Tidak Sehat',
            NULL,
            '616.54 Pertumbuhan Kulit yang Tidak Sehat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pengerasan kulit, ichthyosis, keratosis, scleroderma, kutil masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.54 Pertumbuhan Kulit yang Tidak Sehat"}]'::jsonb,
            61,
            'Pengerasan kulit, ichthyosis, keratosis, scleroderma, kutil masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.55',
            'Kelainan Pigmen',
            NULL,
            '616.55 Kelainan Pigmen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Albinisme/albino, tahi lalat, vitiligo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.55 Kelainan Pigmen"}]'::jsonb,
            62,
            'Albinisme/albino, tahi lalat, vitiligo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.56',
            'Penyakit pada Kelenjar Keringat',
            NULL,
            '616.56 Penyakit pada Kelenjar Keringat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kekurangan keringat, bintik merah pada kulit, keringat buntat, bau badan berlebihan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.56 Penyakit pada Kelenjar Keringat"}]'::jsonb,
            62,
            'Kekurangan keringat, bintik merah pada kulit, keringat buntat, bau badan berlebihan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.57',
            'Penyakit Kulit Karena Parasit',
            NULL,
            '616.57 Penyakit Kulit Karena Parasit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kutu air, caplak, skabies, kadas, kurap, panu, gatal-gatal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.57 Penyakit Kulit Karena Parasit"}]'::jsonb,
            62,
            'Kutu air, caplak, skabies, kadas, kurap, panu, gatal-gatal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.58',
            'Kulit Kasar, Gatal-gatal Karena Dingin, Frosbit',
            NULL,
            '616.58 Kulit Kasar, Gatal-gatal Karena Dingin, Frosbit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Frosbit: kerusakan kulit akibat dingin yang ekstrem."},{"type":"note","text":"Penyakit pada Sistem Genitalia"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.58 Kulit Kasar, Gatal-gatal Karena Dingin, Frosbit"}]'::jsonb,
            62,
            'Frosbit: kerusakan kulit akibat dingin yang ekstrem.
Penyakit pada Sistem Genitalia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.61',
            'Penyakit pada Ginjal dan Saluran Kencing, Nefrologi',
            NULL,
            '616.61 Penyakit pada Ginjal dan Saluran Kencing, Nefrologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Nefrologi: cabang ilmu kedokteran yang berhubungan dengan studi dan pengobatan ginjal."},{"type":"note","text":"Nefritis, glomerulonefritis, pielonefritis, pielosistitis, pielitis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.61 Penyakit pada Ginjal dan Saluran Kencing, Nefrologi"}]'::jsonb,
            62,
            'Nefrologi: cabang ilmu kedokteran yang berhubungan dengan studi dan pengobatan ginjal.
Nefritis, glomerulonefritis, pielonefritis, pielosistitis, pielitis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.62',
            'Penyakit pada Kandung Kemih dan Uretra',
            NULL,
            '616.62 Penyakit pada Kandung Kemih dan Uretra',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.62 Penyakit pada Kandung Kemih dan Uretra"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.63',
            'Ginjal Bocor, Tingginya Kadar Protein Dalam Urin, Kencing Darah',
            NULL,
            '616.63 Ginjal Bocor, Tingginya Kadar Protein Dalam Urin, Kencing Darah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.63 Ginjal Bocor, Tingginya Kadar Protein Dalam Urin, Kencing Darah"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.65',
            'Penyakit pada Sistem Genitalia',
            NULL,
            '616.65 Penyakit pada Sistem Genitalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit pada sistem genetialia pria, penyakit pada kelenjar prostat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.65 Penyakit pada Sistem Genitalia"}]'::jsonb,
            63,
            'Penyakit pada sistem genetialia pria, penyakit pada kelenjar prostat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.66',
            'Penyakit pada Penis',
            NULL,
            '616.66 Penyakit pada Penis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.66 Penyakit pada Penis"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.67',
            'Penyakit pada Skrotum, Penyakit pada Buah Pelir',
            NULL,
            '616.67 Penyakit pada Skrotum, Penyakit pada Buah Pelir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.67 Penyakit pada Skrotum, Penyakit pada Buah Pelir"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.68',
            'Penyakit pada Testis',
            NULL,
            '616.68 Penyakit pada Testis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.68 Penyakit pada Testis"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.69',
            'Gangguan pada Fungsi Seksual',
            NULL,
            '616.69 Gangguan pada Fungsi Seksual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan seksual pada pria masuk ke kelas ini."},{"type":"note","text":"Begitu juga andrologi."},{"type":"exclusion_note","text":"Jangan digunakan untuk kelainan seksual; kelaskan di 616.8583."},{"type":"exclusion_note","text":"Jangan digunakan untuk gangguan seksual pada wanita; kelaskan di 618.17."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.69 Gangguan pada Fungsi Seksual"}]'::jsonb,
            63,
            'Gangguan seksual pada pria masuk ke kelas ini.
Begitu juga andrologi.
Jangan digunakan untuk kelainan seksual; kelaskan di 616.8583.
Jangan digunakan untuk gangguan seksual pada wanita; kelaskan di 618.17.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.71',
            'Penyakit pada Tulang',
            NULL,
            '616.71 Penyakit pada Tulang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit tulang kronis, nyeri tulang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.71 Penyakit pada Tulang"}]'::jsonb,
            64,
            'Penyakit tulang kronis, nyeri tulang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.72',
            'Penyakit pada Sendi dan Persendian',
            NULL,
            '616.72 Penyakit pada Sendi dan Persendian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.72 Penyakit pada Sendi dan Persendian"}]'::jsonb,
            64,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.73',
            'Penyakit pada Tulang Belakang',
            NULL,
            '616.73 Penyakit pada Tulang Belakang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Spondilosa ankilosis/spondilitis ankilosis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.73 Penyakit pada Tulang Belakang"}]'::jsonb,
            65,
            'Spondilosa ankilosis/spondilitis ankilosis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.74',
            'Penyakit pada Otot',
            NULL,
            '616.74 Penyakit pada Otot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Nyeri otot, miositis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.74 Penyakit pada Otot"}]'::jsonb,
            65,
            'Nyeri otot, miositis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.75',
            'Penyakit pada Tendon dan Fasciae',
            NULL,
            '616.75 Penyakit pada Tendon dan Fasciae',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.75 Penyakit pada Tendon dan Fasciae"}]'::jsonb,
            65,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.77',
            'Penyakit pada Jaringan Penghubung',
            NULL,
            '616.77 Penyakit pada Jaringan Penghubung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sindrom Ehlers-Danlos, mastocytosis, sindrom Marfan, sindrom Sjogren, eritematosus lupus sistemik masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyakit kalogen."},{"type":"note","text":"Penyakit-penyakit pada Sistem Saraf"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.77 Penyakit pada Jaringan Penghubung"}]'::jsonb,
            65,
            'Sindrom Ehlers-Danlos, mastocytosis, sindrom Marfan, sindrom Sjogren, eritematosus lupus sistemik masuk ke kelas ini.
Begitu juga penyakit kalogen.
Penyakit-penyakit pada Sistem Saraf'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.81',
            'Penyakit pada Pembuluh yang Membawa Darah ke Otak',
            NULL,
            '616.81 Penyakit pada Pembuluh yang Membawa Darah ke Otak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Stroke masuk ke kelas ini."},{"type":"note","text":"Begitu juga apoplexy, demensia vaskular."},{"type":"exclusion_note","text":"Jangan digunakan untuk demensia; kelaskan di 616.83."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.81 Penyakit pada Pembuluh yang Membawa Darah ke Otak"}]'::jsonb,
            66,
            'Stroke masuk ke kelas ini.
Begitu juga apoplexy, demensia vaskular.
Jangan digunakan untuk demensia; kelaskan di 616.83.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.82',
            'Penyakit pada Selaput Otak',
            NULL,
            '616.82 Penyakit pada Selaput Otak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Meningitis/radang selaput otak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.82 Penyakit pada Selaput Otak"}]'::jsonb,
            66,
            'Meningitis/radang selaput otak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.83',
            'Penyakit Pusat Sistem Saraf Organik Lainnya',
            NULL,
            '616.83 Penyakit Pusat Sistem Saraf Organik Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang penyakit gila, gangguan ingatan, hilang ingatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ataksia/penyakit kehilangan keseimbangan, sklerosis lateral amiotrofik, ataksia Friedreich, sindrom Reye, diskinesia tardif,"},{"type":"note","text":"penyakit basal ganglia."},{"type":"exclusion_note","text":"Jangan digunakan untuk gangguan mental; kelaskan di 616.89."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.83 Penyakit Pusat Sistem Saraf Organik Lainnya"}]'::jsonb,
            66,
            'Karya komprehensif tentang penyakit gila, gangguan ingatan, hilang ingatan masuk ke kelas ini.
Begitu juga ataksia/penyakit kehilangan keseimbangan, sklerosis lateral amiotrofik, ataksia Friedreich, sindrom Reye, diskinesia tardif,
penyakit basal ganglia.
Jangan digunakan untuk gangguan mental; kelaskan di 616.89.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85',
            'Aneka Ragam Penyakit pada Sistem Saraf',
            NULL,
            '616.85 Aneka Ragam Penyakit pada Sistem Saraf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.85 Aneka Ragam Penyakit pada Sistem Saraf"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.86',
            'Penyalahgunaan Bahan Kimia, Penyalahgunaan Obat-obatan',
            NULL,
            '616.86 Penyalahgunaan Bahan Kimia, Penyalahgunaan Obat-obatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.86 Penyalahgunaan Bahan Kimia, Penyalahgunaan Obat-obatan"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.442',
            'Gondok, Benguk',
            NULL,
            '616.442 Gondok, Benguk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.442 Gondok, Benguk"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.462',
            'Penyakit Diabetes Mellitus',
            NULL,
            '616.462 Penyakit Diabetes Mellitus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Diabet, penyakit kencing manis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kencing batu; kelaskan di 616.622."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.462 Penyakit Diabetes Mellitus"}]'::jsonb,
            60,
            'Diabet, penyakit kencing manis masuk ke kelas ini.
Jangan digunakan untuk kencing batu; kelaskan di 616.622.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.466',
            'Hipoglikemia',
            NULL,
            '616.466 Hipoglikemia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gula darah rendah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":60,"raw_title":"616.466 Hipoglikemia"}]'::jsonb,
            60,
            'Gula darah rendah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.515'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.515',
            'Luka Bakar Karena Matahari',
            NULL,
            '616.515 Luka Bakar Karena Matahari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk luka bakar dan luka kebakaran; kelaskan di 617.11."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.515 Luka Bakar Karena Matahari"}]'::jsonb,
            61,
            'Jangan digunakan untuk luka bakar dan luka kebakaran; kelaskan di 617.11.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.517'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.517',
            'Urtikaria, Biduran',
            NULL,
            '616.517 Urtikaria, Biduran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kulit melepuh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.517 Urtikaria, Biduran"}]'::jsonb,
            61,
            'Kulit melepuh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.545'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.545',
            'Borok pada Kulit',
            NULL,
            '616.545 Borok pada Kulit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Dekubitus masuk ke kelas ini."},{"type":"note","text":"Begitu juga koreng."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.545 Borok pada Kulit"}]'::jsonb,
            61,
            'Dekubitus masuk ke kelas ini.
Begitu juga koreng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.546'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.546',
            'Penyakit pada Kulit Kepala dan Penyakit pada Rambut',
            NULL,
            '616.546 Penyakit pada Kulit Kepala dan Penyakit pada Rambut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kebotakan, ketombe, rambut rontok, rambut berlebihan, uban berlebihan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":61,"raw_title":"616.546 Penyakit pada Kulit Kepala dan Penyakit pada Rambut"}]'::jsonb,
            61,
            'Kebotakan, ketombe, rambut rontok, rambut berlebihan, uban berlebihan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.547'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.547',
            'Penyakit pada Kuku',
            NULL,
            '616.547 Penyakit pada Kuku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Cantengen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.547 Penyakit pada Kuku"}]'::jsonb,
            62,
            'Cantengen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.579'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.579',
            'Penyakit Kulit Karena Jamur, Dermatomikosis',
            NULL,
            '616.579 Penyakit Kulit Karena Jamur, Dermatomikosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Infeksi jamur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.579 Penyakit Kulit Karena Jamur, Dermatomikosis"}]'::jsonb,
            62,
            'Infeksi jamur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.614',
            'Gagal Ginjal',
            NULL,
            '616.614 Gagal Ginjal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.61' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":62,"raw_title":"616.614 Gagal Ginjal"}]'::jsonb,
            62,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.622',
            'Batu Kandung Kemih, Kencing Batu, Batu Ginjal',
            NULL,
            '616.622 Batu Kandung Kemih, Kencing Batu, Batu Ginjal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Uretritis, sistitis, piuria masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kencing manis; kelaskan di 616.462."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.622 Batu Kandung Kemih, Kencing Batu, Batu Ginjal"}]'::jsonb,
            63,
            'Uretritis, sistitis, piuria masuk ke kelas ini.
Jangan digunakan untuk kencing manis; kelaskan di 616.462.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.635',
            'Uremia',
            NULL,
            '616.635 Uremia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Uremia: penumpukan produk limbah dalam darah yang terjadi akibat gagal ginjal yang tidak diobati."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.635 Uremia"}]'::jsonb,
            63,
            'Uremia: penumpukan produk limbah dalam darah yang terjadi akibat gagal ginjal yang tidak diobati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.692',
            'Infertilitas, Mandul, Kemandulan',
            NULL,
            '616.692 Infertilitas, Mandul, Kemandulan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.69' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang mandul dan kemandulan pada pria dan wanita masuk ke kelas ini."},{"type":"note","text":"Begitu juga terapi kemandulan."},{"type":"exclusion_note","text":"Jangan digunakan untuk gangguan kesuburan pada wanita; kelaskan di 618.17."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":63,"raw_title":"616.692 Infertilitas, Mandul, Kemandulan"}]'::jsonb,
            63,
            'Karya komprehensif tentang mandul dan kemandulan pada pria dan wanita masuk ke kelas ini.
Begitu juga terapi kemandulan.
Jangan digunakan untuk gangguan kesuburan pada wanita; kelaskan di 618.17.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.694'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.694',
            'Gangguan Interseksualitas, Hermafroditisme',
            NULL,
            '616.694 Gangguan Interseksualitas, Hermafroditisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.69' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan perbedaan jenis kelamin, banci masuk ke kelas ini."},{"type":"note","text":"Penyakit pada Sistem Muskuloskeletal"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.694 Gangguan Interseksualitas, Hermafroditisme"}]'::jsonb,
            64,
            'Gangguan perbedaan jenis kelamin, banci masuk ke kelas ini.
Penyakit pada Sistem Muskuloskeletal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.712',
            'Osteitis, Radang Tulang Rahang',
            NULL,
            '616.712 Osteitis, Radang Tulang Rahang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Osteokondritis, periostitis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.712 Osteitis, Radang Tulang Rahang"}]'::jsonb,
            64,
            'Osteokondritis, periostitis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.715'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.715',
            'Osteomyelitis, Penyakit Infeksi Tulang',
            NULL,
            '616.715 Osteomyelitis, Penyakit Infeksi Tulang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.715 Osteomyelitis, Penyakit Infeksi Tulang"}]'::jsonb,
            64,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.716'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.716',
            'Penyakit Tulang Keropos, Penyakit Pengeroposan Tulang',
            'Osteoporosis',
            '616.716 Osteoporosis/Penyakit Tulang Keropos, Penyakit Pengeroposan Tulang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Osteogenesis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.716 Osteoporosis/Penyakit Tulang Keropos, Penyakit Pengeroposan Tulang"}]'::jsonb,
            64,
            'Osteogenesis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.722',
            'Artritis',
            NULL,
            '616.722 Artritis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Radang sendi, nyeri sendi masuk ke kelas ini."},{"type":"note","text":"Begitu juga osteoartritis, artritis reumatoid."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.722 Artritis"}]'::jsonb,
            65,
            'Radang sendi, nyeri sendi masuk ke kelas ini.
Begitu juga osteoartritis, artritis reumatoid.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.723',
            'Reumatisme, Reumatologi',
            NULL,
            '616.723 Reumatisme, Reumatologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Reumatik masuk ke kelas ini."},{"type":"note","text":"Begitu juga encok."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.723 Reumatisme, Reumatologi"}]'::jsonb,
            65,
            'Reumatik masuk ke kelas ini.
Begitu juga encok.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.744'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.744',
            'Penyakit Neuromuscular',
            NULL,
            '616.744 Penyakit Neuromuscular',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Myasthenia, gravis, distrofi otot masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":65,"raw_title":"616.744 Penyakit Neuromuscular"}]'::jsonb,
            65,
            'Myasthenia, gravis, distrofi otot masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.831',
            'Demensia',
            NULL,
            '616.831 Demensia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang demensia, pikun, kepikunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.831 Demensia"}]'::jsonb,
            66,
            'Karya komprehensif tentang demensia, pikun, kepikunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.832',
            'Ensefalitis',
            NULL,
            '616.832 Ensefalitis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.832 Ensefalitis"}]'::jsonb,
            66,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.833',
            'Penyakit Parkinson',
            NULL,
            '616.833 Penyakit Parkinson',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.833 Penyakit Parkinson"}]'::jsonb,
            66,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.834',
            'Sklerosis Multipel',
            NULL,
            '616.834 Sklerosis Multipel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.834 Sklerosis Multipel"}]'::jsonb,
            66,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.835'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.835',
            'Penyakit Polio, Lumpuh Layu',
            NULL,
            '616.835 Penyakit Polio, Lumpuh Layu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.835 Penyakit Polio, Lumpuh Layu"}]'::jsonb,
            66,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.836'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.836',
            'Palsi Serebralis, Serebral Palsi',
            NULL,
            '616.836 Palsi Serebralis, Serebral Palsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Palsi Serebral: gangguan gerakan, otot, atau postur yang disebabkan oleh cedera atau perkembangan abnormal di otak yang terjadi"},{"type":"note","text":"sebelum kelahiran di mana gejala tersebut muncul selama masa bayi atau prasekolah."},{"type":"note","text":"Kelumpuhan otak masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kelumpuhan; kelaskan di 616.842."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.836 Palsi Serebralis, Serebral Palsi"}]'::jsonb,
            67,
            'Palsi Serebral: gangguan gerakan, otot, atau postur yang disebabkan oleh cedera atau perkembangan abnormal di otak yang terjadi
sebelum kelahiran di mana gejala tersebut muncul selama masa bayi atau prasekolah.
Kelumpuhan otak masuk ke kelas ini.
Jangan digunakan untuk kelumpuhan; kelaskan di 616.842.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.841',
            'Pusing dan Vertigo',
            NULL,
            '616.841 Pusing dan Vertigo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.841 Pusing dan Vertigo"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.842',
            'Lumpuh, Kelumpuhan',
            NULL,
            '616.842 Lumpuh, Kelumpuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.842 Lumpuh, Kelumpuhan"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.845'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.845',
            'Sawan',
            NULL,
            '616.845 Sawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kejang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.845 Sawan"}]'::jsonb,
            67,
            'Kejang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.849'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.849',
            'Koma, Ngompol, Nyeri',
            NULL,
            '616.849 Koma, Ngompol, Nyeri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.849 Koma, Ngompol, Nyeri"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.851',
            'Penyakit Huntington',
            NULL,
            '616.851 Penyakit Huntington',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.851 Penyakit Huntington"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.852',
            'Neurosis',
            NULL,
            '616.852 Neurosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.852 Neurosis"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.853',
            'Epilepsi, Ayan',
            NULL,
            '616.853 Epilepsi, Ayan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.853 Epilepsi, Ayan"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.855'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.855',
            'Penyakit Gangguan Berbicara dan Gangguan Berbahasa',
            NULL,
            '616.855 Penyakit Gangguan Berbicara dan Gangguan Berbahasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan artikulasi, gangguan berkomunikasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.855 Penyakit Gangguan Berbicara dan Gangguan Berbahasa"}]'::jsonb,
            68,
            'Gangguan artikulasi, gangguan berkomunikasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.856'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.856',
            'Penyakit pada Anatomi Sistem Saraf, Radang Urat Saraf',
            NULL,
            '616.856 Penyakit pada Anatomi Sistem Saraf, Radang Urat Saraf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.856 Penyakit pada Anatomi Sistem Saraf, Radang Urat Saraf"}]'::jsonb,
            69,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.861',
            'Penyalahgunaan Alkohol, Alkoholisme',
            NULL,
            '616.861 Penyalahgunaan Alkohol, Alkoholisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.861 Penyalahgunaan Alkohol, Alkoholisme"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.863',
            'Penyalahgunaan Narkotika, Penyalahgunaan Halusinogen',
            NULL,
            '616.863 Penyalahgunaan Narkotika, Penyalahgunaan Halusinogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.863 Penyalahgunaan Narkotika, Penyalahgunaan Halusinogen"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.864',
            'Penyalahgunaan Stimulan',
            NULL,
            '616.864 Penyalahgunaan Stimulan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyalahgunaan obat perangsang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":71,"raw_title":"616.864 Penyalahgunaan Stimulan"}]'::jsonb,
            71,
            'Penyalahgunaan obat perangsang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.865',
            'Penyalahgunaan Tembakau',
            NULL,
            '616.865 Penyalahgunaan Tembakau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":71,"raw_title":"616.865 Penyalahgunaan Tembakau"}]'::jsonb,
            71,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.869'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.869',
            'Pengaruh dari Penyalahgunaan',
            NULL,
            '616.869 Pengaruh dari Penyalahgunaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Perokok pasif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":71,"raw_title":"616.869 Pengaruh dari Penyalahgunaan"}]'::jsonb,
            71,
            'Perokok pasif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.6922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.6922',
            'Impotensi, Impoten',
            NULL,
            '616.6922 Impotensi, Impoten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Lemah syahwat, ejakulasi dini masuk ke kelas ini."},{"type":"note","text":"Begitu juga terapi impotensi."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":64,"raw_title":"616.6922 Impotensi, Impoten"}]'::jsonb,
            64,
            'Lemah syahwat, ejakulasi dini masuk ke kelas ini.
Begitu juga terapi impotensi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8311',
            'Penyakit Alzheimer',
            NULL,
            '616.8311 Penyakit Alzheimer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":66,"raw_title":"616.8311 Penyakit Alzheimer"}]'::jsonb,
            66,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8491'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8491',
            'Sakit Kepala',
            NULL,
            '616.8491 Sakit Kepala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.849' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.8491 Sakit Kepala"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8492'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8492',
            'Migrain',
            NULL,
            '616.8492 Migrain',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.849' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.8492 Migrain"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8498'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8498',
            'Gangguan Tidur, Penyakit Tidur',
            NULL,
            '616.8498 Gangguan Tidur, Penyakit Tidur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.849' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Somnambulisme/penyakit berjalan dalam tidur, insomnia masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyakit susah tidur."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.8498 Gangguan Tidur, Penyakit Tidur"}]'::jsonb,
            67,
            'Somnambulisme/penyakit berjalan dalam tidur, insomnia masuk ke kelas ini.
Begitu juga penyakit susah tidur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8521',
            'Penyakit Saraf yang Disebabkan Traumatik',
            NULL,
            '616.8521 Penyakit Saraf yang Disebabkan Traumatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Trauma, Gangguan Stres Pascatrauma/PSTD masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.8521 Penyakit Saraf yang Disebabkan Traumatik"}]'::jsonb,
            68,
            'Trauma, Gangguan Stres Pascatrauma/PSTD masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8522',
            'Gelisah',
            NULL,
            '616.8522 Gelisah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.8522 Gelisah"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8526'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8526',
            'Gangguan Makan, Gangguan Nafsu Makan',
            NULL,
            '616.8526 Gangguan Makan, Gangguan Nafsu Makan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anoreksia nervosa/anoreksia/ketakutan terhadap kelebihan berat badan, bulimia/gangguan makan berlebihan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.8526 Gangguan Makan, Gangguan Nafsu Makan"}]'::jsonb,
            68,
            'Anoreksia nervosa/anoreksia/ketakutan terhadap kelebihan berat badan, bulimia/gangguan makan berlebihan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8527'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8527',
            'Gangguan Depresi',
            NULL,
            '616.8527 Gangguan Depresi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang depresi dan gangguan mental dalam hal suasana hati masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.8527 Gangguan Depresi"}]'::jsonb,
            68,
            'Karya komprehensif tentang depresi dan gangguan mental dalam hal suasana hati masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8552',
            'Disartria, Disfasia, Afasia',
            NULL,
            '616.8552 Disartria, Disfasia, Afasia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.855' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8552 Disartria, Disfasia, Afasia"}]'::jsonb,
            69,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8553'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8553',
            'Agrafia, Disleksia',
            NULL,
            '616.8553 Agrafia, Disleksia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.855' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan baca tulis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8553 Agrafia, Disleksia"}]'::jsonb,
            69,
            'Gangguan baca tulis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8554'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8554',
            'Gagap, Kegagapan',
            NULL,
            '616.8554 Gagap, Kegagapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.855' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8554 Gagap, Kegagapan"}]'::jsonb,
            69,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8556'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8556',
            'Gangguan Suara',
            NULL,
            '616.8556 Gangguan Suara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.855' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8556 Gangguan Suara"}]'::jsonb,
            69,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8581'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8581',
            'Gangguan Kepribadian',
            NULL,
            '616.8581 Gangguan Kepribadian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ketergantungan yang berlebihan, penyakit suka berpura-pura, pasif-agresif, penyendiri, perilaku schizotypal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8581 Gangguan Kepribadian"}]'::jsonb,
            69,
            'Ketergantungan yang berlebihan, penyakit suka berpura-pura, pasif-agresif, penyendiri, perilaku schizotypal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8582'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8582',
            'Gangguan Kepribadian Antisosial',
            NULL,
            '616.8582 Gangguan Kepribadian Antisosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kebiasaan suka menyakiti sendiri, kebiasaan kasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8582 Gangguan Kepribadian Antisosial"}]'::jsonb,
            69,
            'Kebiasaan suka menyakiti sendiri, kebiasaan kasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8583'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8583',
            'Kelainan Seksual, Kelainan Identitas',
            NULL,
            '616.8583 Kelainan Seksual, Kelainan Identitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Homoseksual, kecanduan seksual, sadisme, masosisme, inses masuk ke kelas ini."},{"type":"note","text":"Begitu juga onani, masturbasi."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8583 Kelainan Seksual, Kelainan Identitas"}]'::jsonb,
            69,
            'Homoseksual, kecanduan seksual, sadisme, masosisme, inses masuk ke kelas ini.
Begitu juga onani, masturbasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8584'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8584',
            'Gangguan Impulsi',
            NULL,
            '616.8584 Gangguan Impulsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang perilaku kompulsif, gila belanja masuk ke kelas ini."},{"type":"note","text":"Begitu juga kleptomania, piromania."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.8584 Gangguan Impulsi"}]'::jsonb,
            69,
            'Karya komprehensif tentang perilaku kompulsif, gila belanja masuk ke kelas ini.
Begitu juga kleptomania, piromania.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8588'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8588',
            'Gangguan Intelektual, Keterlambatan Mental, Keterbelakangan Mental',
            NULL,
            '616.8588 Gangguan Intelektual, Keterlambatan Mental, Keterbelakangan Mental',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan keterlambatan mental pada anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.8588 Gangguan Intelektual, Keterlambatan Mental, Keterbelakangan Mental"}]'::jsonb,
            70,
            'Gangguan keterlambatan mental pada anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.8589'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.8589',
            'Hiperaktivitas, Hiperaktif',
            NULL,
            '616.8589 Hiperaktivitas, Hiperaktif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Hiperkinesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.8589 Hiperaktivitas, Hiperaktif"}]'::jsonb,
            70,
            'Hiperkinesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.84982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.84982',
            'Penyakit Susah Tidur',
            NULL,
            '616.84982 Penyakit Susah Tidur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8498' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":67,"raw_title":"616.84982 Penyakit Susah Tidur"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85225',
            'Fobia',
            NULL,
            '616.85225 Fobia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan takut, ketakutan yang berlebihan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.85225 Fobia"}]'::jsonb,
            68,
            'Gangguan takut, ketakutan yang berlebihan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85227'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85227',
            'Gangguan Obsesif Kompulsif',
            NULL,
            '616.85227 Gangguan Obsesif Kompulsif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang perilaku kompulsif; kelaskan di 616.8584."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.85227 Gangguan Obsesif Kompulsif"}]'::jsonb,
            68,
            'Jangan digunakan untuk karya komprehensif tentang perilaku kompulsif; kelaskan di 616.8584.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85232',
            'Gangguan Ingatan, Amnesia, Lupa Ingatan',
            NULL,
            '616.85232 Gangguan Ingatan, Amnesia, Lupa Ingatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":68,"raw_title":"616.85232 Gangguan Ingatan, Amnesia, Lupa Ingatan"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85822',
            'Kekerasan dalam Rumah Tangga',
            NULL,
            '616.85822 Kekerasan dalam Rumah Tangga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8582' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kekerasan terhadap anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":69,"raw_title":"616.85822 Kekerasan dalam Rumah Tangga"}]'::jsonb,
            69,
            'Kekerasan terhadap anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85844',
            'Gangguan Keinginan Membunuh, Gangguan Perilaku Bunuh Diri',
            NULL,
            '616.85844 Gangguan Keinginan Membunuh, Gangguan Perilaku Bunuh Diri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.85844 Gangguan Keinginan Membunuh, Gangguan Perilaku Bunuh Diri"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85854',
            'Gangguan Kecintaan pada Diri Sendiri',
            NULL,
            '616.85854 Gangguan Kecintaan pada Diri Sendiri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Narsis/narsisisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.85854 Gangguan Kecintaan pada Diri Sendiri"}]'::jsonb,
            70,
            'Narsis/narsisisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85882',
            'Gangguan Autis, Autisme',
            NULL,
            '616.85882 Gangguan Autis, Autisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang gangguan perkembangan pervasif, gangguan spektrum autisme/ASD masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.85882 Gangguan Autis, Autisme"}]'::jsonb,
            70,
            'Karya komprehensif tentang gangguan perkembangan pervasif, gangguan spektrum autisme/ASD masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.85889'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.85889',
            'Gangguan Belajar',
            NULL,
            '616.85889 Gangguan Belajar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.85889 Gangguan Belajar"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.858842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.858842',
            'Sindrom Down',
            NULL,
            '616.858842 Sindrom Down',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.858842 Sindrom Down"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.858843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.858843',
            'Hidrosefalus',
            NULL,
            '616.858843 Hidrosefalus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.858843 Hidrosefalus"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '616.858844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '616.858844',
            'Mikrosefali, Mikrosefalus',
            NULL,
            '616.858844 Mikrosefali, Mikrosefalus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '616.8588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":70,"raw_title":"616.858844 Mikrosefali, Mikrosefalus"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 616.4–616.88 (Penyakit Endokrin, Infeksi, Kulit & Gangguan Saraf) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
