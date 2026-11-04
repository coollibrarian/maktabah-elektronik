-- ====================================================================
-- Maktabah Elektronik — Bagian 3 (DDC 260-289)
-- Total Entri: 201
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '260'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '260',
            'Teologi Sosial dan Eklesiastik Kristen',
            NULL,
            '260 Teologi Sosial dan Eklesiastik Kristen',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Karya komprehensif tentang Gereja Kristen masuk ke kelas ini."},{"type":"note","text":"Teologi Sosial Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":1,"raw_title":"260 Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            1,
            'Karya komprehensif tentang Gereja Kristen masuk ke kelas ini.
Teologi Sosial Kristen',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270',
            'Sejarah Kristianitas, Sejarah Kristen, Sejarah Gereja',
            NULL,
            '270 Sejarah Kristianitas, Sejarah Kristen, Sejarah Gereja',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Koleksi tulisan Rasul Gereja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270 Sejarah Kristianitas, Sejarah Kristen, Sejarah Gereja"}]'::jsonb,
            1,
            'Koleksi tulisan Rasul Gereja masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '280'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '280',
            'Denominasi dan Sekte Kristen',
            NULL,
            '280 Denominasi dan Sekte Kristen',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Karya komprehensif tentang denominasi dan sekte masuk ke kelas ini."},{"type":"note","text":"Begitu juga Gereja nondenominasi dan interdenominasi."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"280 Denominasi dan Sekte Kristen"}]'::jsonb,
            1,
            'Karya komprehensif tentang denominasi dan sekte masuk ke kelas ini.
Begitu juga Gereja nondenominasi dan interdenominasi.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261',
            'Teologi Sosial dan Eklesiastik Kristen',
            NULL,
            '261 Teologi Sosial dan Eklesiastik Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":1,"raw_title":"261 Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262',
            'Eklesiologi',
            NULL,
            '262 Eklesiologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Eklesiologi: pengelolaan dan organisasi Gereja."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262 Eklesiologi"}]'::jsonb,
            3,
            'Eklesiologi: pengelolaan dan organisasi Gereja.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263',
            'Hari, Waktu, Tempat Ibadat',
            NULL,
            '263 Hari, Waktu, Tempat Ibadat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263 Hari, Waktu, Tempat Ibadat"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '264',
            'Ibadat Umum Kristen',
            NULL,
            '264 Ibadat Umum Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Kebaktian, upacara, tata ibadat/liturgi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"264 Ibadat Umum Kristen"}]'::jsonb,
            5,
            'Kebaktian, upacara, tata ibadat/liturgi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265',
            'Sakramen dan Ritual Lain dalam Kristen',
            NULL,
            '265 Sakramen dan Ritual Lain dalam Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Tidak dibatasi denominasi dan sekte."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"265 Sakramen dan Ritual Lain dalam Kristen"}]'::jsonb,
            5,
            'Tidak dibatasi denominasi dan sekte.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '266',
            'Misi Kristiani, Misi Kristen',
            NULL,
            '266 Misi Kristiani, Misi Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"266 Misi Kristiani, Misi Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '267'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '267',
            'Perkumpulan untuk Karya-karya Keagamaan, Asosiasi Karya Religius',
            NULL,
            '267 Perkumpulan untuk Karya-karya Keagamaan, Asosiasi Karya Religius',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":7,"raw_title":"267 Perkumpulan untuk Karya-karya Keagamaan, Asosiasi Karya Religius"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '268'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '268',
            'Kateketismus Agama Kristen',
            NULL,
            '268 Kateketismus Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Kateketik: cabang ilmu yang menitikberatkan pada pengorganisasian pelajaran agama."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":7,"raw_title":"268 Kateketismus Agama Kristen"}]'::jsonb,
            7,
            'Kateketik: cabang ilmu yang menitikberatkan pada pengorganisasian pelajaran agama.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '269'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '269',
            'Penyegaran Rohani Kristen',
            NULL,
            '269 Penyegaran Rohani Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '260' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":7,"raw_title":"269 Penyegaran Rohani Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.01',
            'Filsafat dan Teori Sejarah Kristianitas',
            NULL,
            '270.01 Filsafat dan Teori Sejarah Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.01 Filsafat dan Teori Sejarah Kristianitas"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.1',
            'Sejarah Kristen Periode Apostolik sampai Tahun 325',
            NULL,
            '270.1 Sejarah Kristen Periode Apostolik sampai Tahun 325',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.1 Sejarah Kristen Periode Apostolik sampai Tahun 325"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.01 - 270.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.01 - 270.08',
            'Subdivisi Standar dari Kristianitas',
            NULL,
            '270.01 - 270.08 Subdivisi Standar dari Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.01 - 270.08 Subdivisi Standar dari Kristianitas"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.02',
            'Bunga Rampai Sejarah Kristianitas',
            NULL,
            '270.02 Bunga Rampai Sejarah Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.02 Bunga Rampai Sejarah Kristianitas"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.2',
            'Sejarah Kristen Periode Konsili Tahun 325 - 787',
            NULL,
            '270.2 Sejarah Kristen Periode Konsili Tahun 325 - 787',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah Kristen periode Ekumene masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.2 Sejarah Kristen Periode Konsili Tahun 325 - 787"}]'::jsonb,
            2,
            'Sejarah Kristen periode Ekumene masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.3',
            'Sejarah Kristen Periode Tahun 787 - 1054',
            NULL,
            '270.3 Sejarah Kristen Periode Tahun 787 - 1054',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Karya komprehensif tentang sejarah Kristen pada Abad Pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.3 Sejarah Kristen Periode Tahun 787 - 1054"}]'::jsonb,
            2,
            'Karya komprehensif tentang sejarah Kristen pada Abad Pertengahan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.4',
            'Sejarah Kristen Periode Tahun 1054 - 1200',
            NULL,
            '270.4 Sejarah Kristen Periode Tahun 1054 - 1200',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.4 Sejarah Kristen Periode Tahun 1054 - 1200"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.05',
            'Terbitan Berseri Sejarah Kristianitas',
            NULL,
            '270.05 Terbitan Berseri Sejarah Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Majalah sejarah Kristianitas, jurnal sejarah Kristianitas, buletin sejarah Kristianitas masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.05 Terbitan Berseri Sejarah Kristianitas"}]'::jsonb,
            1,
            'Majalah sejarah Kristianitas, jurnal sejarah Kristianitas, buletin sejarah Kristianitas masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.5',
            'Sejarah Kristen Periode Akhir Abad Pertengahan sampai Renaissance, Sejarah Kristen Periode Tahun 1200 - 1517',
            NULL,
            '270.5 Sejarah Kristen Periode Akhir Abad Pertengahan sampai Renaissance, Sejarah Kristen Periode Tahun 1200 - 1517',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.5 Sejarah Kristen Periode Akhir Abad Pertengahan sampai Renaissance, Sejarah Kristen Periode Tahun 1200 - 1517"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.6',
            'Sejarah Kristen Periode Reformasi and Kontra Reformasi, Sejarah Kristen Periode Tahun 1517 - 1648',
            NULL,
            '270.6 Sejarah Kristen Periode Reformasi and Kontra Reformasi, Sejarah Kristen Periode Tahun 1517 - 1648',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Karya komprehensif tentang sejarah Kristen pada abad ke-17 masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.6 Sejarah Kristen Periode Reformasi and Kontra Reformasi, Sejarah Kristen Periode Tahun 1517 - 1648"}]'::jsonb,
            2,
            'Karya komprehensif tentang sejarah Kristen pada abad ke-17 masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.07',
            'Pendidikan Sejarah Kristianitas, Pelatihan Sejarah Kristianitas',
            NULL,
            '270.07 Pendidikan Sejarah Kristianitas, Pelatihan Sejarah Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Periodesasi Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.07 Pendidikan Sejarah Kristianitas, Pelatihan Sejarah Kristianitas"}]'::jsonb,
            1,
            'Periodesasi Sejarah Kristianitas',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.7',
            'Sejarah Kristen Periode Perdamaian Westphalia sampai Revolusi Prancis, Sejarah Kristen Periode Tahun 1648 - 1789',
            NULL,
            '270.7 Sejarah Kristen Periode Perdamaian Westphalia sampai Revolusi Prancis, Sejarah Kristen Periode Tahun 1648 - 1789',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.7 Sejarah Kristen Periode Perdamaian Westphalia sampai Revolusi Prancis, Sejarah Kristen Periode Tahun 1648 - 1789"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.8',
            'Sejarah Kristen pada Periode Modern',
            NULL,
            '270.8 Sejarah Kristen pada Periode Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.8 Sejarah Kristen pada Periode Modern"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.092',
            'Pendeta Kristen, Pastor',
            NULL,
            '270.092 Pendeta Kristen, Pastor',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Kongregasi dan Ordo Keagamaan dalam Sejarah Gereja"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"270.092 Pendeta Kristen, Pastor"}]'::jsonb,
            3,
            'Kongregasi dan Ordo Keagamaan dalam Sejarah Gereja',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271',
            'Kongregasi dan Ordo Keagamaan dalam Sejarah Gereja',
            NULL,
            '271 Kongregasi dan Ordo Keagamaan dalam Sejarah Gereja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah monastikisme, sejarah biara Kristen tidak berkaitan dengan ordo tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah pertapa dan pertapaan Kristen tidak berkaitan dengan ordo tertentu."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271 Kongregasi dan Ordo Keagamaan dalam Sejarah Gereja"}]'::jsonb,
            3,
            'Sejarah monastikisme, sejarah biara Kristen tidak berkaitan dengan ordo tertentu masuk ke kelas ini.
Begitu juga sejarah pertapa dan pertapaan Kristen tidak berkaitan dengan ordo tertentu.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272',
            'Persekusi dalam Sejarah Gereja',
            NULL,
            '272 Persekusi dalam Sejarah Gereja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Persekusi: penganiayaan dalam sejarah Gereja."},{"type":"note","text":"Martir dalam sejarah Gereja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"272 Persekusi dalam Sejarah Gereja"}]'::jsonb,
            4,
            'Persekusi: penganiayaan dalam sejarah Gereja.
Martir dalam sejarah Gereja masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273',
            'Pertentangan Doktrin dan Bidah dalam Sejarah Gereja',
            NULL,
            '273 Pertentangan Doktrin dan Bidah dalam Sejarah Gereja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"273 Pertentangan Doktrin dan Bidah dalam Sejarah Gereja"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '274'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '274',
            'Kristianitas di Eropa, Sejarah Gereja di Eropa',
            NULL,
            '274 Kristianitas di Eropa, Sejarah Gereja di Eropa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Eropa masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 274 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah Kristen di Prancis 274.4 (bukan 274.44)."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"274 Kristianitas di Eropa, Sejarah Gereja di Eropa"}]'::jsonb,
            6,
            'Sejarah agama Kristen di Eropa masuk ke kelas ini.
Tambahkan pada nomor dasar 274 notasi 4 - 9 dari Tabel 2 .
Contoh: sejarah Kristen di Prancis 274.4 (bukan 274.44).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '275',
            'Kristianitas di Asia, Sejarah Gereja di Asia',
            NULL,
            '275 Kristianitas di Asia, Sejarah Gereja di Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Asia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 275 notasi 4 - 9 dari Tabel 2 ."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"275 Kristianitas di Asia, Sejarah Gereja di Asia"}]'::jsonb,
            6,
            'Sejarah agama Kristen di Asia masuk ke kelas ini.
Tambahkan pada nomor dasar 275 notasi 4 - 9 dari Tabel 2 .',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '276'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '276',
            'Kristianitas di Afrika, Sejarah Gereja di Afrika',
            NULL,
            '276 Kristianitas di Afrika, Sejarah Gereja di Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Afrika masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 276 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah Kristen di Uganda 276.761 (bukan 276.6761)."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":7,"raw_title":"276 Kristianitas di Afrika, Sejarah Gereja di Afrika"}]'::jsonb,
            7,
            'Sejarah agama Kristen di Afrika masuk ke kelas ini.
Tambahkan pada nomor dasar 276 notasi 4 - 9 dari Tabel 2 .
Contoh: sejarah Kristen di Uganda 276.761 (bukan 276.6761).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '277'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '277',
            'Kristianitas di Amerika Utara, Sejarah Gereja di Amerika Utara',
            NULL,
            '277 Kristianitas di Amerika Utara, Sejarah Gereja di Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Amerika Serikat, Kanada, Meksiko dan sekitarnya masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 277 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah Kristen di Jamaika 277.292 (bukan 277.7292)."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":7,"raw_title":"277 Kristianitas di Amerika Utara, Sejarah Gereja di Amerika Utara"}]'::jsonb,
            7,
            'Sejarah agama Kristen di Amerika Serikat, Kanada, Meksiko dan sekitarnya masuk ke kelas ini.
Tambahkan pada nomor dasar 277 notasi 4 - 9 dari Tabel 2 .
Contoh: sejarah Kristen di Jamaika 277.292 (bukan 277.7292).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '278'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '278',
            'Kristianitas di Amerika Selatan, Sejarah Gereja di Amerika Selatan',
            NULL,
            '278 Kristianitas di Amerika Selatan, Sejarah Gereja di Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Argetina, Brazil, Kolombia, Uruguay, Venezuela dan sekitarnya masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 278 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah Kristen di Peru 278.5 (bukan 278.85)."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":7,"raw_title":"278 Kristianitas di Amerika Selatan, Sejarah Gereja di Amerika Selatan"}]'::jsonb,
            7,
            'Sejarah agama Kristen di Argetina, Brazil, Kolombia, Uruguay, Venezuela dan sekitarnya masuk ke kelas ini.
Tambahkan pada nomor dasar 278 notasi 4 - 9 dari Tabel 2 .
Contoh: sejarah Kristen di Peru 278.5 (bukan 278.85).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '279'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '279',
            'Sejarah Gereja di Bagian Belahan Bumi Lainnya',
            NULL,
            '279 Sejarah Gereja di Bagian Belahan Bumi Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Australia, Selandia Baru, Papua Nugini, Oseania, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 279 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah Kristen di Fiji 279.611 (bukan 279.9611)."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":7,"raw_title":"279 Sejarah Gereja di Bagian Belahan Bumi Lainnya"}]'::jsonb,
            7,
            'Sejarah agama Kristen di Australia, Selandia Baru, Papua Nugini, Oseania, dan lain-lain masuk ke kelas ini.
Tambahkan pada nomor dasar 279 notasi 4 - 9 dari Tabel 2 .
Contoh: sejarah Kristen di Fiji 279.611 (bukan 279.9611).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '280.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '280.4',
            'Protestanisme, Protestan',
            NULL,
            '280.4 Protestanisme, Protestan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Kristen Protestan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang gereja bebas, nonkonformis, Konteks Inggris."},{"type":"note","text":"Gereja Masa Awal Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"280.4 Protestanisme, Protestan"}]'::jsonb,
            1,
            'Kristen Protestan masuk ke kelas ini.
Begitu juga karya komprehensif tentang gereja bebas, nonkonformis, Konteks Inggris.
Gereja Masa Awal Kristen',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '280.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '280.042',
            'Gerakan Eukumene',
            NULL,
            '280.042 Gerakan Eukumene',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"280.042 Gerakan Eukumene"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281',
            'Gereja Masa Awal Kristen dan Gereja Timur',
            NULL,
            '281 Gereja Masa Awal Kristen dan Gereja Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"281 Gereja Masa Awal Kristen dan Gereja Timur"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '282',
            'Gereja Katolik Roma',
            NULL,
            '282 Gereja Katolik Roma',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Karya komprehensif tentang Katolik Roma masuk ke kelas ini."},{"type":"note","text":"Begitu juga gerakan tradisional Katolik."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"282 Gereja Katolik Roma"}]'::jsonb,
            3,
            'Karya komprehensif tentang Katolik Roma masuk ke kelas ini.
Begitu juga gerakan tradisional Katolik.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '283',
            'Gereja Anglikan',
            NULL,
            '283 Gereja Anglikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Karya komprehensif tentang Anglikan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"283 Gereja Anglikan"}]'::jsonb,
            4,
            'Karya komprehensif tentang Anglikan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284',
            'Gereja Protestan, Gereja Protestan Eropa',
            NULL,
            '284 Gereja Protestan, Gereja Protestan Eropa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Denominasi Protestan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang Protestan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"284 Gereja Protestan, Gereja Protestan Eropa"}]'::jsonb,
            4,
            'Denominasi Protestan masuk ke kelas ini.
Karya komprehensif tentang Protestan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '285',
            'Gereja Presbiterian',
            NULL,
            '285 Gereja Presbiterian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"285 Gereja Presbiterian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286',
            'Gereja Baptis',
            NULL,
            '286 Gereja Baptis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"286 Gereja Baptis"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287',
            'Gereja Metodis',
            NULL,
            '287 Gereja Metodis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Karya komprehensif tentang Metodis masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"287 Gereja Metodis"}]'::jsonb,
            6,
            'Karya komprehensif tentang Metodis masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '288',
            'Tidak Digunakan',
            NULL,
            '288 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"288 Tidak Digunakan"}]'::jsonb,
            7,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289',
            'Denominasi dan Sekte Lain-lain',
            NULL,
            '289 Denominasi dan Sekte Lain-lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '280' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Yerusalem Baru, Swedenborgianism masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289 Denominasi dan Sekte Lain-lain"}]'::jsonb,
            7,
            'Gereja Yerusalem Baru, Swedenborgianism masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.2',
            'Sikap Kristen dengan Kepercayaan Lainnya',
            NULL,
            '261.2 Sikap Kristen dengan Kepercayaan Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Sikap Kristianitas dengan agama lain masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":1,"raw_title":"261.2 Sikap Kristen dengan Kepercayaan Lainnya"}]'::jsonb,
            1,
            'Sikap Kristianitas dengan agama lain masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.5',
            'Sikap Kristen dengan Sekularisme, Kristianitas dengan Sekularisme',
            NULL,
            '261.5 Sikap Kristen dengan Sekularisme, Kristianitas dengan Sekularisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":1,"raw_title":"261.5 Sikap Kristen dengan Sekularisme, Kristianitas dengan Sekularisme"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.7',
            'Sikap Kristen dengan Masalah Politik',
            NULL,
            '261.7 Sikap Kristen dengan Masalah Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Pandangan Kristen tentang masalah hak asasi, Kristianitas dan hak asasi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.7 Sikap Kristen dengan Masalah Politik"}]'::jsonb,
            2,
            'Pandangan Kristen tentang masalah hak asasi, Kristianitas dan hak asasi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.8',
            'Sikap Kristen dengan Masalah Sosial Ekonomi',
            NULL,
            '261.8 Sikap Kristen dengan Masalah Sosial Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Karya komprehensif tentang sikap Kristen terhadap masalah sosial ekonomi masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang sikap Kristen terhadap masalah politik."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.8 Sikap Kristen dengan Masalah Sosial Ekonomi"}]'::jsonb,
            2,
            'Karya komprehensif tentang sikap Kristen terhadap masalah sosial ekonomi masuk ke kelas ini.
Begitu juga karya komprehensif tentang sikap Kristen terhadap masalah politik.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.22 - 261.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.22 - 261.29',
            'Sikap Kristen dengan Agama Lainnya',
            NULL,
            '261.22 - 261.29 Sikap Kristen dengan Agama Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Sikap Kristianitas dengan agama lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 261.2 dengan mengikuti angka 29 dalam 292 - 299."},{"type":"example","text":"Contoh: Kristen dengan Yahudi 261.26 (bukan 261.2296), Kristen dan Islam 261.27 (bukan 261.2297)."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":1,"raw_title":"261.22 - 261.29 Sikap Kristen dengan Agama Lainnya"}]'::jsonb,
            1,
            'Sikap Kristianitas dengan agama lain masuk ke kelas ini.
Tambahkan pada nomor dasar 261.2 dengan mengikuti angka 29 dalam 292 - 299.
Contoh: Kristen dengan Yahudi 261.26 (bukan 261.2296), Kristen dan Islam 261.27 (bukan 261.2297).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.1',
            'Kepemimpinan Gereja',
            NULL,
            '262.1 Kepemimpinan Gereja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Otoritas Gereja, fungsi Gereja dan peran pimpinan Gereja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.1 Kepemimpinan Gereja"}]'::jsonb,
            3,
            'Otoritas Gereja, fungsi Gereja dan peran pimpinan Gereja masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.2',
            'Kongregasi dan Ordo Agama dalam Gereja Lokal',
            NULL,
            '262.2 Kongregasi dan Ordo Agama dalam Gereja Lokal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.2 Kongregasi dan Ordo Agama dalam Gereja Lokal"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.3',
            'Sistem Katedral',
            NULL,
            '262.3 Sistem Katedral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.3 Sistem Katedral"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.4',
            'Sistem Kongregasional, Majelis Pastorian, Sinoda',
            NULL,
            '262.4 Sistem Kongregasional, Majelis Pastorian, Sinoda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.4 Sistem Kongregasional, Majelis Pastorian, Sinoda"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.5',
            'Konsili Umum',
            NULL,
            '262.5 Konsili Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Tambahkan pada nomor dasar 262.5 dengan mengikuti angka 28 dalam 281 - 289."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.5 Konsili Umum"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 262.5 dengan mengikuti angka 28 dalam 281 - 289.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.9',
            'Hukum Gereja, Disiplin Gereja',
            NULL,
            '262.9 Hukum Gereja, Disiplin Gereja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Hukum kanon masuk ke kelas ini."},{"type":"note","text":"Hari, Waktu, Tempat Ibadat"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"262.9 Hukum Gereja, Disiplin Gereja"}]'::jsonb,
            4,
            'Hukum kanon masuk ke kelas ini.
Hari, Waktu, Tempat Ibadat',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.1',
            'Hari Sabat',
            NULL,
            '263.1 Hari Sabat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.1 Hari Sabat"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.3',
            'Ibadat di Hari Minggu, Ibadat di Hari Ketujuh',
            NULL,
            '263.3 Ibadat di Hari Minggu, Ibadat di Hari Ketujuh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.3 Ibadat di Hari Minggu, Ibadat di Hari Ketujuh"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.042',
            'Tempat-tempat Suci Kristen',
            NULL,
            '263.042 Tempat-tempat Suci Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.042 Tempat-tempat Suci Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.93',
            'Hari Paskah',
            NULL,
            '263.93 Hari Paskah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Hari Kenaikan, Minggu Paskah masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.93 Hari Paskah"}]'::jsonb,
            4,
            'Hari Kenaikan, Minggu Paskah masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.94',
            'Hari Pantekosta',
            NULL,
            '263.94 Hari Pantekosta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.94 Hari Pantekosta"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.97',
            'Perayaan Kristen Lainnya',
            NULL,
            '263.97 Perayaan Kristen Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"263.97 Perayaan Kristen Lainnya"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.98',
            'Hari Santa',
            NULL,
            '263.98 Hari Santa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Ibadat Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"263.98 Hari Santa"}]'::jsonb,
            5,
            'Ibadat Umum',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.912',
            'Hari Advent',
            NULL,
            '263.912 Hari Advent',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.912 Hari Advent"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '263.915'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '263.915',
            'Hari Natal',
            NULL,
            '263.915 Hari Natal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Karya komprehensif tentang Hari Natal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"263.915 Hari Natal"}]'::jsonb,
            4,
            'Karya komprehensif tentang Hari Natal masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '264.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '264.1',
            'Peribadatan',
            NULL,
            '264.1 Peribadatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"264.1 Peribadatan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '264.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '264.36',
            'Ekaristi',
            NULL,
            '264.36 Ekaristi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Komuni Suci, Perjamuan Tuhan, misa umum masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"264.36 Ekaristi"}]'::jsonb,
            5,
            'Komuni Suci, Perjamuan Tuhan, misa umum masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265.1',
            'Baptis',
            NULL,
            '265.1 Baptis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"265.1 Baptis"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265.2',
            'Krismasi',
            NULL,
            '265.2 Krismasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"265.2 Krismasi"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265.4',
            'Ordo Suci',
            NULL,
            '265.4 Ordo Suci',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"265.4 Ordo Suci"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265.5',
            'Matrimoni, Pernikahan dalam Kristen, Perkawinan dalam Kristen',
            NULL,
            '265.5 Matrimoni, Pernikahan dalam Kristen, Perkawinan dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"265.5 Matrimoni, Pernikahan dalam Kristen, Perkawinan dalam Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265.8',
            'Ritual untuk Orang Sakit dan Ritual Kematian',
            NULL,
            '265.8 Ritual untuk Orang Sakit dan Ritual Kematian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":5,"raw_title":"265.8 Ritual untuk Orang Sakit dan Ritual Kematian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '265.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '265.9',
            'Ibadat Umum Lainnya',
            NULL,
            '265.9 Ibadat Umum Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Misi Kristen, Penyebaran Agama Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"265.9 Ibadat Umum Lainnya"}]'::jsonb,
            6,
            'Misi Kristen, Penyebaran Agama Kristen',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '266.1 - 266.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '266.1 - 266.9',
            'Misi Kristen dari Denominasi dan Sekte Tertentu, Penyebaran Agama Kristen dari Denominasi dan Sekte Tertentu',
            NULL,
            '266.1 - 266.9 Misi Kristen dari Denominasi dan Sekte Tertentu, Penyebaran Agama Kristen dari Denominasi dan Sekte Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Tambahkan pada nomor dasar 266 dengan mengikuti angka 28 dalam 281 - 289."},{"type":"example","text":"Contoh: misi Katolik Roma 266.2 (bukan 266.282), misi Anglikan 266.3 (bukan 266.283), misi Protestan 266.4 (bukan 266.284), misi"},{"type":"note","text":"Advent 266.67 (bukan 266.2867)."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"266.1 - 266.9 Misi Kristen dari Denominasi dan Sekte Tertentu, Penyebaran Agama Kristen dari Denominasi dan Sekte Tertentu"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 266 dengan mengikuti angka 28 dalam 281 - 289.
Contoh: misi Katolik Roma 266.2 (bukan 266.282), misi Anglikan 266.3 (bukan 266.283), misi Protestan 266.4 (bukan 266.284), misi
Advent 266.67 (bukan 266.2867).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '266.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '266.023',
            'Misi Kristen ke Negara Lain, Penyebaran Agama Kristen ke Negara Lain',
            NULL,
            '266.023 Misi Kristen ke Negara Lain, Penyebaran Agama Kristen ke Negara Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"266.023 Misi Kristen ke Negara Lain, Penyebaran Agama Kristen ke Negara Lain"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '266.0092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '266.0092',
            'Misionaris',
            NULL,
            '266.0092 Misionaris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Misionaris, penyebaran agama Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"266.0092 Misionaris"}]'::jsonb,
            6,
            'Misionaris, penyebaran agama Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '266.0231 - 266.0239'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '266.0231 - 266.0239',
            'Misi Kristen ke Negara Tertentu, Penyebaran Agama Kristen ke Negara Tertentu',
            NULL,
            '266.0231 - 266.0239 Misi Kristen ke Negara Tertentu, Penyebaran Agama Kristen ke Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Tambahkan pada nomor dasar 266.023 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: misi Kristen di Prancis 266.02344."},{"type":"note","text":"Tambahkan angka \"0\" untuk misi Kristen suatu negara ke negara atau wilayah tertentu."},{"type":"example","text":"Contoh: misi Kristen Prancis di Afrika 266.0234406."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"266.0231 - 266.0239 Misi Kristen ke Negara Tertentu, Penyebaran Agama Kristen ke Negara Tertentu"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 266.023 notasi 1 - 9 dari Tabel 2 .
Contoh: misi Kristen di Prancis 266.02344.
Tambahkan angka "0" untuk misi Kristen suatu negara ke negara atau wilayah tertentu.
Contoh: misi Kristen Prancis di Afrika 266.0234406.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '269.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '269.2',
            'Evangelisme, Penginjilan, Penyebaran Injil',
            NULL,
            '269.2 Evangelisme, Penginjilan, Penyebaran Injil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":7,"raw_title":"269.2 Evangelisme, Penginjilan, Penyebaran Injil"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '269.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '269.6',
            'Penyerahan Diri',
            NULL,
            '269.6 Penyerahan Diri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":7,"raw_title":"269.6 Penyerahan Diri"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.025',
            'Direktori Sejarah Kristianitas',
            NULL,
            '270.025 Direktori Sejarah Kristianitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":1,"raw_title":"270.025 Direktori Sejarah Kristianitas"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.38',
            'Sejarah Kristen Periode Perpecahan Besar Tahun 1054',
            NULL,
            '270.38 Sejarah Kristen Periode Perpecahan Besar Tahun 1054',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.38 Sejarah Kristen Periode Perpecahan Besar Tahun 1054"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.81',
            'Sejarah Kristen Periode Tahun 1789 - 1900',
            NULL,
            '270.81 Sejarah Kristen Periode Tahun 1789 - 1900',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.81 Sejarah Kristen Periode Tahun 1789 - 1900"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.82',
            'Sejarah Kristen Periode Tahun 1900 - 1999, Evangelikalisme, Fundamentalisme, Pantekostalisme, Gerakan Kharismatik',
            NULL,
            '270.82 Sejarah Kristen Periode Tahun 1900 - 1999, Evangelikalisme, Fundamentalisme, Pantekostalisme, Gerakan Kharismatik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Karya komprehensif tentang fundamentalisme Kristen, karya komprehensif tentang Kristen Pantekosta masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.82 Sejarah Kristen Periode Tahun 1900 - 1999, Evangelikalisme, Fundamentalisme, Pantekostalisme, Gerakan Kharismatik"}]'::jsonb,
            2,
            'Karya komprehensif tentang fundamentalisme Kristen, karya komprehensif tentang Kristen Pantekosta masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '270.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '270.83',
            'Sejarah Kristen mulai Tahun 2000',
            NULL,
            '270.83 Sejarah Kristen mulai Tahun 2000',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '270.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah Kristen sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":2,"raw_title":"270.83 Sejarah Kristen mulai Tahun 2000"}]'::jsonb,
            2,
            'Sejarah Kristen sekarang masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.1',
            'Benediktines',
            NULL,
            '271.1 Benediktines',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Cistercians, Olivetans, Clunicans, Celestines, Mechitarists, Basilians, Antonines, Antonians, Maronites, Chaldeans, Syrians, Crosier"},{"type":"note","text":"Fathers, Premonstratensians, Camaldolese, Silvestrians masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.1 Benediktines"}]'::jsonb,
            3,
            'Cistercians, Olivetans, Clunicans, Celestines, Mechitarists, Basilians, Antonines, Antonians, Maronites, Chaldeans, Syrians, Crosier
Fathers, Premonstratensians, Camaldolese, Silvestrians masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.2',
            'Dominikan, Biarawan Pengkhotbah, Rahib Hitam',
            NULL,
            '271.2 Dominikan, Biarawan Pengkhotbah, Rahib Hitam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.2 Dominikan, Biarawan Pengkhotbah, Rahib Hitam"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.3',
            'Fransiskan, Biarawan Abu-abu',
            NULL,
            '271.3 Fransiskan, Biarawan Abu-abu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Alcantarines, Observants, Recollects, Capuchins, Conventuals, Third Order Regular masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.3 Fransiskan, Biarawan Abu-abu"}]'::jsonb,
            3,
            'Alcantarines, Observants, Recollects, Capuchins, Conventuals, Third Order Regular masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.4',
            'Augustinian',
            NULL,
            '271.4 Augustinian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Trinitarians, Mercedarians, Servites, Minims masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.4 Augustinian"}]'::jsonb,
            3,
            'Trinitarians, Mercedarians, Servites, Minims masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.5',
            'Kependetaan Regular',
            NULL,
            '271.5 Kependetaan Regular',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Theatines, Barnabites, Jesuits, Somaschi, Camillians, Caraccioloni, Piarists masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.5 Kependetaan Regular"}]'::jsonb,
            3,
            'Theatines, Barnabites, Jesuits, Somaschi, Camillians, Caraccioloni, Piarists masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.6',
            'Passionis and Redemptoris',
            NULL,
            '271.6 Passionis and Redemptoris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.6 Passionis and Redemptoris"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.7',
            'Ordo Katolik Pria Tanpa Perkecualian',
            NULL,
            '271.7 Ordo Katolik Pria Tanpa Perkecualian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":3,"raw_title":"271.7 Ordo Katolik Pria Tanpa Perkecualian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.8',
            'Selain Ordo Katolik Roma Pria',
            NULL,
            '271.8 Selain Ordo Katolik Roma Pria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.8 Selain Ordo Katolik Roma Pria"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.9',
            'Kongregasi Wanita, Ordo Wanita',
            NULL,
            '271.9 Kongregasi Wanita, Ordo Wanita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.9 Kongregasi Wanita, Ordo Wanita"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.1',
            'Persekusi yang Dialami Rasul Gereja oleh Romawi',
            NULL,
            '272.1 Persekusi yang Dialami Rasul Gereja oleh Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"272.1 Persekusi yang Dialami Rasul Gereja oleh Romawi"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.2',
            'Persekusi yang Dilakukan Inkuisisi',
            NULL,
            '272.2 Persekusi yang Dilakukan Inkuisisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.2 Persekusi yang Dilakukan Inkuisisi"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.3',
            'Persekusi yang Dialami Kaum Waldenses dan Albigenses',
            NULL,
            '272.3 Persekusi yang Dialami Kaum Waldenses dan Albigenses',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.3 Persekusi yang Dialami Kaum Waldenses dan Albigenses"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.4',
            'Persekusi yang Dialami Kaum Huguenots',
            NULL,
            '272.4 Persekusi yang Dialami Kaum Huguenots',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.4 Persekusi yang Dialami Kaum Huguenots"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.5',
            'Persekusi yang Dialami Kaum Molinists dan Quietists',
            NULL,
            '272.5 Persekusi yang Dialami Kaum Molinists dan Quietists',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.5 Persekusi yang Dialami Kaum Molinists dan Quietists"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.6',
            'Persekusi yang Dialami Reformis Anglikan oleh Mary I',
            NULL,
            '272.6 Persekusi yang Dialami Reformis Anglikan oleh Mary I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.6 Persekusi yang Dialami Reformis Anglikan oleh Mary I"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.7',
            'Persekusi yang Dialami Gereja Romawi oleh Elizabeth I dan Anglikan',
            NULL,
            '272.7 Persekusi yang Dialami Gereja Romawi oleh Elizabeth I dan Anglikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.7 Persekusi yang Dialami Gereja Romawi oleh Elizabeth I dan Anglikan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.8',
            'Persekusi yang Dialami Kaum Quaker, Kaum Baptis oleh Kaum Puritan Kristen',
            NULL,
            '272.8 Persekusi yang Dialami Kaum Quaker, Kaum Baptis oleh Kaum Puritan Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.8 Persekusi yang Dialami Kaum Quaker, Kaum Baptis oleh Kaum Puritan Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '272.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '272.9',
            'Persekusi Modern, Martir Modern',
            NULL,
            '272.9 Persekusi Modern, Martir Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Pertentangan Doktrin dan Bidah dalam Sejarah Gereja Pada Umumnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"272.9 Persekusi Modern, Martir Modern"}]'::jsonb,
            5,
            'Pertentangan Doktrin dan Bidah dalam Sejarah Gereja Pada Umumnya',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.1',
            'Pertentangan Doktrin pada Periode Abad Pertama sampai Abad Kedua',
            NULL,
            '273.1 Pertentangan Doktrin pada Periode Abad Pertama sampai Abad Kedua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Gnostikisme Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"273.1 Pertentangan Doktrin pada Periode Abad Pertama sampai Abad Kedua"}]'::jsonb,
            5,
            'Gnostikisme Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.2',
            'Pertentangan Doktrin pada Periode Abad Ketiga',
            NULL,
            '273.2 Pertentangan Doktrin pada Periode Abad Ketiga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Manicheisme Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"273.2 Pertentangan Doktrin pada Periode Abad Ketiga"}]'::jsonb,
            5,
            'Manicheisme Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.3',
            'Sabellianisme',
            NULL,
            '273.3 Sabellianisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":5,"raw_title":"273.3 Sabellianisme"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.4',
            'Pertentangan Doktrin pada Periode Abad Keempat',
            NULL,
            '273.4 Pertentangan Doktrin pada Periode Abad Keempat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Arianisme, Donatisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"273.4 Pertentangan Doktrin pada Periode Abad Keempat"}]'::jsonb,
            6,
            'Arianisme, Donatisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.5',
            'Pertentangan Doktrin pada Periode Abad Kelima',
            NULL,
            '273.5 Pertentangan Doktrin pada Periode Abad Kelima',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Pelagianisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"273.5 Pertentangan Doktrin pada Periode Abad Kelima"}]'::jsonb,
            6,
            'Pelagianisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.6',
            'Pertentangan Doktrin pada Periode Abad Keenam sampai Abad Keenambelas',
            NULL,
            '273.6 Pertentangan Doktrin pada Periode Abad Keenam sampai Abad Keenambelas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Albigensianisme, Catharisme, Waldensianisme, Antinomianisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"273.6 Pertentangan Doktrin pada Periode Abad Keenam sampai Abad Keenambelas"}]'::jsonb,
            6,
            'Albigensianisme, Catharisme, Waldensianisme, Antinomianisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.7',
            'Pertentangan Doktrin pada Periode Abad Ketujuhbelas',
            NULL,
            '273.7 Pertentangan Doktrin pada Periode Abad Ketujuhbelas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Molinisme, Pietisme, Jansenisme masuk ke kelas ini."},{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Doktin dan bidah modernisme masuk ke kelas ini."},{"type":"note","text":"Kristianitas di Lokasi Tertentu di Dunia Modern"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"273.7 Pertentangan Doktrin pada Periode Abad Ketujuhbelas"}]'::jsonb,
            6,
            'Molinisme, Pietisme, Jansenisme masuk ke kelas ini.
Doktin dan bidah modernisme masuk ke kelas ini.
Kristianitas di Lokasi Tertentu di Dunia Modern',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '273.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '273.8',
            'Pertentangan Doktrin pada Periode Abad Kedelapanbelas',
            NULL,
            '273.8 Pertentangan Doktrin pada Periode Abad Kedelapanbelas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":6,"raw_title":"273.8 Pertentangan Doktrin pada Periode Abad Kedelapanbelas"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '275.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '275.98',
            'Kristianitas di Indonesia, Sejarah Gereja di Indonesia',
            NULL,
            '275.98 Kristianitas di Indonesia, Sejarah Gereja di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '275' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sejarah agama Kristen di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 275 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sejarah Kristen di Nabire 275.988112 (bukan 275.5988112)."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":7,"raw_title":"275.98 Kristianitas di Indonesia, Sejarah Gereja di Indonesia"}]'::jsonb,
            7,
            'Sejarah agama Kristen di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 275 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sejarah Kristen di Nabire 275.988112 (bukan 275.5988112).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.1',
            'Gereja Rasul sampai Masa Perpecahan Besar Tahun 1054',
            NULL,
            '281.1 Gereja Rasul sampai Masa Perpecahan Besar Tahun 1054',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"281.1 Gereja Rasul sampai Masa Perpecahan Besar Tahun 1054"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.2',
            'Gereja Rasul sampai Tahun 100',
            NULL,
            '281.2 Gereja Rasul sampai Tahun 100',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"281.2 Gereja Rasul sampai Tahun 100"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.3',
            'Gereja Ante-Nicea Tahun 100 - 325',
            NULL,
            '281.3 Gereja Ante-Nicea Tahun 100 - 325',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":1,"raw_title":"281.3 Gereja Ante-Nicea Tahun 100 - 325"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.4',
            'Gereja Post-Nicea Tahun 325 - 1054',
            NULL,
            '281.4 Gereja Post-Nicea Tahun 325 - 1054',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.4 Gereja Post-Nicea Tahun 325 - 1054"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.5',
            'Gereja Timur',
            NULL,
            '281.5 Gereja Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.5 Gereja Timur"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.6',
            'Gereja Ortodoks Timur',
            NULL,
            '281.6 Gereja Ortodoks Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Gereja Monofisit masuk ke kelas ini."},{"type":"note","text":"Begitu juga Gereja Ortodoks Eritrea, Gereja Ortodoks India, Gereja Armenia, Gereja Syria, Gereja Ortodoks Syria, Gereja Yakobit,"},{"type":"note","text":"Gereja Patriarkat Yakobit."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.6 Gereja Ortodoks Timur"}]'::jsonb,
            2,
            'Gereja Monofisit masuk ke kelas ini.
Begitu juga Gereja Ortodoks Eritrea, Gereja Ortodoks India, Gereja Armenia, Gereja Syria, Gereja Ortodoks Syria, Gereja Yakobit,
Gereja Patriarkat Yakobit.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.7',
            'Gereja Koptik dan Gereja Ethiopia',
            NULL,
            '281.7 Gereja Koptik dan Gereja Ethiopia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Gereja Ortodoks Tewahedo Ethiopia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Gereja Ortodoks Koptik."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.7 Gereja Koptik dan Gereja Ethiopia"}]'::jsonb,
            2,
            'Gereja Ortodoks Tewahedo Ethiopia masuk ke kelas ini.
Begitu juga Gereja Ortodoks Koptik.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.8',
            'Gereja Assyria Timur',
            NULL,
            '281.8 Gereja Assyria Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Gereja Nestorian masuk ke kelas ini."},{"type":"note","text":"Gereja Ortodoks"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.8 Gereja Assyria Timur"}]'::jsonb,
            2,
            'Gereja Nestorian masuk ke kelas ini.
Gereja Ortodoks',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.9',
            'Gereja Ortodoks',
            NULL,
            '281.9 Gereja Ortodoks',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.9 Gereja Ortodoks"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '282.4 - 282.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '282.4 - 282.9',
            'Gereja Katolik Roma di Lokasi Tertentu',
            NULL,
            '282.4 - 282.9 Gereja Katolik Roma di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 282 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Gereja Katolik Roma di Amerika Latin 282.8, Gereja Katolik Roma di Filipina 282.599."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"282.4 - 282.9 Gereja Katolik Roma di Lokasi Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 282 notasi 4 - 9 dari Tabel 2 .
Contoh: Gereja Katolik Roma di Amerika Latin 282.8, Gereja Katolik Roma di Filipina 282.599.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '282.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '282.598',
            'Gereja Katolik Roma di Indonesia',
            NULL,
            '282.598 Gereja Katolik Roma di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 282 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Gereja Katolik Roma di kota Mojokerto 282.5982852."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"282.598 Gereja Katolik Roma di Indonesia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 282 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Gereja Katolik Roma di kota Mojokerto 282.5982852.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '283.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '283.3',
            'Gereja Episkopal Reformasi dan Afiliasinya',
            NULL,
            '283.3 Gereja Episkopal Reformasi dan Afiliasinya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"283.3 Gereja Episkopal Reformasi dan Afiliasinya"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '283.4 - 283.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '283.4 - 283.9',
            'Gereja Anglikan di Lokasi Tertentu',
            NULL,
            '283.4 - 283.9 Gereja Anglikan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Nasional the See of Canterbury masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 283 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Gereja Anglikan di Inggris 283.42, Gereja Anglikan di Skotlandia 283.411."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"283.4 - 283.9 Gereja Anglikan di Lokasi Tertentu"}]'::jsonb,
            4,
            'Gereja Nasional the See of Canterbury masuk ke kelas ini.
Tambahkan pada nomor dasar 283 notasi 4 - 9 dari Tabel 2 .
Contoh: Gereja Anglikan di Inggris 283.42, Gereja Anglikan di Skotlandia 283.411.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '283.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '283.598',
            'Gereja Anglikan di Indonesia',
            NULL,
            '283.598 Gereja Anglikan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Tambahkan pada nomor dasar 283 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Gereja Anglikan di Bandung dan sekitarnya 283.598243."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"283.598 Gereja Anglikan di Indonesia"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 283 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Gereja Anglikan di Bandung dan sekitarnya 283.598243.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.1',
            'Gereja Lutheran',
            NULL,
            '284.1 Gereja Lutheran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"284.1 Gereja Lutheran"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.2',
            'Gereja Kalvin dan Gereja Reformasi Eropa',
            NULL,
            '284.2 Gereja Kalvin dan Gereja Reformasi Eropa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Karya komprehensif tentang Gereja Kalvin, karya komprehensif tentang Gereja Reformasi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"284.2 Gereja Kalvin dan Gereja Reformasi Eropa"}]'::jsonb,
            4,
            'Karya komprehensif tentang Gereja Kalvin, karya komprehensif tentang Gereja Reformasi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.3',
            'Gereja Hussite dan Gereja Anabaptis',
            NULL,
            '284.3 Gereja Hussite dan Gereja Anabaptis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Lollards, Gereja Wycliffites masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":4,"raw_title":"284.3 Gereja Hussite dan Gereja Anabaptis"}]'::jsonb,
            4,
            'Gereja Lollards, Gereja Wycliffites masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.4',
            'Gereja Albigesian, Gereja Catharist, Gereja Waldensian',
            NULL,
            '284.4 Gereja Albigesian, Gereja Catharist, Gereja Waldensian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"284.4 Gereja Albigesian, Gereja Catharist, Gereja Waldensian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.5',
            'Gereja Huguenot',
            NULL,
            '284.5 Gereja Huguenot',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"284.5 Gereja Huguenot"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.6',
            'Gereja Moravian',
            NULL,
            '284.6 Gereja Moravian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"284.6 Gereja Moravian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.8',
            'Pecahan Modern Gereja Katolik Roma',
            NULL,
            '284.8 Pecahan Modern Gereja Katolik Roma',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Konstitusional, Gereja Skismatik Gallican, Gereja Independen Filipina masuk ke kelas ini."},{"type":"note","text":"Begitu juga Gereja Yansenis."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"284.8 Pecahan Modern Gereja Katolik Roma"}]'::jsonb,
            5,
            'Gereja Konstitusional, Gereja Skismatik Gallican, Gereja Independen Filipina masuk ke kelas ini.
Begitu juga Gereja Yansenis.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '284.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '284.9',
            'Gereja Armenia dan Gereja Remonstran',
            NULL,
            '284.9 Gereja Armenia dan Gereja Remonstran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"284.9 Gereja Armenia dan Gereja Remonstran"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '285.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '285.1',
            'Gereja Presbiterian Amerika Serikat',
            NULL,
            '285.1 Gereja Presbiterian Amerika Serikat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"285.1 Gereja Presbiterian Amerika Serikat"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '285.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '285.2',
            'Gereja Presbiterian Inggris',
            NULL,
            '285.2 Gereja Presbiterian Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"285.2 Gereja Presbiterian Inggris"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '285.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '285.7',
            'Gereja Reformasi Amerika',
            NULL,
            '285.7 Gereja Reformasi Amerika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"285.7 Gereja Reformasi Amerika"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '285.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '285.8',
            'Kongregasionalisme',
            NULL,
            '285.8 Kongregasionalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"285.8 Kongregasionalisme"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '285.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '285.9',
            'Puritanisme',
            NULL,
            '285.9 Puritanisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"285.9 Puritanisme"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.1',
            'Gereja Baptis Kalvinistik',
            NULL,
            '286.1 Gereja Baptis Kalvinistik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":5,"raw_title":"286.1 Gereja Baptis Kalvinistik"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.2',
            'Gereja Baptis Kebebasan Berkehendak',
            NULL,
            '286.2 Gereja Baptis Kebebasan Berkehendak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"286.2 Gereja Baptis Kebebasan Berkehendak"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.3',
            'Gereja Baptis Hari Ketujuh',
            NULL,
            '286.3 Gereja Baptis Hari Ketujuh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"286.3 Gereja Baptis Hari Ketujuh"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.4',
            'Gereja Baptis Lama',
            NULL,
            '286.4 Gereja Baptis Lama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Antimission, Primitive Baptists masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"286.4 Gereja Baptis Lama"}]'::jsonb,
            6,
            'Antimission, Primitive Baptists masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.5',
            'Gereja Baptis Lainnya',
            NULL,
            '286.5 Gereja Baptis Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Konferensi Umum Baptis, Gereja Persaudaraan, Dunkers masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"286.5 Gereja Baptis Lainnya"}]'::jsonb,
            6,
            'Konferensi Umum Baptis, Gereja Persaudaraan, Dunkers masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.6',
            'Gerakan Restorasi, Gereja Murid Kristus',
            NULL,
            '286.6 Gerakan Restorasi, Gereja Murid Kristus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"286.6 Gerakan Restorasi, Gereja Murid Kristus"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '286.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '286.7',
            'Gereja Advent',
            NULL,
            '286.7 Gereja Advent',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Karya komprehensif tentang Advent masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"286.7 Gereja Advent"}]'::jsonb,
            6,
            'Karya komprehensif tentang Advent masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.1',
            'Gereja Metodis Wesleyan',
            NULL,
            '287.1 Gereja Metodis Wesleyan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"287.1 Gereja Metodis Wesleyan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.2',
            'Gereja Metodis Lainnya',
            NULL,
            '287.2 Gereja Metodis Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Kongregasi Metodis masuk ke kelas ini."},{"type":"note","text":"Begitu juga Gereja Free Methodist Amerika Utara."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"287.2 Gereja Metodis Lainnya"}]'::jsonb,
            6,
            'Gereja Kongregasi Metodis masuk ke kelas ini.
Begitu juga Gereja Free Methodist Amerika Utara.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.5',
            'Gereja Metodis Inggris',
            NULL,
            '287.5 Gereja Metodis Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Metodis Independen, Serikat Reformasi Wesleyan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":6,"raw_title":"287.5 Gereja Metodis Inggris"}]'::jsonb,
            6,
            'Metodis Independen, Serikat Reformasi Wesleyan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.6',
            'Gereja Metodis Amerika Serikat',
            NULL,
            '287.6 Gereja Metodis Amerika Serikat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Metodis Episkopal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"287.6 Gereja Metodis Amerika Serikat"}]'::jsonb,
            7,
            'Gereja Metodis Episkopal masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.7',
            'Gereja Metodis Protestant',
            NULL,
            '287.7 Gereja Metodis Protestant',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"287.7 Gereja Metodis Protestant"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.8',
            'Gereja Metodis Kulit Hitam di Amerika Serikat',
            NULL,
            '287.8 Gereja Metodis Kulit Hitam di Amerika Serikat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"287.8 Gereja Metodis Kulit Hitam di Amerika Serikat"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '287.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '287.9',
            'Gereja Lain yang Berkaitan dengan Metodis',
            NULL,
            '287.9 Gereja Lain yang Berkaitan dengan Metodis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Bala Keselamatan, Gereja Nazarene masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"287.9 Gereja Lain yang Berkaitan dengan Metodis"}]'::jsonb,
            7,
            'Bala Keselamatan, Gereja Nazarene masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.1',
            'Gereja Unitarian, Gereja Universalis',
            NULL,
            '289.1 Gereja Unitarian, Gereja Universalis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Anti-Trinitarianisme, Socianisme, Unitarianisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289.1 Gereja Unitarian, Gereja Universalis"}]'::jsonb,
            7,
            'Anti-Trinitarianisme, Socianisme, Unitarianisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.3',
            'Gereja Mormon',
            NULL,
            '289.3 Gereja Mormon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289.3 Gereja Mormon"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.4',
            'Gereja Yerusalem Baru',
            NULL,
            '289.4 Gereja Yerusalem Baru',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Swedenborgianism masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289.4 Gereja Yerusalem Baru"}]'::jsonb,
            7,
            'Swedenborgianism masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.5',
            'Gereja Yesus, Gereja Saintis',
            NULL,
            '289.5 Gereja Yesus, Gereja Saintis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289.5 Gereja Yesus, Gereja Saintis"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.6',
            'Gereja Quaker',
            NULL,
            '289.6 Gereja Quaker',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289.6 Gereja Quaker"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.7',
            'Gereja-Gereja Mennonit',
            NULL,
            '289.7 Gereja-Gereja Mennonit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":7,"raw_title":"289.7 Gereja-Gereja Mennonit"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.8',
            'Gereja Shaker',
            NULL,
            '289.8 Gereja Shaker',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.8 Gereja Shaker"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.9',
            'Denominasi dan Sekte Lain',
            NULL,
            '289.9 Denominasi dan Sekte Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Persaudaraan Injili Bersatu, Dukhobors, Yudaisme Mesianik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.9 Denominasi dan Sekte Lain"}]'::jsonb,
            8,
            'Gereja Persaudaraan Injili Bersatu, Dukhobors, Yudaisme Mesianik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.21',
            'Sikap Kristen dengan Orang yang Tidak Beragama',
            NULL,
            '261.21 Sikap Kristen dengan Orang yang Tidak Beragama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Sikap Kristianitas dengan komunisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":1,"raw_title":"261.21 Sikap Kristen dengan Orang yang Tidak Beragama"}]'::jsonb,
            1,
            'Sikap Kristianitas dengan komunisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.72',
            'Kebebasan Beragama Menurut Kristen',
            NULL,
            '261.72 Kebebasan Beragama Menurut Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.72 Kebebasan Beragama Menurut Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.85',
            'Kristianitas dengan Masalah Perekonomian',
            NULL,
            '261.85 Kristianitas dengan Masalah Perekonomian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.85 Kristianitas dengan Masalah Perekonomian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.87',
            'Kristianitas dengan Masalah Hubungan Internasional',
            NULL,
            '261.87 Kristianitas dengan Masalah Hubungan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.87 Kristianitas dengan Masalah Hubungan Internasional"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.88',
            'Kristianitas dengan Masalah Lingkungan',
            NULL,
            '261.88 Kristianitas dengan Masalah Lingkungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.88 Kristianitas dengan Masalah Lingkungan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.515'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.515',
            'Kristianitas dengan Psikologi, Psikologi Kristen',
            NULL,
            '261.515 Kristianitas dengan Psikologi, Psikologi Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.515 Kristianitas dengan Psikologi, Psikologi Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.832',
            'Kristianitas dengan Masalah Kesejahteraan Sosial',
            NULL,
            '261.832 Kristianitas dengan Masalah Kesejahteraan Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.832 Kristianitas dengan Masalah Kesejahteraan Sosial"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.833',
            'Kristianitas dengan Masalah Kriminal',
            NULL,
            '261.833 Kristianitas dengan Masalah Kriminal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.833 Kristianitas dengan Masalah Kriminal"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.836'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.836',
            'Kristianitas dengan Masalah Kependudukan',
            NULL,
            '261.836 Kristianitas dengan Masalah Kependudukan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"},{"type":"note","text":"Sikap Kristen terhadap masalah aborsi, sikap Kristen terhadap masalah keluarga berencana masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.836 Kristianitas dengan Masalah Kependudukan"}]'::jsonb,
            2,
            'Sikap Kristen terhadap masalah aborsi, sikap Kristen terhadap masalah keluarga berencana masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '261.873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '261.873',
            'Kristianitas dengan Masalah Perang dan Damai',
            NULL,
            '261.873 Kristianitas dengan Masalah Perang dan Damai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '261.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teologi Sosial dan Eklesiastik Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":2,"raw_title":"261.873 Kristianitas dengan Masalah Perang dan Damai"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.11',
            'Suksesi Kerasulan',
            NULL,
            '262.11 Suksesi Kerasulan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.11 Suksesi Kerasulan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.12',
            'Episkopasi, Keuskupan',
            NULL,
            '262.12 Episkopasi, Keuskupan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Uskup, uskup besar, konferensi uskup masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.12 Episkopasi, Keuskupan"}]'::jsonb,
            3,
            'Uskup, uskup besar, konferensi uskup masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.13',
            'Kepausan',
            NULL,
            '262.13 Kepausan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.13 Kepausan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.14',
            'Kependetaan Lokal',
            NULL,
            '262.14 Kependetaan Lokal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.14 Kependetaan Lokal"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.15',
            'Badan Keanggotaan Gereja',
            NULL,
            '262.15 Badan Keanggotaan Gereja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":3,"raw_title":"262.15 Badan Keanggotaan Gereja"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '262.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '262.92',
            'Puasa Masehi, Puasa Kristen',
            NULL,
            '262.92 Puasa Masehi, Puasa Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '262.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":4,"raw_title":"262.92 Puasa Masehi, Puasa Kristen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '266.023598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '266.023598',
            'Misi Kristen di Indonesia, Penyebaran Agama Kristen di Indonesia',
            NULL,
            '266.023598 Misi Kristen di Indonesia, Penyebaran Agama Kristen di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '266.023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Eklesiologi"},{"type":"note","text":"Kristenisasi di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 266.023 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Kristenisasi di Merauke 266.0235988193."}]'::jsonb,
            '[{"pdf_file":"Kelas 260-269.pdf","pdf_page":6,"raw_title":"266.023598 Misi Kristen di Indonesia, Penyebaran Agama Kristen di Indonesia"}]'::jsonb,
            6,
            'Kristenisasi di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 266.023 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Kristenisasi di Merauke 266.0235988193.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.81',
            'Biara-biara Gereja Timur',
            NULL,
            '271.81 Biara-biara Gereja Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.81 Biara-biara Gereja Timur"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.83',
            'Ordo Anglikan Pria',
            NULL,
            '271.83 Ordo Anglikan Pria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.83 Ordo Anglikan Pria"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.91',
            'Ordo Katolik Roma Wanita',
            NULL,
            '271.91 Ordo Katolik Roma Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Sisters of Charity Orders, Sisters of Mercy Orders, Sisters of Heart Orders, Ursulines, Sisters of Bon Secours, Little Sisters of the Poor"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.91 Ordo Katolik Roma Wanita"}]'::jsonb,
            4,
            'Sisters of Charity Orders, Sisters of Mercy Orders, Sisters of Heart Orders, Ursulines, Sisters of Bon Secours, Little Sisters of the Poor
masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.98',
            'Selain Ordo Katolik Roma Wanita',
            NULL,
            '271.98 Selain Ordo Katolik Roma Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.98 Selain Ordo Katolik Roma Wanita"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.981'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.981',
            'Biara-biara Gereja Timur Wanita',
            NULL,
            '271.981 Biara-biara Gereja Timur Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.981 Biara-biara Gereja Timur Wanita"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '271.983'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '271.983',
            'Ordo Anglikan Wanita',
            NULL,
            '271.983 Ordo Anglikan Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '271.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Kristianitas"},{"type":"note","text":"Persekusi dalam Sejarah Gereja"}]'::jsonb,
            '[{"pdf_file":"Kelas 270-279.pdf","pdf_page":4,"raw_title":"271.983 Ordo Anglikan Wanita"}]'::jsonb,
            4,
            'Persekusi dalam Sejarah Gereja',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.52',
            'Gereja Katolik Roma Timur',
            NULL,
            '281.52 Gereja Katolik Roma Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang Katolik Roma; kelaskan di 282."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.52 Gereja Katolik Roma Timur"}]'::jsonb,
            2,
            'Jangan digunakan untuk karya komprehensif tentang Katolik Roma; kelaskan di 282.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.54',
            'Gereja Saint Thomas Christian',
            NULL,
            '281.54 Gereja Saint Thomas Christian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.54 Gereja Saint Thomas Christian"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.947'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.947',
            'Moskow Patriarkat, Gereja Ortodoks Rusia',
            NULL,
            '281.947 Moskow Patriarkat, Gereja Ortodoks Rusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":2,"raw_title":"281.947 Moskow Patriarkat, Gereja Ortodoks Rusia"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.973'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.973',
            'Gereja Ortodoks Amerika Serikat',
            NULL,
            '281.973 Gereja Ortodoks Amerika Serikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"},{"type":"note","text":"Gereja Ortodoks di Amerika/OCA masuk ke kelas ini."},{"type":"note","text":"Gereja Katolik Roma"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.973 Gereja Ortodoks Amerika Serikat"}]'::jsonb,
            3,
            'Gereja Ortodoks di Amerika/OCA masuk ke kelas ini.
Gereja Katolik Roma',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.9477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.9477',
            'Kyiv Patriarkat, Gereja Ortodoks Ukraina',
            NULL,
            '281.9477 Kyiv Patriarkat, Gereja Ortodoks Ukraina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.947' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.9477 Kyiv Patriarkat, Gereja Ortodoks Ukraina"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.9495'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.9495',
            'Gereja Ortodoks Yunani',
            NULL,
            '281.9495 Gereja Ortodoks Yunani',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.9495 Gereja Ortodoks Yunani"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.9496'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.9496',
            'Gereja Ortodoks Semenanjung Balkan',
            NULL,
            '281.9496 Gereja Ortodoks Semenanjung Balkan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.9496 Gereja Ortodoks Semenanjung Balkan"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.9498'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.9498',
            'Gereja Ortodoks Romania',
            NULL,
            '281.9498 Gereja Ortodoks Romania',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.9498 Gereja Ortodoks Romania"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.94961'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.94961',
            'Gereja Konstantinopel',
            NULL,
            '281.94961 Gereja Konstantinopel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9496' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.94961 Gereja Konstantinopel"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '281.94971'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '281.94971',
            'Gereja Ortodoks Siberia',
            NULL,
            '281.94971 Gereja Ortodoks Siberia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '281.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Denominasi dan Sekte Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":3,"raw_title":"281.94971 Gereja Ortodoks Siberia"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.92',
            'Saksi Jehovah',
            NULL,
            '289.92 Saksi Jehovah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.92 Saksi Jehovah"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.93',
            'Gereja Afrika Independen',
            NULL,
            '289.93 Gereja Afrika Independen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.93 Gereja Afrika Independen"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.94',
            'Gereja Pantekostal',
            NULL,
            '289.94 Gereja Pantekostal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"},{"type":"note","text":"Gereja Pantekosta masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.94 Gereja Pantekostal"}]'::jsonb,
            8,
            'Gereja Pantekosta masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.95',
            'Gereja Fundamentalis Independen, Gereja Evangelikal',
            NULL,
            '289.95 Gereja Fundamentalis Independen, Gereja Evangelikal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.95 Gereja Fundamentalis Independen, Gereja Evangelikal"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.96',
            'Gereja Unifikasi',
            NULL,
            '289.96 Gereja Unifikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.96 Gereja Unifikasi"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.97',
            'Persatuan Sekolah Kristianitas',
            NULL,
            '289.97 Persatuan Sekolah Kristianitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.97 Persatuan Sekolah Kristianitas"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '289.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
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
            '289.98',
            'Gereja Pemikiran Baru',
            NULL,
            '289.98 Gereja Pemikiran Baru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '289.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Protestan dan Denominasi Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 280-289.pdf","pdf_page":8,"raw_title":"289.98 Gereja Pemikiran Baru"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'Bagian 3 (DDC 260-289) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
