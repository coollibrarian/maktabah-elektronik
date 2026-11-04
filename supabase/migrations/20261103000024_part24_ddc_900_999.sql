-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [959.8423 … 959.81435] (Bagian 24 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8423',
            'Sejarah Minahasa Utara dan Bitung',
            NULL,
            '959.8423 Sejarah Minahasa Utara dan Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.8423 Sejarah Minahasa Utara dan Bitung"}]'::jsonb,
            82,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8424',
            'Sejarah Manado dan Tomohon',
            NULL,
            '959.8424 Sejarah Manado dan Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":83,"raw_title":"959.8424 Sejarah Manado dan Tomohon"}]'::jsonb,
            83,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8425',
            'Sejarah Minahasa dan sekitarnya',
            NULL,
            '959.8425 Sejarah Minahasa dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Minahasa Selatan dan Minahasa Tenggara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":83,"raw_title":"959.8425 Sejarah Minahasa dan sekitarnya"}]'::jsonb,
            83,
            'Begitu juga sejarah Minahasa Selatan dan Minahasa Tenggara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8426',
            'Sejarah Bolaang Mongondow dan sekitarnya',
            NULL,
            '959.8426 Sejarah Bolaang Mongondow dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.8426 Sejarah Bolaang Mongondow dan sekitarnya"}]'::jsonb,
            84,
            'Begitu juga sejarah Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8427'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8427',
            'Sejarah Kotamobagu',
            NULL,
            '959.8427 Sejarah Kotamobagu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Gorontalo"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.8427 Sejarah Kotamobagu"}]'::jsonb,
            84,
            'Begitu juga sejarah Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Gorontalo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8431',
            'Sejarah Bone Bolango dan Kota Gorontalo',
            NULL,
            '959.8431 Sejarah Bone Bolango dan Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":85,"raw_title":"959.8431 Sejarah Bone Bolango dan Kota Gorontalo"}]'::jsonb,
            85,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8432',
            'Sejarah Kabupaten Gorontalo dan Gorontalo Utara',
            NULL,
            '959.8432 Sejarah Kabupaten Gorontalo dan Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":85,"raw_title":"959.8432 Sejarah Kabupaten Gorontalo dan Gorontalo Utara"}]'::jsonb,
            85,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8433',
            'Sejarah Boalemo dan Pohuwato',
            NULL,
            '959.8433 Sejarah Boalemo dan Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":86,"raw_title":"959.8433 Sejarah Boalemo dan Pohuwato"}]'::jsonb,
            86,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8441',
            'Sejarah Buol dan Toli Toli',
            NULL,
            '959.8441 Sejarah Buol dan Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":86,"raw_title":"959.8441 Sejarah Buol dan Toli Toli"}]'::jsonb,
            86,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8442',
            'Sejarah Parigi Moutong dan Donggala',
            NULL,
            '959.8442 Sejarah Parigi Moutong dan Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.8442 Sejarah Parigi Moutong dan Donggala"}]'::jsonb,
            87,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8443',
            'Sejarah Palu dan Sigi',
            NULL,
            '959.8443 Sejarah Palu dan Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.8443 Sejarah Palu dan Sigi"}]'::jsonb,
            87,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8444',
            'Sejarah Poso dan sekitarnya',
            NULL,
            '959.8444 Sejarah Poso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Morowali dan Morowali Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":88,"raw_title":"959.8444 Sejarah Poso dan sekitarnya"}]'::jsonb,
            88,
            'Begitu juga sejarah Morowali dan Morowali Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8445',
            'Sejarah Banggai dan sekitarnya',
            NULL,
            '959.8445 Sejarah Banggai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banggai Kepulauan, Banggai Laut dan Tojo Una-Una."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":88,"raw_title":"959.8445 Sejarah Banggai dan sekitarnya"}]'::jsonb,
            88,
            'Begitu juga sejarah Banggai Kepulauan, Banggai Laut dan Tojo Una-Una.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8461'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8461',
            'Sejarah Mamuju Utara dan Mamuju',
            NULL,
            '959.8461 Sejarah Mamuju Utara dan Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":89,"raw_title":"959.8461 Sejarah Mamuju Utara dan Mamuju"}]'::jsonb,
            89,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8462',
            'Sejarah Mamasa dan Mamuju Tengah',
            NULL,
            '959.8462 Sejarah Mamasa dan Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.8462 Sejarah Mamasa dan Mamuju Tengah"}]'::jsonb,
            90,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8463',
            'Sejarah Majene dan Polewali Mandar',
            NULL,
            '959.8463 Sejarah Majene dan Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.8463 Sejarah Majene dan Polewali Mandar"}]'::jsonb,
            90,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8471'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8471',
            'Sejarah Luwu Utara dan Luwu Timur',
            NULL,
            '959.8471 Sejarah Luwu Utara dan Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":91,"raw_title":"959.8471 Sejarah Luwu Utara dan Luwu Timur"}]'::jsonb,
            91,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8472',
            'Sejarah Luwu dan Palopo',
            NULL,
            '959.8472 Sejarah Luwu dan Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":91,"raw_title":"959.8472 Sejarah Luwu dan Palopo"}]'::jsonb,
            91,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8473',
            'Sejarah Tana Toraja dan Toraja Utara',
            NULL,
            '959.8473 Sejarah Tana Toraja dan Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.8473 Sejarah Tana Toraja dan Toraja Utara"}]'::jsonb,
            92,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8474'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8474',
            'Sejarah Enrekang dan sekitarnya',
            NULL,
            '959.8474 Sejarah Enrekang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pinrang dan Sidenreng Rappang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.8474 Sejarah Enrekang dan sekitarnya"}]'::jsonb,
            92,
            'Begitu juga sejarah Pinrang dan Sidenreng Rappang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8475',
            'Sejarah Barru dan sekitarnya',
            NULL,
            '959.8475 Sejarah Barru dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pare Pare, Soppeng dan Pangkajene Kepulauan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":93,"raw_title":"959.8475 Sejarah Barru dan sekitarnya"}]'::jsonb,
            93,
            'Begitu juga sejarah Pare Pare, Soppeng dan Pangkajene Kepulauan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8476'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8476',
            'Sejarah Wajo dan Bone',
            NULL,
            '959.8476 Sejarah Wajo dan Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":94,"raw_title":"959.8476 Sejarah Wajo dan Bone"}]'::jsonb,
            94,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8477',
            'Sejarah Makassar dan sekitarnya',
            NULL,
            '959.8477 Sejarah Makassar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Maros dan Gowa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":94,"raw_title":"959.8477 Sejarah Makassar dan sekitarnya"}]'::jsonb,
            94,
            'Begitu juga sejarah Maros dan Gowa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8478'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8478',
            'Sejarah Takalar dan sekitarnya',
            NULL,
            '959.8478 Sejarah Takalar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jeneponto dan Bantaeng."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":95,"raw_title":"959.8478 Sejarah Takalar dan sekitarnya"}]'::jsonb,
            95,
            'Begitu juga sejarah Jeneponto dan Bantaeng.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8479'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8479',
            'Sejarah Sinjai dan sekitarnya',
            NULL,
            '959.8479 Sejarah Sinjai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bulukumba dan Kepulauan Selayar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":96,"raw_title":"959.8479 Sejarah Sinjai dan sekitarnya"}]'::jsonb,
            96,
            'Begitu juga sejarah Bulukumba dan Kepulauan Selayar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8481'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8481',
            'Sejarah Kolaka Utara dan Konawe Utara',
            NULL,
            '959.8481 Sejarah Kolaka Utara dan Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":96,"raw_title":"959.8481 Sejarah Kolaka Utara dan Konawe Utara"}]'::jsonb,
            96,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8482',
            'Sejarah Kolaka dan sekitarnya',
            NULL,
            '959.8482 Sejarah Kolaka dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kolaka Timur dan Konawe."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.8482 Sejarah Kolaka dan sekitarnya"}]'::jsonb,
            97,
            'Begitu juga sejarah Kolaka Timur dan Konawe.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8483',
            'Sejarah Kendari dan sekitarnya',
            NULL,
            '959.8483 Sejarah Kendari dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Konawe Selatan, Bombana, dan Konawe Kepulauan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.8483 Sejarah Kendari dan sekitarnya"}]'::jsonb,
            97,
            'Begitu juga sejarah Konawe Selatan, Bombana, dan Konawe Kepulauan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8484',
            'Sejarah Muna dan Buton Utara',
            NULL,
            '959.8484 Sejarah Muna dan Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":98,"raw_title":"959.8484 Sejarah Muna dan Buton Utara"}]'::jsonb,
            98,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8485'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8485',
            'Sejarah Buton dan sekitarnya',
            NULL,
            '959.8485 Sejarah Buton dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bau Bau dan Wakatobi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":99,"raw_title":"959.8485 Sejarah Buton dan sekitarnya"}]'::jsonb,
            99,
            'Begitu juga sejarah Bau Bau dan Wakatobi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8521',
            'Sejarah Buru dan Buru Selatan',
            NULL,
            '959.8521 Sejarah Buru dan Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":100,"raw_title":"959.8521 Sejarah Buru dan Buru Selatan"}]'::jsonb,
            100,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8522',
            'Sejarah Seram Bagian Barat dan sekitarnya',
            NULL,
            '959.8522 Sejarah Seram Bagian Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ambon, Maluku Tengah, dan Seram Bagian Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":100,"raw_title":"959.8522 Sejarah Seram Bagian Barat dan sekitarnya"}]'::jsonb,
            100,
            'Begitu juga sejarah Ambon, Maluku Tengah, dan Seram Bagian Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8523',
            'Sejarah Maluku Barat Daya dan Maluku Tenggara Barat',
            NULL,
            '959.8523 Sejarah Maluku Barat Daya dan Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":101,"raw_title":"959.8523 Sejarah Maluku Barat Daya dan Maluku Tenggara Barat"}]'::jsonb,
            101,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8524'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8524',
            'Sejarah Maluku Tenggara dan sekitarnya',
            NULL,
            '959.8524 Sejarah Maluku Tenggara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tual dan Kepulauan Aru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":102,"raw_title":"959.8524 Sejarah Maluku Tenggara dan sekitarnya"}]'::jsonb,
            102,
            'Begitu juga sejarah Tual dan Kepulauan Aru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8541',
            'Sejarah Kepulauan Sula dan Pulau Taliabu',
            NULL,
            '959.8541 Sejarah Kepulauan Sula dan Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":103,"raw_title":"959.8541 Sejarah Kepulauan Sula dan Pulau Taliabu"}]'::jsonb,
            103,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8542',
            'Sejarah Halmahera Selatan dan sekitarnya',
            NULL,
            '959.8542 Sejarah Halmahera Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tidore, Ternate."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":103,"raw_title":"959.8542 Sejarah Halmahera Selatan dan sekitarnya"}]'::jsonb,
            103,
            'Begitu juga sejarah Tidore, Ternate.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8543',
            'Sejarah Halmahera Timur dan Halmahera Tengah',
            NULL,
            '959.8543 Sejarah Halmahera Timur dan Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":104,"raw_title":"959.8543 Sejarah Halmahera Timur dan Halmahera Tengah"}]'::jsonb,
            104,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8544'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8544',
            'Sejarah Halmahera Barat dan sekitarnya',
            NULL,
            '959.8544 Sejarah Halmahera Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Halmahera Utara dan Pulau Morotai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":104,"raw_title":"959.8544 Sejarah Halmahera Barat dan sekitarnya"}]'::jsonb,
            104,
            'Begitu juga sejarah Halmahera Utara dan Pulau Morotai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8621',
            'Sejarah Jembrana dan Buleleng',
            NULL,
            '959.8621 Sejarah Jembrana dan Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":105,"raw_title":"959.8621 Sejarah Jembrana dan Buleleng"}]'::jsonb,
            105,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8622',
            'Sejarah Denpasar dan Tabanan',
            NULL,
            '959.8622 Sejarah Denpasar dan Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.8622 Sejarah Denpasar dan Tabanan"}]'::jsonb,
            106,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8623',
            'Sejarah Badung dan Gianyar',
            NULL,
            '959.8623 Sejarah Badung dan Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.8623 Sejarah Badung dan Gianyar"}]'::jsonb,
            106,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8624'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8624',
            'Sejarah Klungkung dan sekitarnya',
            NULL,
            '959.8624 Sejarah Klungkung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Karangasem dan Bangli."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":107,"raw_title":"959.8624 Sejarah Klungkung dan sekitarnya"}]'::jsonb,
            107,
            'Begitu juga sejarah Karangasem dan Bangli.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8651',
            'Sejarah Mataram dan sekitarnya',
            NULL,
            '959.8651 Sejarah Mataram dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":107,"raw_title":"959.8651 Sejarah Mataram dan sekitarnya"}]'::jsonb,
            107,
            'Begitu juga sejarah Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8652',
            'Sejarah Sumbawa dan Sumbawa Barat',
            NULL,
            '959.8652 Sejarah Sumbawa dan Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.8652 Sejarah Sumbawa dan Sumbawa Barat"}]'::jsonb,
            108,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8653',
            'Sejarah Dompu dan sekitarnya',
            NULL,
            '959.8653 Sejarah Dompu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Bima dan Kabupaten Bima."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":109,"raw_title":"959.8653 Sejarah Dompu dan sekitarnya"}]'::jsonb,
            109,
            'Begitu juga sejarah Kota Bima dan Kabupaten Bima.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8681',
            'Sejarah Sumba Barat dan sekitarnya',
            NULL,
            '959.8681 Sejarah Sumba Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sumba Tengah, Sumba Barat Daya, Sumba Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.8681 Sejarah Sumba Barat dan sekitarnya"}]'::jsonb,
            110,
            'Begitu juga sejarah Sumba Tengah, Sumba Barat Daya, Sumba Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8682',
            'Sejarah Manggarai dan sekitarnya',
            NULL,
            '959.8682 Sejarah Manggarai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Manggarai Barat dan Manggarai Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.8682 Sejarah Manggarai dan sekitarnya"}]'::jsonb,
            110,
            'Begitu juga sejarah Manggarai Barat dan Manggarai Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8683',
            'Sejarah Ngada dan sekitarnya',
            NULL,
            '959.8683 Sejarah Ngada dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nagekeo dan Ende."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":111,"raw_title":"959.8683 Sejarah Ngada dan sekitarnya"}]'::jsonb,
            111,
            'Begitu juga sejarah Nagekeo dan Ende.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8684'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8684',
            'Sejarah Sikka dan Flores Timur',
            NULL,
            '959.8684 Sejarah Sikka dan Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":112,"raw_title":"959.8684 Sejarah Sikka dan Flores Timur"}]'::jsonb,
            112,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8685'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8685',
            'Sejarah Lembata dan Alor',
            NULL,
            '959.8685 Sejarah Lembata dan Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":112,"raw_title":"959.8685 Sejarah Lembata dan Alor"}]'::jsonb,
            112,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8686'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8686',
            'Sejarah Rote Ndao dan sekitarnya',
            NULL,
            '959.8686 Sejarah Rote Ndao dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga Kabupaten Kupang, Kota Kupang, dan Sabu Raijua."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":113,"raw_title":"959.8686 Sejarah Rote Ndao dan sekitarnya"}]'::jsonb,
            113,
            'Begitu juga Kabupaten Kupang, Kota Kupang, dan Sabu Raijua.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8687'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8687',
            'Sejarah Timor Tengah Selatan dan sekitarnya',
            NULL,
            '959.8687 Sejarah Timor Tengah Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Timor Tengah Utara, Belu, Malaka."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":114,"raw_title":"959.8687 Sejarah Timor Tengah Selatan dan sekitarnya"}]'::jsonb,
            114,
            'Begitu juga sejarah Timor Tengah Utara, Belu, Malaka.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8701',
            'Sejarah Awal Timor Timur sampai Tahun 1520',
            NULL,
            '959.8701 Sejarah Awal Timor Timur sampai Tahun 1520',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.8701 Sejarah Awal Timor Timur sampai Tahun 1520"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8702',
            'Sejarah Timor Timur Tahun 1520 - 1945',
            NULL,
            '959.8702 Sejarah Timor Timur Tahun 1520 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Timor Timur periode penjajahan Portugis masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.8702 Sejarah Timor Timur Tahun 1520 - 1945"}]'::jsonb,
            28,
            'sejarah Timor Timur periode penjajahan Portugis masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8703',
            'Sejarah Timor Timur Tahun 1945 - 1999',
            NULL,
            '959.8703 Sejarah Timor Timur Tahun 1945 - 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Timor Timur abad 20 masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Timor Timur periode integrasi dengan Indonesia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.8703 Sejarah Timor Timur Tahun 1945 - 1999"}]'::jsonb,
            28,
            'sejarah Timor Timur abad 20 masuk ke kelas ini
Begitu juga sejarah Timor Timur periode integrasi dengan Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8704',
            'Sejarah Timor Timur mulai Tahun 1999',
            NULL,
            '959.8704 Sejarah Timor Timur mulai Tahun 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Republik Demokratik Timor Timur mulai tahun 2002 masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Timor Timur periode sekarang"},{"type":"note","text":"Filipina"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.8704 Sejarah Timor Timur mulai Tahun 1999"}]'::jsonb,
            28,
            'Republik Demokratik Timor Timur mulai tahun 2002 masuk ke kelas ini
Begitu juga sejarah Timor Timur periode sekarang
Filipina'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8811',
            'Sejarah Mimika dan sekitarnya',
            NULL,
            '959.8811 Sejarah Mimika dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nabire dan Dogiyai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":115,"raw_title":"959.8811 Sejarah Mimika dan sekitarnya"}]'::jsonb,
            115,
            'Begitu juga sejarah Nabire dan Dogiyai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8812',
            'Sejarah Paniai dan sekitarnya',
            NULL,
            '959.8812 Sejarah Paniai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Intan Jaya dan Deiyai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.8812 Sejarah Paniai dan sekitarnya"}]'::jsonb,
            116,
            'Begitu juga sejarah Intan Jaya dan Deiyai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8813',
            'Sejarah Biak Numfor dan Supiori',
            NULL,
            '959.8813 Sejarah Biak Numfor dan Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.8813 Sejarah Biak Numfor dan Supiori"}]'::jsonb,
            116,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8814',
            'Sejarah Waropen dan Kepulauan Yapen',
            NULL,
            '959.8814 Sejarah Waropen dan Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.8814 Sejarah Waropen dan Kepulauan Yapen"}]'::jsonb,
            117,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8815',
            'Sejarah Puncak Jaya dan sekitarnya',
            NULL,
            '959.8815 Sejarah Puncak Jaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Puncak, Tolikara dan Lanny Jaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.8815 Sejarah Puncak Jaya dan sekitarnya"}]'::jsonb,
            117,
            'Begitu juga sejarah Puncak, Tolikara dan Lanny Jaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8816',
            'Sejarah Jayawijaya dan sekitarnya',
            NULL,
            '959.8816 Sejarah Jayawijaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mamberano Tengah, Yalimo, dan Nduga."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":118,"raw_title":"959.8816 Sejarah Jayawijaya dan sekitarnya"}]'::jsonb,
            118,
            'Begitu juga sejarah Mamberano Tengah, Yalimo, dan Nduga.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8817',
            'Sejarah Sarmi dan sekitarnya',
            NULL,
            '959.8817 Sejarah Sarmi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":119,"raw_title":"959.8817 Sejarah Sarmi dan sekitarnya"}]'::jsonb,
            119,
            'Begitu juga sejarah Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8818',
            'Sejarah Asmat dan sekitarnya',
            NULL,
            '959.8818 Sejarah Asmat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Yahukimo dan Pegunungan Bintang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":120,"raw_title":"959.8818 Sejarah Asmat dan sekitarnya"}]'::jsonb,
            120,
            'Begitu juga sejarah Yahukimo dan Pegunungan Bintang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8819',
            'Sejarah Boven Digoel dan sekitarnya',
            NULL,
            '959.8819 Sejarah Boven Digoel dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mappi dan Merauke."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":121,"raw_title":"959.8819 Sejarah Boven Digoel dan sekitarnya"}]'::jsonb,
            121,
            'Begitu juga sejarah Mappi dan Merauke.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8831',
            'Sejarah Raja Ampat dan sekitarnya',
            NULL,
            '959.8831 Sejarah Raja Ampat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":122,"raw_title":"959.8831 Sejarah Raja Ampat dan sekitarnya"}]'::jsonb,
            122,
            'Begitu juga sejarah Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8832',
            'Sejarah Fakfak dan sekitarnya',
            NULL,
            '959.8832 Sejarah Fakfak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":123,"raw_title":"959.8832 Sejarah Fakfak dan sekitarnya"}]'::jsonb,
            123,
            'Begitu juga sejarah Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8833',
            'Sejarah Kaimana dan Teluk Wondama',
            NULL,
            '959.8833 Sejarah Kaimana dan Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":124,"raw_title":"959.8833 Sejarah Kaimana dan Teluk Wondama"}]'::jsonb,
            124,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.9031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.9031',
            'Perang Filipina-Amerika Tahun 1898 - 1901',
            NULL,
            '959.9031 Perang Filipina-Amerika Tahun 1898 - 1901',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.903' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.9031 Perang Filipina-Amerika Tahun 1898 - 1901"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80025',
            'Direktori Sejarah Indonesia',
            NULL,
            '959.80025 Direktori Sejarah Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8002' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":1,"raw_title":"959.80025 Direktori Sejarah Indonesia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80072',
            'Riset Penelitian Sejarah Indonesia, Historiografi Indonesia',
            NULL,
            '959.80072 Riset Penelitian Sejarah Indonesia, Historiografi Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.80072 Riset Penelitian Sejarah Indonesia, Historiografi Indonesia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80092',
            'Ahli Sejarah Indonesia Nomor opsional: 928.99221 biografi ahli sejarah Indonesia.',
            NULL,
            '959.80092 Ahli Sejarah Indonesia Nomor opsional: 928.99221 biografi ahli sejarah Indonesia.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Penambahan Tabel 1 Subdivisi Standar untuk nomor dasar sejarah Indonesia 959.8 adalah berdasarkan instruksi DDC Edisi 23"},{"type":"note","text":"Schedule Volume 3 halaman 889."},{"type":"note","text":"Periode Historis Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.80092 Ahli Sejarah Indonesia Nomor opsional: 928.99221 biografi ahli sejarah Indonesia."}]'::jsonb,
            2,
            'Penambahan Tabel 1 Subdivisi Standar untuk nomor dasar sejarah Indonesia 959.8 adalah berdasarkan instruksi DDC Edisi 23
Schedule Volume 3 halaman 889.
Periode Historis Sejarah Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80221',
            'Sejarah Indonesia Tahun 1800 - 1808',
            NULL,
            '959.80221 Sejarah Indonesia Tahun 1800 - 1808',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.80221 Sejarah Indonesia Tahun 1800 - 1808"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80222',
            'Sejarah Indonesia Periode Herman Willem Daendels Tahun 1808 - 1811',
            NULL,
            '959.80222 Sejarah Indonesia Periode Herman Willem Daendels Tahun 1808 - 1811',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.80222 Sejarah Indonesia Periode Herman Willem Daendels Tahun 1808 - 1811"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80223',
            'Sejarah Indonesia Tahun 1811 - 1942, Perang Jawa Tahun 1825 - 1830 Perang Diponegoro tahun 1825 - 1830 masuk ke',
            NULL,
            '959.80223 Sejarah Indonesia Tahun 1811 - 1942, Perang Jawa Tahun 1825 - 1830 Perang Diponegoro tahun 1825 - 1830 masuk ke',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Begitu juga sejarah Indonesia periode Thomas Stamford Raffles tahun 1811 - 1816."},{"type":"note","text":"Begitu juga sejarah cultuurstelsel/tanam paksa periode Van Den Bosch tahun 1870."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.80223 Sejarah Indonesia Tahun 1811 - 1942, Perang Jawa Tahun 1825 - 1830 Perang Diponegoro tahun 1825 - 1830 masuk ke"}]'::jsonb,
            3,
            'kelas ini.
Begitu juga sejarah Indonesia periode Thomas Stamford Raffles tahun 1811 - 1816.
Begitu juga sejarah cultuurstelsel/tanam paksa periode Van Den Bosch tahun 1870.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.80224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.80224',
            'Sejarah Indonesia Periode Penjajahan Jepang Tahun 1942 - 1945',
            NULL,
            '959.80224 Sejarah Indonesia Periode Penjajahan Jepang Tahun 1942 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.80224 Sejarah Indonesia Periode Penjajahan Jepang Tahun 1942 - 1945"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81111',
            'Sejarah Aceh Besar',
            NULL,
            '959.81111 Sejarah Aceh Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada, Mesjid Raya, Ingin"},{"type":"note","text":"Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang Tiga, Darul Kamal,"},{"type":"note","text":"Baitussalam, Krueng Barona Jaya, Leupung, Blang Bintang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":5,"raw_title":"959.81111 Sejarah Aceh Besar"}]'::jsonb,
            5,
            'Begitu juga sejarah Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada, Mesjid Raya, Ingin
Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang Tiga, Darul Kamal,
Baitussalam, Krueng Barona Jaya, Leupung, Blang Bintang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81112',
            'Sejarah Banda Aceh',
            NULL,
            '959.81112 Sejarah Banda Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru, Ulee Kareng."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Banda Aceh periode Samudra Pasai 959.81112015 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":5,"raw_title":"959.81112 Sejarah Banda Aceh"}]'::jsonb,
            5,
            'Begitu juga sejarah Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru, Ulee Kareng.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Banda Aceh periode Samudra Pasai 959.81112015 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81113',
            'Sejarah Sabang',
            NULL,
            '959.81113 Sejarah Sabang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukakarya, Sukajaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":5,"raw_title":"959.81113 Sejarah Sabang"}]'::jsonb,
            5,
            'Begitu juga sejarah Sukakarya, Sukajaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81114',
            'Sejarah Pidie',
            NULL,
            '959.81114 Sejarah Pidie',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila, Muara Tiga, Mutiara,"},{"type":"note","text":"Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong, Mane,Glumpang"},{"type":"note","text":"Baro,Titeue."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":6,"raw_title":"959.81114 Sejarah Pidie"}]'::jsonb,
            6,
            'Begitu juga sejarah Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila, Muara Tiga, Mutiara,
Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong, Mane,Glumpang
Baro,Titeue.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81115',
            'Sejarah Pidie Jaya',
            NULL,
            '959.81115 Sejarah Pidie Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja, Trienggadeng."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":6,"raw_title":"959.81115 Sejarah Pidie Jaya"}]'::jsonb,
            6,
            'Begitu juga sejarah Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja, Trienggadeng.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81121',
            'Sejarah Aceh Barat',
            NULL,
            '959.81121 Sejarah Aceh Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante Ceureumen,"},{"type":"note","text":"Meureubo, Woyla Barat, Woyla Timur, Panton Reu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":6,"raw_title":"959.81121 Sejarah Aceh Barat"}]'::jsonb,
            6,
            'Begitu juga sejarah Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante Ceureumen,
Meureubo, Woyla Barat, Woyla Timur, Panton Reu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81122',
            'Sejarah Aceh Jaya',
            NULL,
            '959.81122 Sejarah Aceh Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah, Pasie Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":6,"raw_title":"959.81122 Sejarah Aceh Jaya"}]'::jsonb,
            6,
            'Begitu juga sejarah Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah, Pasie Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81123',
            'Sejarah Simeuleu',
            NULL,
            '959.81123 Sejarah Simeuleu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah Selatan, Alapan,"},{"type":"note","text":"Teupah Tengah, Simeulue Cut."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":6,"raw_title":"959.81123 Sejarah Simeuleu"}]'::jsonb,
            6,
            'Begitu juga sejarah Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah Selatan, Alapan,
Teupah Tengah, Simeulue Cut.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81124',
            'Sejarah Nagan Raya',
            NULL,
            '959.81124 Sejarah Nagan Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu Raya, Tripa"},{"type":"note","text":"Makmur, Beutong Ateuh Banggalang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":7,"raw_title":"959.81124 Sejarah Nagan Raya"}]'::jsonb,
            7,
            'Begitu juga sejarah Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu Raya, Tripa
Makmur, Beutong Ateuh Banggalang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81131',
            'Sejarah Aceh Tengah',
            NULL,
            '959.81131 Sejarah Aceh Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut Tawar, Atu Lintang,"},{"type":"note","text":"Jagong Jeget, Bies, Rusip Antara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":7,"raw_title":"959.81131 Sejarah Aceh Tengah"}]'::jsonb,
            7,
            'Begitu juga sejarah Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut Tawar, Atu Lintang,
Jagong Jeget, Bies, Rusip Antara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81132',
            'Sejarah Bener Meriah',
            NULL,
            '959.81132 Sejarah Bener Meriah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener Kelipah, Mesidah, Gajah"},{"type":"note","text":"Putih."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":7,"raw_title":"959.81132 Sejarah Bener Meriah"}]'::jsonb,
            7,
            'Begitu juga sejarah Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener Kelipah, Mesidah, Gajah
Putih.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81133',
            'Sejarah Gayo Lues',
            NULL,
            '959.81133 Sejarah Gayo Lues',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun Gelang,"},{"type":"note","text":"Blangjerango, Teripe Jaya, Pantan Cuaca."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":7,"raw_title":"959.81133 Sejarah Gayo Lues"}]'::jsonb,
            7,
            'Begitu juga sejarah Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun Gelang,
Blangjerango, Teripe Jaya, Pantan Cuaca.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81141',
            'Sejarah Aceh Utara',
            NULL,
            '959.81141 Sejarah Aceh Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera, Seunuddon,"},{"type":"note","text":"Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya Barat, Paya"},{"type":"note","text":"Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":8,"raw_title":"959.81141 Sejarah Aceh Utara"}]'::jsonb,
            8,
            'Begitu juga sejarah Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera, Seunuddon,
Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya Barat, Paya
Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81142',
            'Sejarah Lhokseumawe',
            NULL,
            '959.81142 Sejarah Lhokseumawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Dua, Banda Sakti, Blang Mangat, Muara Satu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":8,"raw_title":"959.81142 Sejarah Lhokseumawe"}]'::jsonb,
            8,
            'Begitu juga sejarah Muara Dua, Banda Sakti, Blang Mangat, Muara Satu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81143',
            'Sejarah Bireuen',
            NULL,
            '959.81143 Sejarah Bireuen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka, Simpang"},{"type":"note","text":"Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":8,"raw_title":"959.81143 Sejarah Bireuen"}]'::jsonb,
            8,
            'Begitu juga sejarah Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka, Simpang
Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81161',
            'Sejarah Aceh Selatan',
            NULL,
            '959.81161 Sejarah Aceh Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan, Trumon, Pasie Raja,"},{"type":"note","text":"Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia, Trumon Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":8,"raw_title":"959.81161 Sejarah Aceh Selatan"}]'::jsonb,
            8,
            'Begitu juga sejarah Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan, Trumon, Pasie Raja,
Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia, Trumon Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81162',
            'Sejarah Aceh Barat Daya',
            NULL,
            '959.81162 Sejarah Aceh Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah Sabil."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":9,"raw_title":"959.81162 Sejarah Aceh Barat Daya"}]'::jsonb,
            9,
            'Begitu juga sejarah Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah Sabil.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81163',
            'Sejarah Aceh Singkil',
            NULL,
            '959.81163 Sejarah Aceh Singkil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris, Suro Makmur,"},{"type":"note","text":"Singkohor, Kuala Baru, Pulau Banyak Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":9,"raw_title":"959.81163 Sejarah Aceh Singkil"}]'::jsonb,
            9,
            'Begitu juga sejarah Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris, Suro Makmur,
Singkohor, Kuala Baru, Pulau Banyak Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81164',
            'Sejarah Subulussalam',
            NULL,
            '959.81164 Sejarah Subulussalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":9,"raw_title":"959.81164 Sejarah Subulussalam"}]'::jsonb,
            9,
            'Begitu juga sejarah Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81171',
            'Sejarah Aceh Timur',
            NULL,
            '959.81171 Sejarah Aceh Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau Selamat, Simpang Ulim,"},{"type":"note","text":"Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur, Peureulak Barat, Sungai"},{"type":"note","text":"Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":9,"raw_title":"959.81171 Sejarah Aceh Timur"}]'::jsonb,
            9,
            'Begitu juga sejarah Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau Selamat, Simpang Ulim,
Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur, Peureulak Barat, Sungai
Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81172',
            'Sejarah Langsa',
            NULL,
            '959.81172 Sejarah Langsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":9,"raw_title":"959.81172 Sejarah Langsa"}]'::jsonb,
            9,
            'Begitu juga sejarah Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81173',
            'Sejarah Aceh Tamiang',
            NULL,
            '959.81173 Sejarah Aceh Tamiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang Hulu, Rantau,"},{"type":"note","text":"Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sumatera Utara"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":10,"raw_title":"959.81173 Sejarah Aceh Tamiang"}]'::jsonb,
            10,
            'Begitu juga sejarah Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang Hulu, Rantau,
Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sumatera Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81211',
            'Sejarah Medan',
            NULL,
            '959.81211 Sejarah Medan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan Tuntungan, Medan"},{"type":"note","text":"Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan Maimun, Medan"},{"type":"note","text":"Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: Pertempuran Medan Area 959.8121103 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":10,"raw_title":"959.81211 Sejarah Medan"}]'::jsonb,
            10,
            'Begitu juga sejarah Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan Tuntungan, Medan
Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan Maimun, Medan
Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: Pertempuran Medan Area 959.8121103 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81212',
            'Sejarah Deli Serdang',
            NULL,
            '959.81212 Sejarah Deli Serdang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru, STM Hilir, Bangun"},{"type":"note","text":"Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang Kuis, Lubuk Pakam,"},{"type":"note","text":"Pagar Merbau, Pantai Labu, Beringin."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":10,"raw_title":"959.81212 Sejarah Deli Serdang"}]'::jsonb,
            10,
            'Begitu juga sejarah Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru, STM Hilir, Bangun
Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang Kuis, Lubuk Pakam,
Pagar Merbau, Pantai Labu, Beringin.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81213',
            'Sejarah Serdang Bedagai',
            NULL,
            '959.81213 Sejarah Serdang Bedagai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah, Dolok Merawan,"},{"type":"note","text":"Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar, Bintang Bayu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.81213 Sejarah Serdang Bedagai"}]'::jsonb,
            11,
            'Begitu juga sejarah Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah, Dolok Merawan,
Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar, Bintang Bayu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81221',
            'Sejarah Binjai',
            NULL,
            '959.81221 Sejarah Binjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.81221 Sejarah Binjai"}]'::jsonb,
            11,
            'Begitu juga sejarah Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81222',
            'Sejarah Langkat',
            NULL,
            '959.81222 Sejarah Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung Pura, Padang"},{"type":"note","text":"Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang, Sirapit,"},{"type":"note","text":"Kutambaru, Pematang Jaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.81222 Sejarah Langkat"}]'::jsonb,
            11,
            'Begitu juga sejarah Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung Pura, Padang
Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang, Sirapit,
Kutambaru, Pematang Jaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81231',
            'Sejarah Pematangsiantar',
            NULL,
            '959.81231 Sejarah Pematangsiantar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba, Siantar Sitalasari,"},{"type":"note","text":"Siantar Marimbun."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.81231 Sejarah Pematangsiantar"}]'::jsonb,
            11,
            'Begitu juga sejarah Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba, Siantar Sitalasari,
Siantar Marimbun.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81232',
            'Sejarah Asahan',
            NULL,
            '959.81232 Sejarah Asahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar Pulau, Buntu"},{"type":"note","text":"Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei Dadap, Sei."},{"type":"note","text":"Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk Dalam, Aek"},{"type":"note","text":"Ledong."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.81232 Sejarah Asahan"}]'::jsonb,
            11,
            'Begitu juga sejarah Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar Pulau, Buntu
Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei Dadap, Sei.
Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk Dalam, Aek
Ledong.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81233',
            'Sejarah Simalungun',
            NULL,
            '959.81233 Sejarah Simalungun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya Kahean, Bosar"},{"type":"note","text":"Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison, Girsang Sipangan"},{"type":"note","text":"Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar Huluan, Bandar,"},{"type":"note","text":"Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":12,"raw_title":"959.81233 Sejarah Simalungun"}]'::jsonb,
            12,
            'Begitu juga sejarah Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya Kahean, Bosar
Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison, Girsang Sipangan
Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar Huluan, Bandar,
Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81234',
            'Sejarah Tebing Tinggi',
            NULL,
            '959.81234 Sejarah Tebing Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":12,"raw_title":"959.81234 Sejarah Tebing Tinggi"}]'::jsonb,
            12,
            'Begitu juga sejarah Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81235'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81235',
            'Sejarah Tanjung Balai',
            NULL,
            '959.81235 Sejarah Tanjung Balai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk Bandar Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":12,"raw_title":"959.81235 Sejarah Tanjung Balai"}]'::jsonb,
            12,
            'Begitu juga sejarah Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk Bandar Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81236'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81236',
            'Sejarah Batu Bara',
            NULL,
            '959.81236 Sejarah Batu Bara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":12,"raw_title":"959.81236 Sejarah Batu Bara"}]'::jsonb,
            12,
            'Begitu juga sejarah Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81241',
            'Sejarah Tapanuli Tengah',
            NULL,
            '959.81241 Sejarah Tapanuli Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor Gadong, Sorkam"},{"type":"note","text":"Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":13,"raw_title":"959.81241 Sejarah Tapanuli Tengah"}]'::jsonb,
            13,
            'Begitu juga sejarah Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor Gadong, Sorkam
Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81242',
            'Sejarah Tapanuli Utara',
            NULL,
            '959.81242 Sejarah Tapanuli Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba Tua, Siborong-"},{"type":"note","text":"Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":13,"raw_title":"959.81242 Sejarah Tapanuli Utara"}]'::jsonb,
            13,
            'Begitu juga sejarah Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba Tua, Siborong-
Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81243',
            'Sejarah Tapanuli Selatan',
            NULL,
            '959.81243 Sejarah Tapanuli Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang Angkola,"},{"type":"note","text":"Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":13,"raw_title":"959.81243 Sejarah Tapanuli Selatan"}]'::jsonb,
            13,
            'Begitu juga sejarah Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang Angkola,
Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81244',
            'Sejarah Mandailing Natal',
            NULL,
            '959.81244 Sejarah Mandailing Natal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat, Siabu,"},{"type":"note","text":"Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu, Batahan,"},{"type":"note","text":"Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":13,"raw_title":"959.81244 Sejarah Mandailing Natal"}]'::jsonb,
            13,
            'Begitu juga sejarah Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat, Siabu,
Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu, Batahan,
Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81245',
            'Sejarah Sibolga',
            NULL,
            '959.81245 Sejarah Sibolga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":13,"raw_title":"959.81245 Sejarah Sibolga"}]'::jsonb,
            13,
            'Begitu juga sejarah Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81246',
            'Sejarah Humbang Hasundutan',
            NULL,
            '959.81246 Sejarah Humbang Hasundutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,"},{"type":"note","text":"Tarabintang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":13,"raw_title":"959.81246 Sejarah Humbang Hasundutan"}]'::jsonb,
            13,
            'Begitu juga sejarah Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,
Tarabintang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81251',
            'Sejarah Samosir',
            NULL,
            '959.81251 Sejarah Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta, Pangururan, Sitio-tio."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":14,"raw_title":"959.81251 Sejarah Samosir"}]'::jsonb,
            14,
            'Begitu juga sejarah Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta, Pangururan, Sitio-tio.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81252',
            'Sejarah Toba Samosir',
            NULL,
            '959.81252 Sejarah Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu, Uluan, Sigumpar,"},{"type":"note","text":"Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":14,"raw_title":"959.81252 Sejarah Toba Samosir"}]'::jsonb,
            14,
            'Begitu juga sejarah Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu, Uluan, Sigumpar,
Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81261',
            'Sejarah Labuhanbatu',
            NULL,
            '959.81261 Sejarah Labuhanbatu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai Hilir, Panai Hulu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":14,"raw_title":"959.81261 Sejarah Labuhanbatu"}]'::jsonb,
            14,
            'Begitu juga sejarah Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai Hilir, Panai Hulu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81262',
            'Sejarah Labuhanbatu Selatan',
            NULL,
            '959.81262 Sejarah Labuhanbatu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":14,"raw_title":"959.81262 Sejarah Labuhanbatu Selatan"}]'::jsonb,
            14,
            'Begitu juga sejarah Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81263',
            'Sejarah Labuhanbatu Utara',
            NULL,
            '959.81263 Sejarah Labuhanbatu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.81263 Sejarah Labuhanbatu Utara"}]'::jsonb,
            15,
            'Begitu juga sejarah Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81271',
            'Sejarah Padangsidempuan',
            NULL,
            '959.81271 Sejarah Padangsidempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua, Padangsidempuan"},{"type":"note","text":"Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.81271 Sejarah Padangsidempuan"}]'::jsonb,
            15,
            'Begitu juga sejarah Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua, Padangsidempuan
Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81272',
            'Sejarah Padang Lawas',
            NULL,
            '959.81272 Sejarah Padang Lawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun, Sosa, Batang"},{"type":"note","text":"Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.81272 Sejarah Padang Lawas"}]'::jsonb,
            15,
            'Begitu juga sejarah Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun, Sosa, Batang
Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81273',
            'Sejarah Padang Lawas Utara',
            NULL,
            '959.81273 Sejarah Padang Lawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang, Simangambat,"},{"type":"note","text":"Hulu Sihapas."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.81273 Sejarah Padang Lawas Utara"}]'::jsonb,
            15,
            'Begitu juga sejarah Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang, Simangambat,
Hulu Sihapas.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81281',
            'Sejarah Dairi',
            NULL,
            '959.81281 Sejarah Dairi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat Nempu Hulu,"},{"type":"note","text":"Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.81281 Sejarah Dairi"}]'::jsonb,
            15,
            'Begitu juga sejarah Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat Nempu Hulu,
Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81282',
            'Sejarah Pakpak Barat',
            NULL,
            '959.81282 Sejarah Pakpak Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut, Pagindar, Tinada,"},{"type":"note","text":"Siempat Rube."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":16,"raw_title":"959.81282 Sejarah Pakpak Barat"}]'::jsonb,
            16,
            'Begitu juga sejarah Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut, Pagindar, Tinada,
Siempat Rube.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81283',
            'Sejarah Karo',
            NULL,
            '959.81283 Sejarah Karo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng, Mardingding, Payung,"},{"type":"note","text":"Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":16,"raw_title":"959.81283 Sejarah Karo"}]'::jsonb,
            16,
            'Begitu juga sejarah Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng, Mardingding, Payung,
Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81291'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81291',
            'Sejarah Nias',
            NULL,
            '959.81291 Sejarah Nias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo, Sogae''adu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":16,"raw_title":"959.81291 Sejarah Nias"}]'::jsonb,
            16,
            'Begitu juga sejarah Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo, Sogae''adu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81292',
            'Sejarah Nias Utara',
            NULL,
            '959.81292 Sejarah Nias Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu, Lahewa, Lahewa"},{"type":"note","text":"Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":16,"raw_title":"959.81292 Sejarah Nias Utara"}]'::jsonb,
            16,
            'Begitu juga sejarah Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu, Lahewa, Lahewa
Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81293',
            'Sejarah Nias Selatan',
            NULL,
            '959.81293 Sejarah Nias Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua, Maniamolo,"},{"type":"note","text":"Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u, Onohazumba,"},{"type":"note","text":"Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara, Tanah Masa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":16,"raw_title":"959.81293 Sejarah Nias Selatan"}]'::jsonb,
            16,
            'Begitu juga sejarah Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua, Maniamolo,
Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u, Onohazumba,
Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara, Tanah Masa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81294'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81294',
            'Sejarah Nias Barat',
            NULL,
            '959.81294 Sejarah Nias Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":17,"raw_title":"959.81294 Sejarah Nias Barat"}]'::jsonb,
            17,
            'Begitu juga sejarah Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81295'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81295',
            'Sejarah Gunung Sitoli',
            NULL,
            '959.81295 Sejarah Gunung Sitoli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa, Gunungsitoli Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sumatera Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":17,"raw_title":"959.81295 Sejarah Gunung Sitoli"}]'::jsonb,
            17,
            'Begitu juga sejarah Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa, Gunungsitoli Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sumatera Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81321',
            'Sejarah Kabupaten Solok',
            NULL,
            '959.81321 Sejarah Kabupaten Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX Koto Sei Lasi,"},{"type":"note","text":"Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":17,"raw_title":"959.81321 Sejarah Kabupaten Solok"}]'::jsonb,
            17,
            'Begitu juga sejarah Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX Koto Sei Lasi,
Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81322',
            'Sejarah Kota Solok',
            NULL,
            '959.81322 Sejarah Kota Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lubuk Sikarah, Tanjung Harapan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":18,"raw_title":"959.81322 Sejarah Kota Solok"}]'::jsonb,
            18,
            'Begitu juga sejarah Lubuk Sikarah, Tanjung Harapan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81323',
            'Sejarah Solok Selatan',
            NULL,
            '959.81323 Sejarah Solok Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo, Sangir Balai"},{"type":"note","text":"Janggo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":18,"raw_title":"959.81323 Sejarah Solok Selatan"}]'::jsonb,
            18,
            'Begitu juga sejarah Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo, Sangir Balai
Janggo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81331',
            'Sejarah Sijunjung',
            NULL,
            '959.81331 Sejarah Sijunjung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok, Koto VII, Sumpur"},{"type":"note","text":"Kudus, Kupitan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":18,"raw_title":"959.81331 Sejarah Sijunjung"}]'::jsonb,
            18,
            'Begitu juga sejarah Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok, Koto VII, Sumpur
Kudus, Kupitan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81332',
            'Sejarah Dharmasraya',
            NULL,
            '959.81332 Sejarah Dharmasraya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang, Padang Laweh,"},{"type":"note","text":"Asam Jujuhan, Koto Besar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":18,"raw_title":"959.81332 Sejarah Dharmasraya"}]'::jsonb,
            18,
            'Begitu juga sejarah Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang, Padang Laweh,
Asam Jujuhan, Koto Besar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81333',
            'Sejarah Sawah Lunto',
            NULL,
            '959.81333 Sejarah Sawah Lunto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lembah Segar, Barangin, Silungkang, Talawi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":18,"raw_title":"959.81333 Sejarah Sawah Lunto"}]'::jsonb,
            18,
            'Begitu juga sejarah Lembah Segar, Barangin, Silungkang, Talawi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81341',
            'Sejarah Tanah Datar',
            NULL,
            '959.81341 Sejarah Tanah Datar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab, Pariangan,"},{"type":"note","text":"Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":19,"raw_title":"959.81341 Sejarah Tanah Datar"}]'::jsonb,
            19,
            'Begitu juga sejarah X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab, Pariangan,
Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81342',
            'Sejarah Padang Panjang',
            NULL,
            '959.81342 Sejarah Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Padang Panjang Timur, Padang Panjang Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":19,"raw_title":"959.81342 Sejarah Padang Panjang"}]'::jsonb,
            19,
            'Begitu juga sejarah Padang Panjang Timur, Padang Panjang Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81351'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81351',
            'Sejarah Padang Pariaman',
            NULL,
            '959.81351 Sejarah Padang Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto Kampung Dalam,"},{"type":"note","text":"Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago, Batang Gasan, V"},{"type":"note","text":"Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":19,"raw_title":"959.81351 Sejarah Padang Pariaman"}]'::jsonb,
            19,
            'Begitu juga sejarah Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto Kampung Dalam,
Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago, Batang Gasan, V
Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81352',
            'Sejarah Kepulauan Mentawai',
            NULL,
            '959.81352 Sejarah Kepulauan Mentawai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya, Siberut Tengah,"},{"type":"note","text":"Sipora Utara, Sikakap, Pagai Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":19,"raw_title":"959.81352 Sejarah Kepulauan Mentawai"}]'::jsonb,
            19,
            'Begitu juga sejarah Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya, Siberut Tengah,
Sipora Utara, Sikakap, Pagai Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81353',
            'Sejarah Pariaman',
            NULL,
            '959.81353 Sejarah Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":20,"raw_title":"959.81353 Sejarah Pariaman"}]'::jsonb,
            20,
            'Begitu juga sejarah Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81361',
            'Sejarah Pasaman',
            NULL,
            '959.81361 Sejarah Pasaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat Tunggul, Kinali,"},{"type":"note","text":"Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati, PadangGelugur, Rao"},{"type":"note","text":"Utara, Rao Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":20,"raw_title":"959.81361 Sejarah Pasaman"}]'::jsonb,
            20,
            'Begitu juga sejarah Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat Tunggul, Kinali,
Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati, PadangGelugur, Rao
Utara, Rao Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81362',
            'Sejarah Pasaman Barat',
            NULL,
            '959.81362 Sejarah Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan, Koto Balingka,"},{"type":"note","text":"Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":20,"raw_title":"959.81362 Sejarah Pasaman Barat"}]'::jsonb,
            20,
            'Begitu juga sejarah Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan, Koto Balingka,
Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81381',
            'Sejarah Bukittinggi',
            NULL,
            '959.81381 Sejarah Bukittinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":21,"raw_title":"959.81381 Sejarah Bukittinggi"}]'::jsonb,
            21,
            'Begitu juga sejarah Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81382',
            'Sejarah Agam',
            NULL,
            '959.81382 Sejarah Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung, Baso, Tilatang"},{"type":"note","text":"Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":21,"raw_title":"959.81382 Sejarah Agam"}]'::jsonb,
            21,
            'Begitu juga sejarah Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung, Baso, Tilatang
Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81391',
            'Sejarah Payakumbuh',
            NULL,
            '959.81391 Sejarah Payakumbuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":21,"raw_title":"959.81391 Sejarah Payakumbuh"}]'::jsonb,
            21,
            'Begitu juga sejarah Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81392',
            'Sejarah Lima Puluh Kota',
            NULL,
            '959.81392 Sejarah Lima Puluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh, Lareh Sago Halaban,"},{"type":"note","text":"Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Riau dan Kepulauan Riau"},{"type":"note","text":"Sejarah Riau"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":21,"raw_title":"959.81392 Sejarah Lima Puluh Kota"}]'::jsonb,
            21,
            'Begitu juga sejarah Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh, Lareh Sago Halaban,
Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Riau dan Kepulauan Riau
Sejarah Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81411',
            'Sejarah Pekanbaru dan Kampar',
            NULL,
            '959.81411 Sejarah Pekanbaru dan Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.81411 Sejarah Pekanbaru dan Kampar"}]'::jsonb,
            22,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81412',
            'Sejarah Pelalawan dan Siak',
            NULL,
            '959.81412 Sejarah Pelalawan dan Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.81412 Sejarah Pelalawan dan Siak"}]'::jsonb,
            22,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81413',
            'Sejarah Bengkalis dan Kepulauan Meranti',
            NULL,
            '959.81413 Sejarah Bengkalis dan Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":23,"raw_title":"959.81413 Sejarah Bengkalis dan Kepulauan Meranti"}]'::jsonb,
            23,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81414',
            'Sejarah Dumai',
            NULL,
            '959.81414 Sejarah Dumai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":23,"raw_title":"959.81414 Sejarah Dumai"}]'::jsonb,
            23,
            'Begitu juga sejarah Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81415',
            'Sejarah Indragiri Hulu dan Indragiri Hilir',
            NULL,
            '959.81415 Sejarah Indragiri Hulu dan Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":23,"raw_title":"959.81415 Sejarah Indragiri Hulu dan Indragiri Hilir"}]'::jsonb,
            23,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81416',
            'Sejarah Rokan Hilir dan Rokan Hulu',
            NULL,
            '959.81416 Sejarah Rokan Hilir dan Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":24,"raw_title":"959.81416 Sejarah Rokan Hilir dan Rokan Hulu"}]'::jsonb,
            24,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81417'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81417',
            'Sejarah Kuantan Singingi',
            NULL,
            '959.81417 Sejarah Kuantan Singingi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi Hilir, Pangean, Logas"},{"type":"note","text":"Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kepulauan Riau"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":24,"raw_title":"959.81417 Sejarah Kuantan Singingi"}]'::jsonb,
            24,
            'Begitu juga sejarah Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi Hilir, Pangean, Logas
Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kepulauan Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81431',
            'Sejarah Bintan',
            NULL,
            '959.81431 Sejarah Bintan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk Bintan, Tambelan,"},{"type":"note","text":"Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":25,"raw_title":"959.81431 Sejarah Bintan"}]'::jsonb,
            25,
            'Begitu juga sejarah Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk Bintan, Tambelan,
Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81432',
            'Sejarah Karimun',
            NULL,
            '959.81432 Sejarah Karimun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat, Ungar, Belat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":25,"raw_title":"959.81432 Sejarah Karimun"}]'::jsonb,
            25,
            'Begitu juga sejarah Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat, Ungar, Belat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81433',
            'Sejarah Natuna',
            NULL,
            '959.81433 Sejarah Natuna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara, Subi, Pulau Laut,"},{"type":"note","text":"Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah, Bunguran Selatan,"},{"type":"note","text":"Serasan Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":25,"raw_title":"959.81433 Sejarah Natuna"}]'::jsonb,
            25,
            'Begitu juga sejarah Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara, Subi, Pulau Laut,
Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah, Bunguran Selatan,
Serasan Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81434',
            'Sejarah Lingga',
            NULL,
            '959.81434 Sejarah Lingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":25,"raw_title":"959.81434 Sejarah Lingga"}]'::jsonb,
            25,
            'Begitu juga sejarah Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81435',
            'Sejarah Kepulauan Anambas',
            NULL,
            '959.81435 Sejarah Kepulauan Anambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":25,"raw_title":"959.81435 Sejarah Kepulauan Anambas"}]'::jsonb,
            25,
            'Begitu juga sejarah Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [959.8423 … 959.81435] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
