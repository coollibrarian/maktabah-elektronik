-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [966.703 … 971.88] (Bagian 28 dari 30)
-- Total Entri: 160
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.703',
            'Sejarah Ghana Periode Gold Coast Tahun 1874 - 1957',
            NULL,
            '966.703 Sejarah Ghana Periode Gold Coast Tahun 1874 - 1957',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Ghana periode penjajahan Inggris masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Ghana abad 20."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":15,"raw_title":"966.703 Sejarah Ghana Periode Gold Coast Tahun 1874 - 1957"}]'::jsonb,
            15,
            'sejarah Ghana periode penjajahan Inggris masuk ke kelas ini.
Begitu juga sejarah Ghana abad 20.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.705'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.705',
            'Sejarah Ghana mulai Tahun 1957',
            NULL,
            '966.705 Sejarah Ghana mulai Tahun 1957',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Ghana periode sekarang masuk ke kelas ini."},{"type":"note","text":"Togo dan Benin"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":15,"raw_title":"966.705 Sejarah Ghana mulai Tahun 1957"}]'::jsonb,
            15,
            'sejarah Ghana periode sekarang masuk ke kelas ini.
Togo dan Benin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.901',
            'Sejarah Awal Nigeria sampai Tahun 1886',
            NULL,
            '966.901 Sejarah Awal Nigeria sampai Tahun 1886',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.901 Sejarah Awal Nigeria sampai Tahun 1886"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.903',
            'Sejarah Nigeria Periode Penjajahan Inggris Tahun 1886 - 1960',
            NULL,
            '966.903 Sejarah Nigeria Periode Penjajahan Inggris Tahun 1886 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Nigeria abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.903 Sejarah Nigeria Periode Penjajahan Inggris Tahun 1886 - 1960"}]'::jsonb,
            16,
            'sejarah Nigeria abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.905',
            'Sejarah Nigeria Tahun 1960 - 1967',
            NULL,
            '966.905 Sejarah Nigeria Tahun 1960 - 1967',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"966.905 Sejarah Nigeria Tahun 1960 - 1967"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2017'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2017',
            'Kerajaan Mali',
            NULL,
            '966.2017 Kerajaan Mali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"karya komprehensif tentang Kerajaan Mali masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.2017 Kerajaan Mali"}]'::jsonb,
            10,
            'karya komprehensif tentang Kerajaan Mali masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2301',
            'Sejarah Awal Mali sampai Tahun 1902',
            NULL,
            '966.2301 Sejarah Awal Mali sampai Tahun 1902',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.2301 Sejarah Awal Mali sampai Tahun 1902"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2303',
            'Sejarah Mali Periode Penjajahan Prancis Tahun 1902 - 1960',
            NULL,
            '966.2303 Sejarah Mali Periode Penjajahan Prancis Tahun 1902 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mali abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.2303 Sejarah Mali Periode Penjajahan Prancis Tahun 1902 - 1960"}]'::jsonb,
            10,
            'sejarah Mali abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2305',
            'Sejarah Mali mulai Tahun 1960',
            NULL,
            '966.2305 Sejarah Mali mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mali periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.2305 Sejarah Mali mulai Tahun 1960"}]'::jsonb,
            10,
            'sejarah Mali periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2501',
            'Sejarah Awal Burkina Faso sampai Tahun 1897',
            NULL,
            '966.2501 Sejarah Awal Burkina Faso sampai Tahun 1897',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Mossi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.2501 Sejarah Awal Burkina Faso sampai Tahun 1897"}]'::jsonb,
            11,
            'sejarah Kerajaan Mossi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2503',
            'Sejarah Burkina Faso Periode Penjajahan Prancis Tahun 1897 - 1960',
            NULL,
            '966.2503 Sejarah Burkina Faso Periode Penjajahan Prancis Tahun 1897 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Burkina Faso abad 20, sejarah Burkina Faso periode Upper Volta 1919 - 1932 dan 1947 - 1984 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.2503 Sejarah Burkina Faso Periode Penjajahan Prancis Tahun 1897 - 1960"}]'::jsonb,
            11,
            'sejarah Burkina Faso abad 20, sejarah Burkina Faso periode Upper Volta 1919 - 1932 dan 1947 - 1984 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2505',
            'Sejarah Burkina Faso mulai Tahun 1960',
            NULL,
            '966.2505 Sejarah Burkina Faso mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Burkina Faso periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.2505 Sejarah Burkina Faso mulai Tahun 1960"}]'::jsonb,
            11,
            'sejarah Burkina Faso periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2601',
            'Sejarah Awal Niger sampai Tahun 1900',
            NULL,
            '966.2601 Sejarah Awal Niger sampai Tahun 1900',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.2601 Sejarah Awal Niger sampai Tahun 1900"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2603'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2603',
            'Sejarah Niger Periode Penjajahan Prancis Tahun 1900 - 1960',
            NULL,
            '966.2603 Sejarah Niger Periode Penjajahan Prancis Tahun 1900 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Niger abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.2603 Sejarah Niger Periode Penjajahan Prancis Tahun 1900 - 1960"}]'::jsonb,
            11,
            'sejarah Niger abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.2605'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.2605',
            'Sejarah Niger mulai Tahun 1960',
            NULL,
            '966.2605 Sejarah Niger mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Niger periode sekarang masuk ke kelas ini."},{"type":"note","text":"Senegal"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.2605 Sejarah Niger mulai Tahun 1960"}]'::jsonb,
            11,
            'sejarah Niger periode sekarang masuk ke kelas ini.
Senegal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5101',
            'Sejarah Awal Gambia sampai Tahun 1807',
            NULL,
            '966.5101 Sejarah Awal Gambia sampai Tahun 1807',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5101 Sejarah Awal Gambia sampai Tahun 1807"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5102',
            'Sejarah Gambia Periode Koloni Inggris Tahun 1807 - 1965',
            NULL,
            '966.5102 Sejarah Gambia Periode Koloni Inggris Tahun 1807 - 1965',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Gambia abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5102 Sejarah Gambia Periode Koloni Inggris Tahun 1807 - 1965"}]'::jsonb,
            13,
            'sejarah Gambia abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5103',
            'Sejarah Gambia mulai Tahun 1965',
            NULL,
            '966.5103 Sejarah Gambia mulai Tahun 1965',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Gambia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5103 Sejarah Gambia mulai Tahun 1965"}]'::jsonb,
            13,
            'sejarah Gambia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5201',
            'Sejarah Awal Guinea sampai Tahun 1882',
            NULL,
            '966.5201 Sejarah Awal Guinea sampai Tahun 1882',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5201 Sejarah Awal Guinea sampai Tahun 1882"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5203',
            'Sejarah Guinea Prancis Tahun 1882 - 1958',
            NULL,
            '966.5203 Sejarah Guinea Prancis Tahun 1882 - 1958',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Guinea abad 20 masuk ke kelas ini."},{"type":"note","text":"sejarah Guinea-Bissau periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5203 Sejarah Guinea Prancis Tahun 1882 - 1958"},{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5203 Sejarah Guinea-Bissau mulai Tahun 1974"}]'::jsonb,
            13,
            'sejarah Guinea abad 20 masuk ke kelas ini.
sejarah Guinea-Bissau periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5205',
            'Sejarah Guinea mulai Tahun 1958',
            NULL,
            '966.5205 Sejarah Guinea mulai Tahun 1958',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Guinea periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5205 Sejarah Guinea mulai Tahun 1958"}]'::jsonb,
            13,
            'sejarah Guinea periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5701',
            'Sejarah Awal Guinea-Bissau sampai Tahun 1879',
            NULL,
            '966.5701 Sejarah Awal Guinea-Bissau sampai Tahun 1879',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5701 Sejarah Awal Guinea-Bissau sampai Tahun 1879"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5702',
            'Sejarah Guinea Portugis Tahun 1879 - 1974',
            NULL,
            '966.5702 Sejarah Guinea Portugis Tahun 1879 - 1974',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.5702 Sejarah Guinea Portugis Tahun 1879 - 1974"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5801',
            'Sejarah Awal Tanjung Verde sampai Tahun 1900',
            NULL,
            '966.5801 Sejarah Awal Tanjung Verde sampai Tahun 1900',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.5801 Sejarah Awal Tanjung Verde sampai Tahun 1900"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5802',
            'Sejarah Tanjung Verde Tahun 1900 - 1975',
            NULL,
            '966.5802 Sejarah Tanjung Verde Tahun 1900 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.5802 Sejarah Tanjung Verde Tahun 1900 - 1975"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.5803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.5803',
            'Sejarah Tanjung Verde mulai Tahun 1975',
            NULL,
            '966.5803 Sejarah Tanjung Verde mulai Tahun 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Tanjung Verde periode sekarang masuk ke kelas ini."},{"type":"note","text":"Liberia dan Pantai Gading"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.5803 Sejarah Tanjung Verde mulai Tahun 1975"}]'::jsonb,
            14,
            'sejarah Tanjung Verde periode sekarang masuk ke kelas ini.
Liberia dan Pantai Gading'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.6201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.6201',
            'Sejarah Awal Liberia sampai Tahun 1847',
            NULL,
            '966.6201 Sejarah Awal Liberia sampai Tahun 1847',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.6201 Sejarah Awal Liberia sampai Tahun 1847"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.6202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.6202',
            'Sejarah Liberia Tahun 1847 - 1945',
            NULL,
            '966.6202 Sejarah Liberia Tahun 1847 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Liberia abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.6202 Sejarah Liberia Tahun 1847 - 1945"}]'::jsonb,
            14,
            'sejarah Liberia abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.6203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.6203',
            'Sejarah Liberia mulai Tahun 1945',
            NULL,
            '966.6203 Sejarah Liberia mulai Tahun 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Liberia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.6203 Sejarah Liberia mulai Tahun 1945"}]'::jsonb,
            14,
            'sejarah Liberia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.6205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.6205',
            'Sejarah Pantai Gading mulai Tahun 1960',
            NULL,
            '966.6205 Sejarah Pantai Gading mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Pantai Gading periode sekarang masuk ke kelas ini."},{"type":"note","text":"Ghana"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":15,"raw_title":"966.6205 Sejarah Pantai Gading mulai Tahun 1960"}]'::jsonb,
            15,
            'sejarah Pantai Gading periode sekarang masuk ke kelas ini.
Ghana'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.6801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.6801',
            'Sejarah Awal Pantai Gading sampai Tahun 1904',
            NULL,
            '966.6801 Sejarah Awal Pantai Gading sampai Tahun 1904',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.68' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.6801 Sejarah Awal Pantai Gading sampai Tahun 1904"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.6803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.6803',
            'Sejarah Pantai Gading Periode Penjajahan Prancis Tahun 1904 - 1960',
            NULL,
            '966.6803 Sejarah Pantai Gading Periode Penjajahan Prancis Tahun 1904 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.68' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Pantai Gading abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":15,"raw_title":"966.6803 Sejarah Pantai Gading Periode Penjajahan Prancis Tahun 1904 - 1960"}]'::jsonb,
            15,
            'sejarah Pantai Gading abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.8101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.8101',
            'Sejarah Awal Togo sampai Tahun 1894',
            NULL,
            '966.8101 Sejarah Awal Togo sampai Tahun 1894',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8101 Sejarah Awal Togo sampai Tahun 1894"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.8102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.8102',
            'Sejarah Togo Periode Togoland Tahun 1894 - 1914',
            NULL,
            '966.8102 Sejarah Togo Periode Togoland Tahun 1894 - 1914',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8102 Sejarah Togo Periode Togoland Tahun 1894 - 1914"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.8103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.8103',
            'Periode Prancis Togoland Tahun 1914 - 1960',
            NULL,
            '966.8103 Periode Prancis Togoland Tahun 1914 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Togo periode penjajahan Prancis masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Togo abad 20."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8103 Periode Prancis Togoland Tahun 1914 - 1960"}]'::jsonb,
            16,
            'sejarah Togo periode penjajahan Prancis masuk ke kelas ini.
Begitu juga sejarah Togo abad 20.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.8104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.8104',
            'Sejarah Togo mulai Tahun 1960',
            NULL,
            '966.8104 Sejarah Togo mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Togo periode sekarang masuk ke kelas ini."},{"type":"note","text":"sejarah Benin periode sekarang masuk ke kelas ini."},{"type":"note","text":"Nigeria"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8104 Sejarah Togo mulai Tahun 1960"},{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8104 Sejarah Togo mulai Tahun 1960"}]'::jsonb,
            16,
            'sejarah Togo periode sekarang masuk ke kelas ini.
sejarah Benin periode sekarang masuk ke kelas ini.
Nigeria'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.8301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.8301',
            'Sejarah Awal Benin sampai Tahun 1904',
            NULL,
            '966.8301 Sejarah Awal Benin sampai Tahun 1904',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Dahomey tahun 1600 - 1904 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8301 Sejarah Awal Benin sampai Tahun 1904"}]'::jsonb,
            16,
            'sejarah Kerajaan Dahomey tahun 1600 - 1904 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.8303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.8303',
            'Sejarah Benin Periode Penjajahan Prancis Tahun 1904 - 1960',
            NULL,
            '966.8303 Sejarah Benin Periode Penjajahan Prancis Tahun 1904 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Benin abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.8303 Sejarah Benin Periode Penjajahan Prancis Tahun 1904 - 1960"}]'::jsonb,
            16,
            'sejarah Benin abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.9052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.9052',
            'Perang Saudara Nigeria Tahun 1967 - 1970',
            NULL,
            '966.9052 Perang Saudara Nigeria Tahun 1967 - 1970',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.905' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"966.9052 Perang Saudara Nigeria Tahun 1967 - 1970"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.9056'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.9056',
            'Sejarah Nigeria mulai Tahun 2010',
            NULL,
            '966.9056 Sejarah Nigeria mulai Tahun 2010',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.905' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Nigeria periode sekarang masuk ke kelas ini."},{"type":"note","text":"Afrika Tengah dan Negara-negara Kepulauan Sekitarnya"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"966.9056 Sejarah Nigeria mulai Tahun 2010"}]'::jsonb,
            17,
            'sejarah Nigeria periode sekarang masuk ke kelas ini.
Afrika Tengah dan Negara-negara Kepulauan Sekitarnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.21',
            'Gabon, Sejarah Gabon',
            NULL,
            '967.21 Gabon, Sejarah Gabon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.21 Gabon, Sejarah Gabon"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.24',
            'Republik Kongo, Sejarah Republik Kongo',
            NULL,
            '967.24 Republik Kongo, Sejarah Republik Kongo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.24 Republik Kongo, Sejarah Republik Kongo"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.41',
            'Republik Afrika Tengah, Sejarah Republik Afrika Tengah',
            NULL,
            '967.41 Republik Afrika Tengah, Sejarah Republik Afrika Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.41 Republik Afrika Tengah, Sejarah Republik Afrika Tengah"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.43',
            'Chad, Sejarah Chad',
            NULL,
            '967.43 Chad, Sejarah Chad',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.43 Chad, Sejarah Chad"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.51',
            'Republik Kongo, Sejarah Republik Demokratik Kongo',
            NULL,
            '967.51 Republik Kongo, Sejarah Republik Demokratik Kongo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.51 Republik Kongo, Sejarah Republik Demokratik Kongo"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57',
            'Rwanda dan Burundi, Sejarah Rwanda dan Burundi',
            NULL,
            '967.57 Rwanda dan Burundi, Sejarah Rwanda dan Burundi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Rwanda saja; kelaskan di 967.571."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Burundi saja; kelaskan di 967.572."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.57 Rwanda dan Burundi, Sejarah Rwanda dan Burundi"}]'::jsonb,
            21,
            'Jangan digunakan untuk sejarah Rwanda saja; kelaskan di 967.571.
Jangan digunakan untuk sejarah Burundi saja; kelaskan di 967.572.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.61',
            'Uganda, Sejarah Uganda',
            NULL,
            '967.61 Uganda, Sejarah Uganda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.61 Uganda, Sejarah Uganda"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.62',
            'Kenya, Sejarah Kenya',
            NULL,
            '967.62 Kenya, Sejarah Kenya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.62 Kenya, Sejarah Kenya"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.71',
            'Djibouti, Sejarah Djibouti',
            NULL,
            '967.71 Djibouti, Sejarah Djibouti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.71 Djibouti, Sejarah Djibouti"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.73',
            'Somalia, Sejarah Somalia',
            NULL,
            '967.73 Somalia, Sejarah Somalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.73 Somalia, Sejarah Somalia"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.81',
            'Zanzibar dan Pemba, Sejarah Zanzibar dan Pemba',
            NULL,
            '967.81 Zanzibar dan Pemba, Sejarah Zanzibar dan Pemba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.81 Zanzibar dan Pemba, Sejarah Zanzibar dan Pemba"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.82',
            'Mainland, Sejarah Mainland',
            NULL,
            '967.82 Mainland, Sejarah Mainland',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Tanganyika masuk ke kelas ini."},{"type":"note","text":"Mozambik"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.82 Mainland, Sejarah Mainland"}]'::jsonb,
            25,
            'sejarah Tanganyika masuk ke kelas ini.
Mozambik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.203',
            'Periode Afrika Ekuator Prancis Tahun 1910 - 1959',
            NULL,
            '967.203 Periode Afrika Ekuator Prancis Tahun 1910 - 1959',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.203 Periode Afrika Ekuator Prancis Tahun 1910 - 1959"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.301',
            'Sejarah Awal Angola sampai Tahun 1648',
            NULL,
            '967.301 Sejarah Awal Angola sampai Tahun 1648',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.301 Sejarah Awal Angola sampai Tahun 1648"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.302',
            'Sejarah Angola Tahun 1648 - 1899',
            NULL,
            '967.302 Sejarah Angola Tahun 1648 - 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Angolan abad 17 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.302 Sejarah Angola Tahun 1648 - 1899"}]'::jsonb,
            19,
            'sejarah Angolan abad 17 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.303',
            'Sejarah Angola Tahun 1900 - 1975',
            NULL,
            '967.303 Sejarah Angola Tahun 1900 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.303 Sejarah Angola Tahun 1900 - 1975"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.304',
            'Sejarah Angola mulai Tahun 1975',
            NULL,
            '967.304 Sejarah Angola mulai Tahun 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Angola periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.304 Sejarah Angola mulai Tahun 1975"}]'::jsonb,
            19,
            'sejarah Angola periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.401',
            'Sejarah Awal Republik Afrika Tengah sampai Tahun 1890',
            NULL,
            '967.401 Sejarah Awal Republik Afrika Tengah sampai Tahun 1890',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.401 Sejarah Awal Republik Afrika Tengah sampai Tahun 1890"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.403',
            'Sejarah Republik Afrika Tengah Periode Penjajahan Prancis dan Periode Ubangi-Shari Tahun 1890 - 1960',
            NULL,
            '967.403 Sejarah Republik Afrika Tengah Periode Penjajahan Prancis dan Periode Ubangi-Shari Tahun 1890 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Republik Afrika Tengah abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.403 Sejarah Republik Afrika Tengah Periode Penjajahan Prancis dan Periode Ubangi-Shari Tahun 1890 - 1960"}]'::jsonb,
            20,
            'sejarah Republik Afrika Tengah abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.405',
            'Sejarah Republik Afrika Tengah mulai Tahun 1960',
            NULL,
            '967.405 Sejarah Republik Afrika Tengah mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Republik Afrika Tengah periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.405 Sejarah Republik Afrika Tengah mulai Tahun 1960"}]'::jsonb,
            20,
            'sejarah Republik Afrika Tengah periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.571'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.571',
            'Rwanda, Sejarah Rwanda',
            NULL,
            '967.571 Rwanda, Sejarah Rwanda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.571 Rwanda, Sejarah Rwanda"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.572'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.572',
            'Burundi, Sejarah Burundi',
            NULL,
            '967.572 Burundi, Sejarah Burundi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.572 Burundi, Sejarah Burundi"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.801',
            'Sejarah Awal Tanzania sampai Tahun 1884',
            NULL,
            '967.801 Sejarah Awal Tanzania sampai Tahun 1884',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.801 Sejarah Awal Tanzania sampai Tahun 1884"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.802',
            'Sejarah Tanzania Periode Penjajahan Jerman Tahun 1884 - 1916',
            NULL,
            '967.802 Sejarah Tanzania Periode Penjajahan Jerman Tahun 1884 - 1916',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.802 Sejarah Tanzania Periode Penjajahan Jerman Tahun 1884 - 1916"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.803',
            'Sejarah Tanzania Tahun 1916 - 1964',
            NULL,
            '967.803 Sejarah Tanzania Tahun 1916 - 1964',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Tanzania periode penjajahan Inggris tahun 1916 - 1961 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Tanzania abad 20."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.803 Sejarah Tanzania Tahun 1916 - 1964"}]'::jsonb,
            24,
            'sejarah Tanzania periode penjajahan Inggris tahun 1916 - 1961 masuk ke kelas ini.
Begitu juga sejarah Tanzania abad 20.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.804',
            'Periode Republik Uni Tanzania mulai Tahun 1964',
            NULL,
            '967.804 Periode Republik Uni Tanzania mulai Tahun 1964',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Tanzania periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.804 Periode Republik Uni Tanzania mulai Tahun 1964"}]'::jsonb,
            24,
            'Tanzania periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.901',
            'Sejarah Awal Mozambik sampai Tahun 1648',
            NULL,
            '967.901 Sejarah Awal Mozambik sampai Tahun 1648',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.901 Sejarah Awal Mozambik sampai Tahun 1648"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.902',
            'Sejarah Mozambik Tahun 1648 - 1900',
            NULL,
            '967.902 Sejarah Mozambik Tahun 1648 - 1900',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.902 Sejarah Mozambik Tahun 1648 - 1900"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.903',
            'Sejarah Mozambik Tahun 1916 - 1964',
            NULL,
            '967.903 Sejarah Mozambik Tahun 1916 - 1964',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mozambik periode penjajahan Portugis tahun 1648 - 1975 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Mozambik abad 17."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.903 Sejarah Mozambik Tahun 1916 - 1964"}]'::jsonb,
            25,
            'sejarah Mozambik periode penjajahan Portugis tahun 1648 - 1975 masuk ke kelas ini.
Begitu juga sejarah Mozambik abad 17.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.905',
            'Sejarah Mozambik Tahun 1900 - 1975',
            NULL,
            '967.905 Sejarah Mozambik Tahun 1900 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mozambik periode sekarang masuk ke kelas ini."},{"type":"note","text":"Republik Afrika Selatan dan Negara-negara Afrika Selatan"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.905 Sejarah Mozambik Tahun 1900 - 1975"},{"file":"Kelas 960-969.pdf","page":25,"raw_title":"967.905 Sejarah Mozambik mulai Tahun 1975"}]'::jsonb,
            25,
            'sejarah Mozambik periode sekarang masuk ke kelas ini.
Republik Afrika Selatan dan Negara-negara Afrika Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.1101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.1101',
            'Sejarah Awal Kamerun sampai Tahun 1884',
            NULL,
            '967.1101 Sejarah Awal Kamerun sampai Tahun 1884',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"967.1101 Sejarah Awal Kamerun sampai Tahun 1884"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.1102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.1102',
            'Sejarah Kamerun Periode Penjajahan Jerman Tahun 1884 - 1916',
            NULL,
            '967.1102 Sejarah Kamerun Periode Penjajahan Jerman Tahun 1884 - 1916',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"967.1102 Sejarah Kamerun Periode Penjajahan Jerman Tahun 1884 - 1916"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.1103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.1103',
            'Sejarah Kamerun Periode Penjajahan Inggris dan Prancis Tahun 1916 - 1959',
            NULL,
            '967.1103 Sejarah Kamerun Periode Penjajahan Inggris dan Prancis Tahun 1916 - 1959',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kamerun abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"967.1103 Sejarah Kamerun Periode Penjajahan Inggris dan Prancis Tahun 1916 - 1959"}]'::jsonb,
            17,
            'sejarah Kamerun abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.1104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.1104',
            'Sejarah Kamerun mulai Tahun 1960',
            NULL,
            '967.1104 Sejarah Kamerun mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kamerun periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"967.1104 Sejarah Kamerun mulai Tahun 1960"}]'::jsonb,
            17,
            'sejarah Kamerun periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.2101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.2101',
            'Sejarah Awal Gabon sampai Tahun 1839',
            NULL,
            '967.2101 Sejarah Awal Gabon sampai Tahun 1839',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.2101 Sejarah Awal Gabon sampai Tahun 1839"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.2102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.2102',
            'Sejarah Gabon Periode Penjajahan Prancis Tahun 1839 - 1960',
            NULL,
            '967.2102 Sejarah Gabon Periode Penjajahan Prancis Tahun 1839 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Gabon abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.2102 Sejarah Gabon Periode Penjajahan Prancis Tahun 1839 - 1960"}]'::jsonb,
            18,
            'sejarah Gabon abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.2104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.2104',
            'Sejarah Gabon mulai Tahun 1960',
            NULL,
            '967.2104 Sejarah Gabon mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Gabon periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.2104 Sejarah Gabon mulai Tahun 1960"}]'::jsonb,
            18,
            'sejarah Gabon periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.2401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.2401',
            'Sejarah Awal Republik Kongo sampai Tahun 1885',
            NULL,
            '967.2401 Sejarah Awal Republik Kongo sampai Tahun 1885',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":18,"raw_title":"967.2401 Sejarah Awal Republik Kongo sampai Tahun 1885"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.2403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.2403',
            'Sejarah Republik Kongo Periode Penjajahan Prancis Tahun 1885 - 1960',
            NULL,
            '967.2403 Sejarah Republik Kongo Periode Penjajahan Prancis Tahun 1885 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Republik Kongo abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.2403 Sejarah Republik Kongo Periode Penjajahan Prancis Tahun 1885 - 1960"}]'::jsonb,
            19,
            'sejarah Republik Kongo abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.2405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.2405',
            'Sejarah Republik Kongo mulai Tahun 1960',
            NULL,
            '967.2405 Sejarah Republik Kongo mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Republik Kongo periode sekarang masuk ke kelas ini."},{"type":"note","text":"Angola"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.2405 Sejarah Republik Kongo mulai Tahun 1960"}]'::jsonb,
            19,
            'sejarah Republik Kongo periode sekarang masuk ke kelas ini.
Angola'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.3042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.3042',
            'Perang Saudara Angola Tahun 1975 - 2002',
            NULL,
            '967.3042 Perang Saudara Angola Tahun 1975 - 2002',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Republik Afrika Tengah dan Chad"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":19,"raw_title":"967.3042 Perang Saudara Angola Tahun 1975 - 2002"}]'::jsonb,
            19,
            'Republik Afrika Tengah dan Chad'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.4301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.4301',
            'Sejarah Awal Chad sampai Tahun 1850',
            NULL,
            '967.4301 Sejarah Awal Chad sampai Tahun 1850',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Kanem masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.4301 Sejarah Awal Chad sampai Tahun 1850"}]'::jsonb,
            20,
            'sejarah Kerajaan Kanem masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.4303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.4303',
            'Sejarah Chad Periode Penjajahan Prancis Tahun 1850 - 1960',
            NULL,
            '967.4303 Sejarah Chad Periode Penjajahan Prancis Tahun 1850 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Chad abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.4303 Sejarah Chad Periode Penjajahan Prancis Tahun 1850 - 1960"}]'::jsonb,
            20,
            'sejarah Chad abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.4305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.4305',
            'Sejarah Chad mulai Tahun 1960',
            NULL,
            '967.4305 Sejarah Chad mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Chad periode sekarang masuk ke kelas ini."},{"type":"note","text":"Republik Demokratik Kongo, Rwanda, Burundi"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":20,"raw_title":"967.4305 Sejarah Chad mulai Tahun 1960"}]'::jsonb,
            20,
            'sejarah Chad periode sekarang masuk ke kelas ini.
Republik Demokratik Kongo, Rwanda, Burundi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.5101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.5101',
            'Sejarah Awal Republik Demokratik Kongo sampai Tahun 1885',
            NULL,
            '967.5101 Sejarah Awal Republik Demokratik Kongo sampai Tahun 1885',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.5101 Sejarah Awal Republik Demokratik Kongo sampai Tahun 1885"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.5102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.5102',
            'Sejarah Republik Demokratik Kongo Periode Penjajahan Belgia Tahun 1885 - 1960',
            NULL,
            '967.5102 Sejarah Republik Demokratik Kongo Periode Penjajahan Belgia Tahun 1885 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Republik Demokratik Kongo abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.5102 Sejarah Republik Demokratik Kongo Periode Penjajahan Belgia Tahun 1885 - 1960"}]'::jsonb,
            21,
            'sejarah Republik Demokratik Kongo abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.5103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.5103',
            'Sejarah Republik Demokratik Kongo Tahun 1960 - 1971',
            NULL,
            '967.5103 Sejarah Republik Demokratik Kongo Tahun 1960 - 1971',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.5103 Sejarah Republik Demokratik Kongo Tahun 1960 - 1971"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.6101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.6101',
            'Sejarah Awal Uganda sampai Tahun 1894',
            NULL,
            '967.6101 Sejarah Awal Uganda sampai Tahun 1894',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.61' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Uganda periode Kerajaan Ankole, Buganda, Bunyoro, Busoga, Karagwe masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.6101 Sejarah Awal Uganda sampai Tahun 1894"}]'::jsonb,
            22,
            'sejarah Uganda periode Kerajaan Ankole, Buganda, Bunyoro, Busoga, Karagwe masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.6103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.6103',
            'Sejarah Uganda Periode Penjajahan Inggris Tahun 1894 - 1962',
            NULL,
            '967.6103 Sejarah Uganda Periode Penjajahan Inggris Tahun 1894 - 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.61' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Uganda abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.6103 Sejarah Uganda Periode Penjajahan Inggris Tahun 1894 - 1962"}]'::jsonb,
            22,
            'sejarah Uganda abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.6104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.6104',
            'Sejarah Uganda mulai Tahun 1962',
            NULL,
            '967.6104 Sejarah Uganda mulai Tahun 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.61' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Uganda periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.6104 Sejarah Uganda mulai Tahun 1962"}]'::jsonb,
            22,
            'sejarah Uganda periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.6201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.6201',
            'Sejarah Awal Kenya sampai Tahun 1895',
            NULL,
            '967.6201 Sejarah Awal Kenya sampai Tahun 1895',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.6201 Sejarah Awal Kenya sampai Tahun 1895"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.6203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.6203',
            'Sejarah Kenya Periode Penjajahan Inggris Tahun 1895 - 1963',
            NULL,
            '967.6203 Sejarah Kenya Periode Penjajahan Inggris Tahun 1895 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kenya abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.6203 Sejarah Kenya Periode Penjajahan Inggris Tahun 1895 - 1963"}]'::jsonb,
            23,
            'sejarah Kenya abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.6204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.6204',
            'Sejarah Kenya mulai Tahun 1963',
            NULL,
            '967.6204 Sejarah Kenya mulai Tahun 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kenya periode sekarang masuk ke kelas ini."},{"type":"note","text":"Djibouti dan Somalia"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.6204 Sejarah Kenya mulai Tahun 1963"}]'::jsonb,
            23,
            'sejarah Kenya periode sekarang masuk ke kelas ini.
Djibouti dan Somalia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.7101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.7101',
            'Sejarah Awal Djibouti sampai Tahun 1881',
            NULL,
            '967.7101 Sejarah Awal Djibouti sampai Tahun 1881',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.7101 Sejarah Awal Djibouti sampai Tahun 1881"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.7103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.7103',
            'Sejarah Djibouti Periode Penjajahan Prancis Tahun 1881 - 1977',
            NULL,
            '967.7103 Sejarah Djibouti Periode Penjajahan Prancis Tahun 1881 - 1977',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Djibouti abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.7103 Sejarah Djibouti Periode Penjajahan Prancis Tahun 1881 - 1977"}]'::jsonb,
            23,
            'sejarah Djibouti abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.7104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.7104',
            'Sejarah Djibouti mulai Tahun 1977',
            NULL,
            '967.7104 Sejarah Djibouti mulai Tahun 1977',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Djibouti periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":23,"raw_title":"967.7104 Sejarah Djibouti mulai Tahun 1977"}]'::jsonb,
            23,
            'sejarah Djibouti periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.7301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.7301',
            'Sejarah Awal Somalia sampai Tahun 1884',
            NULL,
            '967.7301 Sejarah Awal Somalia sampai Tahun 1884',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Mogadishu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.7301 Sejarah Awal Somalia sampai Tahun 1884"}]'::jsonb,
            24,
            'sejarah Kerajaan Mogadishu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.7303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.7303',
            'Sejarah Somalia Periode Penjajahan Inggris dan Italia Tahun 1884 - 1960',
            NULL,
            '967.7303 Sejarah Somalia Periode Penjajahan Inggris dan Italia Tahun 1884 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Somalia abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.7303 Sejarah Somalia Periode Penjajahan Inggris dan Italia Tahun 1884 - 1960"}]'::jsonb,
            24,
            'sejarah Somalia abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.7305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.7305',
            'Sejarah Somalia Tahun 1960 - 1991',
            NULL,
            '967.7305 Sejarah Somalia Tahun 1960 - 1991',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.7305 Sejarah Somalia Tahun 1960 - 1991"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.51033'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.51033',
            'Periode Zaire Tahun 1971 - 1997',
            NULL,
            '967.51033 Periode Zaire Tahun 1971 - 1997',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.5103' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.51033 Periode Zaire Tahun 1971 - 1997"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.51034'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.51034',
            'Sejarah Republik Demokratik Kongo mulai Tahun 1997',
            NULL,
            '967.51034 Sejarah Republik Demokratik Kongo mulai Tahun 1997',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.5103' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Republik Demokratik Kongo periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.51034 Sejarah Republik Demokratik Kongo mulai Tahun 1997"}]'::jsonb,
            21,
            'sejarah Republik Demokratik Kongo periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57101',
            'Sejarah Awal Rwanda sampai Tahun 1899',
            NULL,
            '967.57101 Sejarah Awal Rwanda sampai Tahun 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.57101 Sejarah Awal Rwanda sampai Tahun 1899"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57102',
            'Sejarah Rwanda Periode Penjajahan Jerman Tahun 1899 - 1917',
            NULL,
            '967.57102 Sejarah Rwanda Periode Penjajahan Jerman Tahun 1899 - 1917',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.57102 Sejarah Rwanda Periode Penjajahan Jerman Tahun 1899 - 1917"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57103',
            'Sejarah Rwanda Periode Penjajahan Belgia Tahun 1917 - 1962',
            NULL,
            '967.57103 Sejarah Rwanda Periode Penjajahan Belgia Tahun 1917 - 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Rwanda abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.57103 Sejarah Rwanda Periode Penjajahan Belgia Tahun 1917 - 1962"}]'::jsonb,
            21,
            'sejarah Rwanda abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57104',
            'Sejarah Rwanda mulai Tahun 1962',
            NULL,
            '967.57104 Sejarah Rwanda mulai Tahun 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Rwanda periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":21,"raw_title":"967.57104 Sejarah Rwanda mulai Tahun 1962"}]'::jsonb,
            21,
            'sejarah Rwanda periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57201',
            'Sejarah Awal Burundi sampai Tahun 1899',
            NULL,
            '967.57201 Sejarah Awal Burundi sampai Tahun 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.57201 Sejarah Awal Burundi sampai Tahun 1899"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57202',
            'Sejarah Burundi Periode Penjajahan Jerman Tahun 1899 - 1917',
            NULL,
            '967.57202 Sejarah Burundi Periode Penjajahan Jerman Tahun 1899 - 1917',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.57202 Sejarah Burundi Periode Penjajahan Jerman Tahun 1899 - 1917"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57203',
            'Sejarah Burundi Periode Penjajahan Belgia Tahun 1917 - 1962',
            NULL,
            '967.57203 Sejarah Burundi Periode Penjajahan Belgia Tahun 1917 - 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Burundi abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.57203 Sejarah Burundi Periode Penjajahan Belgia Tahun 1917 - 1962"}]'::jsonb,
            22,
            'sejarah Burundi abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.57204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.57204',
            'Sejarah Burundi mulai Tahun 1962',
            NULL,
            '967.57204 Sejarah Burundi mulai Tahun 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Burundi periode sekarang masuk ke kelas ini."},{"type":"note","text":"Uganda dan Kenya, Afrika Timur"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":22,"raw_title":"967.57204 Sejarah Burundi mulai Tahun 1962"}]'::jsonb,
            22,
            'sejarah Burundi periode sekarang masuk ke kelas ini.
Uganda dan Kenya, Afrika Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967.73053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967.73053',
            'Sejarah Somalia mulai Tahun 1991',
            NULL,
            '967.73053 Sejarah Somalia mulai Tahun 1991',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '967.7305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Perang Saudara Somalia tahun 1991 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Somalia periode sekarang."},{"type":"note","text":"Tanzania"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":24,"raw_title":"967.73053 Sejarah Somalia mulai Tahun 1991"}]'::jsonb,
            24,
            'Perang Saudara Somalia tahun 1991 masuk ke kelas ini.
Begitu juga sejarah Somalia periode sekarang.
Tanzania'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.041',
            'Periode Mfecane, Difaqane',
            NULL,
            '968.041 Periode Mfecane, Difaqane',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":26,"raw_title":"968.041 Periode Mfecane, Difaqane"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.048'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.048',
            'Perang Afrika Selatan, Perang Anglo-Boer Tahun 1899 - 1902',
            NULL,
            '968.048 Perang Afrika Selatan, Perang Anglo-Boer Tahun 1899 - 1902',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":26,"raw_title":"968.048 Perang Afrika Selatan, Perang Anglo-Boer Tahun 1899 - 1902"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.058'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.058',
            'Pembantaian Sherpeville Tahun 1960',
            NULL,
            '968.058 Pembantaian Sherpeville Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":26,"raw_title":"968.058 Pembantaian Sherpeville Tahun 1960"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.81',
            'Namibia, Sejarah Namibia',
            NULL,
            '968.81 Namibia, Sejarah Namibia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.81 Namibia, Sejarah Namibia"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.83',
            'Botswana, Sejarah Botswana',
            NULL,
            '968.83 Botswana, Sejarah Botswana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.83 Botswana, Sejarah Botswana"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.85',
            'Lesotho, Sejarah Lesotho',
            NULL,
            '968.85 Lesotho, Sejarah Lesotho',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.85 Lesotho, Sejarah Lesotho"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.87',
            'Swaziland, Sejarah Swaziland',
            NULL,
            '968.87 Swaziland, Sejarah Swaziland',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.87 Swaziland, Sejarah Swaziland"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.91',
            'Sejarah Zimbabwe',
            NULL,
            '968.91 Sejarah Zimbabwe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.91 Sejarah Zimbabwe"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.94',
            'Zambia, Sejarah Zambia',
            NULL,
            '968.94 Zambia, Sejarah Zambia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.94 Zambia, Sejarah Zambia"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.97',
            'Malawi, Sejarah Malawi',
            NULL,
            '968.97 Malawi, Sejarah Malawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.97 Malawi, Sejarah Malawi"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.903',
            'Periode Rhodesia dan Nyasaland, Federasi Afrika Tengah Tahun 1953 - 1963',
            NULL,
            '968.903 Periode Rhodesia dan Nyasaland, Federasi Afrika Tengah Tahun 1953 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.903 Periode Rhodesia dan Nyasaland, Federasi Afrika Tengah Tahun 1953 - 1963"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8101',
            'Sejarah Awal Namibia sampai Tahun 1884',
            NULL,
            '968.8101 Sejarah Awal Namibia sampai Tahun 1884',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8101 Sejarah Awal Namibia sampai Tahun 1884"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8102',
            'Sejarah Namibia Periode Penjajahan Jerman Tahun 1884 - 1915',
            NULL,
            '968.8102 Sejarah Namibia Periode Penjajahan Jerman Tahun 1884 - 1915',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8102 Sejarah Namibia Periode Penjajahan Jerman Tahun 1884 - 1915"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8103',
            'Periode Afrika Selatan Tahun 1915 - 1990',
            NULL,
            '968.8103 Periode Afrika Selatan Tahun 1915 - 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8103 Periode Afrika Selatan Tahun 1915 - 1990"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8104',
            'Sejarah Namibia mulai Tahun 1990',
            NULL,
            '968.8104 Sejarah Namibia mulai Tahun 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Namibia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8104 Sejarah Namibia mulai Tahun 1990"}]'::jsonb,
            27,
            'sejarah Namibia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8301',
            'Sejarah Awal Botswana sampai Tahun 1885',
            NULL,
            '968.8301 Sejarah Awal Botswana sampai Tahun 1885',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8301 Sejarah Awal Botswana sampai Tahun 1885"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8302',
            'Periode Bechuanaland Tahun 1885 - 1966',
            NULL,
            '968.8302 Periode Bechuanaland Tahun 1885 - 1966',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Botswana abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Botswana periode penjajahan Inggris."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8302 Periode Bechuanaland Tahun 1885 - 1966"}]'::jsonb,
            27,
            'Botswana abad 20 masuk ke kelas ini.
Begitu juga sejarah Botswana periode penjajahan Inggris.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8303',
            'Sejarah Botswana mulai Tahun 1966',
            NULL,
            '968.8303 Sejarah Botswana mulai Tahun 1966',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Botswana periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8303 Sejarah Botswana mulai Tahun 1966"}]'::jsonb,
            27,
            'sejarah Botswana periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8501',
            'Sejarah Awal Lesotho sampai Tahun 1868',
            NULL,
            '968.8501 Sejarah Awal Lesotho sampai Tahun 1868',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8501 Sejarah Awal Lesotho sampai Tahun 1868"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8502',
            'Periode Bosutoland Tahun 1885 - 1966',
            NULL,
            '968.8502 Periode Bosutoland Tahun 1885 - 1966',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Lesotho abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Lesotho periode penjajahan Inggris."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":27,"raw_title":"968.8502 Periode Bosutoland Tahun 1885 - 1966"}]'::jsonb,
            27,
            'Lesotho abad 20 masuk ke kelas ini.
Begitu juga sejarah Lesotho periode penjajahan Inggris.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8503',
            'Sejarah Lesotho mulai Tahun 1966',
            NULL,
            '968.8503 Sejarah Lesotho mulai Tahun 1966',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Lesotho periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.8503 Sejarah Lesotho mulai Tahun 1966"}]'::jsonb,
            28,
            'sejarah Lesotho periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8701',
            'Sejarah Awal Swaziland sampai Tahun 1840',
            NULL,
            '968.8701 Sejarah Awal Swaziland sampai Tahun 1840',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.8701 Sejarah Awal Swaziland sampai Tahun 1840"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8702',
            'Sejarah Swaziland Tahun 1840 - 1968',
            NULL,
            '968.8702 Sejarah Swaziland Tahun 1840 - 1968',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Swaziland abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.8702 Sejarah Swaziland Tahun 1840 - 1968"}]'::jsonb,
            28,
            'Swaziland abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.8703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.8703',
            'Sejarah Swaziland mulai Tahun 1968',
            NULL,
            '968.8703 Sejarah Swaziland mulai Tahun 1968',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Swaziland periode sekarang masuk ke kelas ini."},{"type":"note","text":"Zimbabwe, Zambia, Malawi"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.8703 Sejarah Swaziland mulai Tahun 1968"}]'::jsonb,
            28,
            'sejarah Swaziland periode sekarang masuk ke kelas ini.
Zimbabwe, Zambia, Malawi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9101',
            'Sejarah Awal Zimbabwe sampai Tahun 1889',
            NULL,
            '968.9101 Sejarah Awal Zimbabwe sampai Tahun 1889',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Karanga, Changamire, Monomotapas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":28,"raw_title":"968.9101 Sejarah Awal Zimbabwe sampai Tahun 1889"}]'::jsonb,
            28,
            'sejarah Kerajaan Karanga, Changamire, Monomotapas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9102',
            'Periode Rhodesia Selatan Tahun 1889 - 1953',
            NULL,
            '968.9102 Periode Rhodesia Selatan Tahun 1889 - 1953',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Zimbabwe abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Zimbabwe periode penjajahan Inggris."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9102 Periode Rhodesia Selatan Tahun 1889 - 1953"}]'::jsonb,
            29,
            'Zimbabwe abad 20 masuk ke kelas ini.
Begitu juga sejarah Zimbabwe periode penjajahan Inggris.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9103',
            'Sejarah Zimbabwe Periode Federasi Tahun 1953 - 1963',
            NULL,
            '968.9103 Sejarah Zimbabwe Periode Federasi Tahun 1953 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9103 Sejarah Zimbabwe Periode Federasi Tahun 1953 - 1963"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9104',
            'Periode Republik Zimbabwe mulai Tahun 1980',
            NULL,
            '968.9104 Periode Republik Zimbabwe mulai Tahun 1980',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Zimbabwe periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9104 Periode Republik Zimbabwe mulai Tahun 1980"}]'::jsonb,
            29,
            'sejarah Zimbabwe periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9401',
            'Sejarah Awal Zambia sampai Tahun 1890',
            NULL,
            '968.9401 Sejarah Awal Zambia sampai Tahun 1890',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Barotse, Bemba masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9401 Sejarah Awal Zambia sampai Tahun 1890"}]'::jsonb,
            29,
            'sejarah Kerajaan Barotse, Bemba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9402',
            'Sejarah Zambia Periode Penjajahan Inggris Tahun 1890 - 1953',
            NULL,
            '968.9402 Sejarah Zambia Periode Penjajahan Inggris Tahun 1890 - 1953',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Zambia abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9402 Sejarah Zambia Periode Penjajahan Inggris Tahun 1890 - 1953"}]'::jsonb,
            29,
            'Zambia abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9403',
            'Sejarah Zambia Periode Federasi Tahun 1953 - 1963',
            NULL,
            '968.9403 Sejarah Zambia Periode Federasi Tahun 1953 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9403 Sejarah Zambia Periode Federasi Tahun 1953 - 1963"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9404',
            'Periode Republik Zambia mulai Tahun 1963',
            NULL,
            '968.9404 Periode Republik Zambia mulai Tahun 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Zambia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9404 Periode Republik Zambia mulai Tahun 1963"}]'::jsonb,
            29,
            'sejarah Zambia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9701',
            'Sejarah Awal Malawi sampai Tahun 1891',
            NULL,
            '968.9701 Sejarah Awal Malawi sampai Tahun 1891',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Malawi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":29,"raw_title":"968.9701 Sejarah Awal Malawi sampai Tahun 1891"}]'::jsonb,
            29,
            'sejarah Kerajaan Malawi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9702',
            'Sejarah Malawi Periode Nyasaland Tahun 1891 - 1953',
            NULL,
            '968.9702 Sejarah Malawi Periode Nyasaland Tahun 1891 - 1953',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"Malawi abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Malawi periode penjajahan Inggris."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"968.9702 Sejarah Malawi Periode Nyasaland Tahun 1891 - 1953"}]'::jsonb,
            30,
            'Malawi abad 20 masuk ke kelas ini.
Begitu juga sejarah Malawi periode penjajahan Inggris.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9703',
            'Sejarah Malawi Periode Federasi Tahun 1953 - 1963',
            NULL,
            '968.9703 Sejarah Malawi Periode Federasi Tahun 1953 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"968.9703 Sejarah Malawi Periode Federasi Tahun 1953 - 1963"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968.9704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968.9704',
            'Sejarah Malawi mulai Tahun 1964',
            NULL,
            '968.9704 Sejarah Malawi mulai Tahun 1964',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '968.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Malawi periode sekarang masuk ke kelas ini."},{"type":"note","text":"Negara-negara Kepulauan di Samudra Hindia Bagian Selatan"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"968.9704 Sejarah Malawi mulai Tahun 1964"}]'::jsonb,
            30,
            'sejarah Malawi periode sekarang masuk ke kelas ini.
Negara-negara Kepulauan di Samudra Hindia Bagian Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.41',
            'Republik Islam Federal Komoro, Sejarah Republik Islam Federal Komoro',
            NULL,
            '969.41 Republik Islam Federal Komoro, Sejarah Republik Islam Federal Komoro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"969.41 Republik Islam Federal Komoro, Sejarah Republik Islam Federal Komoro"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.45',
            'Mayotte, Sejarah Mayotte',
            NULL,
            '969.45 Mayotte, Sejarah Mayotte',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"969.45 Mayotte, Sejarah Mayotte"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.101',
            'Sejarah Awal Madagaskar sampai Tahun 1895',
            NULL,
            '969.101 Sejarah Awal Madagaskar sampai Tahun 1895',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Betsimisaraka, Boina, Menabe, Merina masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"969.101 Sejarah Awal Madagaskar sampai Tahun 1895"}]'::jsonb,
            30,
            'sejarah Kerajaan Betsimisaraka, Boina, Menabe, Merina masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.103',
            'Sejarah Madagaskar Periode Penjajahan Prancis Tahun 1895 - 1960',
            NULL,
            '969.103 Sejarah Madagaskar Periode Penjajahan Prancis Tahun 1895 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Madagaskar abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"969.103 Sejarah Madagaskar Periode Penjajahan Prancis Tahun 1895 - 1960"}]'::jsonb,
            30,
            'sejarah Madagaskar abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.105',
            'Sejarah Madagaskar mulai Tahun 1960',
            NULL,
            '969.105 Sejarah Madagaskar mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Madagaskar periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"969.105 Sejarah Madagaskar mulai Tahun 1960"}]'::jsonb,
            30,
            'sejarah Madagaskar periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.8201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.8201',
            'Sejarah Awal Mauritius sampai Tahun 1810',
            NULL,
            '969.8201 Sejarah Awal Mauritius sampai Tahun 1810',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":31,"raw_title":"969.8201 Sejarah Awal Mauritius sampai Tahun 1810"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.8202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.8202',
            'Sejarah Mauritius Periode Penjajahan Inggris Tahun 1810 - 1968',
            NULL,
            '969.8202 Sejarah Mauritius Periode Penjajahan Inggris Tahun 1810 - 1968',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mauritius abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":31,"raw_title":"969.8202 Sejarah Mauritius Periode Penjajahan Inggris Tahun 1810 - 1968"}]'::jsonb,
            31,
            'sejarah Mauritius abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969.8203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969.8203',
            'Sejarah Mauritius Tahun 1968 - 1992',
            NULL,
            '969.8203 Sejarah Mauritius Tahun 1968 - 1992',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '969.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mauritius periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":31,"raw_title":"969.8203 Sejarah Mauritius Tahun 1968 - 1992"}]'::jsonb,
            31,
            'sejarah Mauritius periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.018'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.018',
            'Sejarah Kanada Periode Bagian dari Provinsi Kekaisaran Prancis Tahun 1663 - 1763',
            NULL,
            '971.018 Sejarah Kanada Periode Bagian dari Provinsi Kekaisaran Prancis Tahun 1663 - 1763',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Kanada abad 18 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":4,"raw_title":"971.018 Sejarah Kanada Periode Bagian dari Provinsi Kekaisaran Prancis Tahun 1663 - 1763"}]'::jsonb,
            4,
            'Sejarah Kanada abad 18 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.022',
            'Periode Quebec Act Tahun 1774',
            NULL,
            '971.022 Periode Quebec Act Tahun 1774',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":4,"raw_title":"971.022 Periode Quebec Act Tahun 1774"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.028',
            'Periode Constitutional Act Tahun 1791',
            NULL,
            '971.028 Periode Constitutional Act Tahun 1791',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":4,"raw_title":"971.028 Periode Constitutional Act Tahun 1791"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.049',
            'Periode Konfederasi Kanada Tahun 1864 - 1867',
            NULL,
            '971.049 Periode Konfederasi Kanada Tahun 1864 - 1867',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":4,"raw_title":"971.049 Periode Konfederasi Kanada Tahun 1864 - 1867"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.82',
            'Labrador, Sejarah Labrador',
            NULL,
            '971.82 Labrador, Sejarah Labrador',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":5,"raw_title":"971.82 Labrador, Sejarah Labrador"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.88',
            'Saint Pierre dan Miquelon, Sejarah Saint Pierre dan Miquelon',
            NULL,
            '971.88 Saint Pierre dan Miquelon, Sejarah Saint Pierre dan Miquelon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Saint Pierre dan Miquelon periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":5,"raw_title":"971.88 Saint Pierre dan Miquelon, Sejarah Saint Pierre dan Miquelon"}]'::jsonb,
            5,
            'Sejarah Saint Pierre dan Miquelon periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [966.703 … 971.88] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
