-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [987.064 … 997.11024] (Bagian 30 dari 30)
-- Total Entri: 49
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.064'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.064',
            'Sejarah Venezuela mulai Tahun 1989',
            NULL,
            '987.064 Sejarah Venezuela mulai Tahun 1989',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Venezuela periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"987.064 Sejarah Venezuela mulai Tahun 1989"}]'::jsonb,
            10,
            'Sejarah Venezuela periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.101',
            'Sejarah Awal Guyana sampai Tahun 1815',
            NULL,
            '988.101 Sejarah Awal Guyana sampai Tahun 1815',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.101 Sejarah Awal Guyana sampai Tahun 1815"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.102',
            'Sejarah Guyana Tahun 1815 - 1945',
            NULL,
            '988.102 Sejarah Guyana Tahun 1815 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.102 Sejarah Guyana Tahun 1815 - 1945"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.103',
            'Sejarah Guyana mulai Tahun 1945',
            NULL,
            '988.103 Sejarah Guyana mulai Tahun 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Guyana abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Guyana periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.103 Sejarah Guyana mulai Tahun 1945"}]'::jsonb,
            10,
            'Sejarah Guyana abad 20 masuk ke kelas ini.
Begitu juga sejarah Guyana periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.201',
            'Sejarah Awal Guiana Prancis sampai Tahun 1815',
            NULL,
            '988.201 Sejarah Awal Guiana Prancis sampai Tahun 1815',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.201 Sejarah Awal Guiana Prancis sampai Tahun 1815"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.202',
            'Sejarah Guiana Prancis Tahun 1815 - 1945',
            NULL,
            '988.202 Sejarah Guiana Prancis Tahun 1815 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"988.202 Sejarah Guiana Prancis Tahun 1815 - 1945"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.203',
            'Sejarah Guiana Prancis mulai Tahun 1945',
            NULL,
            '988.203 Sejarah Guiana Prancis mulai Tahun 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Guiana Prancis abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Guiana Prancis periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"988.203 Sejarah Guiana Prancis mulai Tahun 1945"}]'::jsonb,
            11,
            'Sejarah Guiana Prancis abad 20 masuk ke kelas ini.
Begitu juga sejarah Guiana Prancis periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.301',
            'Sejarah Awal Suriname sampai Tahun 1815',
            NULL,
            '988.301 Sejarah Awal Suriname sampai Tahun 1815',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"988.301 Sejarah Awal Suriname sampai Tahun 1815"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.302',
            'Sejarah Suriname Tahun 1815 - 1945',
            NULL,
            '988.302 Sejarah Suriname Tahun 1815 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"988.302 Sejarah Suriname Tahun 1815 - 1945"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.303',
            'Sejarah Suriname mulai Tahun 1945',
            NULL,
            '988.303 Sejarah Suriname mulai Tahun 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Suriname abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Suriname periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"988.303 Sejarah Suriname mulai Tahun 1945"}]'::jsonb,
            11,
            'Sejarah Suriname abad 20 masuk ke kelas ini.
Begitu juga sejarah Suriname periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.201',
            'Sejarah Awal Paraguay sampai Tahun 1524',
            NULL,
            '989.201 Sejarah Awal Paraguay sampai Tahun 1524',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"989.201 Sejarah Awal Paraguay sampai Tahun 1524"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.202',
            'Sejarah Paraguay Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1524 - 1537',
            NULL,
            '989.202 Sejarah Paraguay Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1524 - 1537',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"989.202 Sejarah Paraguay Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1524 - 1537"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.203',
            'Sejarah Paraguay Periode Kolonial Tahun 1537 - 1811',
            NULL,
            '989.203 Sejarah Paraguay Periode Kolonial Tahun 1537 - 1811',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Paraguay periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.203 Sejarah Paraguay Periode Kolonial Tahun 1537 - 1811"}]'::jsonb,
            12,
            'Sejarah Paraguay periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.204',
            'Sejarah Perjuangan Kemerdekaan Paraguay Tahun 1811 - 1814',
            NULL,
            '989.204 Sejarah Perjuangan Kemerdekaan Paraguay Tahun 1811 - 1814',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.204 Sejarah Perjuangan Kemerdekaan Paraguay Tahun 1811 - 1814"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.205',
            'Sejarah Paraguay Periode Kediktatoran Tahun 1814 - 1870',
            NULL,
            '989.205 Sejarah Paraguay Periode Kediktatoran Tahun 1814 - 1870',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Paraguay abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Perang Paraguay/Perang Aliansi Tiga tahun 1865 - 1870."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.205 Sejarah Paraguay Periode Kediktatoran Tahun 1814 - 1870"}]'::jsonb,
            12,
            'Sejarah Paraguay abad 19 masuk ke kelas ini.
Begitu juga Perang Paraguay/Perang Aliansi Tiga tahun 1865 - 1870.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.206'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.206',
            'Sejarah Paraguay Tahun 1870 - 1902',
            NULL,
            '989.206 Sejarah Paraguay Tahun 1870 - 1902',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.206 Sejarah Paraguay Tahun 1870 - 1902"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.207'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.207',
            'Sejarah Paraguay Tahun 1902 - 1989',
            NULL,
            '989.207 Sejarah Paraguay Tahun 1902 - 1989',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.207 Sejarah Paraguay Tahun 1902 - 1989"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.501',
            'Sejarah Awal Uruguay sampai Tahun 1516',
            NULL,
            '989.501 Sejarah Awal Uruguay sampai Tahun 1516',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.501 Sejarah Awal Uruguay sampai Tahun 1516"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.502',
            'Sejarah Uruguay Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1516 - 1724',
            NULL,
            '989.502 Sejarah Uruguay Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1516 - 1724',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.502 Sejarah Uruguay Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1516 - 1724"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.503',
            'Sejarah Uruguay Periode Kolonial Tahun 1724 - 1811',
            NULL,
            '989.503 Sejarah Uruguay Periode Kolonial Tahun 1724 - 1811',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Uruguay periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.503 Sejarah Uruguay Periode Kolonial Tahun 1724 - 1811"}]'::jsonb,
            12,
            'Sejarah Uruguay periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.504',
            'Sejarah Perjuangan Kemerdekaan Uruguay Tahun 1811 - 1830',
            NULL,
            '989.504 Sejarah Perjuangan Kemerdekaan Uruguay Tahun 1811 - 1830',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":13,"raw_title":"989.504 Sejarah Perjuangan Kemerdekaan Uruguay Tahun 1811 - 1830"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.505',
            'Periode Republik Uruguay mulai Tahun 1830',
            NULL,
            '989.505 Periode Republik Uruguay mulai Tahun 1830',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Uruguay abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":13,"raw_title":"989.505 Periode Republik Uruguay mulai Tahun 1830"}]'::jsonb,
            13,
            'Sejarah Uruguay abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.506'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.506',
            'Sejarah Uruguay Tahun 1886 - 1985',
            NULL,
            '989.506 Sejarah Uruguay Tahun 1886 - 1985',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Uruguay periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":13,"raw_title":"989.506 Sejarah Uruguay Tahun 1886 - 1985"}]'::jsonb,
            13,
            'Sejarah Uruguay periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.2074'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.2074',
            'Sejarah Paraguay mulai Tahun 1989',
            NULL,
            '989.2074 Sejarah Paraguay mulai Tahun 1989',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.207' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Paraguay periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.2074 Sejarah Paraguay mulai Tahun 1989"}]'::jsonb,
            12,
            'Sejarah Paraguay periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.20716'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.20716',
            'Perang Chaco Tahun 1933 - 1935',
            NULL,
            '989.20716 Perang Chaco Tahun 1933 - 1935',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989.207' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.20716 Perang Chaco Tahun 1933 - 1935"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.021',
            'Sejarah Selandia Baru Periode Crown Colony Tahun 1840 - 1853',
            NULL,
            '993.021 Sejarah Selandia Baru Periode Crown Colony Tahun 1840 - 1853',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"993.021 Sejarah Selandia Baru Periode Crown Colony Tahun 1840 - 1853"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.022',
            'Sejarah Selandia Baru Periode Pemerintahan Provinsi Tahun 1853 - 1876 Karya komprehensif tentang Perang Selandia',
            NULL,
            '993.022 Sejarah Selandia Baru Periode Pemerintahan Provinsi Tahun 1853 - 1876 Karya komprehensif tentang Perang Selandia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Baru masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"993.022 Sejarah Selandia Baru Periode Pemerintahan Provinsi Tahun 1853 - 1876 Karya komprehensif tentang Perang Selandia"}]'::jsonb,
            2,
            'Baru masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.023',
            'Sejarah Selandia Baru Periode Pemerintahan Terpusat Tahun 1876 - 1908',
            NULL,
            '993.023 Sejarah Selandia Baru Periode Pemerintahan Terpusat Tahun 1876 - 1908',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"993.023 Sejarah Selandia Baru Periode Pemerintahan Terpusat Tahun 1876 - 1908"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.92',
            'Sejarah Provinsi Solomon Utara',
            NULL,
            '995.92 Sejarah Provinsi Solomon Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.92 Sejarah Provinsi Solomon Utara"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.93',
            'Sejarah Pulau Solomon',
            NULL,
            '995.93 Sejarah Pulau Solomon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.93 Sejarah Pulau Solomon"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.95',
            'Sejarah Vanuatu',
            NULL,
            '995.95 Sejarah Vanuatu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.95 Sejarah Vanuatu"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.97',
            'Sejarah Kaledonia Baru',
            NULL,
            '995.97 Sejarah Kaledonia Baru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Polinesia dan Negara-negara Kepulauan Pasifik"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.97 Sejarah Kaledonia Baru"}]'::jsonb,
            5,
            'Polinesia dan Negara-negara Kepulauan Pasifik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.301',
            'Sejarah Awal Papua Nugini sampai Tahun 1884',
            NULL,
            '995.301 Sejarah Awal Papua Nugini sampai Tahun 1884',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995.301 Sejarah Awal Papua Nugini sampai Tahun 1884"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.302',
            'Sejarah Papua Nugini Tahun 1884 - 1942 Sejarah Papua Nugini abad 20 masuk ke kelas ini.',
            NULL,
            '995.302 Sejarah Papua Nugini Tahun 1884 - 1942 Sejarah Papua Nugini abad 20 masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995.302 Sejarah Papua Nugini Tahun 1884 - 1942 Sejarah Papua Nugini abad 20 masuk ke kelas ini."}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.303',
            'Sejarah Papua Nugini Periode Perang Dunia II Tahun 1942 - 1945',
            NULL,
            '995.303 Sejarah Papua Nugini Periode Perang Dunia II Tahun 1942 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995.303 Sejarah Papua Nugini Periode Perang Dunia II Tahun 1942 - 1945"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.304',
            'Sejarah Papua Nugini Tahun 1945 - 1975',
            NULL,
            '995.304 Sejarah Papua Nugini Tahun 1945 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.304 Sejarah Papua Nugini Tahun 1945 - 1975"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.305',
            'Sejarah Papua Nugini Periode Kemerdekaan mulai Tahun 1975 Sejarah Papua Nugini periode sekarang masuk ke kelas ini.',
            NULL,
            '995.305 Sejarah Papua Nugini Periode Kemerdekaan mulai Tahun 1975 Sejarah Papua Nugini periode sekarang masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.305 Sejarah Papua Nugini Periode Kemerdekaan mulai Tahun 1975 Sejarah Papua Nugini periode sekarang masuk ke kelas ini."}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.81',
            'Sejarah Kiribati',
            NULL,
            '996.81 Sejarah Kiribati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.81 Sejarah Kiribati"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.82',
            'Sejarah Tuvalu',
            NULL,
            '996.82 Sejarah Tuvalu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.82 Sejarah Tuvalu"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.83',
            'Sejarah Kepulauan Marshall',
            NULL,
            '996.83 Sejarah Kepulauan Marshall',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.83 Sejarah Kepulauan Marshall"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.85',
            'Sejarah Kepulauan Nauru',
            NULL,
            '996.85 Sejarah Kepulauan Nauru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Hawaii dan Pulau-pulau Pasifik Tengah Utara"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.85 Sejarah Kepulauan Nauru"}]'::jsonb,
            7,
            'Hawaii dan Pulau-pulau Pasifik Tengah Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.99',
            'Sejarah Pulau-pulau Lainnya di Kawasan Pasifik',
            NULL,
            '996.99 Sejarah Pulau-pulau Lainnya di Kawasan Pasifik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Negara-negara Kepulauan Atlantik"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"996.99 Sejarah Pulau-pulau Lainnya di Kawasan Pasifik"}]'::jsonb,
            8,
            'Negara-negara Kepulauan Atlantik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.902',
            'Sejarah Awal Hawaii sampai Tahun 1898 Sejarah Kerajaan Hawaii tahun 1810 - 1893, sejarah Republik Hawaii tahun 1893 -',
            NULL,
            '996.902 Sejarah Awal Hawaii sampai Tahun 1898 Sejarah Kerajaan Hawaii tahun 1810 - 1893, sejarah Republik Hawaii tahun 1893 -',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"1898 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.902 Sejarah Awal Hawaii sampai Tahun 1898 Sejarah Kerajaan Hawaii tahun 1810 - 1893, sejarah Republik Hawaii tahun 1893 -"}]'::jsonb,
            7,
            '1898 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.903',
            'Sejarah Hawaii Periode Teritorial Tahun 1898 - 1959 Sejarah Hawaii abad 20 masuk ke kelas ini.',
            NULL,
            '996.903 Sejarah Hawaii Periode Teritorial Tahun 1898 - 1959 Sejarah Hawaii abad 20 masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.903 Sejarah Hawaii Periode Teritorial Tahun 1898 - 1959 Sejarah Hawaii abad 20 masuk ke kelas ini."}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.904',
            'Sejarah Hawaii Periode Negara Bagian mulai Tahun 1959 Sejarah Hawaii sebagai bagian dari Amerika Serikat masuk ke',
            NULL,
            '996.904 Sejarah Hawaii Periode Negara Bagian mulai Tahun 1959 Sejarah Hawaii sebagai bagian dari Amerika Serikat masuk ke',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Begitu juga sejarah Hawaii periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"996.904 Sejarah Hawaii Periode Negara Bagian mulai Tahun 1959 Sejarah Hawaii sebagai bagian dari Amerika Serikat masuk ke"}]'::jsonb,
            8,
            'kelas ini.
Begitu juga sejarah Hawaii periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997.11',
            'Sejarah Pulau Falkland, Sejarah Pulau Malvinas',
            NULL,
            '997.11 Sejarah Pulau Falkland, Sejarah Pulau Malvinas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '997.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997.11 Sejarah Pulau Falkland, Sejarah Pulau Malvinas"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997.1101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997.1101',
            'Sejarah Pulau Falkland sampai Tahun 1832 Sejarah Pulau Falkland periode kolonial pendudukan Prancis, Inggris, dan',
            NULL,
            '997.1101 Sejarah Pulau Falkland sampai Tahun 1832 Sejarah Pulau Falkland periode kolonial pendudukan Prancis, Inggris, dan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '997.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Argentina masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997.1101 Sejarah Pulau Falkland sampai Tahun 1832 Sejarah Pulau Falkland periode kolonial pendudukan Prancis, Inggris, dan"}]'::jsonb,
            8,
            'Argentina masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997.1102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997.1102',
            'Sejarah Pulau Falkland Periode Penjajahan Inggris mulai Tahun 1832 Sejarah Pulau Falkland abad 19 masuk ke kelas ini.',
            NULL,
            '997.1102 Sejarah Pulau Falkland Periode Penjajahan Inggris mulai Tahun 1832 Sejarah Pulau Falkland abad 19 masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '997.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997.1102 Sejarah Pulau Falkland Periode Penjajahan Inggris mulai Tahun 1832 Sejarah Pulau Falkland abad 19 masuk ke kelas ini."}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997.11024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997.11024',
            'Perang Falkland Tahun 1982 Perang Malvinas masuk ke kelas ini.',
            NULL,
            '997.11024 Perang Falkland Tahun 1982 Perang Malvinas masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '997.1102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997.11024 Perang Falkland Tahun 1982 Perang Malvinas masuk ke kelas ini."}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [987.064 … 997.11024] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
