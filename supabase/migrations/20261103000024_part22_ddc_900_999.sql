-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [951.036 … 959.814] (Bagian 22 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.036'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.036',
            'Revolusi Cina Tiongkok Tahun 1911 - 1912',
            NULL,
            '951.036 Revolusi Cina Tiongkok Tahun 1911 - 1912',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":3,"raw_title":"951.036 Revolusi Cina Tiongkok Tahun 1911 - 1912"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.042',
            'Periode Pemerintahan Nasionalis Tahun 1927 - 1949',
            NULL,
            '951.042 Periode Pemerintahan Nasionalis Tahun 1927 - 1949',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"konflik Cina-Jepang tahun 1937 - 1941 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":4,"raw_title":"951.042 Periode Pemerintahan Nasionalis Tahun 1927 - 1949"}]'::jsonb,
            4,
            'konflik Cina-Jepang tahun 1937 - 1941 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.73',
            'Periode Republik Rakyat Mongolia',
            NULL,
            '951.73 Periode Republik Rakyat Mongolia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":4,"raw_title":"951.73 Periode Republik Rakyat Mongolia"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.93',
            'Korea Utara, Republik Rakyat Demokratik Korea',
            NULL,
            '951.93 Korea Utara, Republik Rakyat Demokratik Korea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Korea Utara periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.93 Korea Utara, Republik Rakyat Demokratik Korea"}]'::jsonb,
            5,
            'sejarah Korea Utara periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.95',
            'Korea Selatan, Republik Korea',
            NULL,
            '951.95 Korea Selatan, Republik Korea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Korea Selatan periode sekarang masuk ke kelas ini"},{"type":"note","text":"Jepang"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.95 Korea Selatan, Republik Korea"}]'::jsonb,
            5,
            'sejarah Korea Selatan periode sekarang masuk ke kelas ini
Jepang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.249'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.249',
            'Taiwan, Formosa, Sejarah Taiwan, Sejarah Formosa',
            NULL,
            '951.249 Taiwan, Formosa, Sejarah Taiwan, Sejarah Formosa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":4,"raw_title":"951.249 Taiwan, Formosa, Sejarah Taiwan, Sejarah Formosa"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.275',
            'Kanton, Sejarah Kanton',
            NULL,
            '951.275 Kanton, Sejarah Kanton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":4,"raw_title":"951.275 Kanton, Sejarah Kanton"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.516'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.516',
            'Xianjiang Uighur, Sejarah Xianjiang Uighur',
            NULL,
            '951.516 Xianjiang Uighur, Sejarah Xianjiang Uighur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":4,"raw_title":"951.516 Xianjiang Uighur, Sejarah Xianjiang Uighur"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.901',
            'Sejarah Awal Korea sampai Tahun 1392',
            NULL,
            '951.901 Sejarah Awal Korea sampai Tahun 1392',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.901 Sejarah Awal Korea sampai Tahun 1392"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.902',
            'Sejarah Korea Periode Dinasti Yi Tahun 1392 - 1910',
            NULL,
            '951.902 Sejarah Korea Periode Dinasti Yi Tahun 1392 - 1910',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.902 Sejarah Korea Periode Dinasti Yi Tahun 1392 - 1910"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.903',
            'Sejarah Korea Periode Penjajahan Jepang Tahun 1910 - 1945',
            NULL,
            '951.903 Sejarah Korea Periode Penjajahan Jepang Tahun 1910 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.903 Sejarah Korea Periode Penjajahan Jepang Tahun 1910 - 1945"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.904',
            'Sejarah Korea Tahun 1945 - 1999',
            NULL,
            '951.904 Sejarah Korea Tahun 1945 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Korea abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.904 Sejarah Korea Tahun 1945 - 1999"}]'::jsonb,
            5,
            'sejarah Korea abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.905',
            'Sejarah Korea mulai Tahun 2000',
            NULL,
            '951.905 Sejarah Korea mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Korea periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.905 Sejarah Korea mulai Tahun 2000"}]'::jsonb,
            5,
            'sejarah Korea periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951.9042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951.9042',
            'Perang Korea Tahun 1950 - 1953',
            NULL,
            '951.9042 Perang Korea Tahun 1950 - 1953',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '951.904' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":5,"raw_title":"951.9042 Perang Korea Tahun 1950 - 1953"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.021',
            'Sejarah Jepang Periode Kamakura Tahun 1185 - 1334',
            NULL,
            '952.021 Sejarah Jepang Periode Kamakura Tahun 1185 - 1334',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952.021 Sejarah Jepang Periode Kamakura Tahun 1185 - 1334"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.022',
            'Sejarah Jepang Periode Namboku Tahun 1334 - 1392',
            NULL,
            '952.022 Sejarah Jepang Periode Namboku Tahun 1334 - 1392',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Jepang abad 14 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952.022 Sejarah Jepang Periode Namboku Tahun 1334 - 1392"}]'::jsonb,
            6,
            'sejarah Jepang abad 14 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.023',
            'Sejarah Jepang Periode Muromachi Tahun 1392 - 1573',
            NULL,
            '952.023 Sejarah Jepang Periode Muromachi Tahun 1392 - 1573',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Jepang abad 15 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952.023 Sejarah Jepang Periode Muromachi Tahun 1392 - 1573"}]'::jsonb,
            6,
            'sejarah Jepang abad 15 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.024',
            'Sejarah Jepang Periode Momoyama Tahun 1573 - 1603',
            NULL,
            '952.024 Sejarah Jepang Periode Momoyama Tahun 1573 - 1603',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952.024 Sejarah Jepang Periode Momoyama Tahun 1573 - 1603"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.025',
            'Sejarah Jepang Periode Tokugawa Tahun 1603 - 1868',
            NULL,
            '952.025 Sejarah Jepang Periode Tokugawa Tahun 1603 - 1868',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Jepang periode Edo, sejarah Jepang periode Kinsei, sejarah Jepang zaman Shogun masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Jepang abad 19"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952.025 Sejarah Jepang Periode Tokugawa Tahun 1603 - 1868"}]'::jsonb,
            6,
            'sejarah Jepang periode Edo, sejarah Jepang periode Kinsei, sejarah Jepang zaman Shogun masuk ke kelas ini
Begitu juga sejarah Jepang abad 19'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.031',
            'Sejarah Jepang Periode Meiji Tahun 1868 - 1912',
            NULL,
            '952.031 Sejarah Jepang Periode Meiji Tahun 1868 - 1912',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Restorasi Meiji masuk ke kelas ini"},{"type":"note","text":"Begitu juga Perang Rusia-Jepang tahun 1904 - 1905"},{"type":"note","text":"Begitu juga Perang Manchuria"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952.031 Sejarah Jepang Periode Meiji Tahun 1868 - 1912"}]'::jsonb,
            6,
            'Restorasi Meiji masuk ke kelas ini
Begitu juga Perang Rusia-Jepang tahun 1904 - 1905
Begitu juga Perang Manchuria'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.032',
            'Sejarah Jepang Periode Taisho Tahun 1912 - 1926',
            NULL,
            '952.032 Sejarah Jepang Periode Taisho Tahun 1912 - 1926',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":7,"raw_title":"952.032 Sejarah Jepang Periode Taisho Tahun 1912 - 1926"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.033'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.033',
            'Sejarah Jepang Periode Showa Tahun 1926 - 1989',
            NULL,
            '952.033 Sejarah Jepang Periode Showa Tahun 1926 - 1989',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Jepang abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":7,"raw_title":"952.033 Sejarah Jepang Periode Showa Tahun 1926 - 1989"}]'::jsonb,
            7,
            'sejarah Jepang abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952.049',
            'Sejarah Jepang Periode Heisei mulai Tahun 1989',
            NULL,
            '952.049 Sejarah Jepang Periode Heisei mulai Tahun 1989',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '952.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":7,"raw_title":"952.049 Sejarah Jepang Periode Heisei mulai Tahun 1989"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.32',
            'Yaman Utara, Sejarah Yaman Utara',
            NULL,
            '953.32 Yaman Utara, Sejarah Yaman Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":8,"raw_title":"953.32 Yaman Utara, Sejarah Yaman Utara"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.35',
            'Yaman Selatan, Sejarah Yaman Selatan',
            NULL,
            '953.35 Yaman Selatan, Sejarah Yaman Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":8,"raw_title":"953.35 Yaman Selatan, Sejarah Yaman Selatan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.63',
            'Qatar, Sejarah Qatar',
            NULL,
            '953.63 Qatar, Sejarah Qatar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Qatar periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":8,"raw_title":"953.63 Qatar, Sejarah Qatar"}]'::jsonb,
            8,
            'sejarah Qatar periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.65',
            'Bahrain, Sejarah Bahrain',
            NULL,
            '953.65 Bahrain, Sejarah Bahrain',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":8,"raw_title":"953.65 Bahrain, Sejarah Bahrain"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.67',
            'Kuwait, Sejarah Kuwait',
            NULL,
            '953.67 Kuwait, Sejarah Kuwait',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.67 Kuwait, Sejarah Kuwait"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.802',
            'Sejarah Saudi Arabia Tahun 622 - 1517, Sejarah Arab Saudi Tahun 622 - 1517',
            NULL,
            '953.802 Sejarah Saudi Arabia Tahun 622 - 1517, Sejarah Arab Saudi Tahun 622 - 1517',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.802 Sejarah Saudi Arabia Tahun 622 - 1517, Sejarah Arab Saudi Tahun 622 - 1517"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.803',
            'Sejarah Saudi Arabia Periode Pemerintahan Ottoman Tahun 1517 - 1740, Sejarah Arab Saudi Periode Pemerintahan',
            NULL,
            '953.803 Sejarah Saudi Arabia Periode Pemerintahan Ottoman Tahun 1517 - 1740, Sejarah Arab Saudi Periode Pemerintahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Ottoman Tahun 1517 - 1740"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.803 Sejarah Saudi Arabia Periode Pemerintahan Ottoman Tahun 1517 - 1740, Sejarah Arab Saudi Periode Pemerintahan"}]'::jsonb,
            9,
            'Ottoman Tahun 1517 - 1740'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.804',
            'Sejarah Saudi Arabia Tahun 1740 - 1926, Sejarah Arab Saudi Tahun 1740 - 1926',
            NULL,
            '953.804 Sejarah Saudi Arabia Tahun 1740 - 1926, Sejarah Arab Saudi Tahun 1740 - 1926',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"periode perlawanan Saudi Arabia terhadap Turki tahun 1740 - 1918 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.804 Sejarah Saudi Arabia Tahun 1740 - 1926, Sejarah Arab Saudi Tahun 1740 - 1926"}]'::jsonb,
            9,
            'periode perlawanan Saudi Arabia terhadap Turki tahun 1740 - 1918 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.8052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.8052',
            'Sejarah Saudi Arabia Tahun 1926 - 1964, Sejarah Arab Saudi Tahun 1926 - 1964',
            NULL,
            '953.8052 Sejarah Saudi Arabia Tahun 1926 - 1964, Sejarah Arab Saudi Tahun 1926 - 1964',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Saudi Arabia abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.8052 Sejarah Saudi Arabia Tahun 1926 - 1964, Sejarah Arab Saudi Tahun 1926 - 1964"}]'::jsonb,
            9,
            'sejarah Saudi Arabia abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.8053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.8053',
            'Sejarah Saudi Arabia Tahun 1964 - 1999, Sejarah Arab Saudi Tahun 1964 - 1999',
            NULL,
            '953.8053 Sejarah Saudi Arabia Tahun 1964 - 1999, Sejarah Arab Saudi Tahun 1964 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.8053 Sejarah Saudi Arabia Tahun 1964 - 1999, Sejarah Arab Saudi Tahun 1964 - 1999"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953.8054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953.8054',
            'Sejarah Saudi Arabia mulai Tahun 2000, Sejarah Arab Saudi mulai Tahun 2000',
            NULL,
            '953.8054 Sejarah Saudi Arabia mulai Tahun 2000, Sejarah Arab Saudi mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '953.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Saudi Arabia periode sekarang, sejarah Arab Saudi periode sekarang masuk ke kelas ini"},{"type":"note","text":"India dan Negara-negara Asia Selatan, Sejarah India dan Negara-negara Asia Selatan"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"953.8054 Sejarah Saudi Arabia mulai Tahun 2000, Sejarah Arab Saudi mulai Tahun 2000"}]'::jsonb,
            9,
            'sejarah Saudi Arabia periode sekarang, sejarah Arab Saudi periode sekarang masuk ke kelas ini
India dan Negara-negara Asia Selatan, Sejarah India dan Negara-negara Asia Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.021',
            'Sejarah India Tahun 647 - 997',
            NULL,
            '954.021 Sejarah India Tahun 647 - 997',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah India abad 7 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.021 Sejarah India Tahun 647 - 997"}]'::jsonb,
            10,
            'sejarah India abad 7 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.022',
            'Sejarah India Periode Penguasa Muslim Tahun 997 - 1206',
            NULL,
            '954.022 Sejarah India Periode Penguasa Muslim Tahun 997 - 1206',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah India periode Dinasti Ghazni dan Dinasti Ghor masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.022 Sejarah India Periode Penguasa Muslim Tahun 997 - 1206"}]'::jsonb,
            10,
            'sejarah India periode Dinasti Ghazni dan Dinasti Ghor masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.023',
            'Sejarah India Tahun 1206 - 1414',
            NULL,
            '954.023 Sejarah India Tahun 1206 - 1414',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah India periode Dinasti Khalji dan Dinasti Tughluk masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.023 Sejarah India Tahun 1206 - 1414"}]'::jsonb,
            10,
            'sejarah India periode Dinasti Khalji dan Dinasti Tughluk masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.024',
            'Sejarah India Tahun 1414 - 1526',
            NULL,
            '954.024 Sejarah India Tahun 1414 - 1526',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah India periode Dinasti Sayyid dan Dinasti Lodi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.024 Sejarah India Tahun 1414 - 1526"}]'::jsonb,
            10,
            'sejarah India periode Dinasti Sayyid dan Dinasti Lodi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.025',
            'Sejarah India Periode Kesultanan Mogul Tahun 1526 - 1707',
            NULL,
            '954.025 Sejarah India Periode Kesultanan Mogul Tahun 1526 - 1707',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.025 Sejarah India Periode Kesultanan Mogul Tahun 1526 - 1707"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.029'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.029',
            'Sejarah India Periode Penjajahan Eropa Tahun 1707 - 1785',
            NULL,
            '954.029 Sejarah India Periode Penjajahan Eropa Tahun 1707 - 1785',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.029 Sejarah India Periode Penjajahan Eropa Tahun 1707 - 1785"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.035'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.035',
            'Gerakan Nasional India Tahun 1885 - 1947',
            NULL,
            '954.035 Gerakan Nasional India Tahun 1885 - 1947',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah India abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.035 Gerakan Nasional India Tahun 1885 - 1947"}]'::jsonb,
            10,
            'sejarah India abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.053',
            'Sejarah India mulai Tahun 1999',
            NULL,
            '954.053 Sejarah India mulai Tahun 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah India periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.053 Sejarah India mulai Tahun 1999"}]'::jsonb,
            11,
            'sejarah India periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.0294'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.0294',
            'Perang Plassey Tahun 1757',
            NULL,
            '954.0294 Perang Plassey Tahun 1757',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.029' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":10,"raw_title":"954.0294 Perang Plassey Tahun 1757"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9102',
            'Sejarah Pakistan Tahun 647 - 1785',
            NULL,
            '954.9102 Sejarah Pakistan Tahun 647 - 1785',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.9102 Sejarah Pakistan Tahun 647 - 1785"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9103',
            'Sejarah Pakistan Periode Penjajahan Inggris Tahun 1785 - 1947',
            NULL,
            '954.9103 Sejarah Pakistan Periode Penjajahan Inggris Tahun 1785 - 1947',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Pakistan abad 19 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.9103 Sejarah Pakistan Periode Penjajahan Inggris Tahun 1785 - 1947"}]'::jsonb,
            11,
            'sejarah Pakistan abad 19 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9104',
            'Sejarah Pakistan Tahun 1947 - 1971',
            NULL,
            '954.9104 Sejarah Pakistan Tahun 1947 - 1971',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.9104 Sejarah Pakistan Tahun 1947 - 1971"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9105',
            'Sejarah Pakistan Tahun 1971 - 1999',
            NULL,
            '954.9105 Sejarah Pakistan Tahun 1971 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.9105 Sejarah Pakistan Tahun 1971 - 1999"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9202',
            'Sejarah Bangladesh Tahun 647 - 1785',
            NULL,
            '954.9202 Sejarah Bangladesh Tahun 647 - 1785',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.9202 Sejarah Bangladesh Tahun 647 - 1785"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9203',
            'Sejarah Bangladesh Periode Penjajahan Inggris Tahun 1785 - 1947',
            NULL,
            '954.9203 Sejarah Bangladesh Periode Penjajahan Inggris Tahun 1785 - 1947',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Bangladesh abad 19 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.9203 Sejarah Bangladesh Periode Penjajahan Inggris Tahun 1785 - 1947"}]'::jsonb,
            12,
            'sejarah Bangladesh abad 19 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9204',
            'Sejarah Bangladesh Tahun 1947 - 1971',
            NULL,
            '954.9204 Sejarah Bangladesh Tahun 1947 - 1971',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.9204 Sejarah Bangladesh Tahun 1947 - 1971"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9205',
            'Sejarah Bangladesh mulai Tahun 1971',
            NULL,
            '954.9205 Sejarah Bangladesh mulai Tahun 1971',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Bangladesh periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.9205 Sejarah Bangladesh mulai Tahun 1971"}]'::jsonb,
            12,
            'sejarah Bangladesh periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9251',
            'Perang India-Pakistan Tahun 1971',
            NULL,
            '954.9251 Perang India-Pakistan Tahun 1971',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Sri Lanka, Maladewa, Nepal, Bhutan"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.9251 Perang India-Pakistan Tahun 1971"}]'::jsonb,
            12,
            'Sri Lanka, Maladewa, Nepal, Bhutan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9301',
            'Sejarah Awal Sri Lanka sampai Tahun 1795',
            NULL,
            '954.9301 Sejarah Awal Sri Lanka sampai Tahun 1795',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.9301 Sejarah Awal Sri Lanka sampai Tahun 1795"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.9302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.9302',
            'Sejarah Sri Lanka Periode Penjajahan Inggris Tahun 1795 - 1948',
            NULL,
            '954.9302 Sejarah Sri Lanka Periode Penjajahan Inggris Tahun 1795 - 1948',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.9302 Sejarah Sri Lanka Periode Penjajahan Inggris Tahun 1795 - 1948"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.91053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.91053',
            'Sejarah Pakistan mulai Tahun 1999',
            NULL,
            '954.91053 Sejarah Pakistan mulai Tahun 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.9105' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Pakistan periode sekarang masuk ke kelas ini"},{"type":"note","text":"Bangladesh"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":11,"raw_title":"954.91053 Sejarah Pakistan mulai Tahun 1999"}]'::jsonb,
            11,
            'sejarah Pakistan periode sekarang masuk ke kelas ini
Bangladesh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.93031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.93031',
            'Sejarah Sri Lanka Periode Persemakmuran Tahun 1948 - 1972',
            NULL,
            '954.93031 Sejarah Sri Lanka Periode Persemakmuran Tahun 1948 - 1972',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.93031 Sejarah Sri Lanka Periode Persemakmuran Tahun 1948 - 1972"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954.93032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954.93032',
            'Periode Republik Sri Lanka mulai Tahun 1972',
            NULL,
            '954.93032 Periode Republik Sri Lanka mulai Tahun 1972',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '954.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Sri Lanka periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":12,"raw_title":"954.93032 Periode Republik Sri Lanka mulai Tahun 1972"}]'::jsonb,
            12,
            'sejarah Sri Lanka periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '955.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '955.022',
            'Sejarah Iran Periode Dominasi Arab Tahun 637 - 1055',
            NULL,
            '955.022 Sejarah Iran Periode Dominasi Arab Tahun 637 - 1055',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '955.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Iran abad 7 sampai 11 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":13,"raw_title":"955.022 Sejarah Iran Periode Dominasi Arab Tahun 637 - 1055"}]'::jsonb,
            13,
            'sejarah Iran abad 7 sampai 11 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '955.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '955.024',
            'Sejarah Iran Periode Dominasi Turki Tahun 1055 - 1219',
            NULL,
            '955.024 Sejarah Iran Periode Dominasi Turki Tahun 1055 - 1219',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '955.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":13,"raw_title":"955.024 Sejarah Iran Periode Dominasi Turki Tahun 1055 - 1219"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '955.026'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '955.026',
            'Sejarah Iran Periode Dominasi Mongol Tahun 1219 - 1335',
            NULL,
            '955.026 Sejarah Iran Periode Dominasi Mongol Tahun 1219 - 1335',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '955.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Iran abad 14 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":13,"raw_title":"955.026 Sejarah Iran Periode Dominasi Mongol Tahun 1219 - 1335"},{"file":"Kelas 950-959.pdf","page":13,"raw_title":"955.026 Sejarah Iran Tahun 1335 - 1499"}]'::jsonb,
            13,
            'sejarah Iran abad 14 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '955.0542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '955.0542',
            'Perang Iraq-Iran Tahun 1980 - 1988',
            NULL,
            '955.0542 Perang Iraq-Iran Tahun 1980 - 1988',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '955.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Perang Teluk tahun 1980 - 1988 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":13,"raw_title":"955.0542 Perang Iraq-Iran Tahun 1980 - 1988"}]'::jsonb,
            13,
            'Perang Teluk tahun 1980 - 1988 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.013',
            'Sejarah Timur Tengah Tahun 640 - 1000',
            NULL,
            '956.013 Sejarah Timur Tengah Tahun 640 - 1000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Timur Tengah abad 7 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":14,"raw_title":"956.013 Sejarah Timur Tengah Tahun 640 - 1000"}]'::jsonb,
            14,
            'sejarah Timur Tengah abad 7 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.014',
            'Sejarah Timur Tengah Periode Bani Seljuk Tahun 1000 - 1300',
            NULL,
            '956.014 Sejarah Timur Tengah Periode Bani Seljuk Tahun 1000 - 1300',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"karya komprehensif tentang Kesultanan Seljuk, karya komprehensif tentang Kekhalifahan Seljuk masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Perang Salib Pertama tahun 1096 - 1099, Perang Salib Kedua tahun 1147 - 1149, Perang Salib Ketiga tahun 1189 -"},{"type":"note","text":"1192"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":14,"raw_title":"956.014 Sejarah Timur Tengah Periode Bani Seljuk Tahun 1000 - 1300"}]'::jsonb,
            14,
            'karya komprehensif tentang Kesultanan Seljuk, karya komprehensif tentang Kekhalifahan Seljuk masuk ke kelas ini
Begitu juga sejarah Perang Salib Pertama tahun 1096 - 1099, Perang Salib Kedua tahun 1147 - 1149, Perang Salib Ketiga tahun 1189 -
1192'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.015'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.015',
            'Sejarah Timur Tengah Tahun 1300 - 1900, Kesultanan Ottoman Tahun 1300 - 1922',
            NULL,
            '956.015 Sejarah Timur Tengah Tahun 1300 - 1900, Kesultanan Ottoman Tahun 1300 - 1922',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"karya komprehensif tentang Kesultanan Ottoman, karya komprehensif tentang Kekhalifahan Ottoman, karya komprehensif tentang"},{"type":"note","text":"Imperium Ottoman masuk ke kelas ini"},{"type":"note","text":"Kekhalifahan Bani Utsmani, Khalifah Utsmaniyah masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":14,"raw_title":"956.015 Sejarah Timur Tengah Tahun 1300 - 1900, Kesultanan Ottoman Tahun 1300 - 1922"}]'::jsonb,
            14,
            'karya komprehensif tentang Kesultanan Ottoman, karya komprehensif tentang Kekhalifahan Ottoman, karya komprehensif tentang
Imperium Ottoman masuk ke kelas ini
Kekhalifahan Bani Utsmani, Khalifah Utsmaniyah masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.042',
            'Perang Arab-Israel Tahun 1948 - 1949',
            NULL,
            '956.042 Perang Arab-Israel Tahun 1948 - 1949',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.042 Perang Arab-Israel Tahun 1948 - 1949"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.044',
            'Perang Sinai Tahun 1956',
            NULL,
            '956.044 Perang Sinai Tahun 1956',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.044 Perang Sinai Tahun 1956"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.046',
            'Perang Arab-Israel Tahun 1967, Perang Enam Hari',
            NULL,
            '956.046 Perang Arab-Israel Tahun 1967, Perang Enam Hari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.046 Perang Arab-Israel Tahun 1967, Perang Enam Hari"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.048'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.048',
            'Perang Arab-Israel Tahun 1973, Perang Yom Kippur',
            NULL,
            '956.048 Perang Arab-Israel Tahun 1973, Perang Yom Kippur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.048 Perang Arab-Israel Tahun 1973, Perang Yom Kippur"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.052',
            'Konflik Israel-Lebanon-Syria Tahun 1982 - 1985',
            NULL,
            '956.052 Konflik Israel-Lebanon-Syria Tahun 1982 - 1985',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.052 Konflik Israel-Lebanon-Syria Tahun 1982 - 1985"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.053',
            'Sejarah Timur Tengah Tahun 1980 - 1999',
            NULL,
            '956.053 Sejarah Timur Tengah Tahun 1980 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.053 Sejarah Timur Tengah Tahun 1980 - 1999"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.054',
            'Sejarah Timur Tengah mulai Tahun 2000',
            NULL,
            '956.054 Sejarah Timur Tengah mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Timur Tengah periode sekarang masuk ke kelas ini"},{"type":"note","text":"Begitu juga krisis Timur Tengah periode sekarang"},{"type":"note","text":"Turki"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.054 Sejarah Timur Tengah mulai Tahun 2000"}]'::jsonb,
            15,
            'sejarah Timur Tengah periode sekarang masuk ke kelas ini
Begitu juga krisis Timur Tengah periode sekarang
Turki'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.91',
            'Syria, Sejarah Syria',
            NULL,
            '956.91 Syria, Sejarah Syria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.91 Syria, Sejarah Syria"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.92',
            'Lebanon, Sejarah Lebanon',
            NULL,
            '956.92 Lebanon, Sejarah Lebanon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.92 Lebanon, Sejarah Lebanon"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.93',
            'Siprus, Sejarah Siprus Modern',
            NULL,
            '956.93 Siprus, Sejarah Siprus Modern',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.93 Siprus, Sejarah Siprus Modern"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.94',
            'Palestina, Israel, Sejarah Palestina dan Israel Modern',
            NULL,
            '956.94 Palestina, Israel, Sejarah Palestina dan Israel Modern',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.94 Palestina, Israel, Sejarah Palestina dan Israel Modern"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.95',
            'Yordania dan Tepi Barat, Sejarah Yordania dan Tepi Barat',
            NULL,
            '956.95 Yordania dan Tepi Barat, Sejarah Yordania dan Tepi Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Yordania dan Tepi Barat atau sejarah Yordania saja masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Tepi Barat saja; kelaskan di 956.953"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.95 Yordania dan Tepi Barat, Sejarah Yordania dan Tepi Barat"}]'::jsonb,
            19,
            'sejarah Yordania dan Tepi Barat atau sejarah Yordania saja masuk ke kelas ini
Jangan digunakan untuk sejarah Tepi Barat saja; kelaskan di 956.953'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.101',
            'Sejarah Awal Turki sampai Tahun 1918',
            NULL,
            '956.101 Sejarah Awal Turki sampai Tahun 1918',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Turki abad 7 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.101 Sejarah Awal Turki sampai Tahun 1918"}]'::jsonb,
            15,
            'sejarah Turki abad 7 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.102',
            'Sejarah Turki Tahun 1918 - 1950, Periode Republik Turki',
            NULL,
            '956.102 Sejarah Turki Tahun 1918 - 1950, Periode Republik Turki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Turki abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.102 Sejarah Turki Tahun 1918 - 1950, Periode Republik Turki"}]'::jsonb,
            16,
            'sejarah Turki abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.103',
            'Sejarah Turki Tahun 1950 - 1999',
            NULL,
            '956.103 Sejarah Turki Tahun 1950 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.103 Sejarah Turki Tahun 1950 - 1999"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.104',
            'Sejarah Turki mulai Tahun 2000',
            NULL,
            '956.104 Sejarah Turki mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Turki periode sekarang masuk ke kelas ini"},{"type":"note","text":"Iraq"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.104 Sejarah Turki mulai Tahun 2000"}]'::jsonb,
            16,
            'sejarah Turki periode sekarang masuk ke kelas ini
Iraq'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.702',
            'Sejarah Iraq Tahun 637 - 1553',
            NULL,
            '956.702 Sejarah Iraq Tahun 637 - 1553',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Iraq abad 7 sampai abad 16 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.702 Sejarah Iraq Tahun 637 - 1553"}]'::jsonb,
            16,
            'sejarah Iraq abad 7 sampai abad 16 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.703',
            'Sejarah Iraq Periode Kesultanan Ottoman Tahun 1553 - 1920',
            NULL,
            '956.703 Sejarah Iraq Periode Kesultanan Ottoman Tahun 1553 - 1920',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.703 Sejarah Iraq Periode Kesultanan Ottoman Tahun 1553 - 1920"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.704',
            'Sejarah Iraq Tahun 1920 - 1991',
            NULL,
            '956.704 Sejarah Iraq Tahun 1920 - 1991',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Iraq periode monarki, periode Republik Iraq masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.704 Sejarah Iraq Tahun 1920 - 1991"}]'::jsonb,
            16,
            'sejarah Iraq periode monarki, periode Republik Iraq masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.949'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.949',
            'Sejarah Distrik Darom, Edom, Yudah, Yudea Modern',
            NULL,
            '956.949 Sejarah Distrik Darom, Edom, Yudah, Yudea Modern',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Distrik Darom, Edom, Yudah, Yudea periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.949 Sejarah Distrik Darom, Edom, Yudah, Yudea Modern"}]'::jsonb,
            19,
            'sejarah Distrik Darom, Edom, Yudah, Yudea periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.953'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.953',
            'Distrik Nablus, Sejarah Distrik Nablus',
            NULL,
            '956.953 Distrik Nablus, Sejarah Distrik Nablus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"karya komprehensif tentang Tepi Barat, karya komprehensif tentang sejarah Tepi Barat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.953 Distrik Nablus, Sejarah Distrik Nablus"}]'::jsonb,
            19,
            'karya komprehensif tentang Tepi Barat, karya komprehensif tentang sejarah Tepi Barat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.1014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.1014',
            'Sejarah Turki Periode Bani Seljuk Tahun 1000 - 1300',
            NULL,
            '956.1014 Sejarah Turki Periode Bani Seljuk Tahun 1000 - 1300',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.101' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":15,"raw_title":"956.1014 Sejarah Turki Periode Bani Seljuk Tahun 1000 - 1300"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.1015'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.1015',
            'Sejarah Turki Periode Kesultanan Ottoman Tahun 1300 - 1900',
            NULL,
            '956.1015 Sejarah Turki Periode Kesultanan Ottoman Tahun 1300 - 1900',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.101' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.1015 Sejarah Turki Periode Kesultanan Ottoman Tahun 1300 - 1900"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.1024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.1024',
            'Sejarah Turki Periode Pemerintahan Kemal Attaturk Tahun 1923 - 1928',
            NULL,
            '956.1024 Sejarah Turki Periode Pemerintahan Kemal Attaturk Tahun 1923 - 1928',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.1024 Sejarah Turki Periode Pemerintahan Kemal Attaturk Tahun 1923 - 1928"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9102',
            'Sejarah Syria Periode Tahun 640 - 1516',
            NULL,
            '956.9102 Sejarah Syria Periode Tahun 640 - 1516',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Syiria abad 7 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.9102 Sejarah Syria Periode Tahun 640 - 1516"}]'::jsonb,
            17,
            'sejarah Syiria abad 7 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9103',
            'Sejarah Syria Periode Kesultanan Ottoman Tahun 1516 - 1920',
            NULL,
            '956.9103 Sejarah Syria Periode Kesultanan Ottoman Tahun 1516 - 1920',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.9103 Sejarah Syria Periode Kesultanan Ottoman Tahun 1516 - 1920"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9104',
            'Sejarah Syria Tahun 1920 - 1945',
            NULL,
            '956.9104 Sejarah Syria Tahun 1920 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.9104 Sejarah Syria Tahun 1920 - 1945"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9203',
            'Sejarah Lebanon Tahun 640 - 1926',
            NULL,
            '956.9203 Sejarah Lebanon Tahun 640 - 1926',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Lebanon abad 7 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.9203 Sejarah Lebanon Tahun 640 - 1926"}]'::jsonb,
            17,
            'sejarah Lebanon abad 7 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9204',
            'Sejarah Lebanon Tahun 1926 - 2006',
            NULL,
            '956.9204 Sejarah Lebanon Tahun 1926 - 2006',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.9204 Sejarah Lebanon Tahun 1926 - 2006"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9301',
            'Sejarah Awal Siprus sampai Tahun 1571',
            NULL,
            '956.9301 Sejarah Awal Siprus sampai Tahun 1571',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Siprus abad 16 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.9301 Sejarah Awal Siprus sampai Tahun 1571"}]'::jsonb,
            18,
            'sejarah Siprus abad 16 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9302',
            'Sejarah Siprus Tahun 1571 - 1878',
            NULL,
            '956.9302 Sejarah Siprus Tahun 1571 - 1878',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.9302 Sejarah Siprus Tahun 1571 - 1878"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9303',
            'Sejarah Siprus Periode Penjajahan Inggris Tahun 1878 - 1960',
            NULL,
            '956.9303 Sejarah Siprus Periode Penjajahan Inggris Tahun 1878 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Siprus abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.9303 Sejarah Siprus Periode Penjajahan Inggris Tahun 1878 - 1960"}]'::jsonb,
            18,
            'sejarah Siprus abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9304',
            'Sejarah Siprus mulai Tahun 1960',
            NULL,
            '956.9304 Sejarah Siprus mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Siprus periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.9304 Sejarah Siprus mulai Tahun 1960"}]'::jsonb,
            18,
            'sejarah Siprus periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9402',
            'Periode Mishnaic dan Talmudic Tahun 70 - 640',
            NULL,
            '956.9402 Periode Mishnaic dan Talmudic Tahun 70 - 640',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.9402 Periode Mishnaic dan Talmudic Tahun 70 - 640"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9403',
            'Sejarah Palestina dan Israel Tahun 640 - 1096',
            NULL,
            '956.9403 Sejarah Palestina dan Israel Tahun 640 - 1096',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Palestina dan Israel abad 7, sejarah Palestina dan Israel periode Perang Salib, sejarah Palestina dan Israel periode Mameluke,"},{"type":"note","text":"sejarah Palestina dan Israel periode Kesultanan Ottoman masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.9403 Sejarah Palestina dan Israel Tahun 640 - 1096"}]'::jsonb,
            18,
            'sejarah Palestina dan Israel abad 7, sejarah Palestina dan Israel periode Perang Salib, sejarah Palestina dan Israel periode Mameluke,
sejarah Palestina dan Israel periode Kesultanan Ottoman masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9404',
            'Sejarah Palestina dan Israel Periode Penjajahan Inggris Tahun 1917 - 1948',
            NULL,
            '956.9404 Sejarah Palestina dan Israel Periode Penjajahan Inggris Tahun 1917 - 1948',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.9404 Sejarah Palestina dan Israel Periode Penjajahan Inggris Tahun 1917 - 1948"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9405',
            'Sejarah Palestina dan Israel Tahun 1948 - 1974',
            NULL,
            '956.9405 Sejarah Palestina dan Israel Tahun 1948 - 1974',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Palestina dan Israel abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.9405 Sejarah Palestina dan Israel Tahun 1948 - 1974"}]'::jsonb,
            19,
            'sejarah Palestina dan Israel abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9502',
            'Sejarah Yordania Tahun 70 - 640',
            NULL,
            '956.9502 Sejarah Yordania Tahun 70 - 640',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.9502 Sejarah Yordania Tahun 70 - 640"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9503',
            'Sejarah Yordania Tahun 640 - 1923',
            NULL,
            '956.9503 Sejarah Yordania Tahun 640 - 1923',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Yordania Abad 7, sejarah Yordania periode Kesultanan Ottoman masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.9503 Sejarah Yordania Tahun 640 - 1923"}]'::jsonb,
            19,
            'sejarah Yordania Abad 7, sejarah Yordania periode Kesultanan Ottoman masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9504',
            'Sejarah Yordania Tahun 1923 - 1946',
            NULL,
            '956.9504 Sejarah Yordania Tahun 1923 - 1946',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.9504 Sejarah Yordania Tahun 1923 - 1946"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9563'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9563',
            'Provinsi Karak, Sejarah Provinsi Karak',
            NULL,
            '956.9563 Provinsi Karak, Sejarah Provinsi Karak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Moab modern masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":20,"raw_title":"956.9563 Provinsi Karak, Sejarah Provinsi Karak"}]'::jsonb,
            20,
            'sejarah Moab modern masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.9577'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.9577',
            'Provinsi Ma''an, Sejarah Provinsi Ma''an',
            NULL,
            '956.9577 Provinsi Ma''an, Sejarah Provinsi Ma''an',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Petra modern masuk ke kelas ini"},{"type":"note","text":"Siberia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":20,"raw_title":"956.9577 Provinsi Ma''an, Sejarah Provinsi Ma''an"}]'::jsonb,
            20,
            'sejarah Petra modern masuk ke kelas ini
Siberia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.70442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.70442',
            'Perang Teluk Tahun 1990 - 1991',
            NULL,
            '956.70442 Perang Teluk Tahun 1990 - 1991',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.704' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.70442 Perang Teluk Tahun 1990 - 1991"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.70443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.70443',
            'Sejarah Iraq mulai Tahun 1991, Perang Iraq Tahun 2003',
            NULL,
            '956.70443 Sejarah Iraq mulai Tahun 1991, Perang Iraq Tahun 2003',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.704' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Iraq periode sekarang masuk ke kelas ini"},{"type":"note","text":"Syiria, Lebanon, Siprus, Palestina, Israel, Yordania"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":16,"raw_title":"956.70443 Sejarah Iraq mulai Tahun 1991, Perang Iraq Tahun 2003"}]'::jsonb,
            16,
            'sejarah Iraq periode sekarang masuk ke kelas ini
Syiria, Lebanon, Siprus, Palestina, Israel, Yordania'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.91042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.91042',
            'Periode Republik Syria mulai Tahun 1945',
            NULL,
            '956.91042 Periode Republik Syria mulai Tahun 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9104' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Syria periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.91042 Periode Republik Syria mulai Tahun 1945"}]'::jsonb,
            17,
            'sejarah Syria periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.92034'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.92034',
            'Sejarah Lebanon Periode Kesultanan Ottoman Tahun 1517 - 1920',
            NULL,
            '956.92034 Sejarah Lebanon Periode Kesultanan Ottoman Tahun 1517 - 1920',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9203' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":17,"raw_title":"956.92034 Sejarah Lebanon Periode Kesultanan Ottoman Tahun 1517 - 1920"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.92044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.92044',
            'Perang Saudara Lebanon Tahun 1975 - 1990',
            NULL,
            '956.92044 Perang Saudara Lebanon Tahun 1975 - 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9204' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.92044 Perang Saudara Lebanon Tahun 1975 - 1990"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.94054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.94054',
            'Sejarah Palestina dan Israel mulai Tahun 1974',
            NULL,
            '956.94054 Sejarah Palestina dan Israel mulai Tahun 1974',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9405' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.94054 Sejarah Palestina dan Israel mulai Tahun 1974"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.95043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.95043',
            'Periode Kerajaan Hashemit',
            NULL,
            '956.95043 Periode Kerajaan Hashemit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9504' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.95043 Periode Kerajaan Hashemit"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.95044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.95044',
            'Sejarah Yordania mulai Tahun 1967',
            NULL,
            '956.95044 Sejarah Yordania mulai Tahun 1967',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9504' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Yordania periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":19,"raw_title":"956.95044 Sejarah Yordania mulai Tahun 1967"}]'::jsonb,
            19,
            'sejarah Yordania periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.920452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.920452',
            'Perang Lebanon Tahun 2006',
            NULL,
            '956.920452 Perang Lebanon Tahun 2006',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9204' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.920452 Perang Lebanon Tahun 2006"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956.920453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956.920453',
            'Sejarah Lebanon mulai Tahun 2006',
            NULL,
            '956.920453 Sejarah Lebanon mulai Tahun 2006',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '956.9204' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Lebanon periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":18,"raw_title":"956.920453 Sejarah Lebanon mulai Tahun 2006"}]'::jsonb,
            18,
            'sejarah Lebanon periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958.45',
            'Kazakhstan, Sejarah Kazakhstan',
            NULL,
            '958.45 Kazakhstan, Sejarah Kazakhstan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '958.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":22,"raw_title":"958.45 Kazakhstan, Sejarah Kazakhstan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958.101',
            'Sejarah Awal Afghanistan sampai Tahun 1221',
            NULL,
            '958.101 Sejarah Awal Afghanistan sampai Tahun 1221',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '958.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":21,"raw_title":"958.101 Sejarah Awal Afghanistan sampai Tahun 1221"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958.102',
            'Sejarah Afghanistan Tahun 1221 - 1709',
            NULL,
            '958.102 Sejarah Afghanistan Tahun 1221 - 1709',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '958.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":21,"raw_title":"958.102 Sejarah Afghanistan Tahun 1221 - 1709"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958.103',
            'Sejarah Afghanistan Tahun 1709 - 1919',
            NULL,
            '958.103 Sejarah Afghanistan Tahun 1709 - 1919',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '958.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":21,"raw_title":"958.103 Sejarah Afghanistan Tahun 1709 - 1919"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958.104',
            'Sejarah Afghanistan Tahun 1919 - 2001',
            NULL,
            '958.104 Sejarah Afghanistan Tahun 1919 - 2001',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '958.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"periode Republik Demokratik Afghanistan, sejarah Taliban masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":21,"raw_title":"958.104 Sejarah Afghanistan Tahun 1919 - 2001"}]'::jsonb,
            21,
            'periode Republik Demokratik Afghanistan, sejarah Taliban masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958.1047'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958.1047',
            'Perang Afghanistan Tahun 2001',
            NULL,
            '958.1047 Perang Afghanistan Tahun 2001',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '958.104' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Afghanistan periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":21,"raw_title":"958.1047 Perang Afghanistan Tahun 2001"}]'::jsonb,
            21,
            'sejarah Afghanistan periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.55',
            'Brunei Darussalam, Sejarah Brunei Darussalam',
            NULL,
            '959.55 Brunei Darussalam, Sejarah Brunei Darussalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.55 Brunei Darussalam, Sejarah Brunei Darussalam"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.57',
            'Singapura, Sejarah Singapura',
            NULL,
            '959.57 Singapura, Sejarah Singapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.57 Singapura, Sejarah Singapura"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81',
            'Sumatera, Sejarah Sumatera',
            NULL,
            '959.81 Sumatera, Sejarah Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sumatera zaman prasejarah 959.8101 , sejarah Sumatera zaman kerajaan Hindu-Buddha 959.81012 ."},{"type":"note","text":"Sejarah Aceh"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":5,"raw_title":"959.81 Sumatera, Sejarah Sumatera"}]'::jsonb,
            5,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sumatera zaman prasejarah 959.8101 , sejarah Sumatera zaman kerajaan Hindu-Buddha 959.81012 .
Sejarah Aceh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82',
            'Jawa, Sejarah Jawa',
            NULL,
            '959.82 Jawa, Sejarah Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Jawa zaman kerajaan Hindu-Buddha 959.82012 , sejarah Jawa zaman kerajaan Islam 959.82015 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Perang Jawa; kelaskan di 959.80223 ."},{"type":"note","text":"Sejarah Jakarta"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":40,"raw_title":"959.82 Jawa, Sejarah Jawa"}]'::jsonb,
            40,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Jawa zaman kerajaan Hindu-Buddha 959.82012 , sejarah Jawa zaman kerajaan Islam 959.82015 .
Jangan digunakan untuk sejarah Perang Jawa; kelaskan di 959.80223 .
Sejarah Jakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83',
            'Kalimantan, Sejarah Kalimantan',
            NULL,
            '959.83 Kalimantan, Sejarah Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kalimantan purba 959.8301, sejarah Kalimantan zaman kerajaan Hindu-Buddha 959.83012."},{"type":"note","text":"Sejarah Kalimantan Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.83 Kalimantan, Sejarah Kalimantan"}]'::jsonb,
            68,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kalimantan purba 959.8301, sejarah Kalimantan zaman kerajaan Hindu-Buddha 959.83012.
Sejarah Kalimantan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84',
            'Sejarah Sulawesi',
            NULL,
            '959.84 Sejarah Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sulawesi purba 959.8401, sejarah Sulawesi periode Orde Lama 959.84035."},{"type":"note","text":"Sejarah Sulawesi Utara"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":81,"raw_title":"959.84 Sejarah Sulawesi"}]'::jsonb,
            81,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sulawesi purba 959.8401, sejarah Sulawesi periode Orde Lama 959.84035.
Sejarah Sulawesi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85',
            'Sejarah Kepulauan Maluku',
            NULL,
            '959.85 Sejarah Kepulauan Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Maluku saja; kelaskan di 959.852."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kepulauan Maluku zaman penjajahan Portugis dan Spanyol 959.8502, sejarah Kepulauan Maluku zaman VOC"},{"type":"note","text":"959.85021."},{"type":"note","text":"Sejarah Maluku"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":100,"raw_title":"959.85 Sejarah Kepulauan Maluku"}]'::jsonb,
            100,
            'Jangan digunakan untuk sejarah Maluku saja; kelaskan di 959.852.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kepulauan Maluku zaman penjajahan Portugis dan Spanyol 959.8502, sejarah Kepulauan Maluku zaman VOC
959.85021.
Sejarah Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86',
            'Sejarah Bali dan Kepulauan Nusa Tenggara',
            NULL,
            '959.86 Sejarah Bali dan Kepulauan Nusa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Bali dan Kepulauan Nusa Tenggara zaman penjajahan Portugis dan Spanyol 959.8602, sejarah Bali dan Kepulauan"},{"type":"note","text":"Nusa Tenggara zaman VOC 959.86021."},{"type":"note","text":"Sejarah Bali"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":105,"raw_title":"959.86 Sejarah Bali dan Kepulauan Nusa Tenggara"}]'::jsonb,
            105,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Bali dan Kepulauan Nusa Tenggara zaman penjajahan Portugis dan Spanyol 959.8602, sejarah Bali dan Kepulauan
Nusa Tenggara zaman VOC 959.86021.
Sejarah Bali'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.87',
            'Timor Timur, Sejarah Timor Timur',
            NULL,
            '959.87 Timor Timur, Sejarah Timor Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Timor Leste, sejarah Timor Leste masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.87 Timor Timur, Sejarah Timor Timur"}]'::jsonb,
            27,
            'Timor Leste, sejarah Timor Leste masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88',
            'Sejarah Irian Barat',
            NULL,
            '959.88 Sejarah Irian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Irian Barat zaman pendudukan Belanda 959.88022, sejarah Pertempuran Laut Aru 959.88035, sejarah Irian Jaya"},{"type":"note","text":"zaman Orde Baru 959.88037."},{"type":"note","text":"Sejarah Provinsi Papua"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":115,"raw_title":"959.88 Sejarah Irian Barat"}]'::jsonb,
            115,
            'Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Irian Barat zaman pendudukan Belanda 959.88022, sejarah Pertempuran Laut Aru 959.88035, sejarah Irian Jaya
zaman Orde Baru 959.88037.
Sejarah Provinsi Papua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.102',
            'Sejarah Awal Myanmar sampai Tahun 1826',
            NULL,
            '959.102 Sejarah Awal Myanmar sampai Tahun 1826',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":23,"raw_title":"959.102 Sejarah Awal Myanmar sampai Tahun 1826"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.103',
            'Sejarah Myanmar Periode Penaklukan Inggris Tahun 1826 - 1885',
            NULL,
            '959.103 Sejarah Myanmar Periode Penaklukan Inggris Tahun 1826 - 1885',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Myanmar abad 19 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":23,"raw_title":"959.103 Sejarah Myanmar Periode Penaklukan Inggris Tahun 1826 - 1885"}]'::jsonb,
            23,
            'sejarah Myanmar abad 19 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.104',
            'Sejarah Myanmar Periode Penjajahan Inggris Tahun 1886 - 1948',
            NULL,
            '959.104 Sejarah Myanmar Periode Penjajahan Inggris Tahun 1886 - 1948',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Myanmar abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":23,"raw_title":"959.104 Sejarah Myanmar Periode Penjajahan Inggris Tahun 1886 - 1948"}]'::jsonb,
            23,
            'sejarah Myanmar abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.105',
            'Sejarah Myanmar mulai Tahun 1948',
            NULL,
            '959.105 Sejarah Myanmar mulai Tahun 1948',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Myanmar periode sekarang masuk ke kelas ini"},{"type":"note","text":"Thailand"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":23,"raw_title":"959.105 Sejarah Myanmar mulai Tahun 1948"}]'::jsonb,
            23,
            'sejarah Myanmar periode sekarang masuk ke kelas ini
Thailand'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.302',
            'Sejarah Awal Thailand sampai Tahun 1782',
            NULL,
            '959.302 Sejarah Awal Thailand sampai Tahun 1782',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Muangthai abad 14 dan 18 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":23,"raw_title":"959.302 Sejarah Awal Thailand sampai Tahun 1782"}]'::jsonb,
            23,
            'sejarah Muangthai abad 14 dan 18 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.303',
            'Sejarah Awal Thailand sampai Tahun 1782 - 1910',
            NULL,
            '959.303 Sejarah Awal Thailand sampai Tahun 1782 - 1910',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":24,"raw_title":"959.303 Sejarah Awal Thailand sampai Tahun 1782 - 1910"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.304',
            'Sejarah Awal Thailand sampai mulai Tahun 1910',
            NULL,
            '959.304 Sejarah Awal Thailand sampai mulai Tahun 1910',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Thailand periode sekarang masuk ke kelas ini"},{"type":"note","text":"Laos"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":24,"raw_title":"959.304 Sejarah Awal Thailand sampai mulai Tahun 1910"}]'::jsonb,
            24,
            'sejarah Thailand periode sekarang masuk ke kelas ini
Laos'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.403',
            'Sejarah Awal Laos sampai Tahun 1949',
            NULL,
            '959.403 Sejarah Awal Laos sampai Tahun 1949',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Laos periode penjajahan Prancis masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":24,"raw_title":"959.403 Sejarah Awal Laos sampai Tahun 1949"}]'::jsonb,
            24,
            'sejarah Laos periode penjajahan Prancis masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.404',
            'Sejarah Laos Tahun 1949 - 1975',
            NULL,
            '959.404 Sejarah Laos Tahun 1949 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Laos abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":24,"raw_title":"959.404 Sejarah Laos Tahun 1949 - 1975"}]'::jsonb,
            24,
            'sejarah Laos abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.503',
            'Sejarah Awal Malaysia sampai Tahun 1946',
            NULL,
            '959.503 Sejarah Awal Malaysia sampai Tahun 1946',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":24,"raw_title":"959.503 Sejarah Awal Malaysia sampai Tahun 1946"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.504',
            'Sejarah Malaysia Tahun 1946 - 1963',
            NULL,
            '959.504 Sejarah Malaysia Tahun 1946 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.504 Sejarah Malaysia Tahun 1946 - 1963"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.505',
            'Periode Federasi Malaysia mulai Tahun 1963',
            NULL,
            '959.505 Periode Federasi Malaysia mulai Tahun 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Malaysia abad 20 masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Malaysia periode sekarang"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.505 Periode Federasi Malaysia mulai Tahun 1963"}]'::jsonb,
            25,
            'sejarah Malaysia abad 20 masuk ke kelas ini
Begitu juga sejarah Malaysia periode sekarang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.601',
            'Sejarah Awal Kamboja sampai Tahun 802',
            NULL,
            '959.601 Sejarah Awal Kamboja sampai Tahun 802',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.601 Sejarah Awal Kamboja sampai Tahun 802"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.602'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.602',
            'Periode Kerajaan Khmer Tahun 802 - 1431',
            NULL,
            '959.602 Periode Kerajaan Khmer Tahun 802 - 1431',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.602 Periode Kerajaan Khmer Tahun 802 - 1431"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.603'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.603',
            'Sejarah Kamboja Tahun 1431 - 1949',
            NULL,
            '959.603 Sejarah Kamboja Tahun 1431 - 1949',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Kamboja periode bagian dari negara Indochina Prancis tahun 1863 - 1949 masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Kamboja abad 15"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.603 Sejarah Kamboja Tahun 1431 - 1949"}]'::jsonb,
            26,
            'sejarah Kamboja periode bagian dari negara Indochina Prancis tahun 1863 - 1949 masuk ke kelas ini
Begitu juga sejarah Kamboja abad 15'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.604',
            'Sejarah Kamboja Tahun 1949 - 1993',
            NULL,
            '959.604 Sejarah Kamboja Tahun 1949 - 1993',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Kamboja abad 20 masuk ke kelas ini"},{"type":"note","text":"Begitu juga perode Republik Khmer tahun 1970 - 1979"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.604 Sejarah Kamboja Tahun 1949 - 1993"}]'::jsonb,
            26,
            'sejarah Kamboja abad 20 masuk ke kelas ini
Begitu juga perode Republik Khmer tahun 1970 - 1979'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.701',
            'Sejarah Awal Vietnam sampai Tahun 939',
            NULL,
            '959.701 Sejarah Awal Vietnam sampai Tahun 939',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.701 Sejarah Awal Vietnam sampai Tahun 939"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.702',
            'Sejarah Vietnam Tahun 939 - 1883',
            NULL,
            '959.702 Sejarah Vietnam Tahun 939 - 1883',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.702 Sejarah Vietnam Tahun 939 - 1883"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.703',
            'Sejarah Vietnam Periode Penjajahan Prancis Tahun 1883 - 1945',
            NULL,
            '959.703 Sejarah Vietnam Periode Penjajahan Prancis Tahun 1883 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"karya komprehensif tentang Indochina Prancis masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.703 Sejarah Vietnam Periode Penjajahan Prancis Tahun 1883 - 1945"}]'::jsonb,
            26,
            'karya komprehensif tentang Indochina Prancis masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.704',
            'Sejarah Vietnam Tahun 1945 - 1975',
            NULL,
            '959.704 Sejarah Vietnam Tahun 1945 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Vietnam abad 20, masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.704 Sejarah Vietnam Tahun 1945 - 1975"}]'::jsonb,
            27,
            'sejarah Vietnam abad 20, masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.801',
            'Sejarah Awal Indonesia Sejarah indonesia zaman purba, sejarah indonesia zaman prasejarah masuk ke kelas ini.',
            NULL,
            '959.801 Sejarah Awal Indonesia Sejarah indonesia zaman purba, sejarah indonesia zaman prasejarah masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.801 Sejarah Awal Indonesia Sejarah indonesia zaman purba, sejarah indonesia zaman prasejarah masuk ke kelas ini."}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.802',
            'Sejarah Indonesia Tahun 1602 - 1945 Sejarah datangnya bangsa Eropa di Kepulauan Nusantara masuk ke kelas ini.',
            NULL,
            '959.802 Sejarah Indonesia Tahun 1602 - 1945 Sejarah datangnya bangsa Eropa di Kepulauan Nusantara masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Sejarah Indonesia periode penjajahan Portugis dan Spanyol masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang sejarah Indonesia pra kemerdekaan, karya komprehensif tentang sejarah Indonesia periode"},{"type":"note","text":"kolonial, karya komprehensif tentang sejarah Indonesia periode penjajahan bangsa Eropa."},{"type":"note","text":"Begitu juga peperangan di Indonesia sebelum kemerdekaan melawan Portugis dan Spanyol (Perang Malaka, Perang Nuku, dan lain-"},{"type":"note","text":"lain)."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.802 Sejarah Indonesia Tahun 1602 - 1945 Sejarah datangnya bangsa Eropa di Kepulauan Nusantara masuk ke kelas ini."}]'::jsonb,
            2,
            'Sejarah Indonesia periode penjajahan Portugis dan Spanyol masuk ke kelas ini.
Begitu juga karya komprehensif tentang sejarah Indonesia pra kemerdekaan, karya komprehensif tentang sejarah Indonesia periode
kolonial, karya komprehensif tentang sejarah Indonesia periode penjajahan bangsa Eropa.
Begitu juga peperangan di Indonesia sebelum kemerdekaan melawan Portugis dan Spanyol (Perang Malaka, Perang Nuku, dan lain-
lain).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.803',
            'Sejarah Indonesia Tahun 1945 - 1998, Periode Republik Indonesia, Sejarah Indonesia pada Masa Kemerdekaan Sejarah',
            NULL,
            '959.803 Sejarah Indonesia Tahun 1945 - 1998, Periode Republik Indonesia, Sejarah Indonesia pada Masa Kemerdekaan Sejarah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Indonesia abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Proklamasi Kemerdekaan Republik Indonesia 17 Agustus 1945, sejarah umum perjuangan mempertahankan kemerdekaan"},{"type":"note","text":"Indonesia, karya komprehensif tentang sejarah Indonesia pasca kemerdekaan."},{"type":"note","text":"Begitu juga Agresi Militer Belanda, perjanjian-perjanjian damai selama perang kemerdekaan (Pejanjian Linggarjati, Perjanjian Renville,"},{"type":"note","text":"Perjanjian Roem-Royen, Konferensi Meja Bundar/KNB, dan lain-lain)."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.803 Sejarah Indonesia Tahun 1945 - 1998, Periode Republik Indonesia, Sejarah Indonesia pada Masa Kemerdekaan Sejarah"}]'::jsonb,
            3,
            'Indonesia abad 20 masuk ke kelas ini.
Begitu juga Proklamasi Kemerdekaan Republik Indonesia 17 Agustus 1945, sejarah umum perjuangan mempertahankan kemerdekaan
Indonesia, karya komprehensif tentang sejarah Indonesia pasca kemerdekaan.
Begitu juga Agresi Militer Belanda, perjanjian-perjanjian damai selama perang kemerdekaan (Pejanjian Linggarjati, Perjanjian Renville,
Perjanjian Roem-Royen, Konferensi Meja Bundar/KNB, dan lain-lain).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.804',
            'Sejarah Indonesia Tahun 1998 Sejarah gerakan reformasi Indonesia tahun 1998, sejarah Indonesia Orde Reformasi masuk',
            NULL,
            '959.804 Sejarah Indonesia Tahun 1998 Sejarah gerakan reformasi Indonesia tahun 1998, sejarah Indonesia Orde Reformasi masuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":4,"raw_title":"959.804 Sejarah Indonesia Tahun 1998 Sejarah gerakan reformasi Indonesia tahun 1998, sejarah Indonesia Orde Reformasi masuk"}]'::jsonb,
            4,
            'ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.811',
            'Aceh, Sejarah Aceh Sejarah Nanggroe Aceh Darussalam, sejarah Daerah Istimewa Aceh masuk ke kelas ini.',
            NULL,
            '959.811 Aceh, Sejarah Aceh Sejarah Nanggroe Aceh Darussalam, sejarah Daerah Istimewa Aceh masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Perang Aceh melawan penjajah Belanda 959.81102 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":5,"raw_title":"959.811 Aceh, Sejarah Aceh Sejarah Nanggroe Aceh Darussalam, sejarah Daerah Istimewa Aceh masuk ke kelas ini."}]'::jsonb,
            5,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Perang Aceh melawan penjajah Belanda 959.81102 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.812',
            'Sumatera Utara, Sejarah Sumatera Utara',
            NULL,
            '959.812 Sumatera Utara, Sejarah Sumatera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sumatera Utara periode VOC 959.812021 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":10,"raw_title":"959.812 Sumatera Utara, Sejarah Sumatera Utara"}]'::jsonb,
            10,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sumatera Utara periode VOC 959.812021 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.813',
            'Sumatera Barat, Sejarah Sumatera Barat',
            NULL,
            '959.813 Sumatera Barat, Sejarah Sumatera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sumatera Barat zaman Jepang 912.598130224 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":17,"raw_title":"959.813 Sumatera Barat, Sejarah Sumatera Barat"}]'::jsonb,
            17,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sumatera Barat zaman Jepang 912.598130224 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814',
            'Riau dan Kepulauan Riau, Sejarah Riau dan Kepulauan Riau Keterangan: dalam DDC 23 notasi -59814 hanya digunakan',
            NULL,
            '959.814 Riau dan Kepulauan Riau, Sejarah Riau dan Kepulauan Riau Keterangan: dalam DDC 23 notasi -59814 hanya digunakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"untuk Riau dan notasi -598192 untuk Kepulauan Riau."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kepulauan Riau saja; kelaskan di 959.8143 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":21,"raw_title":"959.814 Riau dan Kepulauan Riau, Sejarah Riau dan Kepulauan Riau Keterangan: dalam DDC 23 notasi -59814 hanya digunakan"}]'::jsonb,
            21,
            'untuk Riau dan notasi -598192 untuk Kepulauan Riau.
Jangan digunakan untuk sejarah Kepulauan Riau saja; kelaskan di 959.8143 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [951.036 … 959.814] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
