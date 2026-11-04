-- ====================================================================
-- Maktabah Elektronik — Bagian 4 (DDC 290-299)
-- Total Entri: 202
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '290'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '290',
            'Agama-agama Lain',
            NULL,
            '290 Agama-agama Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Terbatas pada agama tertentu selain Kristen."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"290 Agama-agama Lain"}]'::jsonb,
            1,
            'Terbatas pada agama tertentu selain Kristen.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '291'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '291',
            'Tidak digunakan',
            NULL,
            '291 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Klasik"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"291 Tidak digunakan"}]'::jsonb,
            1,
            'Agama Klasik',
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292',
            'Agama Klasik, Agama Yunani dan Agama Romawi',
            NULL,
            '292 Agama Klasik, Agama Yunani dan Agama Romawi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Paganisme, agama pagan, penyembah berhala masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"292 Agama Klasik, Agama Yunani dan Agama Romawi"}]'::jsonb,
            1,
            'Paganisme, agama pagan, penyembah berhala masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293',
            'Agama Jermania, Agama Jermanik',
            NULL,
            '293 Agama Jermania, Agama Jermanik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Skandinavia, agama Norse masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"293 Agama Jermania, Agama Jermanik"}]'::jsonb,
            2,
            'Agama Skandinavia, agama Norse masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294',
            'Agama-agama Asal India',
            NULL,
            '294 Agama-agama Asal India',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Misi Cahaya Ilahi, Radha Soami Satsang masuk ke kelas ini."},{"type":"note","text":"Agama Buddha"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"294 Agama-agama Asal India"}]'::jsonb,
            3,
            'Misi Cahaya Ilahi, Radha Soami Satsang masuk ke kelas ini.
Agama Buddha',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295',
            'Zoroastrianisme, Agama Zoroaster',
            NULL,
            '295 Zoroastrianisme, Agama Zoroaster',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Mazdaisme, Persiaisme, agama Persia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295 Zoroastrianisme, Agama Zoroaster"}]'::jsonb,
            11,
            'Mazdaisme, Persiaisme, agama Persia masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296',
            'Yudaisme, Agama Yahudi',
            NULL,
            '296 Yudaisme, Agama Yahudi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296 Yudaisme, Agama Yahudi"}]'::jsonb,
            12,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '297'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '297',
            'Agama Islam',
            'Islam',
            '297 Islam/Agama Islam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"297 Islam/Agama Islam"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '298'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '298',
            'Tidak Digunakan',
            NULL,
            '298 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama-agama Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"298 Tidak Digunakan"}]'::jsonb,
            20,
            'Agama-agama Lainnya',
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299',
            'Agama dan Kepercayaan yang Tidak Disebutkan di Tempat Lain',
            NULL,
            '299 Agama dan Kepercayaan yang Tidak Disebutkan di Tempat Lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '290' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Urantia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Aliran Kepercayaan kepada Tuhan Yang Maha Esa."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299 Agama dan Kepercayaan yang Tidak Disebutkan di Tempat Lain"}]'::jsonb,
            20,
            'Urantia masuk ke kelas ini.
Begitu juga Aliran Kepercayaan kepada Tuhan Yang Maha Esa.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.001',
            'Filsafat dan Teori Agama Yunani dan Agama Romawi',
            NULL,
            '292.001 Filsafat dan Teori Agama Yunani dan Agama Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"292.001 Filsafat dan Teori Agama Yunani dan Agama Romawi"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.1 - 292.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.1 - 292.9',
            'Aspek Tertentu dari Agama Yunani dan Agama Romawi',
            NULL,
            '292.1 - 292.9 Aspek Tertentu dari Agama Yunani dan Agama Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 292 dengan mengikuti angka 20 dalam 201 - 209."},{"type":"example","text":"Contoh: mitologi agama Klasik 292.13 (bukan 292.2013), organisasi agama Klasik 292.65 (bukan 292.2065)."},{"type":"note","text":"Agama Jermania"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"292.1 - 292.9 Aspek Tertentu dari Agama Yunani dan Agama Romawi"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 292 dengan mengikuti angka 20 dalam 201 - 209.
Contoh: mitologi agama Klasik 292.13 (bukan 292.2013), organisasi agama Klasik 292.65 (bukan 292.2065).
Agama Jermania',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.003',
            'Kamus Agama Yunani dan Agama Romawi, Ensiklopedia Agama Yunani dan Agama Romawi, Konkordans Agama',
            NULL,
            '292.003 Kamus Agama Yunani dan Agama Romawi, Ensiklopedia Agama Yunani dan Agama Romawi, Konkordans Agama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Yunani dan Agama Romawi"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"292.003 Kamus Agama Yunani dan Agama Romawi, Ensiklopedia Agama Yunani dan Agama Romawi, Konkordans Agama"}]'::jsonb,
            1,
            'Yunani dan Agama Romawi',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.005',
            'Terbitan Berseri Agama Yunani dan Agama Romawi, Terbitan Berkala Agama Yunani dan Agama Romawi',
            NULL,
            '292.005 Terbitan Berseri Agama Yunani dan Agama Romawi, Terbitan Berkala Agama Yunani dan Agama Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"292.005 Terbitan Berseri Agama Yunani dan Agama Romawi, Terbitan Berkala Agama Yunani dan Agama Romawi"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.007',
            'Pendidikan Agama Yunani dan Agama Romawi',
            NULL,
            '292.007 Pendidikan Agama Yunani dan Agama Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Yunani dan agama Romawi sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"292.007 Pendidikan Agama Yunani dan Agama Romawi"}]'::jsonb,
            2,
            'Agama Yunani dan agama Romawi sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.07',
            'Agama Romawi Kuno',
            NULL,
            '292.07 Agama Romawi Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"292.07 Agama Romawi Kuno"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.08',
            'Agama Yunani',
            NULL,
            '292.08 Agama Yunani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"292.08 Agama Yunani"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.009',
            'Sejarah Agama Yunani dan Agama Romawi, Lokasi Geografis Tertentu Agama Yunani dan Agama Romawi',
            NULL,
            '292.009 Sejarah Agama Yunani dan Agama Romawi, Lokasi Geografis Tertentu Agama Yunani dan Agama Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah agama Yunani dan Romawi di Eropa 292.0094."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"292.009 Sejarah Agama Yunani dan Agama Romawi, Lokasi Geografis Tertentu Agama Yunani dan Agama Romawi"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah agama Yunani dan Romawi di Eropa 292.0094.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.0025',
            'Direktori Agama Yunani dan Agama Romawi',
            NULL,
            '292.0025 Direktori Agama Yunani dan Agama Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":1,"raw_title":"292.0025 Direktori Agama Yunani dan Agama Romawi"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.01',
            'Filsafat dan Teori Agama Jermania',
            NULL,
            '293.01 Filsafat dan Teori Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"293.01 Filsafat dan Teori Agama Jermania"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.1 - 293.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.1 - 293.9',
            'Aspek Tertentu dari Agama Jermania',
            NULL,
            '293.1 - 293.9 Aspek Tertentu dari Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 293 dengan mengikuti angka 20 dalam 201 - 209."},{"type":"example","text":"Contoh: mitologi agama Jermania 293.13 (bukan 293.2013), ritual agama Jermania 293.38 (bukan 293.2038)."},{"type":"note","text":"Agama-agama Asal India"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"293.1 - 293.9 Aspek Tertentu dari Agama Jermania"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 293 dengan mengikuti angka 20 dalam 201 - 209.
Contoh: mitologi agama Jermania 293.13 (bukan 293.2013), ritual agama Jermania 293.38 (bukan 293.2038).
Agama-agama Asal India',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.03',
            'Kamus Agama Jermania, Ensiklopedia Agama Jermania, Konkordans Agama Jermania',
            NULL,
            '293.03 Kamus Agama Jermania, Ensiklopedia Agama Jermania, Konkordans Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"293.03 Kamus Agama Jermania, Ensiklopedia Agama Jermania, Konkordans Agama Jermania"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.05',
            'Terbitan Berseri Agama Jermania, Terbitan Berkala Agama Jermania',
            NULL,
            '293.05 Terbitan Berseri Agama Jermania, Terbitan Berkala Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Jermania, jurnal agama Jermania, buletin agama Jermania masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"293.05 Terbitan Berseri Agama Jermania, Terbitan Berkala Agama Jermania"}]'::jsonb,
            3,
            'Majalah agama Jermania, jurnal agama Jermania, buletin agama Jermania masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.07',
            'Pendidikan Agama Jermania',
            NULL,
            '293.07 Pendidikan Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Jermania sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"293.07 Pendidikan Agama Jermania"}]'::jsonb,
            3,
            'Agama Jermania sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.09',
            'Sejarah Agama Jermania, Lokasi Geografis Tertentu Agama Jermania',
            NULL,
            '293.09 Sejarah Agama Jermania, Lokasi Geografis Tertentu Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah agama Jermania di Eropa 293.094."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"293.09 Sejarah Agama Jermania, Lokasi Geografis Tertentu Agama Jermania"}]'::jsonb,
            3,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah agama Jermania di Eropa 293.094.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.025',
            'Direktori Agama Jermania',
            NULL,
            '293.025 Direktori Agama Jermania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"293.025 Direktori Agama Jermania"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.3',
            'Buddhisme, Agama Buddha',
            NULL,
            '294.3 Buddhisme, Agama Buddha',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"294.3 Buddhisme, Agama Buddha"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.4',
            'Jainisme, Agama Jaini',
            NULL,
            '294.4 Jainisme, Agama Jaini',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.4 Jainisme, Agama Jaini"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5',
            'Hinduisme, Agama Hindu',
            NULL,
            '294.5 Hinduisme, Agama Hindu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Brahmanisme, agama Brahma masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.5 Hinduisme, Agama Hindu"}]'::jsonb,
            7,
            'Brahmanisme, agama Brahma masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.6',
            'Sikhisme, Agama Sikh',
            NULL,
            '294.6 Sikhisme, Agama Sikh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.6 Sikhisme, Agama Sikh"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.51 - 294.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.51 - 294.53',
            'Mitologi Agama Hindu',
            NULL,
            '294.51 - 294.53 Mitologi Agama Hindu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 294.5 dengan mengikuti angka 20 dalam 201 - 203."},{"type":"example","text":"Contoh: teologi sosial agama Hindu 294.517 (bukan 294.52017), hubungan agama Hindu dengan agama lain 294.515 (bukan"},{"type":"note","text":"294.52015), dewa-dewi Hindu 294.5211 (bukan 294.520211)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.51 - 294.53 Mitologi Agama Hindu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 294.5 dengan mengikuti angka 20 dalam 201 - 203.
Contoh: teologi sosial agama Hindu 294.517 (bukan 294.52017), hubungan agama Hindu dengan agama lain 294.515 (bukan
294.52015), dewa-dewi Hindu 294.5211 (bukan 294.520211).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.61 - 294.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.61 - 294.69',
            'Aspek Tertentu dari Agama Sikh',
            NULL,
            '294.61 - 294.69 Aspek Tertentu dari Agama Sikh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 294.61 dengan mengikuti angka 20 dalam 201 - 209."},{"type":"example","text":"Contoh: mitologi agama Sikh 294.6113 (bukan 294.612013), ritual agama Sikh 294.6138 (bukan 294.612038)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.61 - 294.69 Aspek Tertentu dari Agama Sikh"}]'::jsonb,
            10,
            'Tambahkan pada nomor dasar 294.61 dengan mengikuti angka 20 dalam 201 - 209.
Contoh: mitologi agama Sikh 294.6113 (bukan 294.612013), ritual agama Sikh 294.6138 (bukan 294.612038).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.01',
            'Filsafat dan Teori Zoroastrianisme, Filsafat dan Teori Agama Zoroaster',
            NULL,
            '295.01 Filsafat dan Teori Zoroastrianisme, Filsafat dan Teori Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.01 Filsafat dan Teori Zoroastrianisme, Filsafat dan Teori Agama Zoroaster"}]'::jsonb,
            11,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.1 - 295.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.1 - 295.9',
            'Aspek Tertentu dari Agama Zoroaster',
            NULL,
            '295.1 - 295.9 Aspek Tertentu dari Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 295.1 dengan mengikuti angka 20 dalam 201 - 209."},{"type":"example","text":"Contoh: mitologi agama Zoroaster 295.113 (bukan 295.12013), doktrin agama Zoroaster 295.2 (bukan 295.202)."},{"type":"note","text":"Agama Yahudi"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"295.1 - 295.9 Aspek Tertentu dari Agama Zoroaster"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 295.1 dengan mengikuti angka 20 dalam 201 - 209.
Contoh: mitologi agama Zoroaster 295.113 (bukan 295.12013), doktrin agama Zoroaster 295.2 (bukan 295.202).
Agama Yahudi',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.03',
            'Kamus Agama Zoroaster, Ensiklopedia Agama Zoroaster, Konkordans Agama Zoroaster',
            NULL,
            '295.03 Kamus Agama Zoroaster, Ensiklopedia Agama Zoroaster, Konkordans Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.03 Kamus Agama Zoroaster, Ensiklopedia Agama Zoroaster, Konkordans Agama Zoroaster"}]'::jsonb,
            11,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.05',
            'Terbitan Berseri Agama Zoroaster, Terbitan Berkala Agama Zoroaster',
            NULL,
            '295.05 Terbitan Berseri Agama Zoroaster, Terbitan Berkala Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Zoroaster, jurnal agama Zoroaster, buletin agama Zoroaster masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.05 Terbitan Berseri Agama Zoroaster, Terbitan Berkala Agama Zoroaster"}]'::jsonb,
            11,
            'Majalah agama Zoroaster, jurnal agama Zoroaster, buletin agama Zoroaster masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.07',
            'Pendidikan Agama Zoroaster',
            NULL,
            '295.07 Pendidikan Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Zoroaster sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.07 Pendidikan Agama Zoroaster"}]'::jsonb,
            11,
            'Agama Zoroaster sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.09',
            'Sejarah Zoroastrianisme, Sejarah Agama Zoroaster, Lokasi Geografis Tertentu Zoroastrianisme, Lokasi Geografis',
            NULL,
            '295.09 Sejarah Zoroastrianisme, Sejarah Agama Zoroaster, Lokasi Geografis Tertentu Zoroastrianisme, Lokasi Geografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tertentu Zoroaster"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Zoroastrianisme di Iran 295.0955, agama Zoroaster di Iran 295.0955."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.09 Sejarah Zoroastrianisme, Sejarah Agama Zoroaster, Lokasi Geografis Tertentu Zoroastrianisme, Lokasi Geografis"}]'::jsonb,
            11,
            'Tertentu Zoroaster
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah Zoroastrianisme di Iran 295.0955, agama Zoroaster di Iran 295.0955.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.025',
            'Direktori Agama Zoroaster',
            NULL,
            '295.025 Direktori Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.025 Direktori Agama Zoroaster"}]'::jsonb,
            11,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.663'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.663',
            'Pendiri Sikhisme, Pendiri Agama Sikh',
            NULL,
            '295.663 Pendiri Sikhisme, Pendiri Agama Sikh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Sepuluh Guru Sikh masuk ke kelas ini."},{"type":"note","text":"Agama Zoroaster"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.663 Pendiri Sikhisme, Pendiri Agama Sikh"}]'::jsonb,
            11,
            'Sepuluh Guru Sikh masuk ke kelas ini.
Agama Zoroaster',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.01',
            'Filsafat dan Teori Yudaisme, Filsafat dan Teori Agama Yahudi',
            NULL,
            '296.01 Filsafat dan Teori Yudaisme, Filsafat dan Teori Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.01 Filsafat dan Teori Yudaisme, Filsafat dan Teori Agama Yahudi"}]'::jsonb,
            12,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1',
            'Sumber-sumber Agama Yahudi',
            NULL,
            '296.1 Sumber-sumber Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.1 Sumber-sumber Agama Yahudi"}]'::jsonb,
            13,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.03',
            'Kamus Agama Yahudi, Ensiklopedia Agama Yahudi, Konkordans Agama Yahudi',
            NULL,
            '296.03 Kamus Agama Yahudi, Ensiklopedia Agama Yahudi, Konkordans Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.03 Kamus Agama Yahudi, Ensiklopedia Agama Yahudi, Konkordans Agama Yahudi"}]'::jsonb,
            12,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.3',
            'Teologi Agama Yahudi',
            NULL,
            '296.3 Teologi Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.3 Teologi Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.4',
            'Tradisi dalam Agama Yahudi',
            NULL,
            '296.4 Tradisi dalam Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.4 Tradisi dalam Agama Yahudi"}]'::jsonb,
            18,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.05',
            'Terbitan Berseri Agama Yahudi, Terbitan Berkala Agama Yahudi',
            NULL,
            '296.05 Terbitan Berseri Agama Yahudi, Terbitan Berkala Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Yahudi, jurnal agama Yahudi, buletin agama Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.05 Terbitan Berseri Agama Yahudi, Terbitan Berkala Agama Yahudi"}]'::jsonb,
            12,
            'Majalah agama Yahudi, jurnal agama Yahudi, buletin agama Yahudi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.07',
            'Pendidikan Agama Yahudi',
            NULL,
            '296.07 Pendidikan Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Yahudi sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.07 Pendidikan Agama Yahudi"}]'::jsonb,
            12,
            'Agama Yahudi sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.8',
            'Denominasi dan Pergerakan dalam Agama Yahudi',
            NULL,
            '296.8 Denominasi dan Pergerakan dalam Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Hellenistik, Karaites, Zealots, Farisi, Saduki, Essenes, Komunitas Qumran, Yudaisme Humanistik, Yudaisme Reformis, Yudaisme"},{"type":"note","text":"Mistikal, Yudaisme Konservatif, Yudaisme Rekonstruksionis, Samaria, Hasidim, Sabbatianisme, Yudaisme Ortodoks masuk ke kelas ini."},{"type":"note","text":"Agama Islam"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.8 Denominasi dan Pergerakan dalam Agama Yahudi"}]'::jsonb,
            19,
            'Hellenistik, Karaites, Zealots, Farisi, Saduki, Essenes, Komunitas Qumran, Yudaisme Humanistik, Yudaisme Reformis, Yudaisme
Mistikal, Yudaisme Konservatif, Yudaisme Rekonstruksionis, Samaria, Hasidim, Sabbatianisme, Yudaisme Ortodoks masuk ke kelas ini.
Agama Islam',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.09',
            'Sejarah Yudaisme, Sejarah Agama Yahudi, Lokasi Geografis Tertentu Yudaisme, Lokasi Geografis Tertentu Agama',
            NULL,
            '296.09 Sejarah Yudaisme, Sejarah Agama Yahudi, Lokasi Geografis Tertentu Yudaisme, Lokasi Geografis Tertentu Agama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Yahudi"},{"type":"note","text":"Sejarah dari sinagog tertentu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sinagog; kelaskan di 296.65."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Yudaisme di Palestina 296.095694, agama Yahudi di Israel 296.095694."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.09 Sejarah Yudaisme, Sejarah Agama Yahudi, Lokasi Geografis Tertentu Yudaisme, Lokasi Geografis Tertentu Agama"}]'::jsonb,
            12,
            'Yahudi
Sejarah dari sinagog tertentu masuk ke kelas ini.
Jangan digunakan untuk sinagog; kelaskan di 296.65.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah Yudaisme di Palestina 296.095694, agama Yahudi di Israel 296.095694.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.025',
            'Direktori Agama Yahudi',
            NULL,
            '296.025 Direktori Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.025 Direktori Agama Yahudi"}]'::jsonb,
            12,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.65',
            'Sinagog dan Kongregasi Agama Yahudi',
            NULL,
            '296.65 Sinagog dan Kongregasi Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.65 Sinagog dan Kongregasi Agama Yahudi"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.71',
            'Pengalaman Religi Yahudi, Kehidupan dalam Agama Yahudi',
            NULL,
            '296.71 Pengalaman Religi Yahudi, Kehidupan dalam Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.71 Pengalaman Religi Yahudi, Kehidupan dalam Agama Yahudi"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '297.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '297.75',
            'Ritual Mandi Suci, Mikveh',
            NULL,
            '297.75 Ritual Mandi Suci, Mikveh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '297' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"297.75 Ritual Mandi Suci, Mikveh"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.1',
            'Agama dan Kepercayaan yang Berasal dari Indo-Eropa',
            NULL,
            '299.1 Agama dan Kepercayaan yang Berasal dari Indo-Eropa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Dravida masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.1 Agama dan Kepercayaan yang Berasal dari Indo-Eropa"}]'::jsonb,
            20,
            'Agama Dravida masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.3',
            'Agama dan Kepercayaan yang Berasal dari Non-Semit Afro-Asia',
            NULL,
            '299.3 Agama dan Kepercayaan yang Berasal dari Non-Semit Afro-Asia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.3 Agama dan Kepercayaan yang Berasal dari Non-Semit Afro-Asia"}]'::jsonb,
            20,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.5',
            'Agama dan Kepercayaan yang Berasal dari Asia Timur dan Asia Tenggara',
            NULL,
            '299.5 Agama dan Kepercayaan yang Berasal dari Asia Timur dan Asia Tenggara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.5 Agama dan Kepercayaan yang Berasal dari Asia Timur dan Asia Tenggara"}]'::jsonb,
            20,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.6',
            'Agama dan Kepercayaan yang Berasal dari Orang Kulit Hitam Afrika',
            NULL,
            '299.6 Agama dan Kepercayaan yang Berasal dari Orang Kulit Hitam Afrika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Vanteira masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.6 Agama dan Kepercayaan yang Berasal dari Orang Kulit Hitam Afrika"}]'::jsonb,
            21,
            'Vanteira masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.7',
            'Agama-agama dari Suku Asli Amerika Utara',
            NULL,
            '299.7 Agama-agama dari Suku Asli Amerika Utara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.7 Agama-agama dari Suku Asli Amerika Utara"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.8',
            'Agama-agama dari Suku Asli Amerika Selatan',
            NULL,
            '299.8 Agama-agama dari Suku Asli Amerika Selatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.8 Agama-agama dari Suku Asli Amerika Selatan"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.9',
            'Agama-agama Dengan Asal-usul Lainnya',
            NULL,
            '299.9 Agama-agama Dengan Asal-usul Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.9 Agama-agama Dengan Asal-usul Lainnya"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '292.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '292.0072',
            'Riset Penelitian Agama Yunani dan Agama Romawi',
            NULL,
            '292.0072 Riset Penelitian Agama Yunani dan Agama Romawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '292.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":2,"raw_title":"292.0072 Riset Penelitian Agama Yunani dan Agama Romawi"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '293.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '293.072',
            'Riset Penelitian Agama Jermania',
            NULL,
            '293.072 Riset Penelitian Agama Jermania',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '293.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":3,"raw_title":"293.072 Riset Penelitian Agama Jermania"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.33',
            'Mitologi Agama Buddha',
            NULL,
            '294.33 Mitologi Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 294.33 dengan mengikuti angka 201 dalam 201.3 - 201.7."},{"type":"example","text":"Contoh: teologi sosial agama Buddha 294.337 (bukan 294.332017), hubungan agama Buddha dengan agama lain 294.335 (bukan"},{"type":"note","text":"294.332015)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.33 Mitologi Agama Buddha"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 294.33 dengan mengikuti angka 201 dalam 201.3 - 201.7.
Contoh: teologi sosial agama Buddha 294.337 (bukan 294.332017), hubungan agama Buddha dengan agama lain 294.335 (bukan
294.332015).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.34',
            'Doktrin Agama Buddha, Praktik Agama Buddha',
            NULL,
            '294.34 Doktrin Agama Buddha, Praktik Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Ibadat dalam agama Buddha, ritual agama Buddha masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.34 Doktrin Agama Buddha, Praktik Agama Buddha"}]'::jsonb,
            4,
            'Ibadat dalam agama Buddha, ritual agama Buddha masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.35',
            'Kehidupan Religius dalam Agama Buddha, Etika Agama Buddha',
            NULL,
            '294.35 Kehidupan Religius dalam Agama Buddha, Etika Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Spiritualitas dalam agama Buddha masuk ke kelas ini."},{"type":"note","text":"Begitu juga misi penyebaran agama Buddha."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.35 Kehidupan Religius dalam Agama Buddha, Etika Agama Buddha"}]'::jsonb,
            5,
            'Spiritualitas dalam agama Buddha masuk ke kelas ini.
Begitu juga misi penyebaran agama Buddha.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.36',
            'Pemimpin Agama Buddha',
            NULL,
            '294.36 Pemimpin Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Biksu masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.36 Pemimpin Agama Buddha"}]'::jsonb,
            5,
            'Biksu masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.38',
            'Sumber-Sumber Agama Buddha',
            NULL,
            '294.38 Sumber-Sumber Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.38 Sumber-Sumber Agama Buddha"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.39',
            'Sekte-Sekte dalam Agama Buddha',
            NULL,
            '294.39 Sekte-Sekte dalam Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.39 Sekte-Sekte dalam Agama Buddha"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.49',
            'Sekte-Sekte dalam Agama Jaini',
            NULL,
            '294.49 Sekte-Sekte dalam Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Svetambara, Digambara masuk ke kelas ini."},{"type":"note","text":"Agama Hindu"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.49 Sekte-Sekte dalam Agama Jaini"}]'::jsonb,
            7,
            'Svetambara, Digambara masuk ke kelas ini.
Agama Hindu',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.54',
            'Kehidupan Religius dalam Agama Hindu, Etika Agama Hindu',
            NULL,
            '294.54 Kehidupan Religius dalam Agama Hindu, Etika Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Spiritualitas dalam agama Hindu, mistisisme Hindu masuk ke kelas ini."},{"type":"note","text":"Begitu juga misi penyebaran agama Hindu."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.54 Kehidupan Religius dalam Agama Hindu, Etika Agama Hindu"}]'::jsonb,
            8,
            'Spiritualitas dalam agama Hindu, mistisisme Hindu masuk ke kelas ini.
Begitu juga misi penyebaran agama Hindu.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.55',
            'Sekte-Sekte dalam Agama Hindu',
            NULL,
            '294.55 Sekte-Sekte dalam Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.55 Sekte-Sekte dalam Agama Hindu"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.56',
            'Pemimpin Agama Hindu',
            NULL,
            '294.56 Pemimpin Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.56 Pemimpin Agama Hindu"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.59',
            'Sumber-Sumber Agama Hindu',
            NULL,
            '294.59 Sumber-Sumber Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.59 Sumber-Sumber Agama Hindu"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.301',
            'Filsafat dan Teori Buddhisme, Filsafat dan Teori Agama Buddha',
            NULL,
            '294.301 Filsafat dan Teori Buddhisme, Filsafat dan Teori Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.301 Filsafat dan Teori Buddhisme, Filsafat dan Teori Agama Buddha"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.303',
            'Kamus Agama Buddha, Ensiklopedia Agama Buddha, Konkordans Agama Buddha',
            NULL,
            '294.303 Kamus Agama Buddha, Ensiklopedia Agama Buddha, Konkordans Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.303 Kamus Agama Buddha, Ensiklopedia Agama Buddha, Konkordans Agama Buddha"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.305',
            'Terbitan Berseri Agama Buddha, Terbitan Berkala Agama Buddha',
            NULL,
            '294.305 Terbitan Berseri Agama Buddha, Terbitan Berkala Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Buddha, jurnal agama Buddha, buletin agama Buddha masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.305 Terbitan Berseri Agama Buddha, Terbitan Berkala Agama Buddha"}]'::jsonb,
            4,
            'Majalah agama Buddha, jurnal agama Buddha, buletin agama Buddha masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.307'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.307',
            'Pendidikan Agama Buddha',
            NULL,
            '294.307 Pendidikan Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Buddha sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.307 Pendidikan Agama Buddha"}]'::jsonb,
            4,
            'Agama Buddha sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.309',
            'Sejarah Buddhisme, Sejarah Agama Buddha, Lokasi Geografis Tertentu Buddhisme, Lokasi Geografis Tertentu Agama',
            NULL,
            '294.309 Sejarah Buddhisme, Sejarah Agama Buddha, Lokasi Geografis Tertentu Buddhisme, Lokasi Geografis Tertentu Agama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Buddha"},{"type":"note","text":"Sejarah Buddha masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Buddhisme di India 294.30954, agama Buddha di Indonesia 294.309598."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.309 Sejarah Buddhisme, Sejarah Agama Buddha, Lokasi Geografis Tertentu Buddhisme, Lokasi Geografis Tertentu Agama"}]'::jsonb,
            4,
            'Buddha
Sejarah Buddha masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah Buddhisme di India 294.30954, agama Buddha di Indonesia 294.309598.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.363',
            'Sang Buddha',
            NULL,
            '294.363 Sang Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Sidharta Buddha Gautama masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.363 Sang Buddha"}]'::jsonb,
            5,
            'Sidharta Buddha Gautama masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.365',
            'Organisasi Agama Buddha',
            NULL,
            '294.365 Organisasi Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.365 Organisasi Agama Buddha"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.382',
            'Kitab Suci Agama Buddha, Tripitaka, Tipitaka',
            NULL,
            '294.382 Kitab Suci Agama Buddha, Tripitaka, Tipitaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Karya komprehensif tentang Theravadin dan Mahayanis masuk ke kelas ini."},{"type":"note","text":"Begitu juga Vinayapitaka, Sutrapitaka, Suttapitaka, Khuddakanikaya, Dhammapada, Jataka, Abhidharmapitaka, Abhidhammapitaka."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.382 Kitab Suci Agama Buddha, Tripitaka, Tipitaka"}]'::jsonb,
            5,
            'Karya komprehensif tentang Theravadin dan Mahayanis masuk ke kelas ini.
Begitu juga Vinayapitaka, Sutrapitaka, Suttapitaka, Khuddakanikaya, Dhammapada, Jataka, Abhidharmapitaka, Abhidhammapitaka.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.383',
            'Tradisi Lisan dalam Agama Buddha',
            NULL,
            '294.383 Tradisi Lisan dalam Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.383 Tradisi Lisan dalam Agama Buddha"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.384',
            'Hukum Buddha, Hukum dalam Agama Buddha',
            NULL,
            '294.384 Hukum Buddha, Hukum dalam Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.384 Hukum Buddha, Hukum dalam Agama Buddha"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.385',
            'Sumber-Sumber dari Sekte-Sekte dalam Agama Buddha',
            NULL,
            '294.385 Sumber-Sumber dari Sekte-Sekte dalam Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Buddha Tantra masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.385 Sumber-Sumber dari Sekte-Sekte dalam Agama Buddha"}]'::jsonb,
            5,
            'Buddha Tantra masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.391',
            'Buddha Hinayana',
            NULL,
            '294.391 Buddha Hinayana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Theravada Buddhisme, Buddhisme Selatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga Mahasanghika, Saravastivada, Sautranika."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.391 Buddha Hinayana"}]'::jsonb,
            6,
            'Theravada Buddhisme, Buddhisme Selatan masuk ke kelas ini.
Begitu juga Mahasanghika, Saravastivada, Sautranika.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.392',
            'Buddha Mahayana',
            NULL,
            '294.392 Buddha Mahayana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Madhyamika, Yogacara, Buddhisme Utara masuk ke kelas ini."},{"type":"note","text":"Begitu juga Buddhisme Tibet, Lamaisme, Tantri Buddhisme, Sekte Tanah Murni, Zen, Rinzai, Soto, Nichiren Shoshu, Soka Gakkai."},{"type":"note","text":"Agama Jaini"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.392 Buddha Mahayana"}]'::jsonb,
            6,
            'Madhyamika, Yogacara, Buddhisme Utara masuk ke kelas ini.
Begitu juga Buddhisme Tibet, Lamaisme, Tantri Buddhisme, Sekte Tanah Murni, Zen, Rinzai, Soto, Nichiren Shoshu, Soka Gakkai.
Agama Jaini',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.401',
            'Filsafat dan Teori Jainisme, Filsafat dan Teori Agama Jaini',
            NULL,
            '294.401 Filsafat dan Teori Jainisme, Filsafat dan Teori Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.401 Filsafat dan Teori Jainisme, Filsafat dan Teori Agama Jaini"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.402',
            'Direktori Agama Jaini',
            NULL,
            '294.402 Direktori Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.402 Direktori Agama Jaini"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.403',
            'Kamus Agama Jaini, Ensiklopedia Agama Jaini, Konkordans Agama Jaini',
            NULL,
            '294.403 Kamus Agama Jaini, Ensiklopedia Agama Jaini, Konkordans Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.403 Kamus Agama Jaini, Ensiklopedia Agama Jaini, Konkordans Agama Jaini"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.405',
            'Terbitan Berseri Agama Jaini, Terbitan Berkala Agama Jaini',
            NULL,
            '294.405 Terbitan Berseri Agama Jaini, Terbitan Berkala Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Jaini, jurnal agama Jaini, buletin agama Jaini masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.405 Terbitan Berseri Agama Jaini, Terbitan Berkala Agama Jaini"}]'::jsonb,
            6,
            'Majalah agama Jaini, jurnal agama Jaini, buletin agama Jaini masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.407'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.407',
            'Pendidikan Agama Jaini',
            NULL,
            '294.407 Pendidikan Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Jaini sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.407 Pendidikan Agama Jaini"}]'::jsonb,
            6,
            'Agama Jaini sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.409'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.409',
            'Sejarah Jainisme, Sejarah Agama Jaini, Lokasi Geografis Tertentu Jainisme, Lokasi Geografis Tertentu Agama Jaini',
            NULL,
            '294.409 Sejarah Jainisme, Sejarah Agama Jaini, Lokasi Geografis Tertentu Jainisme, Lokasi Geografis Tertentu Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Sejarah Jaini masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Jainisme di India 294.40954, agama Jaini di India 294.40954."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.409 Sejarah Jainisme, Sejarah Agama Jaini, Lokasi Geografis Tertentu Jainisme, Lokasi Geografis Tertentu Agama Jaini"}]'::jsonb,
            7,
            'Sejarah Jaini masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah Jainisme di India 294.40954, agama Jaini di India 294.40954.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.501',
            'Filsafat dan Teori Hinduisme, Filsafat dan Teori Agama Hindu',
            NULL,
            '294.501 Filsafat dan Teori Hinduisme, Filsafat dan Teori Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.501 Filsafat dan Teori Hinduisme, Filsafat dan Teori Agama Hindu"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.503',
            'Kamus Agama Hindu, Ensiklopedia Agama Hindu, Konkordans Agama Hindu',
            NULL,
            '294.503 Kamus Agama Hindu, Ensiklopedia Agama Hindu, Konkordans Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.503 Kamus Agama Hindu, Ensiklopedia Agama Hindu, Konkordans Agama Hindu"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.505',
            'Terbitan Berseri Agama Hindu, Terbitan Berkala Agama Hindu',
            NULL,
            '294.505 Terbitan Berseri Agama Hindu, Terbitan Berkala Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Hindu, jurnal agama Hindu, buletin agama Hindu masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.505 Terbitan Berseri Agama Hindu, Terbitan Berkala Agama Hindu"}]'::jsonb,
            7,
            'Majalah agama Hindu, jurnal agama Hindu, buletin agama Hindu masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.507'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.507',
            'Pendidikan Agama Hindu',
            NULL,
            '294.507 Pendidikan Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Hindu sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.507 Pendidikan Agama Hindu"}]'::jsonb,
            7,
            'Agama Hindu sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.509'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.509',
            'Sejarah Hinduisme, Sejarah Agama Hindu, Lokasi Geografis Tertentu Hinduisme, Lokasi Geografis Tertentu Agama',
            NULL,
            '294.509 Sejarah Hinduisme, Sejarah Agama Hindu, Lokasi Geografis Tertentu Hinduisme, Lokasi Geografis Tertentu Agama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Hindu"},{"type":"note","text":"Sejarah Hindu masuk ke kelas ini."},{"type":"note","text":"Begitu juga periode Vedic."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Hinduisme di India 294.50954, agama Hindu di Indonesia 294.509598."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.509 Sejarah Hinduisme, Sejarah Agama Hindu, Lokasi Geografis Tertentu Hinduisme, Lokasi Geografis Tertentu Agama"}]'::jsonb,
            8,
            'Hindu
Sejarah Hindu masuk ke kelas ini.
Begitu juga periode Vedic.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah Hinduisme di India 294.50954, agama Hindu di Indonesia 294.509598.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.543',
            'Ibadat Hindu',
            NULL,
            '294.543 Ibadat Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Ibadat dalam agama Hindu, ritual agama Hindu masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.543 Ibadat Hindu"}]'::jsonb,
            8,
            'Ibadat dalam agama Hindu, ritual agama Hindu masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.551'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.551',
            'Sekte Hindu Awal',
            NULL,
            '294.551 Sekte Hindu Awal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.551 Sekte Hindu Awal"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.555'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.555',
            'Gerakan Ramakrishna',
            NULL,
            '294.555 Gerakan Ramakrishna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.555 Gerakan Ramakrishna"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.556'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.556',
            'Reformasi Hinduisme',
            NULL,
            '294.556 Reformasi Hinduisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Brahma Samaj, Arya-Samaj masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.556 Reformasi Hinduisme"}]'::jsonb,
            9,
            'Brahma Samaj, Arya-Samaj masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.592'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.592',
            'Kitab Suci Agama Hindu',
            NULL,
            '294.592 Kitab Suci Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.592 Kitab Suci Agama Hindu"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.593'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.593',
            'Tradisi Lisan dalam Agama Hindu',
            NULL,
            '294.593 Tradisi Lisan dalam Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.593 Tradisi Lisan dalam Agama Hindu"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.594'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.594',
            'Hukum Hindu, Hukum dalam Agama Hindu',
            NULL,
            '294.594 Hukum Hindu, Hukum dalam Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.594 Hukum Hindu, Hukum dalam Agama Hindu"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.595'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.595',
            'Sumber-Sumber dari Sekte-Sekte dalam Agama Hindu',
            NULL,
            '294.595 Sumber-Sumber dari Sekte-Sekte dalam Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Hindu Tantra masuk ke kelas ini."},{"type":"note","text":"Agama Sikh"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.595 Sumber-Sumber dari Sekte-Sekte dalam Agama Hindu"}]'::jsonb,
            10,
            'Hindu Tantra masuk ke kelas ini.
Agama Sikh',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.601',
            'Filsafat dan Teori Sikhisme, Filsafat dan Teori Agama Sikh',
            NULL,
            '294.601 Filsafat dan Teori Sikhisme, Filsafat dan Teori Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.601 Filsafat dan Teori Sikhisme, Filsafat dan Teori Agama Sikh"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.603'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.603',
            'Kamus Agama Sikh, Ensiklopedia Agama Sikh, Konkordans Agama Sikh',
            NULL,
            '294.603 Kamus Agama Sikh, Ensiklopedia Agama Sikh, Konkordans Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.603 Kamus Agama Sikh, Ensiklopedia Agama Sikh, Konkordans Agama Sikh"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.605'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.605',
            'Terbitan Berseri Agama Sikh, Terbitan Berkala Agama Sikh',
            NULL,
            '294.605 Terbitan Berseri Agama Sikh, Terbitan Berkala Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Majalah agama Sikh, jurnal agama Sikh, buletin agama Sikh masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.605 Terbitan Berseri Agama Sikh, Terbitan Berkala Agama Sikh"}]'::jsonb,
            10,
            'Majalah agama Sikh, jurnal agama Sikh, buletin agama Sikh masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.607'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.607',
            'Pendidikan Agama Sikh',
            NULL,
            '294.607 Pendidikan Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Agama Sikh sebagai subjek akademik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.607 Pendidikan Agama Sikh"}]'::jsonb,
            10,
            'Agama Sikh sebagai subjek akademik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.609'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.609',
            'Sejarah Sikhisme, Sejarah Agama Sikh, Lokasi Geografis Tertentu Sikhisme, Lokasi Geografis Tertentu Agama Sikh',
            NULL,
            '294.609 Sejarah Sikhisme, Sejarah Agama Sikh, Lokasi Geografis Tertentu Sikhisme, Lokasi Geografis Tertentu Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sikhisme di India 294.60954, agama Sikh di India 294.60954."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.609 Sejarah Sikhisme, Sejarah Agama Sikh, Lokasi Geografis Tertentu Sikhisme, Lokasi Geografis Tertentu Agama Sikh"}]'::jsonb,
            10,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah Sikhisme di India 294.60954, agama Sikh di India 294.60954.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.3025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.3025',
            'Direktori Agama Buddha',
            NULL,
            '294.3025 Direktori Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.3025 Direktori Agama Buddha"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.3072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.3072',
            'Riset Penelitian Agama Buddha',
            NULL,
            '294.3072 Riset Penelitian Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.307' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":4,"raw_title":"294.3072 Riset Penelitian Agama Buddha"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.4072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.4072',
            'Riset Penelitian Agama Jaini',
            NULL,
            '294.4072 Riset Penelitian Agama Jaini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.407' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":6,"raw_title":"294.4072 Riset Penelitian Agama Jaini"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5025',
            'Direktori Agama Hindu',
            NULL,
            '294.5025 Direktori Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.5025 Direktori Agama Hindu"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5072',
            'Riset Penelitian Agama Hindu',
            NULL,
            '294.5072 Riset Penelitian Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.507' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":7,"raw_title":"294.5072 Riset Penelitian Agama Hindu"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5435',
            'Meditasi dalam Agama Hindu',
            NULL,
            '294.5435 Meditasi dalam Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Pertapa dan pertapaan dalam agama Hindu masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.5435 Meditasi dalam Agama Hindu"}]'::jsonb,
            8,
            'Pertapa dan pertapaan dalam agama Hindu masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5921',
            'Veda, Weda',
            NULL,
            '294.5921 Veda, Weda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Samhita, Brahmana, Aranyaka, Regweda, Samaweda, Yajurweda, Atharwaweda, Upanisad masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.5921 Veda, Weda"}]'::jsonb,
            9,
            'Samhita, Brahmana, Aranyaka, Regweda, Samaweda, Yajurweda, Atharwaweda, Upanisad masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5922',
            'Ramayana',
            NULL,
            '294.5922 Ramayana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.5922 Ramayana"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5923'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5923',
            'Mahabharata',
            NULL,
            '294.5923 Mahabharata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.5923 Mahabharata"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.5924'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.5924',
            'Bhagawad Gita',
            NULL,
            '294.5924 Bhagawad Gita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Purana, Dharmasastra, Hukum Manu masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":9,"raw_title":"294.5924 Bhagawad Gita"}]'::jsonb,
            9,
            'Purana, Dharmasastra, Hukum Manu masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.6025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.6025',
            'Direktori Agama Sikh',
            NULL,
            '294.6025 Direktori Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.6025 Direktori Agama Sikh"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.6072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.6072',
            'Riset Penelitian Agama Sikh',
            NULL,
            '294.6072 Riset Penelitian Agama Sikh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":10,"raw_title":"294.6072 Riset Penelitian Agama Sikh"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.34237'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.34237',
            'Reinkarnasi dalam Agama Buddha',
            NULL,
            '294.34237 Reinkarnasi dalam Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":5,"raw_title":"294.34237 Reinkarnasi dalam Agama Buddha"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '294.54356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '294.54356',
            'Yoga dalam Agama Hindu',
            NULL,
            '294.54356 Yoga dalam Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '294.5435' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Bhakti yoga, jnana yoga, karma yoga, kundalini yoga, raja yoga masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":8,"raw_title":"294.54356 Yoga dalam Agama Hindu"}]'::jsonb,
            8,
            'Bhakti yoga, jnana yoga, karma yoga, kundalini yoga, raja yoga masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '295.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '295.072',
            'Riset Penelitian Agama Zoroaster',
            NULL,
            '295.072 Riset Penelitian Agama Zoroaster',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '295.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":11,"raw_title":"295.072 Riset Penelitian Agama Zoroaster"}]'::jsonb,
            11,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.11',
            'Tanakh',
            NULL,
            '296.11 Tanakh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Tanakh dalam agama Kristen; kelaskan di 221."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.11 Tanakh"}]'::jsonb,
            13,
            'Jangan digunakan untuk Tanakh dalam agama Kristen; kelaskan di 221.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.12',
            'Kitab-kitab Talmud',
            NULL,
            '296.12 Kitab-kitab Talmud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Soferim, Tannaim, Amoraim, Geonim masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":16,"raw_title":"296.12 Kitab-kitab Talmud"}]'::jsonb,
            16,
            'Soferim, Tannaim, Amoraim, Geonim masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.14',
            'Midrash',
            NULL,
            '296.14 Midrash',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.14 Midrash"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.16',
            'Kitab Kabalistik',
            NULL,
            '296.16 Kitab Kabalistik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Zohar masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.16 Kitab Kabalistik"}]'::jsonb,
            17,
            'Zohar masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.17',
            'Halakhah',
            NULL,
            '296.17 Halakhah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.17 Halakhah"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.32',
            'Kemanusiaan dalam Agama Yahudi',
            NULL,
            '296.32 Kemanusiaan dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Penciptaan manusia menurut agama Yahudi, kebebasan berkehendak menurut agama Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.32 Kemanusiaan dalam Agama Yahudi"}]'::jsonb,
            18,
            'Penciptaan manusia menurut agama Yahudi, kebebasan berkehendak menurut agama Yahudi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.33',
            'Eskatologi dalam Agama Yahudi',
            NULL,
            '296.33 Eskatologi dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Kematian menurut agama Yahudi, kebangkitan dan keabadian menurut agama Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.33 Eskatologi dalam Agama Yahudi"}]'::jsonb,
            18,
            'Kematian menurut agama Yahudi, kebangkitan dan keabadian menurut agama Yahudi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.34',
            'Penciptaan dalam Agama Yahudi',
            NULL,
            '296.34 Penciptaan dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Penciptaan alam semesta menurut agama Yahudi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penciptaan manusia menurut agama Yahudi; kelaskan di 296.32."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.34 Penciptaan dalam Agama Yahudi"}]'::jsonb,
            18,
            'Penciptaan alam semesta menurut agama Yahudi masuk ke kelas ini.
Jangan digunakan untuk penciptaan manusia menurut agama Yahudi; kelaskan di 296.32.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.35',
            'Apologetika dan Polemik dalam Agama Yahudi',
            NULL,
            '296.35 Apologetika dan Polemik dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.35 Apologetika dan Polemik dalam Agama Yahudi"}]'::jsonb,
            18,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.36',
            'Etika Agama Yahudi',
            NULL,
            '296.36 Etika Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Karya komprehensif tentang Mitzvot nilai-nilai etika dalam agama Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.36 Etika Agama Yahudi"}]'::jsonb,
            18,
            'Karya komprehensif tentang Mitzvot nilai-nilai etika dalam agama Yahudi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.37',
            'Sikap Yahudi dengan Disiplin Sekuler',
            NULL,
            '296.37 Sikap Yahudi dengan Disiplin Sekuler',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Sikap Yahudi dengan filsafat, sikap Yahudi dengan sains, sikap Yahudi dengan sastra, sikap Yahudi dengan seni, sikap Yahudi dengan"},{"type":"note","text":"dan hal-hal sekuler lainnya masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.37 Sikap Yahudi dengan Disiplin Sekuler"}]'::jsonb,
            18,
            'Sikap Yahudi dengan filsafat, sikap Yahudi dengan sains, sikap Yahudi dengan sastra, sikap Yahudi dengan seni, sikap Yahudi dengan
dan hal-hal sekuler lainnya masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.41',
            'Hari Sabat',
            NULL,
            '296.41 Hari Sabat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.41 Hari Sabat"}]'::jsonb,
            18,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.43',
            'Festival dalam Agama Yahudi, Hari Besar dalam Agama Yahudi, Puasa dalam Agama Yahudi',
            NULL,
            '296.43 Festival dalam Agama Yahudi, Hari Besar dalam Agama Yahudi, Puasa dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Yom Kippur, Sukkot, Hanukkah, Purim, Pesach, Shavout masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.43 Festival dalam Agama Yahudi, Hari Besar dalam Agama Yahudi, Puasa dalam Agama Yahudi"}]'::jsonb,
            18,
            'Yom Kippur, Sukkot, Hanukkah, Purim, Pesach, Shavout masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.44',
            'Ritual dalam Agama Yahudi',
            NULL,
            '296.44 Ritual dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":18,"raw_title":"296.44 Ritual dalam Agama Yahudi"}]'::jsonb,
            18,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.45',
            'Peribadatan dalam Agama Yahudi, Doa dalam Agama Yahudi',
            NULL,
            '296.45 Peribadatan dalam Agama Yahudi, Doa dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Beribadat menurut agama Yahudi, berdoa menurut agama Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.45 Peribadatan dalam Agama Yahudi, Doa dalam Agama Yahudi"}]'::jsonb,
            19,
            'Beribadat menurut agama Yahudi, berdoa menurut agama Yahudi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.46',
            'Seni dalam Agama Yahudi, Simbolisme dalam Agama Yahudi',
            NULL,
            '296.46 Seni dalam Agama Yahudi, Simbolisme dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.46 Seni dalam Agama Yahudi, Simbolisme dalam Agama Yahudi"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.48',
            'Khotbah dalam Agama Yahudi, Hoiletika dalam Agama Yahudi',
            NULL,
            '296.48 Khotbah dalam Agama Yahudi, Hoiletika dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.48 Khotbah dalam Agama Yahudi, Hoiletika dalam Agama Yahudi"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.072',
            'Riset Penelitian Agama Yahudi',
            NULL,
            '296.072 Riset Penelitian Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":12,"raw_title":"296.072 Riset Penelitian Agama Yahudi"}]'::jsonb,
            12,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.092',
            'Pemimpin Agama Yahudi',
            NULL,
            '296.092 Pemimpin Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Biografi pemimpin agama Yahudi, sejarah Rabbi Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.092 Pemimpin Agama Yahudi"}]'::jsonb,
            13,
            'Biografi pemimpin agama Yahudi, sejarah Rabbi Yahudi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.112',
            'Taurat, Pentateuch',
            NULL,
            '296.112 Taurat, Pentateuch',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Taurat dalam agama Kristen; kelaskan di 222.1."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.112 Taurat, Pentateuch"}]'::jsonb,
            13,
            'Jangan digunakan untuk Taurat dalam agama Kristen; kelaskan di 222.1.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.113',
            'Kitab Nabi-nabi, Nevi''im',
            NULL,
            '296.113 Kitab Nabi-nabi, Nevi''im',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Kitab Nabi-nabi Awal, Nevi''im Rishonim, Nevi''im Aharonim masuk ke kelas ini."},{"type":"note","text":"Begitu juga Yosua, Hakim-hakim, Samuel, Raja-raja, Yehezkiel, Yesaya, Yeremia."},{"type":"exclusion_note","text":"Jangan digunakan untuk Yosua dalam agama Kristen; kelaskan di 222.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk Hakim-hakim dalam agama Kristen; kelaskan di 222.32."},{"type":"exclusion_note","text":"Jangan digunakan untuk Samuel dalam agama Kristen; kelaskan di 222.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk Raja-raja dalam agama Kristen; kelaskan di 222.5."},{"type":"exclusion_note","text":"Jangan digunakan untuk Yehezkiel dalam agama Kristen; kelaskan di 224.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk Yesaya dalam agama Kristen; kelaskan di 224.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk Yeremia dalam agama Kristen; kelaskan di 224.2."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":14,"raw_title":"296.113 Kitab Nabi-nabi, Nevi''im"}]'::jsonb,
            14,
            'Kitab Nabi-nabi Awal, Nevi''im Rishonim, Nevi''im Aharonim masuk ke kelas ini.
Begitu juga Yosua, Hakim-hakim, Samuel, Raja-raja, Yehezkiel, Yesaya, Yeremia.
Jangan digunakan untuk Yosua dalam agama Kristen; kelaskan di 222.2.
Jangan digunakan untuk Hakim-hakim dalam agama Kristen; kelaskan di 222.32.
Jangan digunakan untuk Samuel dalam agama Kristen; kelaskan di 222.4.
Jangan digunakan untuk Raja-raja dalam agama Kristen; kelaskan di 222.5.
Jangan digunakan untuk Yehezkiel dalam agama Kristen; kelaskan di 224.4.
Jangan digunakan untuk Yesaya dalam agama Kristen; kelaskan di 224.1.
Jangan digunakan untuk Yeremia dalam agama Kristen; kelaskan di 224.2.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.114',
            'Kitab Nabi-nabi Kecil',
            NULL,
            '296.114 Kitab Nabi-nabi Kecil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Hosea, Yoel, Amos, Obaja, Yunus, Mikha, Nahum, Habakuk masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk Hosea dalam agama Kristen; kelaskan di 224.6."},{"type":"exclusion_note","text":"Jangan digunakan untuk Yoel dalam agama Kristen; kelaskan di 224.7."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":14,"raw_title":"296.114 Kitab Nabi-nabi Kecil"}]'::jsonb,
            14,
            'Hosea, Yoel, Amos, Obaja, Yunus, Mikha, Nahum, Habakuk masuk ke kelas ini.
Jangan digunakan untuk Hosea dalam agama Kristen; kelaskan di 224.6.
Jangan digunakan untuk Yoel dalam agama Kristen; kelaskan di 224.7.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.115',
            'Kitab Zefanya, Kitab Hagai, Kitab Zakharia, Kitab Maleakhi',
            NULL,
            '296.115 Kitab Zefanya, Kitab Hagai, Kitab Zakharia, Kitab Maleakhi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Zefanya, Hagai dalam agama Kristen; kelaskan di 224.9."},{"type":"exclusion_note","text":"Jangan digunakan untuk Zakharia, Maleakhi dalam agama Kristen; kelaskan di 224.9."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":15,"raw_title":"296.115 Kitab Zefanya, Kitab Hagai, Kitab Zakharia, Kitab Maleakhi"}]'::jsonb,
            15,
            'Jangan digunakan untuk Zefanya, Hagai dalam agama Kristen; kelaskan di 224.9.
Jangan digunakan untuk Zakharia, Maleakhi dalam agama Kristen; kelaskan di 224.9.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.116',
            'Kitab Ketuvim',
            NULL,
            '296.116 Kitab Ketuvim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Mazmur, Amsal, Ayub, Megillot, Kidung Agung, Rut, Ratapan, Pengkhotbah, Ezra, Ester, Daniel, Nehemia, Tawarikh masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk Mazmur dalam agama Kristen; kelaskan di 223.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk Amsal dalam agama Kristen; kelaskan di 223.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk Ayub dalam agama Kristen; kelaskan di 223.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk Megillot dalam agama Kristen; kelaskan di 221.004."},{"type":"exclusion_note","text":"Jangan digunakan untuk Kidung Agung dalam agama Kristen; kelaskan di 223.9."},{"type":"exclusion_note","text":"Jangan digunakan untuk Rut dalam agama Kristen; kelaskan di 222.35."},{"type":"exclusion_note","text":"Jangan digunakan untuk Ratapan dalam agama Kristen; kelaskan di 224.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk Pengkhotbah dalam agama Kristen; kelaskan di 223.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk Ezra dalam agama Kristen; kelaskan di 222.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk Ester dalam agama Kristen; kelaskan di 222.9."},{"type":"exclusion_note","text":"Jangan digunakan untuk Daniel dalam agama Kristen; kelaskan di 224.5."},{"type":"exclusion_note","text":"Jangan digunakan untuk Nehemia dalam agama Kristen; kelaskan di 222.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk Tawarikh dalam agama Kristen; kelaskan di 222.6."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":15,"raw_title":"296.116 Kitab Ketuvim"}]'::jsonb,
            15,
            'Mazmur, Amsal, Ayub, Megillot, Kidung Agung, Rut, Ratapan, Pengkhotbah, Ezra, Ester, Daniel, Nehemia, Tawarikh masuk ke kelas ini.
Jangan digunakan untuk Mazmur dalam agama Kristen; kelaskan di 223.2.
Jangan digunakan untuk Amsal dalam agama Kristen; kelaskan di 223.7.
Jangan digunakan untuk Ayub dalam agama Kristen; kelaskan di 223.1.
Jangan digunakan untuk Megillot dalam agama Kristen; kelaskan di 221.004.
Jangan digunakan untuk Kidung Agung dalam agama Kristen; kelaskan di 223.9.
Jangan digunakan untuk Rut dalam agama Kristen; kelaskan di 222.35.
Jangan digunakan untuk Ratapan dalam agama Kristen; kelaskan di 224.3.
Jangan digunakan untuk Pengkhotbah dalam agama Kristen; kelaskan di 223.8.
Jangan digunakan untuk Ezra dalam agama Kristen; kelaskan di 222.7.
Jangan digunakan untuk Ester dalam agama Kristen; kelaskan di 222.9.
Jangan digunakan untuk Daniel dalam agama Kristen; kelaskan di 224.5.
Jangan digunakan untuk Nehemia dalam agama Kristen; kelaskan di 222.8.
Jangan digunakan untuk Tawarikh dalam agama Kristen; kelaskan di 222.6.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.118',
            'Kitab Apokripa',
            NULL,
            '296.118 Kitab Apokripa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":15,"raw_title":"296.118 Kitab Apokripa"}]'::jsonb,
            15,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.123',
            'Mishnah',
            NULL,
            '296.123 Mishnah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Ordo Zera''im, Mo''ed, Nashim, Nezikin, Kodashim, Tohorot, Traktat Minor masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":16,"raw_title":"296.123 Mishnah"}]'::jsonb,
            16,
            'Ordo Zera''im, Mo''ed, Nashim, Nezikin, Kodashim, Tohorot, Traktat Minor masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.124',
            'Talmud Palestina, Talmud Yerusalem, Talmud Yerushalmi',
            NULL,
            '296.124 Talmud Palestina, Talmud Yerusalem, Talmud Yerushalmi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":16,"raw_title":"296.124 Talmud Palestina, Talmud Yerusalem, Talmud Yerushalmi"}]'::jsonb,
            16,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.125',
            'Talmud Babilonia',
            NULL,
            '296.125 Talmud Babilonia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":16,"raw_title":"296.125 Talmud Babilonia"}]'::jsonb,
            16,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.126',
            'Tosefta dan Baraita',
            NULL,
            '296.126 Tosefta dan Baraita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":16,"raw_title":"296.126 Tosefta dan Baraita"}]'::jsonb,
            16,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.155',
            'Tulisan Kaum Qumran',
            NULL,
            '296.155 Tulisan Kaum Qumran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Karya komprehensif tentang Gulungan Laut Mati masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.155 Tulisan Kaum Qumran"}]'::jsonb,
            17,
            'Karya komprehensif tentang Gulungan Laut Mati masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.181',
            'Tulisan Maimonides',
            NULL,
            '296.181 Tulisan Maimonides',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Misneh Torah, karya Joseph Caro, Shulhan ''Arukh, Responsa, Aggadah masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.181 Tulisan Maimonides"}]'::jsonb,
            17,
            'Misneh Torah, karya Joseph Caro, Shulhan ''Arukh, Responsa, Aggadah masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.311',
            'Tuhan dalam Agama Yahudi',
            NULL,
            '296.311 Tuhan dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.311 Tuhan dalam Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.315',
            'Malaikat dalam Agama Yahudi',
            NULL,
            '296.315 Malaikat dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.315 Malaikat dalam Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.316',
            'Iblis dan Setan dalam Agama Yahudi',
            NULL,
            '296.316 Iblis dan Setan dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.316 Iblis dan Setan dalam Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.712',
            'Mistisisme Yahudi',
            NULL,
            '296.712 Mistisisme Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.712 Mistisisme Yahudi"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.714'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.714',
            'Pindah Agama Yahudi, Masuk Yahudi',
            NULL,
            '296.714 Pindah Agama Yahudi, Masuk Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":19,"raw_title":"296.714 Pindah Agama Yahudi, Masuk Yahudi"}]'::jsonb,
            19,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.0901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.0901',
            'Sejarah Agama Yahudi sampai Tahun 499 M',
            NULL,
            '296.0901 Sejarah Agama Yahudi sampai Tahun 499 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.0901 Sejarah Agama Yahudi sampai Tahun 499 M"}]'::jsonb,
            13,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.0902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.0902',
            'Sejarah Agama Yahudi pada Abad ke-6 sampai Abad ke 21',
            NULL,
            '296.0902 Sejarah Agama Yahudi pada Abad ke-6 sampai Abad ke 21',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Sejarah agama Yahudi pada abad modern masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.0902 Sejarah Agama Yahudi pada Abad ke-6 sampai Abad ke 21"}]'::jsonb,
            13,
            'Sejarah agama Yahudi pada abad modern masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1121',
            'Kitab Kejadian',
            NULL,
            '296.1121 Kitab Kejadian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Genesis dalam agama Kristen; kelaskan di 222.11."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.1121 Kitab Kejadian"}]'::jsonb,
            13,
            'Jangan digunakan untuk Genesis dalam agama Kristen; kelaskan di 222.11.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1122',
            'Kitab Keluaran',
            NULL,
            '296.1122 Kitab Keluaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Exodus dalam agama Kristen; kelaskan di 222.12."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.1122 Kitab Keluaran"}]'::jsonb,
            13,
            'Jangan digunakan untuk Exodus dalam agama Kristen; kelaskan di 222.12.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1123',
            'Kitab Leviticus',
            NULL,
            '296.1123 Kitab Leviticus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Leviticus dalam agama Kristen; kelaskan di 222.13."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":14,"raw_title":"296.1123 Kitab Leviticus"}]'::jsonb,
            14,
            'Jangan digunakan untuk Leviticus dalam agama Kristen; kelaskan di 222.13.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1124',
            'Kitab Bilangan',
            NULL,
            '296.1124 Kitab Bilangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Numbers dalam agama Kristen; kelaskan di 222.14."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":14,"raw_title":"296.1124 Kitab Bilangan"}]'::jsonb,
            14,
            'Jangan digunakan untuk Numbers dalam agama Kristen; kelaskan di 222.14.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1125',
            'Kitab Deuteronika',
            NULL,
            '296.1125 Kitab Deuteronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Deuteronomy dalam agama Kristen; kelaskan di 222.15."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":14,"raw_title":"296.1125 Kitab Deuteronika"}]'::jsonb,
            14,
            'Jangan digunakan untuk Deuteronomy dalam agama Kristen; kelaskan di 222.15.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.1126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.1126',
            'Sepuluh Perintah Tuhan, Sepuluh Perintah Allah',
            NULL,
            '296.1126 Sepuluh Perintah Tuhan, Sepuluh Perintah Allah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk Sepuluh Perintah dalam agama Kristen; kelaskan di 222.16."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":14,"raw_title":"296.1126 Sepuluh Perintah Tuhan, Sepuluh Perintah Allah"}]'::jsonb,
            14,
            'Jangan digunakan untuk Sepuluh Perintah dalam agama Kristen; kelaskan di 222.16.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.3115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.3115',
            'Wahyu, Firman dalam Agama Yahudi',
            NULL,
            '296.3115 Wahyu, Firman dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.3115 Wahyu, Firman dalam Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.3116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.3116',
            'Mukjizat dalam Agama Yahudi',
            NULL,
            '296.3116 Mukjizat dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.3116 Mukjizat dalam Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.09013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.09013',
            'Sejarah Agama Yahudi Periode Awal sampai Tahun 586 SM',
            NULL,
            '296.09013 Sejarah Agama Yahudi Periode Awal sampai Tahun 586 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.0901' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.09013 Sejarah Agama Yahudi Periode Awal sampai Tahun 586 SM"}]'::jsonb,
            13,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.09014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.09014',
            'Sejarah Agama Yahudi Periode Kuil Kedua Tahun 586 SM - 70 M',
            NULL,
            '296.09014 Sejarah Agama Yahudi Periode Kuil Kedua Tahun 586 SM - 70 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.0901' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.09014 Sejarah Agama Yahudi Periode Kuil Kedua Tahun 586 SM - 70 M"}]'::jsonb,
            13,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.09015'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.09015',
            'Sejarah Agama Yahudi Periode Rabbi Awal Tahun 70 - 499',
            NULL,
            '296.09015 Sejarah Agama Yahudi Periode Rabbi Awal Tahun 70 - 499',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.0901' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":13,"raw_title":"296.09015 Sejarah Agama Yahudi Periode Rabbi Awal Tahun 70 - 499"}]'::jsonb,
            13,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.31155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.31155',
            'Nabi dalam Agama Yahudi',
            NULL,
            '296.31155 Nabi dalam Agama Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.3115' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.31155 Nabi dalam Agama Yahudi"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '296.31173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '296.31173',
            'Tanah Israel',
            NULL,
            '296.31173 Tanah Israel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '296.311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":17,"raw_title":"296.31173 Tanah Israel"}]'::jsonb,
            17,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.15',
            'Mithraisme, Agama Mitra',
            NULL,
            '299.15 Mithraisme, Agama Mitra',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.15 Mithraisme, Agama Mitra"}]'::jsonb,
            20,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.16',
            'Agama Celtic',
            NULL,
            '299.16 Agama Celtic',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.16 Agama Celtic"}]'::jsonb,
            20,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.31',
            'Agama Mesir Kuno',
            NULL,
            '299.31 Agama Mesir Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 299.31 dengan mengikuti angka 20 dalam 201 - 203."},{"type":"example","text":"Contoh: mitologi agama Mesir Kuno 299.311 (bukan 299.31201), dewa-dewi agama Mesir Kuno 299.31211 (bukan 299.3120211)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.31 Agama Mesir Kuno"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 299.31 dengan mengikuti angka 20 dalam 201 - 203.
Contoh: mitologi agama Mesir Kuno 299.311 (bukan 299.31201), dewa-dewi agama Mesir Kuno 299.31211 (bukan 299.3120211).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.51',
            'Agama dan Kepercayaan yang Berasal dari Cina Tiongkok',
            NULL,
            '299.51 Agama dan Kepercayaan yang Berasal dari Cina Tiongkok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.51 Agama dan Kepercayaan yang Berasal dari Cina Tiongkok"}]'::jsonb,
            20,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.54',
            'Agama dan Kepercayaan yang Berasal dari Tibet',
            NULL,
            '299.54 Agama dan Kepercayaan yang Berasal dari Tibet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Bon masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.54 Agama dan Kepercayaan yang Berasal dari Tibet"}]'::jsonb,
            21,
            'Bon masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.56',
            'Agama dan Kepercayaan yang Berasal dari Jepang dan Ryukyuan',
            NULL,
            '299.56 Agama dan Kepercayaan yang Berasal dari Jepang dan Ryukyuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.56 Agama dan Kepercayaan yang Berasal dari Jepang dan Ryukyuan"}]'::jsonb,
            21,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.57',
            'Agama dan Kepercayaan Asia Timur dan Asia Tenggara Lainnya',
            NULL,
            '299.57 Agama dan Kepercayaan Asia Timur dan Asia Tenggara Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.57 Agama dan Kepercayaan Asia Timur dan Asia Tenggara Lainnya"}]'::jsonb,
            21,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.69',
            'Agama-agama dari Lokasi Tertentu di Afrika',
            NULL,
            '299.69 Agama-agama dari Lokasi Tertentu di Afrika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 299.69 dengan mengikuti angka 6 notasi 61 - 69 dari Tabel 2 ."},{"type":"example","text":"Contoh: agama dan kepercayaan dari Afrika Barat 299.696 (bukan 299.6966)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.69 Agama-agama dari Lokasi Tertentu di Afrika"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 299.69 dengan mengikuti angka 6 notasi 61 - 69 dari Tabel 2 .
Contoh: agama dan kepercayaan dari Afrika Barat 299.696 (bukan 299.6966).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.79',
            'Agama-agama dari Lokasi Tertentu di Amerika Utara',
            NULL,
            '299.79 Agama-agama dari Lokasi Tertentu di Amerika Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 299.79 dengan mengikuti angka 7 notasi 71 - 79 dari Tabel 2 ."},{"type":"example","text":"Contoh: agama dan kepercayaan suku Indian Meksiko 299.792 (bukan 299.7972)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.79 Agama-agama dari Lokasi Tertentu di Amerika Utara"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 299.79 dengan mengikuti angka 7 notasi 71 - 79 dari Tabel 2 .
Contoh: agama dan kepercayaan suku Indian Meksiko 299.792 (bukan 299.7972).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.89',
            'Agama-agama dari Lokasi Tertentu di Amerika Selatan',
            NULL,
            '299.89 Agama-agama dari Lokasi Tertentu di Amerika Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 299.89 dengan mengikuti angka 8 notasi 81 - 89 dari Tabel 2 ."},{"type":"example","text":"Contoh: agama dan kepercayaan suku Indian Amazon 299.8911 (bukan 299.89811)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.89 Agama-agama dari Lokasi Tertentu di Amerika Selatan"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 299.89 dengan mengikuti angka 8 notasi 81 - 89 dari Tabel 2 .
Contoh: agama dan kepercayaan suku Indian Amazon 299.8911 (bukan 299.89811).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.94',
            'Paganisme Modern, Neopaganisme, Wicca',
            NULL,
            '299.94 Paganisme Modern, Neopaganisme, Wicca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":23,"raw_title":"299.94 Paganisme Modern, Neopaganisme, Wicca"}]'::jsonb,
            23,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.161',
            'Aspek Khusus Agama Celtic',
            NULL,
            '299.161 Aspek Khusus Agama Celtic',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 299.161 dengan mengikuti angka 20 dalam 201 - 203."},{"type":"example","text":"Contoh: teologi sosial agama Celtic 299.16117 (bukan 299.1612017), dewa-dewi agama Celtic 299.161211 (bukan 299.16120211)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":20,"raw_title":"299.161 Aspek Khusus Agama Celtic"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 299.161 dengan mengikuti angka 20 dalam 201 - 203.
Contoh: teologi sosial agama Celtic 299.16117 (bukan 299.1612017), dewa-dewi agama Celtic 299.161211 (bukan 299.16120211).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.511',
            'Aspek Khusus Agama dan Kepercayaan Cina Tiongkok',
            NULL,
            '299.511 Aspek Khusus Agama dan Kepercayaan Cina Tiongkok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 299.511 dengan mengikuti angka 20 dalam 201 - 203."},{"type":"example","text":"Contoh: teologi sosial agama Cina 299.51117 (bukan 299.5112017), dewa-dewi agama Cina 299.511211 (bukan 299.51120211)."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.511 Aspek Khusus Agama dan Kepercayaan Cina Tiongkok"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 299.511 dengan mengikuti angka 20 dalam 201 - 203.
Contoh: teologi sosial agama Cina 299.51117 (bukan 299.5112017), dewa-dewi agama Cina 299.511211 (bukan 299.51120211).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.512',
            'Konfusiunisme, Kepercayaan Konfusius',
            NULL,
            '299.512 Konfusiunisme, Kepercayaan Konfusius',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Kong Hu Chu masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.512 Konfusiunisme, Kepercayaan Konfusius"}]'::jsonb,
            21,
            'Kong Hu Chu masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.514',
            'Taoisme, Kepercayaan Tao',
            NULL,
            '299.514 Taoisme, Kepercayaan Tao',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.514 Taoisme, Kepercayaan Tao"}]'::jsonb,
            21,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.561'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.561',
            'Shintoisme, Kepercayaan Shinto',
            NULL,
            '299.561 Shintoisme, Kepercayaan Shinto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.561 Shintoisme, Kepercayaan Shinto"}]'::jsonb,
            21,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.672'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.672',
            'Kepercayaan Umbanda',
            NULL,
            '299.672 Kepercayaan Umbanda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.672 Kepercayaan Umbanda"}]'::jsonb,
            21,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.673',
            'Kepercayaan Candomble',
            NULL,
            '299.673 Kepercayaan Candomble',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.673 Kepercayaan Candomble"}]'::jsonb,
            21,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.675'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.675',
            'Voodooisme, Kepercayaan Voodoo',
            NULL,
            '299.675 Voodooisme, Kepercayaan Voodoo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"},{"type":"note","text":"Zombiisme, kepercayaan Zombie masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":21,"raw_title":"299.675 Voodooisme, Kepercayaan Voodoo"}]'::jsonb,
            21,
            'Zombiisme, kepercayaan Zombie masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.676'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.676',
            'Gerakan Ras Tafari',
            NULL,
            '299.676 Gerakan Ras Tafari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.676 Gerakan Ras Tafari"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.681',
            'Agama-agama Khoikhoi dan San',
            NULL,
            '299.681 Agama-agama Khoikhoi dan San',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.681 Agama-agama Khoikhoi dan San"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.932',
            'Gnotikisme, Manicheisme',
            NULL,
            '299.932 Gnotikisme, Manicheisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.932 Gnotikisme, Manicheisme"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.933'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.933',
            'Subud',
            NULL,
            '299.933 Subud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.933 Subud"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.934'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.934',
            'Teosofi',
            NULL,
            '299.934 Teosofi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":22,"raw_title":"299.934 Teosofi"}]'::jsonb,
            22,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.935',
            'Anthroposofi',
            NULL,
            '299.935 Anthroposofi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":23,"raw_title":"299.935 Anthroposofi"}]'::jsonb,
            23,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '299.936'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '299.936',
            'Scientologi, Dianetik',
            NULL,
            '299.936 Scientologi, Dianetik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '299.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Agama-agama Selain Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 290-299.pdf","pdf_page":23,"raw_title":"299.936 Scientologi, Dianetik"}]'::jsonb,
            23,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'Bagian 4 (DDC 290-299) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
