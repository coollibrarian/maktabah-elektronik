-- ====================================================================
-- Maktabah Elektronik — DDC 490–499.221 (Bahasa-bahasa Lain & Bahasa Indonesia) (Bagian 04 dari 04)
-- Total Entri: 189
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491'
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
            '491',
            'Bahasa-bahasa Indo-Eropa Timur dan Celtic',
            NULL,
            '491 Bahasa-bahasa Indo-Eropa Timur dan Celtic',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa-bahasa Indo-Eropa Timur dan Celtic atau bahasa-bahasa Indo-Eropa Timur saja masuk ke kelas"},{"type":"note","text":"ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indo-Eropa Timur dan Celtic masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk bahasa-bahasa Celtic saja; kelaskan di 491.6."},{"type":"note","text":"Bahasa-bahasa Indo-Iran"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":1,"raw_title":"491 Bahasa-bahasa Indo-Eropa Timur dan Celtic"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa-bahasa Indo-Eropa Timur dan Celtic atau bahasa-bahasa Indo-Eropa Timur saja masuk ke kelas
ini.
Karya komprehensif tentang bahasa dan sastra Indo-Eropa Timur dan Celtic masuk ke kelas ini.
Jangan digunakan untuk bahasa-bahasa Celtic saja; kelaskan di 491.6.
Bahasa-bahasa Indo-Iran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492'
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
            '492',
            'Bahasa-bahasa Afro-Asia',
            NULL,
            '492 Bahasa-bahasa Afro-Asia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa-bahasa Semit masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Afro-Asia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"492 Bahasa-bahasa Afro-Asia"}]'::jsonb,
            9,
            'Bahasa-bahasa Semit masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Afro-Asia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493'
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
            '493',
            'Bahasa-bahasa Afro-Asia Non-Semit',
            NULL,
            '493 Bahasa-bahasa Afro-Asia Non-Semit',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Afro-Asia Non-Semit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"493 Bahasa-bahasa Afro-Asia Non-Semit"}]'::jsonb,
            11,
            'Karya komprehensif tentang bahasa dan sastra Afro-Asia Non-Semit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.8'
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
            '494.8',
            'Bahasa Dravidia',
            NULL,
            '494.8 Bahasa Dravidia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Dravidia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.8 Bahasa Dravidia"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Dravidia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.23'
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
            '494.23',
            'Bahasa Mongolia',
            NULL,
            '494.23 Bahasa Mongolia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Mongolia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 494.23 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Mongolia 494.233, tata bahasa Mongolia 494.235."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":13,"raw_title":"494.23 Bahasa Mongolia"}]'::jsonb,
            13,
            'Karya komprehensif tentang bahasa dan sastra Mongolia masuk ke kelas ini.
Tambahkan pada nomor dasar 494.23 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Mongolia 494.233, tata bahasa Mongolia 494.235.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.35'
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
            '494.35',
            'Bahasa Turki, Bahasa Ottoman',
            NULL,
            '494.35 Bahasa Turki, Bahasa Ottoman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Turki masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 494.35 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Turki 494.353, tata bahasa Turki 494.355."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Turki - Indonesia 494.35399221 atau nomor opsional 494.3531."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":13,"raw_title":"494.35 Bahasa Turki, Bahasa Ottoman"}]'::jsonb,
            13,
            'Karya komprehensif tentang bahasa dan sastra Turki masuk ke kelas ini.
Tambahkan pada nomor dasar 494.35 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Turki 494.353, tata bahasa Turki 494.355.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Turki - Indonesia 494.35399221 atau nomor opsional 494.3531.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.323'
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
            '494.323',
            'Bahasa Uighur',
            NULL,
            '494.323 Bahasa Uighur',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Uighur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":13,"raw_title":"494.323 Bahasa Uighur"}]'::jsonb,
            13,
            'Karya komprehensif tentang bahasa dan sastra Uighur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.325'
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
            '494.325',
            'Bahasa Uzbek',
            NULL,
            '494.325 Bahasa Uzbek',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Uzbek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":13,"raw_title":"494.325 Bahasa Uzbek"}]'::jsonb,
            13,
            'Karya komprehensif tentang bahasa dan sastra Uzbek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.345'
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
            '494.345',
            'Bahasa Kazakh',
            NULL,
            '494.345 Bahasa Kazakh',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kazakh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":13,"raw_title":"494.345 Bahasa Kazakh"}]'::jsonb,
            13,
            'Karya komprehensif tentang bahasa dan sastra Kazakh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.347'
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
            '494.347',
            'Bahasa Kyrgyz',
            NULL,
            '494.347 Bahasa Kyrgyz',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kyrgyz masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":13,"raw_title":"494.347 Bahasa Kyrgyz"}]'::jsonb,
            13,
            'Karya komprehensif tentang bahasa dan sastra Kyrgyz masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.361'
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
            '494.361',
            'Bahasa Azerbaijan',
            NULL,
            '494.361 Bahasa Azerbaijan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Azerbaijan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.361 Bahasa Azerbaijan"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Azerbaijan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.364'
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
            '494.364',
            'Bahasa Turkmen',
            NULL,
            '494.364 Bahasa Turkmen',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Turkmen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.364 Bahasa Turkmen"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Turkmen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.367'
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
            '494.367',
            'Bahasa Tatar',
            NULL,
            '494.367 Bahasa Tatar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tatar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.367 Bahasa Tatar"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Tatar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.511'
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
            '494.511',
            'Bahasa Hungaria, Bahasa Magyar',
            NULL,
            '494.511 Bahasa Hungaria, Bahasa Magyar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Hungaria, karya komprehensif tentang bahasa dan sastra Magyar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.511 Bahasa Hungaria, Bahasa Magyar"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Hungaria, karya komprehensif tentang bahasa dan sastra Magyar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.541'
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
            '494.541',
            'Bahasa Finlandia',
            NULL,
            '494.541 Bahasa Finlandia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Finlandia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.541 Bahasa Finlandia"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Finlandia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.545'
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
            '494.545',
            'Bahasa Estonia',
            NULL,
            '494.545 Bahasa Estonia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Estonia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.545 Bahasa Estonia"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Estonia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495'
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
            '495',
            'Bahasa-bahasa Asia Timur dan Asia Tenggara',
            NULL,
            '495 Bahasa-bahasa Asia Timur dan Asia Tenggara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Sino-Tibet, bahasa Karen masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Asia Timur dan Asia Tenggara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"495 Bahasa-bahasa Asia Timur dan Asia Tenggara"}]'::jsonb,
            14,
            'Bahasa Sino-Tibet, bahasa Karen masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Asia Timur dan Asia Tenggara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496'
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
            '496',
            'Bahasa-bahasa Afrika',
            NULL,
            '496 Bahasa-bahasa Afrika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Afrika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":17,"raw_title":"496 Bahasa-bahasa Afrika"}]'::jsonb,
            17,
            'Karya komprehensif tentang bahasa dan sastra Afrika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497'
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
            '497',
            'Bahasa-bahasa Asli Amerika Utara',
            NULL,
            '497 Bahasa-bahasa Asli Amerika Utara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa-bahasa asli Amerika Utara dan Selatan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra asli Amerika Utara masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa-bahasa suku Indian Amerika."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497 Bahasa-bahasa Asli Amerika Utara"}]'::jsonb,
            19,
            'Karya komprehensif tentang bahasa-bahasa asli Amerika Utara dan Selatan masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra asli Amerika Utara masuk ke kelas ini.
Begitu juga bahasa-bahasa suku Indian Amerika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '498'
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
            '498',
            'Bahasa-bahasa Asli Amerika Selatan',
            NULL,
            '498 Bahasa-bahasa Asli Amerika Selatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Amerika Selatan masuk ke kelas ini."},{"type":"note","text":"Aneka Ragam Bahasa-bahasa Lainnya"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":20,"raw_title":"498 Bahasa-bahasa Asli Amerika Selatan"}]'::jsonb,
            20,
            'Bahasa Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Amerika Selatan masuk ke kelas ini.
Aneka Ragam Bahasa-bahasa Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.1'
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
            '499.1',
            'Bahasa-bahasa Oseania Non-Austronesia',
            NULL,
            '499.1 Bahasa-bahasa Oseania Non-Austronesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Bayono-Awbono, bahasa Mamberamo kuno masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Oseania Non-Austronesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":20,"raw_title":"499.1 Bahasa-bahasa Oseania Non-Austronesia"}]'::jsonb,
            20,
            'Bahasa Bayono-Awbono, bahasa Mamberamo kuno masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Oseania Non-Austronesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2'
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
            '499.2',
            'Bahasa-bahasa Austronesia',
            NULL,
            '499.2 Bahasa-bahasa Austronesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Taiwan, bahasa Formosa masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Austronesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":21,"raw_title":"499.2 Bahasa-bahasa Austronesia"}]'::jsonb,
            21,
            'Bahasa Taiwan, bahasa Formosa masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Austronesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.3'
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
            '499.3',
            'Bahasa Malagasi, Bahasa Madagaskar',
            NULL,
            '499.3 Bahasa Malagasi, Bahasa Madagaskar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Madagaskar masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.3 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Malagasi 499.33, tata bahasa Malagasi 499.35."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":21,"raw_title":"499.3 Bahasa Malagasi, Bahasa Madagaskar"}]'::jsonb,
            21,
            'Karya komprehensif tentang bahasa dan sastra Madagaskar masuk ke kelas ini.
Tambahkan pada nomor dasar 499.3 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Malagasi 499.33, tata bahasa Malagasi 499.35.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.5'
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
            '499.5',
            'Bahasa-bahasa Papua',
            NULL,
            '499.5 Bahasa-bahasa Papua',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Papua masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa Halmahera Selatan, bahasa Papua Barat."},{"type":"note","text":"Tambahkan pada nomor dasar 499.5 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Papua 499.53; tata bahasa Papua 499.55."},{"type":"note","text":"*Keterangan: Lihat juga bahasa Indonesia dengan nomor opsional 410. Lebih direkomendasikan menggunakan bahasa Indonesia"},{"type":"note","text":"dengan nomor dasar 499.221."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":9,"raw_title":"499.5 Bahasa-bahasa Papua"}]'::jsonb,
            9,
            'Karya komprehensif tentang bahasa dan sastra Papua masuk ke kelas ini.
Begitu juga bahasa Halmahera Selatan, bahasa Papua Barat.
Tambahkan pada nomor dasar 499.5 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Papua 499.53; tata bahasa Papua 499.55.
*Keterangan: Lihat juga bahasa Indonesia dengan nomor opsional 410. Lebih direkomendasikan menggunakan bahasa Indonesia
dengan nomor dasar 499.221.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.42'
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
            '499.42',
            'Bahasa Hawaii',
            NULL,
            '499.42 Bahasa Hawaii',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Hawaii masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.42 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Hawaii 499.423, tata bahasa Hawaii 499.425."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":21,"raw_title":"499.42 Bahasa Hawaii"}]'::jsonb,
            21,
            'Karya komprehensif tentang bahasa dan sastra Hawaii masuk ke kelas ini.
Tambahkan pada nomor dasar 499.42 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Hawaii 499.423, tata bahasa Hawaii 499.425.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.92'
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
            '499.92',
            'Bahasa Basque',
            NULL,
            '499.92 Bahasa Basque',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Basque masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.92 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Basque 499.923, tata bahasa Basque 499.925."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":23,"raw_title":"499.92 Bahasa Basque"}]'::jsonb,
            23,
            'Karya komprehensif tentang bahasa dan sastra Basque masuk ke kelas ini.
Tambahkan pada nomor dasar 499.92 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Basque 499.923, tata bahasa Basque 499.925.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.95'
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
            '499.95',
            'Bahasa Sumeria',
            NULL,
            '499.95 Bahasa Sumeria',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sumeria masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.95 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Sumeria 499.953, tata bahasa Sumeria 499.955."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":23,"raw_title":"499.95 Bahasa Sumeria"}]'::jsonb,
            23,
            'Karya komprehensif tentang bahasa dan sastra Sumeria masuk ke kelas ini.
Tambahkan pada nomor dasar 499.95 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Sumeria 499.953, tata bahasa Sumeria 499.955.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.442'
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
            '499.442',
            'Bahasa Maori',
            NULL,
            '499.442 Bahasa Maori',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Maori masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.442 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Maori 499.4423, tata bahasa Maori 499.4425."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":22,"raw_title":"499.442 Bahasa Maori"}]'::jsonb,
            22,
            'Karya komprehensif tentang bahasa dan sastra Maori masuk ke kelas ini.
Tambahkan pada nomor dasar 499.442 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Maori 499.4423, tata bahasa Maori 499.4425.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.444'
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
            '499.444',
            'Bahasa Tahiti',
            NULL,
            '499.444 Bahasa Tahiti',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tahiti masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.444 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Tahiti 499.4443, tata bahasa Tahiti 499.4445."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":22,"raw_title":"499.444 Bahasa Tahiti"}]'::jsonb,
            22,
            'Karya komprehensif tentang bahasa dan sastra Tahiti masuk ke kelas ini.
Tambahkan pada nomor dasar 499.444 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Tahiti 499.4443, tata bahasa Tahiti 499.4445.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.462'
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
            '499.462',
            'Bahasa Samoa',
            NULL,
            '499.462 Bahasa Samoa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Samoa masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.462 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Samoa 499.4623, tata bahasa Samoa 499.4625."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":22,"raw_title":"499.462 Bahasa Samoa"}]'::jsonb,
            22,
            'Karya komprehensif tentang bahasa dan sastra Samoa masuk ke kelas ini.
Tambahkan pada nomor dasar 499.462 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Samoa 499.4623, tata bahasa Samoa 499.4625.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.482'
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
            '499.482',
            'Bahasa Tonga',
            NULL,
            '499.482 Bahasa Tonga',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tonga masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.482 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Tonga 499.4823, tata bahasa Tonga 499.4825."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":22,"raw_title":"499.482 Bahasa Tonga"}]'::jsonb,
            22,
            'Karya komprehensif tentang bahasa dan sastra Tonga masuk ke kelas ini.
Tambahkan pada nomor dasar 499.482 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Tonga 499.4823, tata bahasa Tonga 499.4825.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.484'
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
            '499.484',
            'Bahasa Niue',
            NULL,
            '499.484 Bahasa Niue',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Niue masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.484 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Niue 499.4843, tata bahasa Niue 499.4845."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":22,"raw_title":"499.484 Bahasa Niue"}]'::jsonb,
            22,
            'Karya komprehensif tentang bahasa dan sastra Niue masuk ke kelas ini.
Tambahkan pada nomor dasar 499.484 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Niue 499.4843, tata bahasa Niue 499.4845.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.969'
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
            '499.969',
            'Bahasa Georgia',
            NULL,
            '499.969 Bahasa Georgia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Georgia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.969 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Georgia 499.9693, tata bahasa Georgia 499.9695."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":23,"raw_title":"499.969 Bahasa Georgia"}]'::jsonb,
            23,
            'Karya komprehensif tentang bahasa dan sastra Georgia masuk ke kelas ini.
Tambahkan pada nomor dasar 499.969 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Georgia 499.9693, tata bahasa Georgia 499.9695.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.992'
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
            '499.992',
            'Bahasa Esperanto, Bahasa Buatan',
            NULL,
            '499.992 Bahasa Esperanto, Bahasa Buatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Esperanto, karya komprehensif tentang bahasa dan sastra bahasa Buatan masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.992 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Esperanto 499.9923, tata bahasa Esperanto 499.9925."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":23,"raw_title":"499.992 Bahasa Esperanto, Bahasa Buatan"}]'::jsonb,
            23,
            'Karya komprehensif tentang bahasa dan sastra Esperanto, karya komprehensif tentang bahasa dan sastra bahasa Buatan masuk ke
kelas ini.
Tambahkan pada nomor dasar 499.992 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Esperanto 499.9923, tata bahasa Esperanto 499.9925.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.993'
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
            '499.993',
            'Antarbahasa',
            NULL,
            '499.993 Antarbahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":24,"raw_title":"499.993 Antarbahasa"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22101 - 499.22109'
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
            '499.22101 - 499.22109',
            'Subdivisi Standar dari Bahasa Indonesia',
            NULL,
            '499.22101 - 499.22109 Subdivisi Standar dari Bahasa Indonesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Indonesia"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.22101 - 499.22109 Subdivisi Standar dari Bahasa Indonesia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22132 - 499.22139'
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
            '499.22132 - 499.22139',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Indonesia Saja',
            NULL,
            '499.22132 - 499.22139 Kamus Dua Bahasa dengan Definisi dalam Bahasa Indonesia Saja',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Tambahkan pada nomor dasar 499.2213 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Indonesia - Inggris 499.221321."},{"type":"example","text":"Contoh: kamus bahasa Indonesia - Prancis 499.221341."},{"type":"note","text":"Tata Bahasa dalam Bahasa Indonesia Baku"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.22132 - 499.22139 Kamus Dua Bahasa dengan Definisi dalam Bahasa Indonesia Saja"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 499.2213 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Indonesia - Inggris 499.221321.
Contoh: kamus bahasa Indonesia - Prancis 499.221341.
Tata Bahasa dalam Bahasa Indonesia Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.1'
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
            '491.1',
            'Bahasa-bahasa Indo-Iran',
            NULL,
            '491.1 Bahasa-bahasa Indo-Iran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa-bahasa Asia Selatan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indo-Iran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":1,"raw_title":"491.1 Bahasa-bahasa Indo-Iran"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa-bahasa Asia Selatan masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Indo-Iran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.2'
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
            '491.2',
            'Bahasa Sanskerta',
            NULL,
            '491.2 Bahasa Sanskerta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sanskerta masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Sankerta 491.215, etimologi bahasa Sanskerta 491.22, kamus bahasa Sanskerta 491.23, tata"},{"type":"note","text":"bahasa Sankerta 491.25, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Sanskerta - Indonesia 491.2399221 atau nomor opsional 491.231."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":1,"raw_title":"491.2 Bahasa Sanskerta"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa dan sastra Sanskerta masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480.
Contoh: fonologi dan fonetik bahasa Sankerta 491.215, etimologi bahasa Sanskerta 491.22, kamus bahasa Sanskerta 491.23, tata
bahasa Sankerta 491.25, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Sanskerta - Indonesia 491.2399221 atau nomor opsional 491.231.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.3'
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
            '491.3',
            'Bahasa Indo-Arya, Bahasa-bahasa India Pertengahan',
            NULL,
            '491.3 Bahasa Indo-Arya, Bahasa-bahasa India Pertengahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa Prakrit, karya komprehensif tentang bahasa Pali masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indo-Arya, karya komprehensif tentang bahasa dan sastra India Pertengahan masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":2,"raw_title":"491.3 Bahasa Indo-Arya, Bahasa-bahasa India Pertengahan"}]'::jsonb,
            2,
            'Karya komprehensif tentang bahasa Prakrit, karya komprehensif tentang bahasa Pali masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Indo-Arya, karya komprehensif tentang bahasa dan sastra India Pertengahan masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.4'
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
            '491.4',
            'Bahasa Indo-Arya Modern, Bahasa-bahasa India Modern',
            NULL,
            '491.4 Bahasa Indo-Arya Modern, Bahasa-bahasa India Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Prakrit Modern Sindhi dan Lahnda masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indo-Arya Modern, karya komprehensif tentang bahasa dan sastra India Modern masuk"},{"type":"note","text":"ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa-bahasa India Modern 491.415, kamus bahasa-bahasa India Modern 491.43, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa India - Indonesia 491.499221 atau nomor opsional 491.41."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":2,"raw_title":"491.4 Bahasa Indo-Arya Modern, Bahasa-bahasa India Modern"}]'::jsonb,
            2,
            'Bahasa Prakrit Modern Sindhi dan Lahnda masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Indo-Arya Modern, karya komprehensif tentang bahasa dan sastra India Modern masuk
ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa-bahasa India Modern 491.415, kamus bahasa-bahasa India Modern 491.43, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa India - Indonesia 491.499221 atau nomor opsional 491.41.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.5'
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
            '491.5',
            'Bahasa-bahasa Iran',
            NULL,
            '491.5 Bahasa-bahasa Iran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Iran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":4,"raw_title":"491.5 Bahasa-bahasa Iran"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Iran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.6'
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
            '491.6',
            'Bahasa-bahasa Celtic',
            NULL,
            '491.6 Bahasa-bahasa Celtic',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Celtic masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":5,"raw_title":"491.6 Bahasa-bahasa Celtic"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Celtic masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.7'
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
            '491.7',
            'Bahasa Rusia dan Bahasa-bahasa Slav Timur',
            NULL,
            '491.7 Bahasa Rusia dan Bahasa-bahasa Slav Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa Rusia masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Rusia dan Slav Timur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":6,"raw_title":"491.7 Bahasa Rusia dan Bahasa-bahasa Slav Timur"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa Rusia masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Rusia dan Slav Timur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.8'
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
            '491.8',
            'Bahasa-bahasa Slavia, Slavonik',
            NULL,
            '491.8 Bahasa-bahasa Slavia, Slavonik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Slavia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":7,"raw_title":"491.8 Bahasa-bahasa Slavia, Slavonik"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Slavia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.9'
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
            '491.9',
            'Bahasa-bahasa Baltik',
            NULL,
            '491.9 Bahasa-bahasa Baltik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Baltik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"491.9 Bahasa-bahasa Baltik"}]'::jsonb,
            9,
            'Karya komprehensif tentang bahasa dan sastra Baltik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.71 - 491.78'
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
            '491.71 - 491.78',
            'Subdivisi Bahasa Rusia',
            NULL,
            '491.71 - 491.78 Subdivisi Bahasa Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 491.7 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Rusia 491.73; tata bahasa Rusia 491.75; percakapan dengan bahasa Rusia 491.78, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Rusia - Indonesia 491.7399221 atau nomor opsional 491.731."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":6,"raw_title":"491.71 - 491.78 Subdivisi Bahasa Rusia"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 491.7 notasi 1 - 8 dari Tabel 4 .
Contoh: kamus bahasa Rusia 491.73; tata bahasa Rusia 491.75; percakapan dengan bahasa Rusia 491.78, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Rusia - Indonesia 491.7399221 atau nomor opsional 491.731.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.431 - 491.438'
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
            '491.431 - 491.438',
            'Subdivisi Bahasa Hindi',
            NULL,
            '491.431 - 491.438 Subdivisi Bahasa Hindi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 491.43 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Hindi 491.433, tata bahasa Hindi 491.435."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":3,"raw_title":"491.431 - 491.438 Subdivisi Bahasa Hindi"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 491.43 notasi 1 - 8 dari Tabel 4 .
Contoh: kamus bahasa Hindi 491.433, tata bahasa Hindi 491.435.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.701 - 491.709'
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
            '491.701 - 491.709',
            'Subdivisi Standar untuk Bahasa Rusia',
            NULL,
            '491.701 - 491.709 Subdivisi Standar untuk Bahasa Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 491.7 notasi subdivisi standar 01 - 09 dari Tabel 4 ."},{"type":"example","text":"Contoh: semantik bahasa Rusia 491.70143."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":6,"raw_title":"491.701 - 491.709 Subdivisi Standar untuk Bahasa Rusia"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 491.7 notasi subdivisi standar 01 - 09 dari Tabel 4 .
Contoh: semantik bahasa Rusia 491.70143.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.791 - 491.798'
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
            '491.791 - 491.798',
            'Subdivisi Bahasa Ukraina',
            NULL,
            '491.791 - 491.798 Subdivisi Bahasa Ukraina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 491.79 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Ukraina 491.793; tata bahasa Ukraina 491.795."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Ukraina - Indonesia 491.79399221 atau nomor opsional 491.7931."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":7,"raw_title":"491.791 - 491.798 Subdivisi Bahasa Ukraina"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 491.79 notasi 1 - 8 dari Tabel 4 .
Contoh: kamus bahasa Ukraina 491.793; tata bahasa Ukraina 491.795.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Ukraina - Indonesia 491.79399221 atau nomor opsional 491.7931.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.4301 - 491.4309'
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
            '491.4301 - 491.4309',
            'Subdivisi Standar untuk Bahasa Hindi Barat',
            NULL,
            '491.4301 - 491.4309 Subdivisi Standar untuk Bahasa Hindi Barat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 491.43 notasi subdivisi standar 01 - 09 dari Tabel 4 ."},{"type":"example","text":"Contoh: semantik bahasa Hindi 491.430143."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":2,"raw_title":"491.4301 - 491.4309 Subdivisi Standar untuk Bahasa Hindi Barat"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 491.43 notasi subdivisi standar 01 - 09 dari Tabel 4 .
Contoh: semantik bahasa Hindi 491.430143.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.7901 - 491.7909'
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
            '491.7901 - 491.7909',
            'Subdivisi Standar untuk Bahasa Ukraina',
            NULL,
            '491.7901 - 491.7909 Subdivisi Standar untuk Bahasa Ukraina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 491.79 notasi subdivisi standar 01 - 09 dari Tabel 4 ."},{"type":"example","text":"Contoh: semantik bahasa Ukraina 491.790143."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":7,"raw_title":"491.7901 - 491.7909 Subdivisi Standar untuk Bahasa Ukraina"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 491.79 notasi subdivisi standar 01 - 09 dari Tabel 4 .
Contoh: semantik bahasa Ukraina 491.790143.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.1'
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
            '492.1',
            'Bahasa-bahasa Semit Timur',
            NULL,
            '492.1 Bahasa-bahasa Semit Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Assyiria, bahasa Babilonia, bahasa Akkadia masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Semit Timur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":10,"raw_title":"492.1 Bahasa-bahasa Semit Timur"}]'::jsonb,
            10,
            'Bahasa Assyiria, bahasa Babilonia, bahasa Akkadia masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Semit Timur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.2'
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
            '492.2',
            'Bahasa-bahasa Aramaik Barat',
            NULL,
            '492.2 Bahasa-bahasa Aramaik Barat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Samarita masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Aramaik Barat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":10,"raw_title":"492.2 Bahasa-bahasa Aramaik Barat"}]'::jsonb,
            10,
            'Bahasa Samarita masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Aramaik Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.3'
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
            '492.3',
            'Bahasa-bahasa Aramaik Timur',
            NULL,
            '492.3 Bahasa-bahasa Aramaik Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Syria masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Aramaik Timur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":10,"raw_title":"492.3 Bahasa-bahasa Aramaik Timur"}]'::jsonb,
            10,
            'Bahasa Syria masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Aramaik Timur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.4'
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
            '492.4',
            'Bahasa Yahudi, Bahasa Ibrani',
            NULL,
            '492.4 Bahasa Yahudi, Bahasa Ibrani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Yahudi, karya komprehensif tentang bahasa dan sastra Ibrani masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Ibrani 492.415, etimologi bahasa Ibrani 492.42, kamus bahasa Ibrani 492.43, tata bahasa Ibrani"},{"type":"note","text":"492.45, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":10,"raw_title":"492.4 Bahasa Yahudi, Bahasa Ibrani"}]'::jsonb,
            10,
            'Karya komprehensif tentang bahasa dan sastra Yahudi, karya komprehensif tentang bahasa dan sastra Ibrani masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Ibrani 492.415, etimologi bahasa Ibrani 492.42, kamus bahasa Ibrani 492.43, tata bahasa Ibrani
492.45, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.6'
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
            '492.6',
            'Bahasa Kanaan',
            NULL,
            '492.6 Bahasa Kanaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kanaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":10,"raw_title":"492.6 Bahasa Kanaan"}]'::jsonb,
            10,
            'Karya komprehensif tentang bahasa dan sastra Kanaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.7'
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
            '492.7',
            'Bahasa Arab',
            NULL,
            '492.7 Bahasa Arab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Arab Klasik, bahasa Arab Modern, bahasa Arab Baku masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Arab masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":10,"raw_title":"492.7 Bahasa Arab"}]'::jsonb,
            10,
            'Bahasa Arab Klasik, bahasa Arab Modern, bahasa Arab Baku masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Arab masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.8'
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
            '492.8',
            'Bahasa-bahasa Ethiopia',
            NULL,
            '492.8 Bahasa-bahasa Ethiopia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Gurage, bahasa Harari, karya komprehensif tentang bahasa Semit Selatan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Ethiopia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"492.8 Bahasa-bahasa Ethiopia"}]'::jsonb,
            11,
            'Bahasa Gurage, bahasa Harari, karya komprehensif tentang bahasa Semit Selatan masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Ethiopia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.9'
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
            '492.9',
            'Bahasa-bahasa Arab Selatan',
            NULL,
            '492.9 Bahasa-bahasa Arab Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Mahri, bahasa Sokotri masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Arab Selatan masuk ke kelas ini."},{"type":"note","text":"Bahasa-bahasa Afro-Asia Non-Semit"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"492.9 Bahasa-bahasa Arab Selatan"}]'::jsonb,
            11,
            'Bahasa Mahri, bahasa Sokotri masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Arab Selatan masuk ke kelas ini.
Bahasa-bahasa Afro-Asia Non-Semit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.71 - 492.78'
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
            '492.71 - 492.78',
            'Subdivisi Bahasa Arab',
            NULL,
            '492.71 - 492.78 Subdivisi Bahasa Arab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 492.7 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Arab 492.73, tata bahasa Arab 492.75, percakapan dengan bahasa Arab 492.758, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Arab - Indonesia 492.7399221 atau nomor opsional 492.731."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"492.71 - 492.78 Subdivisi Bahasa Arab"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 492.7 notasi 1 - 8 dari Tabel 4 .
Contoh: kamus bahasa Arab 492.73, tata bahasa Arab 492.75, percakapan dengan bahasa Arab 492.758, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Arab - Indonesia 492.7399221 atau nomor opsional 492.731.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.701 - 492.709'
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
            '492.701 - 492.709',
            'Subdivisi Standar untuk Bahasa Arab',
            NULL,
            '492.701 - 492.709 Subdivisi Standar untuk Bahasa Arab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 492.7 notasi subdivisi standar 01 - 09 dari Tabel 4 ."},{"type":"example","text":"Contoh: semantik bahasa Arab 492.70143."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"492.701 - 492.709 Subdivisi Standar untuk Bahasa Arab"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 492.7 notasi subdivisi standar 01 - 09 dari Tabel 4 .
Contoh: semantik bahasa Arab 492.70143.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.1'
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
            '493.1',
            'Bahasa Mesir',
            NULL,
            '493.1 Bahasa Mesir',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Mesir masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 493.1 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Mesir 493.13; tata bahasa Mesir 493.15."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"493.1 Bahasa Mesir"}]'::jsonb,
            11,
            'Karya komprehensif tentang bahasa dan sastra Mesir masuk ke kelas ini.
Tambahkan pada nomor dasar 493.1 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Mesir 493.13; tata bahasa Mesir 493.15.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.2'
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
            '493.2',
            'Bahasa Koptik',
            NULL,
            '493.2 Bahasa Koptik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Koptik masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 493.1 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Koptik 493.23, tata bahasa Koptik 493.25."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.2 Bahasa Koptik"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Koptik masuk ke kelas ini.
Tambahkan pada nomor dasar 493.1 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Koptik 493.23, tata bahasa Koptik 493.25.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.33'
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
            '493.33',
            'Bahasa Tamazight',
            NULL,
            '493.33 Bahasa Tamazight',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tamazight masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.33 Bahasa Tamazight"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Tamazight masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.34'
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
            '493.34',
            'Bahasa Kabile',
            NULL,
            '493.34 Bahasa Kabile',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kabile masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.34 Bahasa Kabile"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Kabile masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.38'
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
            '493.38',
            'Bahasa Tamasek',
            NULL,
            '493.38 Bahasa Tamasek',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tamasek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.38 Bahasa Tamasek"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Tamasek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.54'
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
            '493.54',
            'Bahasa Somali',
            NULL,
            '493.54 Bahasa Somali',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Somali masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.54 Bahasa Somali"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Somali masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.55'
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
            '493.55',
            'Bahasa Oromo',
            NULL,
            '493.55 Bahasa Oromo',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Oromo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.55 Bahasa Oromo"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Oromo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.77'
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
            '493.77',
            'Bahasa Hausa',
            NULL,
            '493.77 Bahasa Hausa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Hausa masuk ke kelas ini."},{"type":"note","text":"Bahasa Altaik, Ural, Bahasa-bahasa Asia Selatan Lainnya"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.77 Bahasa Hausa"}]'::jsonb,
            12,
            'Karya komprehensif tentang bahasa dan sastra Hausa masuk ke kelas ini.
Bahasa Altaik, Ural, Bahasa-bahasa Asia Selatan Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '494.811'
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
            '494.811',
            'Bahasa Tamil',
            NULL,
            '494.811 Bahasa Tamil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '494.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tamil masuk ke kelas ini."},{"type":"note","text":"Bahasa-bahasa Asia Timur dan Asia Tenggara"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":14,"raw_title":"494.811 Bahasa Tamil"}]'::jsonb,
            14,
            'Karya komprehensif tentang bahasa dan sastra Tamil masuk ke kelas ini.
Bahasa-bahasa Asia Timur dan Asia Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.1'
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
            '495.1',
            'Bahasa Cina',
            NULL,
            '495.1 Bahasa Cina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Cina dialek Beijing, bahasa Mandarin, Putonghua masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Cina masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Cina 495.115, etimologi bahasa Cina 495.12, kamus bahasa Cina 495.13, tata bahasa Cina"},{"type":"note","text":"495.15, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Cina - Indonesia 495.1399221 atau nomor opsional 495.131."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":15,"raw_title":"495.1 Bahasa Cina"}]'::jsonb,
            15,
            'Bahasa Cina dialek Beijing, bahasa Mandarin, Putonghua masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Cina masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Cina 495.115, etimologi bahasa Cina 495.12, kamus bahasa Cina 495.13, tata bahasa Cina
495.15, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Cina - Indonesia 495.1399221 atau nomor opsional 495.131.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.6'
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
            '495.6',
            'Bahasa Jepang',
            NULL,
            '495.6 Bahasa Jepang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Jepang masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Jepang 495.615, etimologi bahasa Jepang 495.62, kamus bahasa Jepang 495.63, tata bahasa"},{"type":"note","text":"Jepang 495.65, percakapan dengan bahasa Jepang 496.68, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Jepang - Indonesia 495.6399221 atau nomor opsional 495.631."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":15,"raw_title":"495.6 Bahasa Jepang"}]'::jsonb,
            15,
            'Karya komprehensif tentang bahasa dan sastra Jepang masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Jepang 495.615, etimologi bahasa Jepang 495.62, kamus bahasa Jepang 495.63, tata bahasa
Jepang 495.65, percakapan dengan bahasa Jepang 496.68, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Jepang - Indonesia 495.6399221 atau nomor opsional 495.631.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.7'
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
            '495.7',
            'Bahasa Korea',
            NULL,
            '495.7 Bahasa Korea',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Korea masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Korea 495.715, etimologi bahasa Korea 495.72, kamus bahasa Korea 495.73, tata bahasa Korea"},{"type":"note","text":"495.75, percakapan dengan bahasa Korea 495.78, dan lain-lain."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Korea - Indonesia 495.7399221 atau nomor opsional 495.731."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":16,"raw_title":"495.7 Bahasa Korea"}]'::jsonb,
            16,
            'Karya komprehensif tentang bahasa dan sastra Korea masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Korea 495.715, etimologi bahasa Korea 495.72, kamus bahasa Korea 495.73, tata bahasa Korea
495.75, percakapan dengan bahasa Korea 495.78, dan lain-lain.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Korea - Indonesia 495.7399221 atau nomor opsional 495.731.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.8'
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
            '495.8',
            'Bahasa Burma, Bahasa Myanmar',
            NULL,
            '495.8 Bahasa Burma, Bahasa Myanmar',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Burma, karya komprehensif tentang bahasa dan sastra Myanmar masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Burma 495.815, etimologi bahasa Burma 495.82, kamus bahasa Burma 495.83, tata bahasa"},{"type":"note","text":"Burma 495.85, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":16,"raw_title":"495.8 Bahasa Burma, Bahasa Myanmar"}]'::jsonb,
            16,
            'Karya komprehensif tentang bahasa dan sastra Burma, karya komprehensif tentang bahasa dan sastra Myanmar masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Burma 495.815, etimologi bahasa Burma 495.82, kamus bahasa Burma 495.83, tata bahasa
Burma 495.85, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.49'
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
            '495.49',
            'Bahasa Himalaya Timur',
            NULL,
            '495.49 Bahasa Himalaya Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Himalaya Timur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":15,"raw_title":"495.49 Bahasa Himalaya Timur"}]'::jsonb,
            15,
            'Karya komprehensif tentang bahasa dan sastra Himalaya Timur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.91'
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
            '495.91',
            'Bahasa Thai, Bahasa Siam',
            NULL,
            '495.91 Bahasa Thai, Bahasa Siam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Thai, karya komprehensif tentang bahasa dan sastra Siam masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Siam 495.9115, etimologi bahasa Siam 495.912, kamus bahasa Siam 495.913, tata bahasa Siam"},{"type":"note","text":"495.915, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":16,"raw_title":"495.91 Bahasa Thai, Bahasa Siam"}]'::jsonb,
            16,
            'Karya komprehensif tentang bahasa dan sastra Thai, karya komprehensif tentang bahasa dan sastra Siam masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Siam 495.9115, etimologi bahasa Siam 495.912, kamus bahasa Siam 495.913, tata bahasa Siam
495.915, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.922'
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
            '495.922',
            'Bahasa Vietnam',
            NULL,
            '495.922 Bahasa Vietnam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Vietnam masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Vietnam 495.92215, etimologi bahasa Vietnam 495.9222, kamus bahasa Vietnam 495.9223, tata"},{"type":"note","text":"bahasa Vietnam 495.9225, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":16,"raw_title":"495.922 Bahasa Vietnam"}]'::jsonb,
            16,
            'Karya komprehensif tentang bahasa dan sastra Vietnam masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Vietnam 495.92215, etimologi bahasa Vietnam 495.9222, kamus bahasa Vietnam 495.9223, tata
bahasa Vietnam 495.9225, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.932'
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
            '495.932',
            'Bahasa Khmer, Bahasa Kamboja',
            NULL,
            '495.932 Bahasa Khmer, Bahasa Kamboja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Khmer, karya komprehensif tentang bahasa dan sastra Kamboja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Khmer 495.93215, etimologi bahasa Khmer 495.9322, kamus bahasa Khmer 495.9323, tata"},{"type":"note","text":"bahasa Khmer 495.9325, dan lain-lain."},{"type":"note","text":"Bahasa-bahasa Afrika"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":17,"raw_title":"495.932 Bahasa Khmer, Bahasa Kamboja"}]'::jsonb,
            17,
            'Karya komprehensif tentang bahasa dan sastra Khmer, karya komprehensif tentang bahasa dan sastra Kamboja masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Khmer 495.93215, etimologi bahasa Khmer 495.9322, kamus bahasa Khmer 495.9323, tata
bahasa Khmer 495.9325, dan lain-lain.
Bahasa-bahasa Afrika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.1794 - 495.1799'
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
            '495.1794 - 495.1799',
            'Dialek Bahasa Cina dari Lokasi Tertentu',
            NULL,
            '495.1794 - 495.1799 Dialek Bahasa Cina dari Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 495.179 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Kanton/bahasa Cina dialek Kanton 495.1795127."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":15,"raw_title":"495.1794 - 495.1799 Dialek Bahasa Cina dari Lokasi Tertentu"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 495.179 notasi 4 - 9 dari Tabel 2 .
Contoh: Kanton/bahasa Cina dialek Kanton 495.1795127.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.1'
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
            '496.1',
            'Bahasa-bahasa Khoi',
            NULL,
            '496.1 Bahasa-bahasa Khoi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Khoikhoi, bahasa San masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Khoi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":17,"raw_title":"496.1 Bahasa-bahasa Khoi"}]'::jsonb,
            17,
            'Bahasa Khoikhoi, bahasa San masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Khoi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.3'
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
            '496.3',
            'Bahasa-bahasa Niger-Kongo',
            NULL,
            '496.3 Bahasa-bahasa Niger-Kongo',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Ijoid, bahasa Kordofanian, bahasa Dogon masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Niger-Kongo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":17,"raw_title":"496.3 Bahasa-bahasa Niger-Kongo"}]'::jsonb,
            17,
            'Bahasa Ijoid, bahasa Kordofanian, bahasa Dogon masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Niger-Kongo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.5'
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
            '496.5',
            'Bahasa-bahasa Nil-Sahara',
            NULL,
            '496.5 Bahasa-bahasa Nil-Sahara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Nil, Nubia, Luo, Songhai, Chari-Nile masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Nil-Sahara masuk ke kelas ini."},{"type":"note","text":"Bahasa-bahasa Asli Amerika"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":18,"raw_title":"496.5 Bahasa-bahasa Nil-Sahara"}]'::jsonb,
            18,
            'Bahasa Nil, Nubia, Luo, Songhai, Chari-Nile masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Nil-Sahara masuk ke kelas ini.
Bahasa-bahasa Asli Amerika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.1'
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
            '497.1',
            'Bahasa Inuit, Yupik, Aleut',
            NULL,
            '497.1 Bahasa Inuit, Yupik, Aleut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Eskimo masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Inuit, Yupik, Aleut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497.1 Bahasa Inuit, Yupik, Aleut"}]'::jsonb,
            19,
            'Bahasa Eskimo masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Inuit, Yupik, Aleut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.2'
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
            '497.2',
            'Bahasa-bahasa Na-Dene',
            NULL,
            '497.2 Bahasa-bahasa Na-Dene',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Apache, Kiowa, Mescalero, Chiricahua, Navajo, Tlingit, Haida, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Na-Dene masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497.2 Bahasa-bahasa Na-Dene"}]'::jsonb,
            19,
            'Bahasa Apache, Kiowa, Mescalero, Chiricahua, Navajo, Tlingit, Haida, dan lain-lain masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Na-Dene masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.3'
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
            '497.3',
            'Bahasa-bahasa Algic dan Muskogea',
            NULL,
            '497.3 Bahasa-bahasa Algic dan Muskogea',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Alqonquian, Lumbee, Yurok, Cree, Cheyenne, Creek, Choctaw, Mohegan, Shawnee, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Algic dan Muskogea masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497.3 Bahasa-bahasa Algic dan Muskogea"}]'::jsonb,
            19,
            'Bahasa Alqonquian, Lumbee, Yurok, Cree, Cheyenne, Creek, Choctaw, Mohegan, Shawnee, dan lain-lain masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Algic dan Muskogea masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.4'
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
            '497.4',
            'Bahasa-bahasa Maya, Penutia, Bahasa Aztec, Kiowa Tano',
            NULL,
            '497.4 Bahasa-bahasa Maya, Penutia, Bahasa Aztec, Kiowa Tano',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Maya, Penutia, Aztec, Kiowa Tano masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497.4 Bahasa-bahasa Maya, Penutia, Bahasa Aztec, Kiowa Tano"}]'::jsonb,
            19,
            'Karya komprehensif tentang bahasa dan sastra Maya, Penutia, Aztec, Kiowa Tano masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.5'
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
            '497.5',
            'Bahasa-bahasa Sioux, Iroquo, Hoka, Chumas, Yuki',
            NULL,
            '497.5 Bahasa-bahasa Sioux, Iroquo, Hoka, Chumas, Yuki',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Dakota, Mohawk, Cherokee, Mohave, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sioux, Iroquo, Hoka, Chumas, Yuki masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497.5 Bahasa-bahasa Sioux, Iroquo, Hoka, Chumas, Yuki"}]'::jsonb,
            19,
            'Bahasa Dakota, Mohawk, Cherokee, Mohave, dan lain-lain masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Sioux, Iroquo, Hoka, Chumas, Yuki masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.6'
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
            '497.6',
            'Bahasa-bahasa Oto-Manguean',
            NULL,
            '497.6 Bahasa-bahasa Oto-Manguean',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Zapotec, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Oto-Manguean masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":19,"raw_title":"497.6 Bahasa-bahasa Oto-Manguean"}]'::jsonb,
            19,
            'Bahasa Zapotec, dan lain-lain masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Oto-Manguean masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.8'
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
            '497.8',
            'Bahasa-bahasa Chibchan, Misumalpan',
            NULL,
            '497.8 Bahasa-bahasa Chibchan, Misumalpan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Chibchan, Misumalpan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":20,"raw_title":"497.8 Bahasa-bahasa Chibchan, Misumalpan"}]'::jsonb,
            20,
            'Karya komprehensif tentang bahasa dan sastra Chibchan, Misumalpan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '497.9'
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
            '497.9',
            'Bahasa-bahasa Amerika Utara Lainnya',
            NULL,
            '497.9 Bahasa-bahasa Amerika Utara Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '497' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Arawakan, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Amerika Utara Lainnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":20,"raw_title":"497.9 Bahasa-bahasa Amerika Utara Lainnya"}]'::jsonb,
            20,
            'Bahasa Arawakan, dan lain-lain masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Amerika Utara Lainnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.12'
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
            '499.12',
            'Bahasa-bahasa Papua Nugini',
            NULL,
            '499.12 Bahasa-bahasa Papua Nugini',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Papua Nugini masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.12 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Papua Nugini 499.123, tata bahasa Papua Nugini 499.125."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Papua Nugini - Indonesia 499.12399221 atau nomor opsional 499.1231."},{"type":"exclusion_note","text":"Jangan digunakan untuk bahasa Papua bagian dari bahasa daerah di Indonesia; kelaskan di 499.5 atau nomor opsional 419.598."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":20,"raw_title":"499.12 Bahasa-bahasa Papua Nugini"}]'::jsonb,
            20,
            'Karya komprehensif tentang bahasa dan sastra Papua Nugini masuk ke kelas ini.
Tambahkan pada nomor dasar 499.12 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Papua Nugini 499.123, tata bahasa Papua Nugini 499.125.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Papua Nugini - Indonesia 499.12399221 atau nomor opsional 499.1231.
Jangan digunakan untuk bahasa Papua bagian dari bahasa daerah di Indonesia; kelaskan di 499.5 atau nomor opsional 419.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.15'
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
            '499.15',
            'Bahasa Aborigin Australia and Tasmania',
            NULL,
            '499.15 Bahasa Aborigin Australia and Tasmania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Aborigin Australia and Tasmania masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":20,"raw_title":"499.15 Bahasa Aborigin Australia and Tasmania"}]'::jsonb,
            20,
            'Karya komprehensif tentang bahasa dan sastra Aborigin Australia and Tasmania masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.28'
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
            '499.28',
            'Bahasa Melayu, Bahasa Malaysia Baku',
            NULL,
            '499.28 Bahasa Melayu, Bahasa Malaysia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Melayu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.28 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Melayu 499.283, tata bahasa Melayu 499.285."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Melayu - Indonesia 499.28399221 atau nomor opsional 499.2831."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":21,"raw_title":"499.28 Bahasa Melayu, Bahasa Malaysia Baku"}]'::jsonb,
            21,
            'Karya komprehensif tentang bahasa dan sastra Melayu masuk ke kelas ini.
Tambahkan pada nomor dasar 499.28 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Melayu 499.283, tata bahasa Melayu 499.285.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Melayu - Indonesia 499.28399221 atau nomor opsional 499.2831.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.52'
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
            '499.52',
            'Bahasa Mikronesia',
            NULL,
            '499.52 Bahasa Mikronesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Mikronesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.52 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Mikronesia 499.523, tata bahasa Mikronesia 499.525."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":23,"raw_title":"499.52 Bahasa Mikronesia"}]'::jsonb,
            23,
            'Karya komprehensif tentang bahasa dan sastra Mikronesia masuk ke kelas ini.
Tambahkan pada nomor dasar 499.52 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Mikronesia 499.523, tata bahasa Mikronesia 499.525.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.59'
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
            '499.59',
            'Bahasa Fiji',
            NULL,
            '499.59 Bahasa Fiji',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Fiji masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.59 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Fiji 499.593, tata bahasa Fiji 499.595."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":23,"raw_title":"499.59 Bahasa Fiji"}]'::jsonb,
            23,
            'Karya komprehensif tentang bahasa dan sastra Fiji masuk ke kelas ini.
Tambahkan pada nomor dasar 499.59 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Fiji 499.593, tata bahasa Fiji 499.595.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.211'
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
            '499.211',
            'Bahasa Tagalog, Bahasa Filipina',
            NULL,
            '499.211 Bahasa Tagalog, Bahasa Filipina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tagalog, karya komprehensif tentang bahasa dan sastra Filipina masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.211 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Tagalog 499.2113, tata bahasa Tagalog 499.2115."},{"type":"note","text":"Tambahkan notasi dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Tagalog - Indonesia 499.211399221 atau nomor opsional 499.21131."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":21,"raw_title":"499.211 Bahasa Tagalog, Bahasa Filipina"}]'::jsonb,
            21,
            'Karya komprehensif tentang bahasa dan sastra Tagalog, karya komprehensif tentang bahasa dan sastra Filipina masuk ke kelas ini.
Tambahkan pada nomor dasar 499.211 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Tagalog 499.2113, tata bahasa Tagalog 499.2115.
Tambahkan notasi dari Tabel 6 .
Contoh: kamus bahasa Tagalog - Indonesia 499.211399221 atau nomor opsional 499.21131.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221'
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
            '499.221',
            'Bahasa Indonesia',
            NULL,
            '499.221 Bahasa Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa Indonesia dan bahasa Melayu masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":21,"raw_title":"499.221 Bahasa Indonesia"},{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.221 Bahasa Indonesia"}]'::jsonb,
            21,
            'Karya komprehensif tentang bahasa Indonesia dan bahasa Melayu masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.222'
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
            '499.222',
            'Bahasa Jawa',
            NULL,
            '499.222 Bahasa Jawa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Jawa masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa Betawi."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa dan sastra Betawi."},{"type":"note","text":"Begitu juga bahasa Osing."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa dan sastra Osing."},{"type":"note","text":"Tambahkan pada nomor dasar 499.222 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Jawa 499.2223; tata bahasa Jawa 499.2225."},{"type":"example","text":"Contoh: kamus bahasa Betawi 499.2223; tata bahasa Betawi 499.2225."},{"type":"example","text":"Contoh: kamus bahasa Osing 499.2223; tata bahasa Osing 499.2225."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":5,"raw_title":"499.222 Bahasa Jawa"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Jawa masuk ke kelas ini.
Begitu juga bahasa Betawi.
Begitu juga karya komprehensif tentang bahasa dan sastra Betawi.
Begitu juga bahasa Osing.
Begitu juga karya komprehensif tentang bahasa dan sastra Osing.
Tambahkan pada nomor dasar 499.222 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Jawa 499.2223; tata bahasa Jawa 499.2225.
Contoh: kamus bahasa Betawi 499.2223; tata bahasa Betawi 499.2225.
Contoh: kamus bahasa Osing 499.2223; tata bahasa Osing 499.2225.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.225'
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
            '499.225',
            'Bahasa-bahasa Kalimantan',
            NULL,
            '499.225 Bahasa-bahasa Kalimantan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kalimantan masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa Dayak, Serawak, Sabah, dan Brunei."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa dan sastra Dayak."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa dan sastra Serawak, Sabah, dan Brunei."},{"type":"note","text":"Tambahkan pada nomor dasar 499.225 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Kalimantan 499.2253; tata bahasa Kalimantan 499.2255."},{"type":"example","text":"Contoh: kamus bahasa Dayak 499.2253; tata bahasa Dayak 499.2255."},{"type":"example","text":"Contoh: kamus bahasa Serawak, Sabah, dan Brunei 499.2253; tata bahasa Serawak, Sabah, dan Brunei 499.2255."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":7,"raw_title":"499.225 Bahasa-bahasa Kalimantan"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Kalimantan masuk ke kelas ini.
Begitu juga bahasa Dayak, Serawak, Sabah, dan Brunei.
Begitu juga karya komprehensif tentang bahasa dan sastra Dayak.
Begitu juga karya komprehensif tentang bahasa dan sastra Serawak, Sabah, dan Brunei.
Tambahkan pada nomor dasar 499.225 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Kalimantan 499.2253; tata bahasa Kalimantan 499.2255.
Contoh: kamus bahasa Dayak 499.2253; tata bahasa Dayak 499.2255.
Contoh: kamus bahasa Serawak, Sabah, dan Brunei 499.2253; tata bahasa Serawak, Sabah, dan Brunei 499.2255.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.226'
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
            '499.226',
            'Bahasa-bahasa Sulawesi',
            NULL,
            '499.226 Bahasa-bahasa Sulawesi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sulawesi masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.226 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Sulawesi 499.2263; tata bahasa Sulawesi 499.2265."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":8,"raw_title":"499.226 Bahasa-bahasa Sulawesi"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Sulawesi masuk ke kelas ini.
Tambahkan pada nomor dasar 499.226 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Sulawesi 499.2263; tata bahasa Sulawesi 499.2265.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.227'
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
            '499.227',
            'Bahasa-bahasa Maluku, Bahasa-bahasa Nusa Tenggara',
            NULL,
            '499.227 Bahasa-bahasa Maluku, Bahasa-bahasa Nusa Tenggara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Maluku masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Maluku Selatan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Nusa Tenggara masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.227 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Maluku 499.2273; tata bahasa Maluku 499.2275."},{"type":"example","text":"Contoh: kamus bahasa Maluku Selatan 499.2273; tata bahasa Maluku Selatan 499.2275."},{"type":"example","text":"Contoh: kamus bahasa Nusa Tenggara 499.2273; tata bahasa Nusa Tenggara 499.2275."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":8,"raw_title":"499.227 Bahasa-bahasa Maluku, Bahasa-bahasa Nusa Tenggara"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Maluku masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Maluku Selatan masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Nusa Tenggara masuk ke kelas ini.
Tambahkan pada nomor dasar 499.227 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Maluku 499.2273; tata bahasa Maluku 499.2275.
Contoh: kamus bahasa Maluku Selatan 499.2273; tata bahasa Maluku Selatan 499.2275.
Contoh: kamus bahasa Nusa Tenggara 499.2273; tata bahasa Nusa Tenggara 499.2275.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2232'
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
            '499.2232',
            'Bahasa Sunda',
            NULL,
            '499.2232 Bahasa Sunda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sunda masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa Baduy."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa dan sastra Baduy."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2232 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Sunda 499.22323; tata bahasa Sunda 499.22325."},{"type":"example","text":"Contoh: kamus bahasa Baduy 499.22323; tata bahasa Baduy 499.22325."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":5,"raw_title":"499.2232 Bahasa Sunda"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Sunda masuk ke kelas ini.
Begitu juga bahasa Baduy.
Begitu juga karya komprehensif tentang bahasa dan sastra Baduy.
Tambahkan pada nomor dasar 499.2232 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Sunda 499.22323; tata bahasa Sunda 499.22325.
Contoh: kamus bahasa Baduy 499.22323; tata bahasa Baduy 499.22325.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2234'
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
            '499.2234',
            'Bahasa Madura',
            NULL,
            '499.2234 Bahasa Madura',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Madura masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2234 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Madura 499.22343; tata bahasa Madura 499.22345."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":6,"raw_title":"499.2234 Bahasa Madura"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Madura masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2234 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Madura 499.22343; tata bahasa Madura 499.22345.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2238'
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
            '499.2238',
            'Bahasa Bali',
            NULL,
            '499.2238 Bahasa Bali',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Bali masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa Sasak."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa dan sastra Sasak."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2238 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Bali 499.22383; tata bahasa Bali 499.22385."},{"type":"example","text":"Contoh: kamus bahasa Sasak 499.22383; tata bahasa Sasak 499.22385."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":6,"raw_title":"499.2238 Bahasa Bali"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Bali masuk ke kelas ini.
Begitu juga bahasa Sasak.
Begitu juga karya komprehensif tentang bahasa dan sastra Sasak.
Tambahkan pada nomor dasar 499.2238 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Bali 499.22383; tata bahasa Bali 499.22385.
Contoh: kamus bahasa Sasak 499.22383; tata bahasa Sasak 499.22385.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2242'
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
            '499.2242',
            'Bahasa Aceh',
            NULL,
            '499.2242 Bahasa Aceh',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Aceh masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2242 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Aceh 499.22423; tata bahasa Aceh 499.22425."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":6,"raw_title":"499.2242 Bahasa Aceh"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Aceh masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2242 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Aceh 499.22423; tata bahasa Aceh 499.22425.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2244'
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
            '499.2244',
            'Bahasa Minangkabau',
            NULL,
            '499.2244 Bahasa Minangkabau',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Minangkabau masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2244 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Minangkabau 499.22443; tata bahasa Minangkabau 499.22445."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":6,"raw_title":"499.2244 Bahasa Minangkabau"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Minangkabau masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2244 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Minangkabau 499.22443; tata bahasa Minangkabau 499.22445.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2246'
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
            '499.2246',
            'Bahasa Batak',
            NULL,
            '499.2246 Bahasa Batak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Batak masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa Mandailing, Simalungun, Karo."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2246 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Batak, Mandailing, Simalungun, Karo 499.22463; tata bahasa Batak, Mandailing, Simalungun, Karo 499.22465."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":7,"raw_title":"499.2246 Bahasa Batak"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Batak masuk ke kelas ini.
Begitu juga bahasa Mandailing, Simalungun, Karo.
Tambahkan pada nomor dasar 499.2246 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Batak, Mandailing, Simalungun, Karo 499.22463; tata bahasa Batak, Mandailing, Simalungun, Karo 499.22465.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2248'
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
            '499.2248',
            'Bahasa Lampung',
            NULL,
            '499.2248 Bahasa Lampung',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Lampung masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2248 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Lampung 499.22483; tata bahasa Lampung 499.22485."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":7,"raw_title":"499.2248 Bahasa Lampung"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Lampung masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2248 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Lampung 499.22483; tata bahasa Lampung 499.22485.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.29'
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
            '491.29',
            'Bahasa Vedic, Bahasa Indo-Arya Kuno',
            NULL,
            '491.29 Bahasa Vedic, Bahasa Indo-Arya Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa India kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":2,"raw_title":"491.29 Bahasa Vedic, Bahasa Indo-Arya Kuno"}]'::jsonb,
            2,
            'Bahasa India kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.42'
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
            '491.42',
            'Bahasa Panjabi, Bahasa Punjab',
            NULL,
            '491.42 Bahasa Panjabi, Bahasa Punjab',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Punjab masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":2,"raw_title":"491.42 Bahasa Panjabi, Bahasa Punjab"}]'::jsonb,
            2,
            'Karya komprehensif tentang bahasa dan sastra Punjab masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.43'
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
            '491.43',
            'Bahasa-bahasa Hindi Barat',
            NULL,
            '491.43 Bahasa-bahasa Hindi Barat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa Hindi masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Hindi Barat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":2,"raw_title":"491.43 Bahasa-bahasa Hindi Barat"}]'::jsonb,
            2,
            'Karya komprehensif tentang bahasa Hindi masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Hindi Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.44'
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
            '491.44',
            'Bahasa Bengali',
            NULL,
            '491.44 Bahasa Bengali',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Bengali masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Bengali 491.4415, etimologi bahasa Bengali 491.442, kamus bahasa Bengali 491.443, tata bahasa"},{"type":"note","text":"Bengali 491.445, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":3,"raw_title":"491.44 Bahasa Bengali"}]'::jsonb,
            3,
            'Karya komprehensif tentang bahasa dan sastra Bengali masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480.
Contoh: fonologi dan fonetik bahasa Bengali 491.4415, etimologi bahasa Bengali 491.442, kamus bahasa Bengali 491.443, tata bahasa
Bengali 491.445, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.45'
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
            '491.45',
            'Bahasa Assam, Bahasa Bihari, Bahasa Oriya',
            NULL,
            '491.45 Bahasa Assam, Bahasa Bihari, Bahasa Oriya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Assam, Bihari, Oriya masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":3,"raw_title":"491.45 Bahasa Assam, Bahasa Bihari, Bahasa Oriya"}]'::jsonb,
            3,
            'Karya komprehensif tentang bahasa dan sastra Assam, Bihari, Oriya masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.46'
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
            '491.46',
            'Bahasa Marathi dan Bahasa Konkani',
            NULL,
            '491.46 Bahasa Marathi dan Bahasa Konkani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Marathi, karya komprehensif tentang bahasa dan sastra Konkani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":3,"raw_title":"491.46 Bahasa Marathi dan Bahasa Konkani"}]'::jsonb,
            3,
            'Karya komprehensif tentang bahasa dan sastra Marathi, karya komprehensif tentang bahasa dan sastra Konkani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.47'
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
            '491.47',
            'Bahasa Gujarati, Bahasa Bhili, Bahasa Rajasthani',
            NULL,
            '491.47 Bahasa Gujarati, Bahasa Bhili, Bahasa Rajasthani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Gujarati, Bhili, Rajasthani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":3,"raw_title":"491.47 Bahasa Gujarati, Bahasa Bhili, Bahasa Rajasthani"}]'::jsonb,
            3,
            'Karya komprehensif tentang bahasa dan sastra Gujarati, Bhili, Rajasthani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.48'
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
            '491.48',
            'Bahasa Sinhalese, Bahasa Sinhala, Bahasa Maldiva',
            NULL,
            '491.48 Bahasa Sinhalese, Bahasa Sinhala, Bahasa Maldiva',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sinhalese, Sinhala, Maldiva masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":4,"raw_title":"491.48 Bahasa Sinhalese, Bahasa Sinhala, Bahasa Maldiva"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Sinhalese, Sinhala, Maldiva masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.49'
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
            '491.49',
            'Bahasa-bahasa Indo-Arya Lainnya',
            NULL,
            '491.49 Bahasa-bahasa Indo-Arya Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Nuristani, Kafiri, Awadhi, Bagheli, Chattisgarhi, Fiji Hindi, Nepali, Pahari, Garhwali, Romani, Dardic, Pisacha, Kashmiri, Khowar,"},{"type":"note","text":"Kohistani, Shina masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indo-Arya Lainnya masuk ke kelas ini."},{"type":"note","text":"Bahasa-bahasa Iran"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":4,"raw_title":"491.49 Bahasa-bahasa Indo-Arya Lainnya"}]'::jsonb,
            4,
            'Nuristani, Kafiri, Awadhi, Bagheli, Chattisgarhi, Fiji Hindi, Nepali, Pahari, Garhwali, Romani, Dardic, Pisacha, Kashmiri, Khowar,
Kohistani, Shina masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Indo-Arya Lainnya masuk ke kelas ini.
Bahasa-bahasa Iran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.51'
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
            '491.51',
            'Bahasa Persia Kuno',
            NULL,
            '491.51 Bahasa Persia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Persia Kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Persia kuno 491.5115, etimologi bahasa Persia kuno 491.512, kamus bahasa Persia kuno 491.513,"},{"type":"note","text":"tata bahasa Persia kuno 491.515, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":4,"raw_title":"491.51 Bahasa Persia Kuno"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Persia Kuno masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Persia kuno 491.5115, etimologi bahasa Persia kuno 491.512, kamus bahasa Persia kuno 491.513,
tata bahasa Persia kuno 491.515, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.55'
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
            '491.55',
            'Bahasa Persia Modern, Bahasa Farsi',
            NULL,
            '491.55 Bahasa Persia Modern, Bahasa Farsi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Persia Modern, karya komprehensif tentang bahasa dan sastra Farsi masuk ke kelas"},{"type":"note","text":"ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Persia modern 491.5515, etimologi bahasa Persia modern 491.552, kamus bahasa Persia modern"},{"type":"note","text":"491.553, tata bahasa Persia modern 491.555, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":4,"raw_title":"491.55 Bahasa Persia Modern, Bahasa Farsi"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Persia Modern, karya komprehensif tentang bahasa dan sastra Farsi masuk ke kelas
ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Persia modern 491.5515, etimologi bahasa Persia modern 491.552, kamus bahasa Persia modern
491.553, tata bahasa Persia modern 491.555, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.57'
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
            '491.57',
            'Bahasa Tajik',
            NULL,
            '491.57 Bahasa Tajik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Tajik masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":4,"raw_title":"491.57 Bahasa Tajik"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Tajik masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.62'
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
            '491.62',
            'Bahasa Irlandia Gaelik',
            NULL,
            '491.62 Bahasa Irlandia Gaelik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Irlandia Gaelik masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Irlandia Gaelik 491.6215, etimologi bahasa Irlandia Gaelik 491.622, kamus bahasa Irlandia Gaelik"},{"type":"note","text":"491.623, tata bahasa Irlandia Gaelik 491.625, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":5,"raw_title":"491.62 Bahasa Irlandia Gaelik"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Irlandia Gaelik masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Irlandia Gaelik 491.6215, etimologi bahasa Irlandia Gaelik 491.622, kamus bahasa Irlandia Gaelik
491.623, tata bahasa Irlandia Gaelik 491.625, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.63'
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
            '491.63',
            'Bahasa Skotlandia Gaelik',
            NULL,
            '491.63 Bahasa Skotlandia Gaelik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Skotlandia Gaelik masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Skotlandia Gaelik 491.6315, etimologi bahasa Skotlandia Gaelik 491.632, kamus bahasa"},{"type":"note","text":"Skotlandia Gaelik 491.633, tata bahasa Skotlandia Gaelik 491.635, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":5,"raw_title":"491.63 Bahasa Skotlandia Gaelik"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Skotlandia Gaelik masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Skotlandia Gaelik 491.6315, etimologi bahasa Skotlandia Gaelik 491.632, kamus bahasa
Skotlandia Gaelik 491.633, tata bahasa Skotlandia Gaelik 491.635, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.64'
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
            '491.64',
            'Bahasa Manx',
            NULL,
            '491.64 Bahasa Manx',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Manx masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":5,"raw_title":"491.64 Bahasa Manx"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Manx masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.66'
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
            '491.66',
            'Bahasa Wales',
            NULL,
            '491.66 Bahasa Wales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Wales masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Wales 491.6615, etimologi bahasa Wales 491.662, kamus bahasa Wales 491.663, tata bahasa"},{"type":"note","text":"Wales 491.665, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":6,"raw_title":"491.66 Bahasa Wales"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Wales masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Wales 491.6615, etimologi bahasa Wales 491.662, kamus bahasa Wales 491.663, tata bahasa
Wales 491.665, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.67'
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
            '491.67',
            'Bahasa Cornish',
            NULL,
            '491.67 Bahasa Cornish',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Corrish masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":6,"raw_title":"491.67 Bahasa Cornish"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Corrish masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.68'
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
            '491.68',
            'Bahasa Breton',
            NULL,
            '491.68 Bahasa Breton',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Breton masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"note","text":"Bahasa Rusia dan Bahasa-bahasa Slav Timur"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":6,"raw_title":"491.68 Bahasa Breton"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Breton masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Bahasa Rusia dan Bahasa-bahasa Slav Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.79'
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
            '491.79',
            'Bahasa Ukraina',
            NULL,
            '491.79 Bahasa Ukraina',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Ukraina masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":7,"raw_title":"491.79 Bahasa Ukraina"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Ukraina masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.81'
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
            '491.81',
            'Bahasa Bulgaria dan Bahasa-bahasa Slavia Selatan',
            NULL,
            '491.81 Bahasa Bulgaria dan Bahasa-bahasa Slavia Selatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Bulgaria dan Slavia Selatan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":7,"raw_title":"491.81 Bahasa Bulgaria dan Bahasa-bahasa Slavia Selatan"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Bulgaria dan Slavia Selatan masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.82'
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
            '491.82',
            'Bahasa Serbia',
            NULL,
            '491.82 Bahasa Serbia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Serbia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.82 Bahasa Serbia"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Serbia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.83'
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
            '491.83',
            'Bahasa Kroasia',
            NULL,
            '491.83 Bahasa Kroasia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kroasia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.83 Bahasa Kroasia"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Kroasia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.84'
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
            '491.84',
            'Bahasa Slovenia',
            NULL,
            '491.84 Bahasa Slovenia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Slovenia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.84 Bahasa Slovenia"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Slovenia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.85'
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
            '491.85',
            'Bahasa Polandia dan Bahasa-bahasa Slavia Barat',
            NULL,
            '491.85 Bahasa Polandia dan Bahasa-bahasa Slavia Barat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Polandia dan Slavia Barat masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.85 Bahasa Polandia dan Bahasa-bahasa Slavia Barat"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Polandia dan Slavia Barat masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.86'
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
            '491.86',
            'Bahasa Ceko',
            NULL,
            '491.86 Bahasa Ceko',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Ceko masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.86 Bahasa Ceko"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Ceko masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.87'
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
            '491.87',
            'Bahasa Slovakia',
            NULL,
            '491.87 Bahasa Slovakia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Slovakia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"491.87 Bahasa Slovakia"}]'::jsonb,
            9,
            'Karya komprehensif tentang bahasa dan sastra Slovakia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.91'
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
            '491.91',
            'Bahasa Prusia Kuno',
            NULL,
            '491.91 Bahasa Prusia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Prusia Kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"491.91 Bahasa Prusia Kuno"}]'::jsonb,
            9,
            'Karya komprehensif tentang bahasa dan sastra Prusia Kuno masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.92'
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
            '491.92',
            'Bahasa Lithuania',
            NULL,
            '491.92 Bahasa Lithuania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Lithuania masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"491.92 Bahasa Lithuania"}]'::jsonb,
            9,
            'Karya komprehensif tentang bahasa dan sastra Lithuania masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.93'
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
            '491.93',
            'Bahasa Latvia',
            NULL,
            '491.93 Bahasa Latvia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Latvia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"491.93 Bahasa Latvia"}]'::jsonb,
            9,
            'Karya komprehensif tentang bahasa dan sastra Latvia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.99'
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
            '491.99',
            'Bahasa-bahasa Indo-Eropa Lainnya',
            NULL,
            '491.99 Bahasa-bahasa Indo-Eropa Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Albania, bahasa Armenia, bahasa Tocharia, bahasa Hittit masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Indo-Eropa Lainnya masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"note","text":"Bahasa-bahasa Afro-Asia"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":9,"raw_title":"491.99 Bahasa-bahasa Indo-Eropa Lainnya"}]'::jsonb,
            9,
            'Bahasa Albania, bahasa Armenia, bahasa Tocharia, bahasa Hittit masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Indo-Eropa Lainnya masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Bahasa-bahasa Afro-Asia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.593'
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
            '491.593',
            'Bahasa Pashto, Bahasa Afghan',
            NULL,
            '491.593 Bahasa Pashto, Bahasa Afghan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Pashto, karya komprehensif tentang bahasa dan sastra Afghan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":5,"raw_title":"491.593 Bahasa Pashto, Bahasa Afghan"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Pashto, karya komprehensif tentang bahasa dan sastra Afghan masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.597'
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
            '491.597',
            'Bahasa Kurdi',
            NULL,
            '491.597 Bahasa Kurdi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Kurmanji masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kurdi masuk ke kelas ini."},{"type":"note","text":"Bahasa-bahasa Celtic"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":5,"raw_title":"491.597 Bahasa Kurdi"}]'::jsonb,
            5,
            'Bahasa Kurmanji masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Kurdi masuk ke kelas ini.
Bahasa-bahasa Celtic'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '492.79'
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
            '492.79',
            'Bahasa Maltese',
            NULL,
            '492.79 Bahasa Maltese',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '492.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Maltese masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":11,"raw_title":"492.79 Bahasa Maltese"}]'::jsonb,
            11,
            'Karya komprehensif tentang bahasa dan sastra Maltese masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '493.111'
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
            '493.111',
            'Hieroglif',
            NULL,
            '493.111 Hieroglif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '493.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Mesir Kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":12,"raw_title":"493.111 Hieroglif"}]'::jsonb,
            12,
            'Bahasa Mesir Kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.179'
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
            '495.179',
            'Dialek-dialek Bahasa Cina, Dialek-dialek Bahasa Mandarin',
            NULL,
            '495.179 Dialek-dialek Bahasa Cina, Dialek-dialek Bahasa Mandarin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":15,"raw_title":"495.179 Dialek-dialek Bahasa Cina, Dialek-dialek Bahasa Mandarin"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '495.9191'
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
            '495.9191',
            'Bahasa Laos',
            NULL,
            '495.9191 Bahasa Laos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '495.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Laos masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Laos 495.919115, etimologi bahasa Laos 495.91912, kamus bahasa Laos 495.91913, tata bahasa"},{"type":"note","text":"Laos 495.91915, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":16,"raw_title":"495.9191 Bahasa Laos"}]'::jsonb,
            16,
            'Karya komprehensif tentang bahasa dan sastra Laos masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Laos 495.919115, etimologi bahasa Laos 495.91912, kamus bahasa Laos 495.91913, tata bahasa
Laos 495.91915, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.32'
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
            '496.32',
            'Bahasa-bahasa Atlantik Barat',
            NULL,
            '496.32 Bahasa-bahasa Atlantik Barat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Senegal, bahasa Serer-Sine, bahasa Wolof, bahasa Fula masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Atlantik Barat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":17,"raw_title":"496.32 Bahasa-bahasa Atlantik Barat"}]'::jsonb,
            17,
            'Bahasa Senegal, bahasa Serer-Sine, bahasa Wolof, bahasa Fula masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Atlantik Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.33'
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
            '496.33',
            'Bahasa-bahasa Kwa',
            NULL,
            '496.33 Bahasa-bahasa Kwa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Igboid, Defoid, Edoid, Idomoid, Nupoid, Akpes, Oko, Ukaan, Kru, Ibo, Yoruba, Ewe, Ga, Akan, Fante, Twi masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Kwa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":17,"raw_title":"496.33 Bahasa-bahasa Kwa"}]'::jsonb,
            17,
            'Bahasa Igboid, Defoid, Edoid, Idomoid, Nupoid, Akpes, Oko, Ukaan, Kru, Ibo, Yoruba, Ewe, Ga, Akan, Fante, Twi masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Kwa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.34'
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
            '496.34',
            'Bahasa-bahasa Mande',
            NULL,
            '496.34 Bahasa-bahasa Mande',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Manding-Mokole, Mandekan, Bambara, Mende-Bandi masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Mande masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":18,"raw_title":"496.34 Bahasa-bahasa Mande"}]'::jsonb,
            18,
            'Bahasa Manding-Mokole, Mandekan, Bambara, Mende-Bandi masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Mande masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.35'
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
            '496.35',
            'Bahasa-bahasa Gur',
            NULL,
            '496.35 Bahasa-bahasa Gur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Voltaic, Dagomba, More, Senufo masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Gur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":18,"raw_title":"496.35 Bahasa-bahasa Gur"}]'::jsonb,
            18,
            'Bahasa Voltaic, Dagomba, More, Senufo masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Gur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.36'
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
            '496.36',
            'Bahasa-bahasa Benue-Kongo dan Adamawa-Ubangi',
            NULL,
            '496.36 Bahasa-bahasa Benue-Kongo dan Adamawa-Ubangi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Bamileke, Bantoid, Mbam, Gbaya, Zande, Sango, Ibibio, Etik masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Benue-Kongo dan Adamawa-Ubangi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":18,"raw_title":"496.36 Bahasa-bahasa Benue-Kongo dan Adamawa-Ubangi"}]'::jsonb,
            18,
            'Bahasa Bamileke, Bantoid, Mbam, Gbaya, Zande, Sango, Ibibio, Etik masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Benue-Kongo dan Adamawa-Ubangi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.39'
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
            '496.39',
            'Bahasa-bahasa Bantu',
            NULL,
            '496.39 Bahasa-bahasa Bantu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Bahasa Bemba, Chewa, Swahili, Kongo, Mbundu, Rwanda, Rundi, Kikuyu, Ganda, Duala, Zulu, Liganda, Shona, Venda, Sotho,"},{"type":"note","text":"Tswana, Tsonga, Xhosa, Swazi, Ndebele, bahasa Afrika Selatan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Bantu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":18,"raw_title":"496.39 Bahasa-bahasa Bantu"}]'::jsonb,
            18,
            'Bahasa Bemba, Chewa, Swahili, Kongo, Mbundu, Rwanda, Rundi, Kikuyu, Ganda, Duala, Zulu, Liganda, Shona, Venda, Sotho,
Tswana, Tsonga, Xhosa, Swazi, Ndebele, bahasa Afrika Selatan masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Bantu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2212'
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
            '499.2212',
            'Etimologi dalam Bahasa Indonesia',
            NULL,
            '499.2212 Etimologi dalam Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Etimologi: ilmu tentang asal kata."},{"type":"exclusion_note","text":"Jangan digunakan untuk etimologi dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Kamus Bahasa Indonesia"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.2212 Etimologi dalam Bahasa Indonesia"}]'::jsonb,
            3,
            'Etimologi: ilmu tentang asal kata.
Jangan digunakan untuk etimologi dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Kamus Bahasa Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2213'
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
            '499.2213',
            'Kamus Bahasa Indonesia',
            NULL,
            '499.2213 Kamus Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Begitu juga Kamus Besar Bahasa Indonesia/KBBI."},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus standar dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.2213 Kamus Bahasa Indonesia"}]'::jsonb,
            3,
            'Begitu juga Kamus Besar Bahasa Indonesia/KBBI.
Jangan digunakan untuk kamus standar dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2215'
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
            '499.2215',
            'Tata Bahasa dalam Bahasa Indonesia, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Indonesia Baku',
            NULL,
            '499.2215 Tata Bahasa dalam Bahasa Indonesia, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Indonesia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk grammar dalam bahasa Inggris; kelaskan di 425."},{"type":"exclusion_note","text":"Jangan digunakan untuk tata bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.2215 Tata Bahasa dalam Bahasa Indonesia, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Indonesia Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk grammar dalam bahasa Inggris; kelaskan di 425.
Jangan digunakan untuk tata bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2217'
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
            '499.2217',
            'Dialektologi dan Sejarah Bahasa Indonesia',
            NULL,
            '499.2217 Dialektologi dan Sejarah Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.2217 Dialektologi dan Sejarah Bahasa Indonesia"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2218'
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
            '499.2218',
            'Pemakaian Bahasa Indonesia Baku, Penggunaan Bahasa Indonesia Baku, Percakapan Dalam Bahasa Indonesia',
            NULL,
            '499.2218 Pemakaian Bahasa Indonesia Baku, Penggunaan Bahasa Indonesia Baku, Percakapan Dalam Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Begitu juga Ejaan Bahasa Indonesia yang Disempurnakan/EYD, Pedoman Umum Ejaan Bahasa Indonesia/PUEBI."},{"type":"note","text":"Begitu juga penggunaan bahasa Indonesia tidak baku, bahasa prokem, bahasa alay."},{"type":"exclusion_note","text":"Jangan digunakan untuk pemakaian baku dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":5,"raw_title":"499.2218 Pemakaian Bahasa Indonesia Baku, Penggunaan Bahasa Indonesia Baku, Percakapan Dalam Bahasa Indonesia"}]'::jsonb,
            5,
            'Begitu juga Ejaan Bahasa Indonesia yang Disempurnakan/EYD, Pedoman Umum Ejaan Bahasa Indonesia/PUEBI.
Begitu juga penggunaan bahasa Indonesia tidak baku, bahasa prokem, bahasa alay.
Jangan digunakan untuk pemakaian baku dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2256'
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
            '499.2256',
            'Bahasa Banjar',
            NULL,
            '499.2256 Bahasa Banjar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.225' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Banjar masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2256 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Banjar 499.22563; tata bahasa Banjar 499.22565."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":8,"raw_title":"499.2256 Bahasa Banjar"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Banjar masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2256 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Banjar 499.22563; tata bahasa Banjar 499.22565.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2262'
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
            '499.2262',
            'Bahasa Bugis',
            NULL,
            '499.2262 Bahasa Bugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Bugis masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2262 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Bugis 499.22623; tata bahasa Bugis 499.22625."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":8,"raw_title":"499.2262 Bahasa Bugis"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Bugis masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2262 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Bugis 499.22623; tata bahasa Bugis 499.22625.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2264'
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
            '499.2264',
            'Bahasa Makassar',
            NULL,
            '499.2264 Bahasa Makassar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Makassar masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.2264 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Makassar 499.22643; tata bahasa Makassar 499.22645."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":8,"raw_title":"499.2264 Bahasa Makassar"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Makassar masuk ke kelas ini.
Tambahkan pada nomor dasar 499.2264 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Makassar 499.22643; tata bahasa Makassar 499.22645.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22101'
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
            '499.22101',
            'Filsafat dan Teori Bahasa Indonesia',
            NULL,
            '499.22101 Filsafat dan Teori Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat dan teori bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.22101 Filsafat dan Teori Bahasa Indonesia"}]'::jsonb,
            1,
            'Jangan digunakan untuk filsafat dan teori bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22105'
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
            '499.22105',
            'Terbitan Berseri tentang Bahasa Indonesia, Terbitan Berkala tentang Bahasa Indonesia',
            NULL,
            '499.22105 Terbitan Berseri tentang Bahasa Indonesia, Terbitan Berkala tentang Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Majalah bahasa Indonesia, jurnal bahasa Indonesia, buletin bahasa Indonesia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pragmatik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.22105 Terbitan Berseri tentang Bahasa Indonesia, Terbitan Berkala tentang Bahasa Indonesia"}]'::jsonb,
            1,
            'Majalah bahasa Indonesia, jurnal bahasa Indonesia, buletin bahasa Indonesia masuk ke kelas ini.
Jangan digunakan untuk pragmatik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22107'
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
            '499.22107',
            'Pendidikan Bahasa Indonesia, Pelatihan Bahasa Indonesia',
            NULL,
            '499.22107 Pendidikan Bahasa Indonesia, Pelatihan Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.22107 Pendidikan Bahasa Indonesia, Pelatihan Bahasa Indonesia"}]'::jsonb,
            2,
            'Jangan digunakan untuk pendidikan bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22109'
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
            '499.22109',
            'Sejarah Bahasa Indonesia',
            NULL,
            '499.22109 Sejarah Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Sistem Penulisan Bahasa Indonesia Baku"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.22109 Sejarah Bahasa Indonesia"}]'::jsonb,
            2,
            'Jangan digunakan untuk sejarah bahasa-bahasa lain; kelaskan di 420 - 490.
Sistem Penulisan Bahasa Indonesia Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22111'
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
            '499.22111',
            'Sistem Tulisan dan Sistem Penulisan Bahasa Indonesia Baku, Menulis dalam Bahasa Indonesia',
            NULL,
            '499.22111 Sistem Tulisan dan Sistem Penulisan Bahasa Indonesia Baku, Menulis dalam Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk penggunaan bahasa Indonesia baku; kelaskan di 499.2218 atau nomor opsional 418."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem penulisan dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.22111 Sistem Tulisan dan Sistem Penulisan Bahasa Indonesia Baku, Menulis dalam Bahasa Indonesia"}]'::jsonb,
            2,
            'Jangan digunakan untuk penggunaan bahasa Indonesia baku; kelaskan di 499.2218 atau nomor opsional 418.
Jangan digunakan untuk sistem penulisan dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22115'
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
            '499.22115',
            'Fonologi dan Fonetik dalam Bahasa Indonesia',
            NULL,
            '499.22115 Fonologi dan Fonetik dalam Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk fonologi dan fonetik bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.22115 Fonologi dan Fonetik dalam Bahasa Indonesia"}]'::jsonb,
            2,
            'Jangan digunakan untuk fonologi dan fonetik bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22117'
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
            '499.22117',
            'Paleografi dan Epigrafi dalam Bahasa Indonesia',
            NULL,
            '499.22117 Paleografi dan Epigrafi dalam Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk paleografi dan epigrafi dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.22117 Paleografi dan Epigrafi dalam Bahasa Indonesia"}]'::jsonb,
            3,
            'Jangan digunakan untuk paleografi dan epigrafi dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22462'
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
            '499.22462',
            'Bahasa Batak Toba',
            NULL,
            '499.22462 Bahasa Batak Toba',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Batak Toba masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.22462 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Batak Toba 499.224623; tata bahasa Batak Toba 499.224625."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":7,"raw_title":"499.22462 Bahasa Batak Toba"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Batak Toba masuk ke kelas ini.
Tambahkan pada nomor dasar 499.22462 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Batak Toba 499.224623; tata bahasa Batak Toba 499.224625.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22466'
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
            '499.22466',
            'Bahasa Batak Dairi',
            NULL,
            '499.22466 Bahasa Batak Dairi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Batak Dairi masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 499.22466 notasi 01 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: kamus bahasa Batak Dairi 499.224663; tata bahasa Batak Dairi 499.224665."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":7,"raw_title":"499.22466 Bahasa Batak Dairi"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Batak Dairi masuk ke kelas ini.
Tambahkan pada nomor dasar 499.22466 notasi 01 - 8 dari Tabel 4 .
Contoh: kamus bahasa Batak Dairi 499.224663; tata bahasa Batak Dairi 499.224665.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.439'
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
            '491.439',
            'Bahasa Urdu',
            NULL,
            '491.439 Bahasa Urdu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Urdu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."},{"type":"example","text":"Contoh: fonologi dan fonetik bahasa Urdu 491.43915, etimologi bahasa Urdu 491.4392, kamus bahasa Urdu 491.4393, tata bahasa"},{"type":"note","text":"Urdu 491.4395, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":3,"raw_title":"491.439 Bahasa Urdu"}]'::jsonb,
            3,
            'Karya komprehensif tentang bahasa dan sastra Urdu masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.
Contoh: fonologi dan fonetik bahasa Urdu 491.43915, etimologi bahasa Urdu 491.4392, kamus bahasa Urdu 491.4393, tata bahasa
Urdu 491.4395, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.799'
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
            '491.799',
            'Bahasa Belarusia',
            NULL,
            '491.799 Bahasa Belarusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Belarusia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":7,"raw_title":"491.799 Bahasa Belarusia"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Belarusia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.819'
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
            '491.819',
            'Bahasa Macedonia',
            NULL,
            '491.819 Bahasa Macedonia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Macedonia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.819 Bahasa Macedonia"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Macedonia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '491.839'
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
            '491.839',
            'Bahasa Bosnia',
            NULL,
            '491.839 Bahasa Bosnia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '491.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Bosnia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":8,"raw_title":"491.839 Bahasa Bosnia"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa dan sastra Bosnia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 480 atau seperti pada nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '496.3989'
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
            '496.3989',
            'Bahasa-bahasa Afrika Selatan',
            NULL,
            '496.3989 Bahasa-bahasa Afrika Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '496.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Indo-Eropa Timur dan Bahasa-bahasa Celtic"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Afrika Selatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 490-499.pdf","page":18,"raw_title":"496.3989 Bahasa-bahasa Afrika Selatan"}]'::jsonb,
            18,
            'Karya komprehensif tentang bahasa dan sastra Afrika Selatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22131'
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
            '499.22131',
            'Kamus Khusus dalam Bahasa Indonesia',
            NULL,
            '499.22131 Kamus Khusus dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2213' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus khusus dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.22131 Kamus Khusus dalam Bahasa Indonesia"}]'::jsonb,
            3,
            'Jangan digunakan untuk kamus khusus dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22155'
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
            '499.22155',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Indonesia',
            NULL,
            '499.22155 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2215' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk kata benda, kata ganti, kata sifat dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.22155 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Indonesia"}]'::jsonb,
            4,
            'Jangan digunakan untuk kata benda, kata ganti, kata sifat dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22156'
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
            '499.22156',
            'Kata Kerja dalam Bahasa Indonesia Baku',
            NULL,
            '499.22156 Kata Kerja dalam Bahasa Indonesia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2215' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk kata kerja dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.22156 Kata Kerja dalam Bahasa Indonesia Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk kata kerja dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22159'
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
            '499.22159',
            'Morfologi dalam Bahasa Indonesia Baku',
            NULL,
            '499.22159 Morfologi dalam Bahasa Indonesia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2215' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk morfologi dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Dialektologi dan Sejarah Bahasa Indonesia"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.22159 Morfologi dalam Bahasa Indonesia Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk morfologi dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Dialektologi dan Sejarah Bahasa Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22172'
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
            '499.22172',
            'Dialektologi dalam Bahasa Indonesia, Dialek dalam Bahasa Indonesia',
            NULL,
            '499.22172 Dialektologi dalam Bahasa Indonesia, Dialek dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2217' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Slang dalam bahasa Indonesia, jargon dalam bahasa Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa campuran Indonesia dengan bahasa lain."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.22172 Dialektologi dalam Bahasa Indonesia, Dialek dalam Bahasa Indonesia"}]'::jsonb,
            4,
            'Slang dalam bahasa Indonesia, jargon dalam bahasa Indonesia masuk ke kelas ini.
Begitu juga bahasa campuran Indonesia dengan bahasa lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.22177'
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
            '499.22177',
            'Sejarah Bahasa Indonesia, Sejarah Perkembangan Bahasa Indonesia',
            NULL,
            '499.22177 Sejarah Bahasa Indonesia, Sejarah Perkembangan Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2217' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah perkembangan bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Pemakaian Bahasa Indonesia Baku"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.22177 Sejarah Bahasa Indonesia, Sejarah Perkembangan Bahasa Indonesia"}]'::jsonb,
            4,
            'Jangan digunakan untuk sejarah perkembangan bahasa-bahasa lain; kelaskan di 420 - 490.
Pemakaian Bahasa Indonesia Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221014'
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
            '499.221014',
            'Semiotik dalam Bahasa Indonesia Baku',
            NULL,
            '499.221014 Semiotik dalam Bahasa Indonesia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.22101' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Kosakata dalam bahasa Indonesia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk semiotik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.221014 Semiotik dalam Bahasa Indonesia Baku"}]'::jsonb,
            1,
            'Kosakata dalam bahasa Indonesia masuk ke kelas ini.
Jangan digunakan untuk semiotik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221072'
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
            '499.221072',
            'Riset Penelitian Bahasa Indonesia',
            NULL,
            '499.221072 Riset Penelitian Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.22107' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk riset penelitian bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.221072 Riset Penelitian Bahasa Indonesia"}]'::jsonb,
            2,
            'Jangan digunakan untuk riset penelitian bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221152'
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
            '499.221152',
            'Pengejaan, Pelafalan, Pengucapan dalam Bahasa Indonesia',
            NULL,
            '499.221152 Pengejaan, Pelafalan, Pengucapan dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.22115' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Indonesia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pengejaan, pelafalan, pengucapan bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.221152 Pengejaan, Pelafalan, Pengucapan dalam Bahasa Indonesia"}]'::jsonb,
            2,
            'Ejaan, lafal, ucapan dalam bahasa Indonesia masuk ke kelas ini.
Jangan digunakan untuk pengejaan, pelafalan, pengucapan bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221158'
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
            '499.221158',
            'Fonetik dalam Bahasa Indonesia',
            NULL,
            '499.221158 Fonetik dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.22115' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk fonetik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":2,"raw_title":"499.221158 Fonetik dalam Bahasa Indonesia"}]'::jsonb,
            2,
            'Jangan digunakan untuk fonetik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221317'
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
            '499.221317',
            'Kamus Bergambar dalam Bahasa Indonesia',
            NULL,
            '499.221317 Kamus Bergambar dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.22131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus bergambar dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.221317 Kamus Bergambar dalam Bahasa Indonesia"}]'::jsonb,
            3,
            'Jangan digunakan untuk kamus bergambar dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221576'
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
            '499.221576',
            'Kata Keterangan dalam Bahasa Indonesia Baku',
            NULL,
            '499.221576 Kata Keterangan dalam Bahasa Indonesia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2215' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk kata keterangan dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":4,"raw_title":"499.221576 Kata Keterangan dalam Bahasa Indonesia Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk kata keterangan dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.221802'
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
            '499.221802',
            'Penerjemahan ke dalam Bahasa Indonesia, Penafsiran ke dalam Bahasa Indonesia',
            NULL,
            '499.221802 Penerjemahan ke dalam Bahasa Indonesia, Penafsiran ke dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2218' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk penerjemahan ke dalam bahasa Inggris; kelaskan di 428.802."},{"type":"exclusion_note","text":"Jangan digunakan untuk penerjemahan ke dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Bahasa-bahasa daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":5,"raw_title":"499.221802 Penerjemahan ke dalam Bahasa Indonesia, Penafsiran ke dalam Bahasa Indonesia"}]'::jsonb,
            5,
            'Jangan digunakan untuk penerjemahan ke dalam bahasa Inggris; kelaskan di 428.802.
Jangan digunakan untuk penerjemahan ke dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Bahasa-bahasa daerah di Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2210143'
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
            '499.2210143',
            'Semantik dalam Bahasa Indonesia Baku',
            NULL,
            '499.2210143 Semantik dalam Bahasa Indonesia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221014' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk semantik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.2210143 Semantik dalam Bahasa Indonesia Baku"}]'::jsonb,
            1,
            'Jangan digunakan untuk semantik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2210145'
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
            '499.2210145',
            'Pragmatik dalam Bahasa Indonesia Baku',
            NULL,
            '499.2210145 Pragmatik dalam Bahasa Indonesia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.221014' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk pragmatik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":1,"raw_title":"499.2210145 Pragmatik dalam Bahasa Indonesia Baku"}]'::jsonb,
            1,
            'Jangan digunakan untuk pragmatik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '499.2213028'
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
            '499.2213028',
            'Leksikografi dalam Bahasa Indonesia',
            NULL,
            '499.2213028 Leksikografi dalam Bahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '499.2213' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk leksikografi dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 499.221 Bahasa Indonesia.pdf","page":3,"raw_title":"499.2213028 Leksikografi dalam Bahasa Indonesia"}]'::jsonb,
            3,
            'Jangan digunakan untuk leksikografi dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 490–499.221 (Bahasa-bahasa Lain & Bahasa Indonesia) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
