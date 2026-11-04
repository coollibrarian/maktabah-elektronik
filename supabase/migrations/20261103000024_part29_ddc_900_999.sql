-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [971.91 … 986.10635] (Bagian 29 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.91',
            'Yukon, Sejarah Yukon',
            NULL,
            '971.91 Yukon, Sejarah Yukon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":5,"raw_title":"971.91 Yukon, Sejarah Yukon"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.92',
            'Kanada Bagian Barat Laut, Sejarah Kanada Bagian Barat Laut',
            NULL,
            '971.92 Kanada Bagian Barat Laut, Sejarah Kanada Bagian Barat Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":5,"raw_title":"971.92 Kanada Bagian Barat Laut, Sejarah Kanada Bagian Barat Laut"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.95',
            'Nunavut, Sejarah Nunavut',
            NULL,
            '971.95 Nunavut, Sejarah Nunavut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":5,"raw_title":"971.95 Nunavut, Sejarah Nunavut"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.0162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.0162',
            'Sejarah Kanada Periode New Frence Tahun 1632 - 1663',
            NULL,
            '971.0162 Sejarah Kanada Periode New Frence Tahun 1632 - 1663',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"971.0162 Sejarah Kanada Periode New Frence Tahun 1632 - 1663"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971.0163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971.0163',
            'Sejarah Kanada Tahun 1663 - 1689',
            NULL,
            '971.0163 Sejarah Kanada Tahun 1663 - 1689',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '971.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"971.0163 Sejarah Kanada Tahun 1663 - 1689"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.017'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.017',
            'Periode Kekaisaran Toltec Tahun 900 - 1200',
            NULL,
            '972.017 Periode Kekaisaran Toltec Tahun 900 - 1200',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":6,"raw_title":"972.017 Periode Kekaisaran Toltec Tahun 900 - 1200"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.018'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.018',
            'Periode Aztec Tahun 1325 - 1519',
            NULL,
            '972.018 Periode Aztec Tahun 1325 - 1519',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah perabadan bangsa Aztec masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Meksiko abad 14."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":6,"raw_title":"972.018 Periode Aztec Tahun 1325 - 1519"}]'::jsonb,
            6,
            'Sejarah perabadan bangsa Aztec masuk ke kelas ini.
Begitu juga sejarah Meksiko abad 14.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.81',
            'Guatemala, Sejarah Guatemala',
            NULL,
            '972.81 Guatemala, Sejarah Guatemala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.81 Guatemala, Sejarah Guatemala"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.82',
            'Belize, Sejarah Belize',
            NULL,
            '972.82 Belize, Sejarah Belize',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.82 Belize, Sejarah Belize"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.83',
            'Honduras, Sejarah Honduras',
            NULL,
            '972.83 Honduras, Sejarah Honduras',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.83 Honduras, Sejarah Honduras"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.084'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.084',
            'Sejarah Meksiko mulai Tahun 2000',
            NULL,
            '972.084 Sejarah Meksiko mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Meksiko periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.084 Sejarah Meksiko mulai Tahun 2000"}]'::jsonb,
            7,
            'Sejarah Meksiko periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.84',
            'El Salvador, Sejarah El Salvador',
            NULL,
            '972.84 El Salvador, Sejarah El Salvador',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.84 El Salvador, Sejarah El Salvador"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.85',
            'Nikaragua, Sejarah Nikaragua',
            NULL,
            '972.85 Nikaragua, Sejarah Nikaragua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.85 Nikaragua, Sejarah Nikaragua"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.86',
            'Kosta Rika, Sejarah Kosta Rika',
            NULL,
            '972.86 Kosta Rika, Sejarah Kosta Rika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.86 Kosta Rika, Sejarah Kosta Rika"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.87',
            'Panama, Sejarah Panama',
            NULL,
            '972.87 Panama, Sejarah Panama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.87 Panama, Sejarah Panama"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.91',
            'Kuba, Sejarah Kuba',
            NULL,
            '972.91 Kuba, Sejarah Kuba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.91 Kuba, Sejarah Kuba"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.92',
            'Jamaika dan Kepulauan Cayman',
            NULL,
            '972.92 Jamaika dan Kepulauan Cayman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Jamaika dan Kepulauan Cayman atau sejarah Jamaika saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kepulauan Cayman saja; kelaskan di nomor 972.921 ."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.92 Jamaika dan Kepulauan Cayman"}]'::jsonb,
            14,
            'Sejarah Jamaika dan Kepulauan Cayman atau sejarah Jamaika saja masuk ke kelas ini.
Jangan digunakan untuk sejarah Kepulauan Cayman saja; kelaskan di nomor 972.921 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.93',
            'Republik Dominika, Sejarah Republik Dominika',
            NULL,
            '972.93 Republik Dominika, Sejarah Republik Dominika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Dominika saja; kelaskan di nomor 972.9841 ."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.93 Republik Dominika, Sejarah Republik Dominika"}]'::jsonb,
            14,
            'Jangan digunakan untuk sejarah Dominika saja; kelaskan di nomor 972.9841 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.94',
            'Haiti, Sejarah Haiti',
            NULL,
            '972.94 Haiti, Sejarah Haiti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.94 Haiti, Sejarah Haiti"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.95',
            'Puerto Riko, Sejarah Puerto Riko',
            NULL,
            '972.95 Puerto Riko, Sejarah Puerto Riko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.95 Puerto Riko, Sejarah Puerto Riko"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.96',
            'Kepulauan Bahama, Sejarah Kepulauan Bahama',
            NULL,
            '972.96 Kepulauan Bahama, Sejarah Kepulauan Bahama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.96 Kepulauan Bahama, Sejarah Kepulauan Bahama"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.97',
            'Pulau Leeward, Sejarah Pulau Leeward',
            NULL,
            '972.97 Pulau Leeward, Sejarah Pulau Leeward',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.97 Pulau Leeward, Sejarah Pulau Leeward"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.99',
            'Bermuda, Sejarah Bermuda',
            NULL,
            '972.99 Bermuda, Sejarah Bermuda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":18,"raw_title":"972.99 Bermuda, Sejarah Bermuda"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.801',
            'Sejarah Awal Amerika Tengah sampai Tahun 1502',
            NULL,
            '972.801 Sejarah Awal Amerika Tengah sampai Tahun 1502',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.801 Sejarah Awal Amerika Tengah sampai Tahun 1502"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.802',
            'Sejarah Amerika Tengah Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1502 - 1535',
            NULL,
            '972.802 Sejarah Amerika Tengah Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1502 - 1535',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.802 Sejarah Amerika Tengah Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1502 - 1535"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.803',
            'Sejarah Amerika Tengah Periode Kolonisasi Tahun 1535 - 1821',
            NULL,
            '972.803 Sejarah Amerika Tengah Periode Kolonisasi Tahun 1535 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Tengah abad 16 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Amerika Tengah periode penjajahan bangsa Eropa."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.803 Sejarah Amerika Tengah Periode Kolonisasi Tahun 1535 - 1821"}]'::jsonb,
            7,
            'Sejarah Amerika Tengah abad 16 masuk ke kelas ini.
Begitu juga sejarah Amerika Tengah periode penjajahan bangsa Eropa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.804',
            'Sejarah Amerika Tengah Tahun 1821 - 1899',
            NULL,
            '972.804 Sejarah Amerika Tengah Tahun 1821 - 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Periode United Provinces of Central America tahun 1823 - 1839 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.804 Sejarah Amerika Tengah Tahun 1821 - 1899"}]'::jsonb,
            7,
            'Periode United Provinces of Central America tahun 1823 - 1839 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.805'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.805',
            'Sejarah Amerika Tengah Tahun 1900 - 1999',
            NULL,
            '972.805 Sejarah Amerika Tengah Tahun 1900 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Tengah abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.805 Sejarah Amerika Tengah Tahun 1900 - 1999"}]'::jsonb,
            7,
            'Sejarah Amerika Tengah abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.901',
            'Sejarah Awal Hindia Barat dan Bermuda sampai Tahun 1492',
            NULL,
            '972.901 Sejarah Awal Hindia Barat dan Bermuda sampai Tahun 1492',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Antilles dan sejarah Karibia sampai tahun 1492 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.901 Sejarah Awal Hindia Barat dan Bermuda sampai Tahun 1492"}]'::jsonb,
            12,
            'Sejarah Antilles dan sejarah Karibia sampai tahun 1492 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.902',
            'Sejarah Hindia Barat dan Bermuda Periode Penjelajahan dan Masa Awal Penjajahan Tahun 1492 - 1608',
            NULL,
            '972.902 Sejarah Hindia Barat dan Bermuda Periode Penjelajahan dan Masa Awal Penjajahan Tahun 1492 - 1608',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Antilles dan sejarah Karibia periode penjelajahan dan masa awal penjajahan tahun 1492 - 1608 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.902 Sejarah Hindia Barat dan Bermuda Periode Penjelajahan dan Masa Awal Penjajahan Tahun 1492 - 1608"}]'::jsonb,
            12,
            'Sejarah Antilles dan sejarah Karibia periode penjelajahan dan masa awal penjajahan tahun 1492 - 1608 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.903',
            'Sejarah Hindia Barat dan Bermuda Tahun 1608 - 1801',
            NULL,
            '972.903 Sejarah Hindia Barat dan Bermuda Tahun 1608 - 1801',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Antilles dan sejarah Karibia tahun 1608 - 1801 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.903 Sejarah Hindia Barat dan Bermuda Tahun 1608 - 1801"}]'::jsonb,
            12,
            'Sejarah Antilles dan sejarah Karibia tahun 1608 - 1801 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.904',
            'Sejarah Hindia Barat dan Bermuda Tahun 1801 - 1902',
            NULL,
            '972.904 Sejarah Hindia Barat dan Bermuda Tahun 1801 - 1902',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Antilles dan sejarah Karibia tahun 1801 - 1902 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.904 Sejarah Hindia Barat dan Bermuda Tahun 1801 - 1902"}]'::jsonb,
            13,
            'Sejarah Antilles dan sejarah Karibia tahun 1801 - 1902 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.905',
            'Sejarah Hindia Barat dan Bermuda Tahun 1902 - 1999',
            NULL,
            '972.905 Sejarah Hindia Barat dan Bermuda Tahun 1902 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Antilles dan sejarah Karibia tahun 1902 - 1999 masuk ke kelas ini."},{"type":"note","text":"sejarah Hindia Barat dan Bermuda abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.905 Sejarah Hindia Barat dan Bermuda Tahun 1902 - 1999"}]'::jsonb,
            13,
            'Sejarah Antilles dan sejarah Karibia tahun 1902 - 1999 masuk ke kelas ini.
sejarah Hindia Barat dan Bermuda abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.921',
            'Sejarah Kepulauan Cayman',
            NULL,
            '972.921 Sejarah Kepulauan Cayman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.921 Sejarah Kepulauan Cayman"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.972'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.972',
            'Pulau Virgin, Sejara Pulau Virgin',
            NULL,
            '972.972 Pulau Virgin, Sejara Pulau Virgin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.972 Pulau Virgin, Sejara Pulau Virgin"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.973'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.973',
            'Anguilla dan Saint Kitts-Nevis, Sejarah Anguilla dan Saint Kitts-Nevis',
            NULL,
            '972.973 Anguilla dan Saint Kitts-Nevis, Sejarah Anguilla dan Saint Kitts-Nevis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.973 Anguilla dan Saint Kitts-Nevis, Sejarah Anguilla dan Saint Kitts-Nevis"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.974'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.974',
            'Antigua dan Barbuda, Sejarah Antigua dan Barbuda',
            NULL,
            '972.974 Antigua dan Barbuda, Sejarah Antigua dan Barbuda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.974 Antigua dan Barbuda, Sejarah Antigua dan Barbuda"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.975'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.975',
            'Montserrat, Sejarah Montserrat',
            NULL,
            '972.975 Montserrat, Sejarah Montserrat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.975 Montserrat, Sejarah Montserrat"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.976'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.976',
            'Guadeloupe, Sejarah Guadeloupe',
            NULL,
            '972.976 Guadeloupe, Sejarah Guadeloupe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.976 Guadeloupe, Sejarah Guadeloupe"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.981'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.981',
            'Barbados, Sejarah Barbados',
            NULL,
            '972.981 Barbados, Sejarah Barbados',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.981 Barbados, Sejarah Barbados"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.982',
            'Martinique, Sejarah Martinique',
            NULL,
            '972.982 Martinique, Sejarah Martinique',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.982 Martinique, Sejarah Martinique"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.983'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.983',
            'Trinidad dan Tobago, Sejarah Trinidad dan Tobago',
            NULL,
            '972.983 Trinidad dan Tobago, Sejarah Trinidad dan Tobago',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.983 Trinidad dan Tobago, Sejarah Trinidad dan Tobago"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.984',
            'Kepulauan Windward, Sejarah Kepulauan Windward',
            NULL,
            '972.984 Kepulauan Windward, Sejarah Kepulauan Windward',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.984 Kepulauan Windward, Sejarah Kepulauan Windward"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8054',
            'Sejarah Amerika Tengah mulai Tahun 2000',
            NULL,
            '972.8054 Sejarah Amerika Tengah mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.805' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Tengah periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.8054 Sejarah Amerika Tengah mulai Tahun 2000"}]'::jsonb,
            7,
            'Sejarah Amerika Tengah periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8101',
            'Sejarah Awal Guatemala sampai Tahun 1502',
            NULL,
            '972.8101 Sejarah Awal Guatemala sampai Tahun 1502',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.8101 Sejarah Awal Guatemala sampai Tahun 1502"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8102',
            'Sejarah Guatemala Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1502 - 1524',
            NULL,
            '972.8102 Sejarah Guatemala Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1502 - 1524',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8102 Sejarah Guatemala Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1502 - 1524"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8103',
            'Sejarah Guatemala Periode Kolonisasi Tahun 1524 - 1821',
            NULL,
            '972.8103 Sejarah Guatemala Periode Kolonisasi Tahun 1524 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Guatemala abad 16 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Guatemala periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1839."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8103 Sejarah Guatemala Periode Kolonisasi Tahun 1524 - 1821"}]'::jsonb,
            8,
            'Sejarah Guatemala abad 16 masuk ke kelas ini.
Begitu juga sejarah Guatemala periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1839.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8104',
            'Sejarah Guatemala Periode Kolonisasi Tahun 1821 - 1871',
            NULL,
            '972.8104 Sejarah Guatemala Periode Kolonisasi Tahun 1821 - 1871',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Guatemala abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8104 Sejarah Guatemala Periode Kolonisasi Tahun 1821 - 1871"}]'::jsonb,
            8,
            'Sejarah Guatemala abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8105',
            'Sejarah Guatemala Tahun 1871 - 1931',
            NULL,
            '972.8105 Sejarah Guatemala Tahun 1871 - 1931',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8105 Sejarah Guatemala Tahun 1871 - 1931"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8201',
            'Sejarah Awal Belize sampai Tahun 1502',
            NULL,
            '972.8201 Sejarah Awal Belize sampai Tahun 1502',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8201 Sejarah Awal Belize sampai Tahun 1502"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8202',
            'Sejarah Belize Periode Penjajahan Spanyol Tahun 1502 - 1638',
            NULL,
            '972.8202 Sejarah Belize Periode Penjajahan Spanyol Tahun 1502 - 1638',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8202 Sejarah Belize Periode Penjajahan Spanyol Tahun 1502 - 1638"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8203',
            'Sejarah Belize Periode Tahun 1638 - 1862',
            NULL,
            '972.8203 Sejarah Belize Periode Tahun 1638 - 1862',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Belize abad 17 sampai 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.8203 Sejarah Belize Periode Tahun 1638 - 1862"}]'::jsonb,
            8,
            'Sejarah Belize abad 17 sampai 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8204',
            'Sejarah Belize Periode Koloni Inggris Tahun 1862 - 1981',
            NULL,
            '972.8204 Sejarah Belize Periode Koloni Inggris Tahun 1862 - 1981',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.8204 Sejarah Belize Periode Koloni Inggris Tahun 1862 - 1981"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8205',
            'Sejarah Belize mulai Tahun 1981',
            NULL,
            '972.8205 Sejarah Belize mulai Tahun 1981',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Belize periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.8205 Sejarah Belize mulai Tahun 1981"}]'::jsonb,
            9,
            'Sejarah Belize periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8301',
            'Sejarah Awal Honduras sampai Tahun 1502',
            NULL,
            '972.8301 Sejarah Awal Honduras sampai Tahun 1502',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.8301 Sejarah Awal Honduras sampai Tahun 1502"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8302',
            'Sejarah Honduras Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1542',
            NULL,
            '972.8302 Sejarah Honduras Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1542',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.8302 Sejarah Honduras Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1542"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8303',
            'Sejarah Honduras Periode Penjajahan Spanyol Tahun 1542 - 1821',
            NULL,
            '972.8303 Sejarah Honduras Periode Penjajahan Spanyol Tahun 1542 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Honduras abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.8303 Sejarah Honduras Periode Penjajahan Spanyol Tahun 1542 - 1821"}]'::jsonb,
            9,
            'Sejarah Honduras abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8304',
            'Sejarah Honduras Tahun 1821 - 1838',
            NULL,
            '972.8304 Sejarah Honduras Tahun 1821 - 1838',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Honduras periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1838 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.8304 Sejarah Honduras Tahun 1821 - 1838"}]'::jsonb,
            9,
            'Sejarah Honduras periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1838 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8401',
            'Sejarah Awal El Salvador sampai Tahun 1524',
            NULL,
            '972.8401 Sejarah Awal El Salvador sampai Tahun 1524',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8401 Sejarah Awal El Salvador sampai Tahun 1524"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8402',
            'Sejarah El Salvador Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1524 - 1542',
            NULL,
            '972.8402 Sejarah El Salvador Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1524 - 1542',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8402 Sejarah El Salvador Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1524 - 1542"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8403',
            'Sejarah El Salvador Periode Penjajahan Spanyol Tahun 1542 - 1821',
            NULL,
            '972.8403 Sejarah El Salvador Periode Penjajahan Spanyol Tahun 1542 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah El Salvador abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8403 Sejarah El Salvador Periode Penjajahan Spanyol Tahun 1542 - 1821"}]'::jsonb,
            10,
            'Sejarah El Salvador abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8404',
            'Sejarah El Salvador Tahun 1821 - 1859',
            NULL,
            '972.8404 Sejarah El Salvador Tahun 1821 - 1859',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah El Salvador abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah El Salvador periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1839."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8404 Sejarah El Salvador Tahun 1821 - 1859"}]'::jsonb,
            10,
            'Sejarah El Salvador abad 19 masuk ke kelas ini.
Begitu juga sejarah El Salvador periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1839.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8405',
            'Sejarah El Salvador Tahun 1859 - 1994',
            NULL,
            '972.8405 Sejarah El Salvador Tahun 1859 - 1994',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah El Salvador abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8405 Sejarah El Salvador Tahun 1859 - 1994"}]'::jsonb,
            10,
            'Sejarah El Salvador abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8501',
            'Sejarah Awal Nikaragua sampai Tahun 1502',
            NULL,
            '972.8501 Sejarah Awal Nikaragua sampai Tahun 1502',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8501 Sejarah Awal Nikaragua sampai Tahun 1502"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8502',
            'Sejarah Nikaragua Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1527',
            NULL,
            '972.8502 Sejarah Nikaragua Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1527',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8502 Sejarah Nikaragua Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1527"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8503',
            'Sejarah Nikaragua Periode Penjajahan Spanyol Tahun 1527 - 1821',
            NULL,
            '972.8503 Sejarah Nikaragua Periode Penjajahan Spanyol Tahun 1527 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Nikaragua abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8503 Sejarah Nikaragua Periode Penjajahan Spanyol Tahun 1527 - 1821"}]'::jsonb,
            10,
            'Sejarah Nikaragua abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8504',
            'Sejarah Nikaragua Tahun 1821 - 1893',
            NULL,
            '972.8504 Sejarah Nikaragua Tahun 1821 - 1893',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Nikaragua abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Nikaragua periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1838."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.8504 Sejarah Nikaragua Tahun 1821 - 1893"}]'::jsonb,
            10,
            'Sejarah Nikaragua abad 19 masuk ke kelas ini.
Begitu juga sejarah Nikaragua periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1838.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8505',
            'Sejarah Nikaragua Tahun 1893 - 1990',
            NULL,
            '972.8505 Sejarah Nikaragua Tahun 1893 - 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Nikaragua periode intervensi Amerika Serikat tahun 1909 - 1933 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Nikaragua abad 20."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.8505 Sejarah Nikaragua Tahun 1893 - 1990"}]'::jsonb,
            11,
            'Sejarah Nikaragua periode intervensi Amerika Serikat tahun 1909 - 1933 masuk ke kelas ini.
Begitu juga sejarah Nikaragua abad 20.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8601',
            'Sejarah Awal Kosta Rika sampai Tahun 1502',
            NULL,
            '972.8601 Sejarah Awal Kosta Rika sampai Tahun 1502',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.8601 Sejarah Awal Kosta Rika sampai Tahun 1502"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8602'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8602',
            'Sejarah Kosta Rika Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1560',
            NULL,
            '972.8602 Sejarah Kosta Rika Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1560',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.8602 Sejarah Kosta Rika Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1502 - 1560"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8603'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8603',
            'Sejarah Kosta Rika Periode Penjajahan Spanyol Tahun 1560 - 1821',
            NULL,
            '972.8603 Sejarah Kosta Rika Periode Penjajahan Spanyol Tahun 1560 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah El Salvador abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.8603 Sejarah Kosta Rika Periode Penjajahan Spanyol Tahun 1560 - 1821"}]'::jsonb,
            11,
            'Sejarah El Salvador abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8604',
            'Sejarah Kosta Rika Tahun 1821 - 1948',
            NULL,
            '972.8604 Sejarah Kosta Rika Tahun 1821 - 1948',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Kosta Rika periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1838 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.8604 Sejarah Kosta Rika Tahun 1821 - 1948"}]'::jsonb,
            11,
            'Sejarah Kosta Rika periode sebagai bagian dari United Provinces of Central America tahun 1823 - 1838 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8605'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8605',
            'Sejarah Kosta Rika Tahun 1948 - 1986',
            NULL,
            '972.8605 Sejarah Kosta Rika Tahun 1948 - 1986',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Kosta Rika abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.8605 Sejarah Kosta Rika Tahun 1948 - 1986"}]'::jsonb,
            11,
            'Sejarah Kosta Rika abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8702',
            'Sejarah Panama Periode Penjajahan Spanyol Tahun 1514 - 1821',
            NULL,
            '972.8702 Sejarah Panama Periode Penjajahan Spanyol Tahun 1514 - 1821',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Panama periode bagian dari Viceroyalty of New Granada tahun 1739 - 1810 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.8702 Sejarah Panama Periode Penjajahan Spanyol Tahun 1514 - 1821"}]'::jsonb,
            12,
            'Sejarah Panama periode bagian dari Viceroyalty of New Granada tahun 1739 - 1810 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8703',
            'Sejarah Panama sebagai Bagian dari Kolombia Tahun 1821 - 1903',
            NULL,
            '972.8703 Sejarah Panama sebagai Bagian dari Kolombia Tahun 1821 - 1903',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.8703 Sejarah Panama sebagai Bagian dari Kolombia Tahun 1821 - 1903"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.8705'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.8705',
            'Sejarah Panama Tahun 1903 - 1999',
            NULL,
            '972.8705 Sejarah Panama Tahun 1903 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.8705 Sejarah Panama Tahun 1903 - 1999"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9053',
            'Sejarah Hindia Barat dan Bermuda mulai Tahun 2000',
            NULL,
            '972.9053 Sejarah Hindia Barat dan Bermuda mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.905' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Antilles dan sejarah Karibia mulai tahun 2000 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Hindia Barat dan Bermuda periode sekarang."},{"type":"note","text":"Begitu juga sejarah Antilles dan sejarah Karibia periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9053 Sejarah Hindia Barat dan Bermuda mulai Tahun 2000"}]'::jsonb,
            13,
            'Sejarah Antilles dan sejarah Karibia mulai tahun 2000 masuk ke kelas ini.
Begitu juga sejarah Hindia Barat dan Bermuda periode sekarang.
Begitu juga sejarah Antilles dan sejarah Karibia periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9101',
            'Sejarah Awal Kuba sampai Tahun 1492',
            NULL,
            '972.9101 Sejarah Awal Kuba sampai Tahun 1492',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9101 Sejarah Awal Kuba sampai Tahun 1492"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9102',
            'Sejarah Kuba Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1492 - 1514',
            NULL,
            '972.9102 Sejarah Kuba Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1492 - 1514',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9102 Sejarah Kuba Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1492 - 1514"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9103',
            'Sejarah Kuba Tahun 1514 - 1763',
            NULL,
            '972.9103 Sejarah Kuba Tahun 1514 - 1763',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Kuba abad 18 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9103 Sejarah Kuba Tahun 1514 - 1763"}]'::jsonb,
            13,
            'Sejarah Kuba abad 18 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9104',
            'Sejarah Kuba Tahun 1763 - 1810',
            NULL,
            '972.9104 Sejarah Kuba Tahun 1763 - 1810',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9104 Sejarah Kuba Tahun 1763 - 1810"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9105',
            'Sejarah Kuba Tahun 1810 - 1899',
            NULL,
            '972.9105 Sejarah Kuba Tahun 1810 - 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9105 Sejarah Kuba Tahun 1810 - 1899"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9106'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9106',
            'Sejarah Kuba Periode Republik mulai Tahun 1899',
            NULL,
            '972.9106 Sejarah Kuba Periode Republik mulai Tahun 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":13,"raw_title":"972.9106 Sejarah Kuba Periode Republik mulai Tahun 1899"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9107'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9107',
            'Sejarah Kuba mulai Tahun 2008',
            NULL,
            '972.9107 Sejarah Kuba mulai Tahun 2008',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Kuba periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9107 Sejarah Kuba mulai Tahun 2008"}]'::jsonb,
            14,
            'Sejarah Kuba periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9201',
            'Sejarah Awal Jamaika sampai Tahun 1492',
            NULL,
            '972.9201 Sejarah Awal Jamaika sampai Tahun 1492',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9201 Sejarah Awal Jamaika sampai Tahun 1492"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9202',
            'Sejarah Jamaika Tahun 1494 - 1607',
            NULL,
            '972.9202 Sejarah Jamaika Tahun 1494 - 1607',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9202 Sejarah Jamaika Tahun 1494 - 1607"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9203',
            'Sejarah Jamaika Tahun 1607 - 1832',
            NULL,
            '972.9203 Sejarah Jamaika Tahun 1607 - 1832',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9203 Sejarah Jamaika Tahun 1607 - 1832"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9204',
            'Sejarah Jamaika Tahun 1832 - 1904',
            NULL,
            '972.9204 Sejarah Jamaika Tahun 1832 - 1904',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Jamaika abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9204 Sejarah Jamaika Tahun 1832 - 1904"}]'::jsonb,
            14,
            'Sejarah Jamaika abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9205',
            'Sejarah Jamaika Tahun 1904 - 1962',
            NULL,
            '972.9205 Sejarah Jamaika Tahun 1904 - 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Jamaika abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9205 Sejarah Jamaika Tahun 1904 - 1962"}]'::jsonb,
            14,
            'Sejarah Jamaika abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9206'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9206',
            'Sejarah Jamaika mulai Tahun 1962',
            NULL,
            '972.9206 Sejarah Jamaika mulai Tahun 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Jamaika periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9206 Sejarah Jamaika mulai Tahun 1962"}]'::jsonb,
            14,
            'Sejarah Jamaika periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9301',
            'Sejarah Awal Republik Dominika sampai Tahun 1492',
            NULL,
            '972.9301 Sejarah Awal Republik Dominika sampai Tahun 1492',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":14,"raw_title":"972.9301 Sejarah Awal Republik Dominika sampai Tahun 1492"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9302',
            'Sejarah Republik Dominika Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1492 - 1608',
            NULL,
            '972.9302 Sejarah Republik Dominika Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1492 - 1608',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9302 Sejarah Republik Dominika Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1492 - 1608"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9303',
            'Sejarah Republik Dominika Tahun 1608 - 1801',
            NULL,
            '972.9303 Sejarah Republik Dominika Tahun 1608 - 1801',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9303 Sejarah Republik Dominika Tahun 1608 - 1801"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9304',
            'Sejarah Republik Dominika Tahun 1801 - 1902',
            NULL,
            '972.9304 Sejarah Republik Dominika Tahun 1801 - 1902',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9304 Sejarah Republik Dominika Tahun 1801 - 1902"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9305',
            'Sejarah Republik Dominika mulai Tahun 1902',
            NULL,
            '972.9305 Sejarah Republik Dominika mulai Tahun 1902',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9305 Sejarah Republik Dominika mulai Tahun 1902"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9401',
            'Sejarah Awal Haiti sampai Tahun 1492',
            NULL,
            '972.9401 Sejarah Awal Haiti sampai Tahun 1492',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9401 Sejarah Awal Haiti sampai Tahun 1492"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9402',
            'Sejarah Haiti Periode Penjajahan Spanyol Tahun 1492 - 1625',
            NULL,
            '972.9402 Sejarah Haiti Periode Penjajahan Spanyol Tahun 1492 - 1625',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9402 Sejarah Haiti Periode Penjajahan Spanyol Tahun 1492 - 1625"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9403',
            'Sejarah Haiti Periode Koloni Prancis Tahun 1625 - 1804',
            NULL,
            '972.9403 Sejarah Haiti Periode Koloni Prancis Tahun 1625 - 1804',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9403 Sejarah Haiti Periode Koloni Prancis Tahun 1625 - 1804"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9404',
            'Sejarah Haiti Tahun 1804 - 1915',
            NULL,
            '972.9404 Sejarah Haiti Tahun 1804 - 1915',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9404 Sejarah Haiti Tahun 1804 - 1915"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9405',
            'Sejarah Haiti Periode Okupasi Amerika Tahun 1915 - 1934',
            NULL,
            '972.9405 Sejarah Haiti Periode Okupasi Amerika Tahun 1915 - 1934',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9405 Sejarah Haiti Periode Okupasi Amerika Tahun 1915 - 1934"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9406'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9406',
            'Sejarah Haiti Tahun 1934 - 1957',
            NULL,
            '972.9406 Sejarah Haiti Tahun 1934 - 1957',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Haiti abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9406 Sejarah Haiti Tahun 1934 - 1957"}]'::jsonb,
            15,
            'Sejarah Haiti abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9407'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9407',
            'Sejarah Haiti mulai Tahun 1957',
            NULL,
            '972.9407 Sejarah Haiti mulai Tahun 1957',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Haiti periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.9407 Sejarah Haiti mulai Tahun 1957"}]'::jsonb,
            15,
            'Sejarah Haiti periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9501',
            'Sejarah Awal Puerto Riko sampai Tahun 1493',
            NULL,
            '972.9501 Sejarah Awal Puerto Riko sampai Tahun 1493',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.9501 Sejarah Awal Puerto Riko sampai Tahun 1493"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9502',
            'Sejarah Puerto Riko Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1493 - 1602',
            NULL,
            '972.9502 Sejarah Puerto Riko Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1493 - 1602',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.9502 Sejarah Puerto Riko Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1493 - 1602"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9503',
            'Sejarah Puerto Riko Tahun 1602 - 1804',
            NULL,
            '972.9503 Sejarah Puerto Riko Tahun 1602 - 1804',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.9503 Sejarah Puerto Riko Tahun 1602 - 1804"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9504',
            'Sejarah Puerto Riko Tahun 1804 - 1899',
            NULL,
            '972.9504 Sejarah Puerto Riko Tahun 1804 - 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.9504 Sejarah Puerto Riko Tahun 1804 - 1899"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9505',
            'Sejarah Puerto Riko mulai Tahun 1900',
            NULL,
            '972.9505 Sejarah Puerto Riko mulai Tahun 1900',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Puerto Riko abad 20, sejarah Puerto Riko periode Persemakmuran mulai tahun 1952 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Puerto Riko periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":16,"raw_title":"972.9505 Sejarah Puerto Riko mulai Tahun 1900"}]'::jsonb,
            16,
            'Sejarah Puerto Riko abad 20, sejarah Puerto Riko periode Persemakmuran mulai tahun 1952 masuk ke kelas ini.
Begitu juga sejarah Puerto Riko periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9841',
            'Dominika',
            NULL,
            '972.9841 Dominika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.9841 Dominika"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9843',
            'Saint Lucia, Sejarah Saint Lucia',
            NULL,
            '972.9843 Saint Lucia, Sejarah Saint Lucia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.9843 Saint Lucia, Sejarah Saint Lucia"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9844',
            'Saint Vincent, Sejarah Saint Vincent',
            NULL,
            '972.9844 Saint Vincent, Sejarah Saint Vincent',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.9844 Saint Vincent, Sejarah Saint Vincent"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.9845'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.9845',
            'Grenada dan Carriacou, sejarah Grenada dan Carriacou',
            NULL,
            '972.9845 Grenada dan Carriacou, sejarah Grenada dan Carriacou',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.9845 Grenada dan Carriacou, sejarah Grenada dan Carriacou"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.81016'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.81016',
            'Periode Maya Tahun 300 - 900',
            NULL,
            '972.81016 Periode Maya Tahun 300 - 900',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8101' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah perabadan bangsa Maya masuk ke kelas ini."},{"type":"note","text":"karya komprehensif tentang Sejarah Maya di Amerika Tengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":7,"raw_title":"972.81016 Periode Maya Tahun 300 - 900"}]'::jsonb,
            7,
            'Sejarah perabadan bangsa Maya masuk ke kelas ini.
karya komprehensif tentang Sejarah Maya di Amerika Tengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.81052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.81052',
            'Sejarah Guatemala Tahun 1931 - 1986',
            NULL,
            '972.81052 Sejarah Guatemala Tahun 1931 - 1986',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8105' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Guatemala abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Perang Saudara Guatemala tahun 1960 - 1996."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.81052 Sejarah Guatemala Tahun 1931 - 1986"}]'::jsonb,
            8,
            'Sejarah Guatemala abad 20 masuk ke kelas ini.
Begitu juga Perang Saudara Guatemala tahun 1960 - 1996.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.81053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.81053',
            'Sejarah Guatemala mulai Tahun 1986',
            NULL,
            '972.81053 Sejarah Guatemala mulai Tahun 1986',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8105' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Guatemala periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":8,"raw_title":"972.81053 Sejarah Guatemala mulai Tahun 1986"}]'::jsonb,
            8,
            'Sejarah Guatemala periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.83051'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.83051',
            'Sejarah Honduras Tahun 1838 - 1924',
            NULL,
            '972.83051 Sejarah Honduras Tahun 1838 - 1924',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Honduras abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.83051 Sejarah Honduras Tahun 1838 - 1924"}]'::jsonb,
            9,
            'Sejarah Honduras abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.83052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.83052',
            'Sejarah Honduras Tahun 1924 - 1978',
            NULL,
            '972.83052 Sejarah Honduras Tahun 1924 - 1978',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Honduras abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.83052 Sejarah Honduras Tahun 1924 - 1978"}]'::jsonb,
            9,
            'Sejarah Honduras abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.83053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.83053',
            'Sejarah Honduras mulai Tahun 1978',
            NULL,
            '972.83053 Sejarah Honduras mulai Tahun 1978',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Honduras periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":9,"raw_title":"972.83053 Sejarah Honduras mulai Tahun 1978"}]'::jsonb,
            9,
            'Sejarah Honduras periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.84054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.84054',
            'Sejarah El Salvador mulai Tahun 1994',
            NULL,
            '972.84054 Sejarah El Salvador mulai Tahun 1994',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8405' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah El Salvador periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":10,"raw_title":"972.84054 Sejarah El Salvador mulai Tahun 1994"}]'::jsonb,
            10,
            'Sejarah El Salvador periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.85054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.85054',
            'Sejarah Nikaragua mulai Tahun 1990',
            NULL,
            '972.85054 Sejarah Nikaragua mulai Tahun 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8505' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Nikaragua periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.85054 Sejarah Nikaragua mulai Tahun 1990"}]'::jsonb,
            11,
            'Sejarah Nikaragua periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.86052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.86052',
            'Sejarah Kosta Rika mulai Tahun 1986',
            NULL,
            '972.86052 Sejarah Kosta Rika mulai Tahun 1986',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8605' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Kosta Rika periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":11,"raw_title":"972.86052 Sejarah Kosta Rika mulai Tahun 1986"}]'::jsonb,
            11,
            'Sejarah Kosta Rika periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.87011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.87011',
            'Sejarah Awal Panama sampai Tahun 1501',
            NULL,
            '972.87011 Sejarah Awal Panama sampai Tahun 1501',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.87011 Sejarah Awal Panama sampai Tahun 1501"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.87012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.87012',
            'Sejarah Panama Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1501 - 1514',
            NULL,
            '972.87012 Sejarah Panama Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1501 - 1514',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.87012 Sejarah Panama Periode Penjelajahan dan Eksplorasi Spanyol Tahun 1501 - 1514"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.87054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.87054',
            'Sejarah Panama mulai Tahun 1999',
            NULL,
            '972.87054 Sejarah Panama mulai Tahun 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.8705' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Panama periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":12,"raw_title":"972.87054 Sejarah Panama mulai Tahun 1999"}]'::jsonb,
            12,
            'Sejarah Panama periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.91055'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.91055',
            'Sejarah Republik Dominika mulai Tahun 2000',
            NULL,
            '972.91055 Sejarah Republik Dominika mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.9105' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Republik Dominika periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":15,"raw_title":"972.91055 Sejarah Republik Dominika mulai Tahun 2000"}]'::jsonb,
            15,
            'Sejarah Republik Dominika periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.98301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.98301',
            'Sejarah Awal Trinidad dan Tobago sampai Tahun 1498',
            NULL,
            '972.98301 Sejarah Awal Trinidad dan Tobago sampai Tahun 1498',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.98301 Sejarah Awal Trinidad dan Tobago sampai Tahun 1498"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.98302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.98302',
            'Sejarah Trinidad dan Tobago Periode Penjajahan Spanyol Tahun 1498 - 1797',
            NULL,
            '972.98302 Sejarah Trinidad dan Tobago Periode Penjajahan Spanyol Tahun 1498 - 1797',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.98302 Sejarah Trinidad dan Tobago Periode Penjajahan Spanyol Tahun 1498 - 1797"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.98303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.98303',
            'Sejarah Trinidad dan Tobago Periode Penjajahan Inggris Tahun 1797 - 1962',
            NULL,
            '972.98303 Sejarah Trinidad dan Tobago Periode Penjajahan Inggris Tahun 1797 - 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Trinidad dan Tobago abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.98303 Sejarah Trinidad dan Tobago Periode Penjajahan Inggris Tahun 1797 - 1962"}]'::jsonb,
            17,
            'Sejarah Trinidad dan Tobago abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972.98304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972.98304',
            'Sejarah Trinidad dan Tobago mulai Tahun 1962',
            NULL,
            '972.98304 Sejarah Trinidad dan Tobago mulai Tahun 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '972.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Trinidad dan Tobago periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":17,"raw_title":"972.98304 Sejarah Trinidad dan Tobago mulai Tahun 1962"}]'::jsonb,
            17,
            'Sejarah Trinidad dan Tobago periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '973.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '973.62',
            'Perang Meksiko Tahun 1845 - 1848',
            NULL,
            '973.62 Perang Meksiko Tahun 1845 - 1848',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '973.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":18,"raw_title":"973.62 Perang Meksiko Tahun 1845 - 1848"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '973.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '973.89',
            'Perang Spanyol-Amerika Tahun 1908',
            NULL,
            '973.89 Perang Spanyol-Amerika Tahun 1908',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '973.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":19,"raw_title":"973.89 Perang Spanyol-Amerika Tahun 1908"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '973.313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '973.313',
            'Deklarasi Kemerdekaan Amerika Serikat Tahun 1776',
            NULL,
            '973.313 Deklarasi Kemerdekaan Amerika Serikat Tahun 1776',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '973.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":18,"raw_title":"973.313 Deklarasi Kemerdekaan Amerika Serikat Tahun 1776"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '973.318'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '973.318',
            'Periode Konfederasi Amerika Serikat Tahun 1783 - 1789',
            NULL,
            '973.318 Periode Konfederasi Amerika Serikat Tahun 1783 - 1789',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '973.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":18,"raw_title":"973.318 Periode Konfederasi Amerika Serikat Tahun 1783 - 1789"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '973.3115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '973.3115',
            'Peristiwa Teh Boston Tahun 1773',
            NULL,
            '973.3115 Peristiwa Teh Boston Tahun 1773',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '973.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":18,"raw_title":"973.3115 Peristiwa Teh Boston Tahun 1773"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.061'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.061',
            'Periode Republik LIberal Cile Tahun 1861 - 1891',
            NULL,
            '983.061 Periode Republik LIberal Cile Tahun 1861 - 1891',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.061 Periode Republik LIberal Cile Tahun 1861 - 1891"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.062'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.062',
            'Revolusi Cile Tahun 1891',
            NULL,
            '983.062 Revolusi Cile Tahun 1891',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"983.062 Revolusi Cile Tahun 1891"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.063'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.063',
            'Periode Republik Parlemen Cile Tahun 1891 - 1925',
            NULL,
            '983.063 Periode Republik Parlemen Cile Tahun 1891 - 1925',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"983.063 Periode Republik Parlemen Cile Tahun 1891 - 1925"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.064'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.064',
            'Sejarah Cile Tahun 1925 - 1973',
            NULL,
            '983.064 Sejarah Cile Tahun 1925 - 1973',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Begitu juga sejarah Cile abad 20."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"983.064 Sejarah Cile Tahun 1925 - 1973"}]'::jsonb,
            5,
            'Begitu juga sejarah Cile abad 20.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.065',
            'Sejarah Cile Periode Pemeritahan Militer Tahun 1973 - 1990',
            NULL,
            '983.065 Sejarah Cile Periode Pemeritahan Militer Tahun 1973 - 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"983.065 Sejarah Cile Periode Pemeritahan Militer Tahun 1973 - 1990"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.066'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.066',
            'Sejarah Cile mulai Tahun 1990',
            NULL,
            '983.066 Sejarah Cile mulai Tahun 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Cile periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"983.066 Sejarah Cile mulai Tahun 1990"}]'::jsonb,
            5,
            'Sejarah Cile periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.0616'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.0616',
            'Perang Pasifik Amerika Selatan Tahun 1879 - 1883',
            NULL,
            '983.0616 Perang Pasifik Amerika Selatan Tahun 1879 - 1883',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983.061' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.0616 Perang Pasifik Amerika Selatan Tahun 1879 - 1883"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984.054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984.054',
            'Sejarah Bolivia mulai Tahun 1997',
            NULL,
            '984.054 Sejarah Bolivia mulai Tahun 1997',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '984.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Bolivia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"984.054 Sejarah Bolivia mulai Tahun 1997"}]'::jsonb,
            6,
            'Sejarah Bolivia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.019',
            'Periode Kerajaan Inca Tahun 1438 - 1519',
            NULL,
            '985.019 Periode Kerajaan Inca Tahun 1438 - 1519',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah perabadan bangsa Inca, sejarah perabadan bangsa Inka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985.019 Periode Kerajaan Inca Tahun 1438 - 1519"}]'::jsonb,
            6,
            'Sejarah perabadan bangsa Inca, sejarah perabadan bangsa Inka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.064'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.064',
            'Sejarah Peru mulai Tahun 1980',
            NULL,
            '985.064 Sejarah Peru mulai Tahun 1980',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Peru periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"985.064 Sejarah Peru mulai Tahun 1980"}]'::jsonb,
            7,
            'Sejarah Peru periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.101',
            'Sejarah Awal Kolombia sampai Tahun 1550',
            NULL,
            '986.101 Sejarah Awal Kolombia sampai Tahun 1550',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Kolombia abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986.101 Sejarah Awal Kolombia sampai Tahun 1550"}]'::jsonb,
            7,
            'Sejarah Kolombia abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.102',
            'Sejarah Kolombia Periode Kolonial Tahun 1550 - 1810',
            NULL,
            '986.102 Sejarah Kolombia Periode Kolonial Tahun 1550 - 1810',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Kolombia periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986.102 Sejarah Kolombia Periode Kolonial Tahun 1550 - 1810"}]'::jsonb,
            7,
            'Sejarah Kolombia periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.103',
            'Sejarah Perjuangan Kemerdekaan Kolombia Tahun 1810 - 1819',
            NULL,
            '986.103 Sejarah Perjuangan Kemerdekaan Kolombia Tahun 1810 - 1819',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986.103 Sejarah Perjuangan Kemerdekaan Kolombia Tahun 1810 - 1819"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.104',
            'Periode Kolombia Raya Tahun 1819 - 1832',
            NULL,
            '986.104 Periode Kolombia Raya Tahun 1819 - 1832',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986.104 Periode Kolombia Raya Tahun 1819 - 1832"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.105',
            'Sejarah Kolombia Tahun 1832 - 1863',
            NULL,
            '986.105 Sejarah Kolombia Tahun 1832 - 1863',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Kolombia abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Kolombia periode Republik Granada Baru tahun 1832 - 1858, periode Konfederasi Granada tahun 1858 - 1863."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986.105 Sejarah Kolombia Tahun 1832 - 1863"}]'::jsonb,
            7,
            'Sejarah Kolombia abad 19 masuk ke kelas ini.
Begitu juga sejarah Kolombia periode Republik Granada Baru tahun 1832 - 1858, periode Konfederasi Granada tahun 1858 - 1863.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.601',
            'Sejarah Awal Ekuador sampai Tahun 1562',
            NULL,
            '986.601 Sejarah Awal Ekuador sampai Tahun 1562',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Ekuador abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.601 Sejarah Awal Ekuador sampai Tahun 1562"}]'::jsonb,
            8,
            'Sejarah Ekuador abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.602'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.602',
            'Sejarah Ekuador Periode Kolonial Tahun 1562 - 1810',
            NULL,
            '986.602 Sejarah Ekuador Periode Kolonial Tahun 1562 - 1810',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Ekuador periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.602 Sejarah Ekuador Periode Kolonial Tahun 1562 - 1810"}]'::jsonb,
            8,
            'Sejarah Ekuador periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.603'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.603',
            'Sejarah Perjuangan Kemerdekaan Ekuador Tahun 1810 - 1822',
            NULL,
            '986.603 Sejarah Perjuangan Kemerdekaan Ekuador Tahun 1810 - 1822',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.603 Sejarah Perjuangan Kemerdekaan Ekuador Tahun 1810 - 1822"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.604',
            'Sejarah Ekuador sebagai Bagian dari Kolombia Raya Tahun 1822 - 1830',
            NULL,
            '986.604 Sejarah Ekuador sebagai Bagian dari Kolombia Raya Tahun 1822 - 1830',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Quito Presidency masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.604 Sejarah Ekuador sebagai Bagian dari Kolombia Raya Tahun 1822 - 1830"}]'::jsonb,
            8,
            'Quito Presidency masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.605'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.605',
            'Sejarah Ekuador Tahun 1830 - 1859',
            NULL,
            '986.605 Sejarah Ekuador Tahun 1830 - 1859',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Ekuador abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga periode pembentukan Republik Ekuador."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.605 Sejarah Ekuador Tahun 1830 - 1859"}]'::jsonb,
            8,
            'Sejarah Ekuador abad 19 masuk ke kelas ini.
Begitu juga periode pembentukan Republik Ekuador.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.606'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.606',
            'Sejarah Ekuador Tahun 1860 - 1895',
            NULL,
            '986.606 Sejarah Ekuador Tahun 1860 - 1895',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"986.606 Sejarah Ekuador Tahun 1860 - 1895"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.607'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.607',
            'Sejarah Ekuador Tahun 1895 - 2000',
            NULL,
            '986.607 Sejarah Ekuador Tahun 1895 - 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Ekuador abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"986.607 Sejarah Ekuador Tahun 1895 - 2000"}]'::jsonb,
            9,
            'Sejarah Ekuador abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.1061'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.1061',
            'Periode Negara Kolombia Serikat Tahun 1863 - 1886',
            NULL,
            '986.1061 Periode Negara Kolombia Serikat Tahun 1863 - 1886',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.1061 Periode Negara Kolombia Serikat Tahun 1863 - 1886"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.1062'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.1062',
            'Periode Republik Kolombia mulai Tahun 1886',
            NULL,
            '986.1062 Periode Republik Kolombia mulai Tahun 1886',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.1062 Periode Republik Kolombia mulai Tahun 1886"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.1063'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.1063',
            'Sejarah Kolombia Tahun 1930 - 1991',
            NULL,
            '986.1063 Sejarah Kolombia Tahun 1930 - 1991',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Kolombia abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga periode dominasi liberal tahun 1930 - 1946, periode Fron Nasional tahun 1958 - 1974."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.1063 Sejarah Kolombia Tahun 1930 - 1991"}]'::jsonb,
            8,
            'Sejarah Kolombia abad 20 masuk ke kelas ini.
Begitu juga periode dominasi liberal tahun 1930 - 1946, periode Fron Nasional tahun 1958 - 1974.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.6075'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.6075',
            'Sejarah Ekuador mulai Tahun 2000',
            NULL,
            '986.6075 Sejarah Ekuador mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Ekuador periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"986.6075 Sejarah Ekuador mulai Tahun 2000"}]'::jsonb,
            9,
            'Sejarah Ekuador periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.10635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.10635',
            'Sejarah Kolombia mulai Tahun 1991',
            NULL,
            '986.10635 Sejarah Kolombia mulai Tahun 1991',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986.1063' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Kolombia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.10635 Sejarah Kolombia mulai Tahun 1991"}]'::jsonb,
            8,
            'Sejarah Kolombia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [971.91 … 986.10635] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
