-- ====================================================================
-- Maktabah Elektronik — DDC 400.1–429 (Linguistik Umum, Bahasa Inggris & Anglo-Saxon) (Bagian 01 dari 04)
-- Total Entri: 95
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401',
            'Filsafat dan Teori Ilmu Bahasa',
            NULL,
            '401 Filsafat dan Teori Ilmu Bahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":1,"raw_title":"401 Filsafat dan Teori Ilmu Bahasa"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401 - 409'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401 - 409',
            'Subdivisi Standar dari Ilmu Bahasa',
            NULL,
            '401 - 409 Subdivisi Standar dari Ilmu Bahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":1,"raw_title":"401 - 409 Subdivisi Standar dari Ilmu Bahasa"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '402',
            'Aneka Ragam tentang Ilmu Bahasa',
            NULL,
            '402 Aneka Ragam tentang Ilmu Bahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"402 Aneka Ragam tentang Ilmu Bahasa"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '403',
            'Kamus Ilmu Bahasa, Ensiklopedia Ilmu Bahasa, Konkordans Ilmu Bahasa',
            NULL,
            '403 Kamus Ilmu Bahasa, Ensiklopedia Ilmu Bahasa, Konkordans Ilmu Bahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"403 Kamus Ilmu Bahasa, Ensiklopedia Ilmu Bahasa, Konkordans Ilmu Bahasa"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '404.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '404.2',
            'Bilingualisme',
            NULL,
            '404.2 Bilingualisme',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Multilingualisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"404.2 Bilingualisme"}]'::jsonb,
            3,
            'Multilingualisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '405',
            'Terbitan Berseri Ilmu Bahasa, Terbitan Berkala Ilmu Bahasa',
            NULL,
            '405 Terbitan Berseri Ilmu Bahasa, Terbitan Berkala Ilmu Bahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Majalah ilmu bahasa, jurnal ilmu bahasa, buletin ilmu bahasa, majalah bahasa, jurnal bahasa, buletin bahasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"405 Terbitan Berseri Ilmu Bahasa, Terbitan Berkala Ilmu Bahasa"}]'::jsonb,
            3,
            'Majalah ilmu bahasa, jurnal ilmu bahasa, buletin ilmu bahasa, majalah bahasa, jurnal bahasa, buletin bahasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '407'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '407',
            'Pendidikan Ilmu Bahasa, Pendidikan Bahasa, Pelatihan Ilmu Bahasa, Pelatihan Bahasa',
            NULL,
            '407 Pendidikan Ilmu Bahasa, Pendidikan Bahasa, Pelatihan Ilmu Bahasa, Pelatihan Bahasa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan bahasa-bahasa tertentu; kelaskan di 410 - 490."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"407 Pendidikan Ilmu Bahasa, Pendidikan Bahasa, Pelatihan Ilmu Bahasa, Pelatihan Bahasa"}]'::jsonb,
            3,
            'Jangan digunakan untuk pendidikan bahasa-bahasa tertentu; kelaskan di 410 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '408'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '408',
            'Pengelolaan Bahasa yang Berhubungan dengan Manusia',
            NULL,
            '408 Pengelolaan Bahasa yang Berhubungan dengan Manusia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"408 Pengelolaan Bahasa yang Berhubungan dengan Manusia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '409.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '409.2',
            'Ahli Bahasa, Ahli Ilmu Bahasa, Filologis, Leksikografer',
            NULL,
            '409.2 Ahli Bahasa, Ahli Ilmu Bahasa, Filologis, Leksikografer',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Nomor opsional: 924 biografi ahli bahasa."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"409.2 Ahli Bahasa, Ahli Ilmu Bahasa, Filologis, Leksikografer"}]'::jsonb,
            3,
            'Nomor opsional: 924 biografi ahli bahasa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410',
            'Linguistik',
            NULL,
            '410 Linguistik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Karya komprehensif tentang bahasa Eurasia, karya komprehensif tentang bahasa Indo-Eropa, karya komprehensif tentang bahasa"},{"type":"note","text":"Indo-Jerman, karya komprehensif tentang bahasa Indo-Hittit masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang bahasa baku."},{"type":"note","text":"Begitu juga linguistik deskriptif, linguistik sinkronik."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra umum; kelaskan di 400."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":1,"raw_title":"410 Linguistik"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Eurasia, karya komprehensif tentang bahasa Indo-Eropa, karya komprehensif tentang bahasa
Indo-Jerman, karya komprehensif tentang bahasa Indo-Hittit masuk ke kelas ini.
Begitu juga karya komprehensif tentang bahasa baku.
Begitu juga linguistik deskriptif, linguistik sinkronik.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra umum; kelaskan di 400.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420',
            'Bahasa Inggris dan Anglo-Saxon',
            NULL,
            '420 Bahasa Inggris dan Anglo-Saxon',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Karya komprehensif tentang bahasa Inggris masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Inggris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420 Bahasa Inggris dan Anglo-Saxon"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Inggris masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Inggris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.3',
            'Bahasa Internasional',
            NULL,
            '401.3 Bahasa Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Diskusi umum tentang bahasa internasional, bahasa universal, bahasa diplomatik, lingua franca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":1,"raw_title":"401.3 Bahasa Internasional"}]'::jsonb,
            1,
            'Diskusi umum tentang bahasa internasional, bahasa universal, bahasa diplomatik, lingua franca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.4',
            'Bahasa dan Komunikasi, Leksikologi',
            NULL,
            '401.4 Bahasa dan Komunikasi, Leksikologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Leksikologi: ilmu tentang bentuk, sejarah dan arti kata."},{"type":"note","text":"Leksikologi, terminologi bahasa, karya interdisipliner tentang terminologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga kosakata."},{"type":"exclusion_note","text":"Jangan digunakan untuk kosakata bahasa-bahasa tertentu; kelaskan di 410 - 490."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":1,"raw_title":"401.4 Bahasa dan Komunikasi, Leksikologi"}]'::jsonb,
            1,
            'Leksikologi: ilmu tentang bentuk, sejarah dan arti kata.
Leksikologi, terminologi bahasa, karya interdisipliner tentang terminologi masuk ke kelas ini.
Begitu juga kosakata.
Jangan digunakan untuk kosakata bahasa-bahasa tertentu; kelaskan di 410 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.9',
            'Psikolinguistik',
            NULL,
            '401.9 Psikolinguistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Psikolinguistik: ilmu bahasa yang berhubungan dengan perilaku manusia."},{"type":"note","text":"Prinsip psikologi bahasa masuk ke kelas ini."},{"type":"note","text":"Begitu juga kesalahan pengejaan/kesalahan berbahasa."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.9 Psikolinguistik"}]'::jsonb,
            2,
            'Psikolinguistik: ilmu bahasa yang berhubungan dengan perilaku manusia.
Prinsip psikologi bahasa masuk ke kelas ini.
Begitu juga kesalahan pengejaan/kesalahan berbahasa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '402.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '402.5',
            'Direktori Ilmu Bahasa',
            NULL,
            '402.5 Direktori Ilmu Bahasa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '402' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"402.5 Direktori Ilmu Bahasa"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '404.2019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '404.2019',
            'Psikologi Bilingualisme',
            NULL,
            '404.2019 Psikologi Bilingualisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '404.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"404.2019 Psikologi Bilingualisme"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '407.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '407.2',
            'Riset Penelitian Ilmu Bahasa, Riset Penelitian Bahasa',
            NULL,
            '407.2 Riset Penelitian Ilmu Bahasa, Riset Penelitian Bahasa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '407' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":3,"raw_title":"407.2 Riset Penelitian Ilmu Bahasa, Riset Penelitian Bahasa"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.1',
            'Filsafat dan Teori Linguistik',
            NULL,
            '410.1 Filsafat dan Teori Linguistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat dan teori bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":1,"raw_title":"410.1 Filsafat dan Teori Linguistik"}]'::jsonb,
            1,
            'Jangan digunakan untuk filsafat dan teori bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.1 - 410.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.1 - 410.9',
            'Subdivisi Standar dari Linguistik',
            NULL,
            '410.1 - 410.9 Subdivisi Standar dari Linguistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Linguistik"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":1,"raw_title":"410.1 - 410.9 Subdivisi Standar dari Linguistik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.5',
            'Terbitan Berseri dalam Bahasa Baku, Terbitan Berkala dalam Bahasa Baku',
            NULL,
            '410.5 Terbitan Berseri dalam Bahasa Baku, Terbitan Berkala dalam Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Majalah bahasa Indonesia, jurnal bahasa Indonesia, buletin bahasa Indonesia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk terbitan berseri dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":2,"raw_title":"410.5 Terbitan Berseri dalam Bahasa Baku, Terbitan Berkala dalam Bahasa Baku"}]'::jsonb,
            2,
            'Majalah bahasa Indonesia, jurnal bahasa Indonesia, buletin bahasa Indonesia masuk ke kelas ini.
Jangan digunakan untuk terbitan berseri dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.7',
            'Pendidikan Linguistik, Pelatihan Linguistik',
            NULL,
            '410.7 Pendidikan Linguistik, Pelatihan Linguistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":2,"raw_title":"410.7 Pendidikan Linguistik, Pelatihan Linguistik"}]'::jsonb,
            2,
            'Jangan digunakan untuk pendidikan bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.9',
            'Sejarah Linguistik',
            NULL,
            '410.9 Sejarah Linguistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Sistem Penulisan Bahasa Baku"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":2,"raw_title":"410.9 Sejarah Linguistik"}]'::jsonb,
            2,
            'Jangan digunakan untuk sejarah bahasa-bahasa lain; kelaskan di 420 - 490.
Sistem Penulisan Bahasa Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '411',
            'Sistem Tulisan dan Sistem Penulisan Bahasa Baku, Menulis dalam Bahasa Baku',
            NULL,
            '411 Sistem Tulisan dan Sistem Penulisan Bahasa Baku, Menulis dalam Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Ideograf/tulisan gambar, daftar suku kata, alfabet, huruf Braille, penggunaan huruf besar, penggunaan tanda baca, transliterasi,"},{"type":"note","text":"akronim/singkatan kata masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penggunaan bahasa Indonesia baku; kelaskan di 418 atau 499.2218."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem penulisan dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":2,"raw_title":"411 Sistem Tulisan dan Sistem Penulisan Bahasa Baku, Menulis dalam Bahasa Baku"}]'::jsonb,
            2,
            'Ideograf/tulisan gambar, daftar suku kata, alfabet, huruf Braille, penggunaan huruf besar, penggunaan tanda baca, transliterasi,
akronim/singkatan kata masuk ke kelas ini.
Jangan digunakan untuk penggunaan bahasa Indonesia baku; kelaskan di 418 atau 499.2218.
Jangan digunakan untuk sistem penulisan dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '412',
            'Etimologi dalam Bahasa Baku',
            NULL,
            '412 Etimologi dalam Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Etimologi: ilmu tentang asal kata."},{"type":"exclusion_note","text":"Jangan digunakan untuk etimologi dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Kamus Bahasa Baku"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":3,"raw_title":"412 Etimologi dalam Bahasa Baku"}]'::jsonb,
            3,
            'Etimologi: ilmu tentang asal kata.
Jangan digunakan untuk etimologi dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Kamus Bahasa Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '413',
            'Kamus Bahasa Baku',
            NULL,
            '413 Kamus Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus standar dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":3,"raw_title":"413 Kamus Bahasa Baku"}]'::jsonb,
            3,
            'Jangan digunakan untuk kamus standar dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '414',
            'Fonologi dan Fonetik dalam Bahasa Baku',
            NULL,
            '414 Fonologi dan Fonetik dalam Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Fonologi: ilmu tentang bunyi bahasa atau tata bunyi."},{"type":"note","text":"Untuk fonologi dan fonetik, atau untuk fonologi saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengejaan, pelafalan, pengucapan dalam bahasa baku."},{"type":"exclusion_note","text":"Jangan digunakan untuk fonologi dan fonetik dalam bahasa-bahasa lain; pengejaan, pelafalan, pengucapan dalam bahasa-bahasa lain;"},{"type":"scope_note","text":"kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":4,"raw_title":"414 Fonologi dan Fonetik dalam Bahasa Baku"}]'::jsonb,
            4,
            'Fonologi: ilmu tentang bunyi bahasa atau tata bunyi.
Untuk fonologi dan fonetik, atau untuk fonologi saja masuk ke kelas ini.
Begitu juga pengejaan, pelafalan, pengucapan dalam bahasa baku.
Jangan digunakan untuk fonologi dan fonetik dalam bahasa-bahasa lain; pengejaan, pelafalan, pengucapan dalam bahasa-bahasa lain;
kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '415',
            'Tata Bahasa dalam Bahasa Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Baku',
            NULL,
            '415 Tata Bahasa dalam Bahasa Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk grammar dalam bahasa Inggris; kelaskan di 425."},{"type":"exclusion_note","text":"Jangan digunakan untuk tata bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":4,"raw_title":"415 Tata Bahasa dalam Bahasa Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Baku"}]'::jsonb,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '417'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '417',
            'Dialektologi dan Sejarah Bahasa dalam Bahasa Baku',
            NULL,
            '417 Dialektologi dan Sejarah Bahasa dalam Bahasa Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"417 Dialektologi dan Sejarah Bahasa dalam Bahasa Baku"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '418'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '418',
            'Pemakaian Baku, Penggunaan Baku, Prespektif Linguistik',
            NULL,
            '418 Pemakaian Baku, Penggunaan Baku, Prespektif Linguistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Penggunaan bahasa formal, penggunaan bahasa informal, bahasa baku dan tidak baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"418 Pemakaian Baku, Penggunaan Baku, Prespektif Linguistik"}]'::jsonb,
            5,
            'Penggunaan bahasa formal, penggunaan bahasa informal, bahasa baku dan tidak baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '419'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '419',
            'Bahasa Isyarat',
            NULL,
            '419 Bahasa Isyarat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Karya komprehensif tentang bahasa isyarat masuk ke kelas ini."},{"type":"note","text":"Begitu juga fingerspelling."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"419 Bahasa Isyarat"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa isyarat masuk ke kelas ini.
Begitu juga fingerspelling.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.1',
            'Filsafat dan Teori dalam Bahasa Inggris',
            NULL,
            '420.1 Filsafat dan Teori dalam Bahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.1 Filsafat dan Teori dalam Bahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.1 - 420.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.1 - 420.9',
            'Subdivisi Standar dari Bahasa Inggris',
            NULL,
            '420.1 - 420.9 Subdivisi Standar dari Bahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.1 - 420.9 Subdivisi Standar dari Bahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.5',
            'Terbitan Berseri Bahasa Inggris, Terbitan Berkala Bahasa Inggris',
            NULL,
            '420.5 Terbitan Berseri Bahasa Inggris, Terbitan Berkala Bahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Majalah bahasa Inggris, jurnal bahasa Inggris, buletin bahasa Inggris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.5 Terbitan Berseri Bahasa Inggris, Terbitan Berkala Bahasa Inggris"}]'::jsonb,
            1,
            'Majalah bahasa Inggris, jurnal bahasa Inggris, buletin bahasa Inggris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.7',
            'Pendidikan Bahasa Inggris, Pelatihan Bahasa Inggris',
            NULL,
            '420.7 Pendidikan Bahasa Inggris, Pelatihan Bahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.7 Pendidikan Bahasa Inggris, Pelatihan Bahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '421',
            'Sistem Tulisan dalam Bahasa Inggris Baku, Sistem Penulisan dalam Bahasa Inggris Baku',
            NULL,
            '421 Sistem Tulisan dalam Bahasa Inggris Baku, Sistem Penulisan dalam Bahasa Inggris Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Karya komprehensif tentang bahasa Inggris dan Anglo-Saxon masuk ke kelas ini."},{"type":"note","text":"Begitu juga kemampuan menulis dalam bahasa Inggris."},{"type":"note","text":"Tambahkan pada nomor dasar 42 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Inggris 421.5 (bukan 420.15)."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":2,"raw_title":"421 Sistem Tulisan dalam Bahasa Inggris Baku, Sistem Penulisan dalam Bahasa Inggris Baku"}]'::jsonb,
            2,
            'Karya komprehensif tentang bahasa Inggris dan Anglo-Saxon masuk ke kelas ini.
Begitu juga kemampuan menulis dalam bahasa Inggris.
Tambahkan pada nomor dasar 42 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Inggris 421.5 (bukan 420.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '422',
            'Etimologi Bahasa Inggris Baku',
            NULL,
            '422 Etimologi Bahasa Inggris Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Etimologi Inggris Amerika masuk ke kelas ini."},{"type":"note","text":"Kamus Bahasa Inggris Baku"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":2,"raw_title":"422 Etimologi Bahasa Inggris Baku"}]'::jsonb,
            2,
            'Etimologi Inggris Amerika masuk ke kelas ini.
Kamus Bahasa Inggris Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '423',
            'Kamus Bahasa Inggris Baku',
            NULL,
            '423 Kamus Bahasa Inggris Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"example","text":"Contoh: Kamus Oxford."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"423 Kamus Bahasa Inggris Baku"}]'::jsonb,
            3,
            'Contoh: Kamus Oxford.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '424',
            'Tidak Digunakan',
            NULL,
            '424 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Tata Bahasa dalam Bahasa Inggris Baku"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"424 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Inggris Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '425',
            'Tata Bahasa dalam Bahasa Inggris Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Inggris Baku',
            NULL,
            '425 Tata Bahasa dalam Bahasa Inggris Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Inggris Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Tata bahasa Inggris masuk ke kelas ini."},{"type":"note","text":"Begitu juga TOEFL/Test of English for Foreign Language, TOEIC/Test of English for International Communication."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"425 Tata Bahasa dalam Bahasa Inggris Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            'Tata bahasa Inggris masuk ke kelas ini.
Begitu juga TOEFL/Test of English for Foreign Language, TOEIC/Test of English for International Communication.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '426',
            'Tidak Digunakan',
            NULL,
            '426 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Sejarah dan Variasi Bahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"426 Tidak Digunakan"}]'::jsonb,
            4,
            'Sejarah dan Variasi Bahasa Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '427'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '427',
            'Sejarah Bahasa Inggris, Variasi dalam Bahasa Inggris',
            NULL,
            '427 Sejarah Bahasa Inggris, Variasi dalam Bahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"427 Sejarah Bahasa Inggris, Variasi dalam Bahasa Inggris"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '428'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '428',
            'Pemakaian Bahasa Inggris Baku, Penggunaan Bahasa Inggris Baku',
            NULL,
            '428 Pemakaian Bahasa Inggris Baku, Penggunaan Bahasa Inggris Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Bahasa Inggris dasar, berbicara bahasa Inggris masuk ke kelas ini."},{"type":"note","text":"Begitu juga percakapan dengan bahasa Inggris."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"428 Pemakaian Bahasa Inggris Baku, Penggunaan Bahasa Inggris Baku"}]'::jsonb,
            4,
            'Bahasa Inggris dasar, berbicara bahasa Inggris masuk ke kelas ini.
Begitu juga percakapan dengan bahasa Inggris.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '429'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '429',
            'Bahasa Inggris Kuno, Bahasa Anglo-Saxon',
            NULL,
            '429 Bahasa Inggris Kuno, Bahasa Anglo-Saxon',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":5,"raw_title":"429 Bahasa Inggris Kuno, Bahasa Anglo-Saxon"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.41',
            'Semiotik, Semiotika',
            NULL,
            '401.41 Semiotik, Semiotika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Semiotik: ilmu yang mempelajari tanda-tanda atau simbol-simbol suatu bahasa."},{"type":"note","text":"Analisis wacana masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk semiotik bahasa-bahasa tertentu; kelaskan di 410 - 490."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.41 Semiotik, Semiotika"}]'::jsonb,
            2,
            'Semiotik: ilmu yang mempelajari tanda-tanda atau simbol-simbol suatu bahasa.
Analisis wacana masuk ke kelas ini.
Jangan digunakan untuk semiotik bahasa-bahasa tertentu; kelaskan di 410 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.43',
            'Semantik, Semantika',
            NULL,
            '401.43 Semantik, Semantika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Semantik: ilmu tentang makna kata."},{"type":"note","text":"Antonim, makna denotatif, makna konotatif, leksikal, gramatikal masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk semantik bahasa-bahasa tertentu; kelaskan di 410 - 490."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.43 Semantik, Semantika"}]'::jsonb,
            2,
            'Semantik: ilmu tentang makna kata.
Antonim, makna denotatif, makna konotatif, leksikal, gramatikal masuk ke kelas ini.
Jangan digunakan untuk semantik bahasa-bahasa tertentu; kelaskan di 410 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.45',
            'Pragmatik, Pragmatika',
            NULL,
            '401.45 Pragmatik, Pragmatika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Pragmatik: ilmu tentang kegunaan dan fungsi bahasa."},{"type":"exclusion_note","text":"Jangan digunakan untuk pragmatik bahasa-bahasa tertentu; kelaskan di 410 - 490."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.45 Pragmatik, Pragmatika"}]'::jsonb,
            2,
            'Pragmatik: ilmu tentang kegunaan dan fungsi bahasa.
Jangan digunakan untuk pragmatik bahasa-bahasa tertentu; kelaskan di 410 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.47',
            'Bahasa untuk Tujuan Khusus',
            NULL,
            '401.47 Bahasa untuk Tujuan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Sub bahasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.47 Bahasa untuk Tujuan Khusus"}]'::jsonb,
            2,
            'Sub bahasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.95',
            'Persepsi Pengucapan, Persepsi Wicara, Penafsiran Ucapan',
            NULL,
            '401.95 Persepsi Pengucapan, Persepsi Wicara, Penafsiran Ucapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk cara berbicara; kelaskan di 401.452."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.95 Persepsi Pengucapan, Persepsi Wicara, Penafsiran Ucapan"}]'::jsonb,
            2,
            'Jangan digunakan untuk cara berbicara; kelaskan di 401.452.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.14',
            'Semiotik dalam Bahasa Baku',
            NULL,
            '410.14 Semiotik dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Kosakata dalam bahasa baku masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk semiotik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":1,"raw_title":"410.14 Semiotik dalam Bahasa Baku"}]'::jsonb,
            1,
            'Kosakata dalam bahasa baku masuk ke kelas ini.
Jangan digunakan untuk semiotik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.72',
            'Riset Penelitian Linguistik',
            NULL,
            '410.72 Riset Penelitian Linguistik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk riset penelitian bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":2,"raw_title":"410.72 Riset Penelitian Linguistik"}]'::jsonb,
            2,
            'Jangan digunakan untuk riset penelitian bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '411.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '411.7',
            'Paleografi dan Epigrafi dalam Bahasa Baku',
            NULL,
            '411.7 Paleografi dan Epigrafi dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Paleografi: ilmu tentang tulisan tangan kuno."},{"type":"note","text":"Epigrafi: ilmu tentang membaca dan menafsirkan prasasti."},{"type":"note","text":"Prasasti masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk paleografi dan epigrafi dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":2,"raw_title":"411.7 Paleografi dan Epigrafi dalam Bahasa Baku"}]'::jsonb,
            2,
            'Paleografi: ilmu tentang tulisan tangan kuno.
Epigrafi: ilmu tentang membaca dan menafsirkan prasasti.
Prasasti masuk ke kelas ini.
Jangan digunakan untuk paleografi dan epigrafi dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '413.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '413.1',
            'Kamus Khusus dalam Bahasa Baku',
            NULL,
            '413.1 Kamus Khusus dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Thesaurus/thesauri, kamus idiom, kamus sinonim, kamus singkatan, kamus akronim, kamus simbol masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus khusus dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":3,"raw_title":"413.1 Kamus Khusus dalam Bahasa Baku"}]'::jsonb,
            3,
            'Thesaurus/thesauri, kamus idiom, kamus sinonim, kamus singkatan, kamus akronim, kamus simbol masuk ke kelas ini.
Jangan digunakan untuk kamus khusus dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '413.2 - 413.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '413.2 - 413.9',
            'Kamus Poliglot, Kamus Dua Bahasa, Kamus Banyak Bahasa dengan Definisi dalam Satu Bahasa Saja',
            NULL,
            '413.2 - 413.9 Kamus Poliglot, Kamus Dua Bahasa, Kamus Banyak Bahasa dengan Definisi dalam Satu Bahasa Saja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Kamus dua bahasa atau lebih, kamus tiga bahasa atau lebih masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 413 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Inggris, Prancis, dan Jerman dengan definisi dalam bahasa Inggris saja 413.21."},{"type":"example","text":"Contoh: kamus bahasa Indonesia, Inggris, dan Arab dengan definisi dalam bahasa Indonesia saja 413.99221."},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus bilingual dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Fonologi dan Fonetik Bahasa Baku"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":3,"raw_title":"413.2 - 413.9 Kamus Poliglot, Kamus Dua Bahasa, Kamus Banyak Bahasa dengan Definisi dalam Satu Bahasa Saja"}]'::jsonb,
            3,
            'Kamus dua bahasa atau lebih, kamus tiga bahasa atau lebih masuk ke kelas ini.
Tambahkan pada nomor dasar 413 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Inggris, Prancis, dan Jerman dengan definisi dalam bahasa Inggris saja 413.21.
Contoh: kamus bahasa Indonesia, Inggris, dan Arab dengan definisi dalam bahasa Indonesia saja 413.99221.
Jangan digunakan untuk kamus bilingual dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Fonologi dan Fonetik Bahasa Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '413.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '413.028',
            'Leksikografi dalam Bahasa Baku',
            NULL,
            '413.028 Leksikografi dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Leksikografi: perkamusan."},{"type":"exclusion_note","text":"Jangan digunakan untuk leksikografi dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":3,"raw_title":"413.028 Leksikografi dalam Bahasa Baku"}]'::jsonb,
            3,
            'Leksikografi: perkamusan.
Jangan digunakan untuk leksikografi dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '414.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '414.8',
            'Fonetik dalam Bahasa Baku',
            NULL,
            '414.8 Fonetik dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '414' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Fonetik: ilmu tentang bunyi bahasa dan cara penulisannya."},{"type":"note","text":"Fonem masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk fonetik dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Tata Bahasa dalam Bahasa Baku"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":4,"raw_title":"414.8 Fonetik dalam Bahasa Baku"}]'::jsonb,
            4,
            'Fonetik: ilmu tentang bunyi bahasa dan cara penulisannya.
Fonem masuk ke kelas ini.
Jangan digunakan untuk fonetik dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Tata Bahasa dalam Bahasa Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '415.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '415.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Baku',
            NULL,
            '415.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk kata benda, kata ganti, kata sifat dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":4,"raw_title":"415.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk kata benda, kata ganti, kata sifat dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '415.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '415.6',
            'Kata Kerja dalam Bahasa Baku',
            NULL,
            '415.6 Kata Kerja dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk kata kerja dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":4,"raw_title":"415.6 Kata Kerja dalam Bahasa Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk kata kerja dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '415.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '415.9',
            'Morfologi dalam Bahasa Baku',
            NULL,
            '415.9 Morfologi dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Morfologi: ilmu tentang bentuk kata atau tata bentuk."},{"type":"exclusion_note","text":"Jangan digunakan untuk morfologi dalam bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Dialektologi dan Sejarah Bahasa"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"415.9 Morfologi dalam Bahasa Baku"}]'::jsonb,
            5,
            'Morfologi: ilmu tentang bentuk kata atau tata bentuk.
Jangan digunakan untuk morfologi dalam bahasa-bahasa lain; kelaskan di 420 - 490.
Dialektologi dan Sejarah Bahasa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '415.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '415.76',
            'Kata Keterangan dalam Bahasa Baku',
            NULL,
            '415.76 Kata Keterangan dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk kata keterangan dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"415.76 Kata Keterangan dalam Bahasa Baku"}]'::jsonb,
            5,
            'Jangan digunakan untuk kata keterangan dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '417.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '417.2',
            'Dialektologi dalam Bahasa Baku, Dialek dalam Bahasa Baku',
            NULL,
            '417.2 Dialektologi dalam Bahasa Baku, Dialek dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '417' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Slang dalam bahasa baku, jargon dalam bahasa baku masuk ke kelas ini."},{"type":"note","text":"Begitu juga bahasa campuran."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"417.2 Dialektologi dalam Bahasa Baku, Dialek dalam Bahasa Baku"}]'::jsonb,
            5,
            'Slang dalam bahasa baku, jargon dalam bahasa baku masuk ke kelas ini.
Begitu juga bahasa campuran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '417.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '417.7',
            'Sejarah Bahasa, Perkembangan Bahasa dalam Bahasa Baku',
            NULL,
            '417.7 Sejarah Bahasa, Perkembangan Bahasa dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '417' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah perkembangan bahasa-bahasa lain; kelaskan di 420 - 490."},{"type":"note","text":"Pemakaian Baku, Linguistik Terapan"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"417.7 Sejarah Bahasa, Perkembangan Bahasa dalam Bahasa Baku"}]'::jsonb,
            5,
            'Jangan digunakan untuk sejarah perkembangan bahasa-bahasa lain; kelaskan di 420 - 490.
Pemakaian Baku, Linguistik Terapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '418.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '418.02',
            'Penerjemahan Dalam Bahasa Baku, Penafsiran Dalam Bahasa Baku',
            NULL,
            '418.02 Penerjemahan Dalam Bahasa Baku, Penafsiran Dalam Bahasa Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '418' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Penerjemahan gerak bibir masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penerjemahan ke dalam bahasa Inggris; kelaskan di 428.802."},{"type":"exclusion_note","text":"Jangan digunakan untuk penerjemahan ke dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":5,"raw_title":"418.02 Penerjemahan Dalam Bahasa Baku, Penafsiran Dalam Bahasa Baku"}]'::jsonb,
            5,
            'Penerjemahan gerak bibir masuk ke kelas ini.
Jangan digunakan untuk penerjemahan ke dalam bahasa Inggris; kelaskan di 428.802.
Jangan digunakan untuk penerjemahan ke dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '418.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '418.4',
            'Membaca',
            NULL,
            '418.4 Membaca',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '418' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Karya komprehensif tentang membaca masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk membaca dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"418.4 Membaca"}]'::jsonb,
            6,
            'Karya komprehensif tentang membaca masuk ke kelas ini.
Jangan digunakan untuk membaca dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '418.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '418.07',
            'Buku Ungkapan dengan Berbagai Bahasa',
            NULL,
            '418.07 Buku Ungkapan dengan Berbagai Bahasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '418' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"418.07 Buku Ungkapan dengan Berbagai Bahasa"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '419.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '419.03',
            'Kamus Bahasa Isyarat, Ensiklopedia Bahasa Isyarat, Konkordans Bahasa Isyarat',
            NULL,
            '419.03 Kamus Bahasa Isyarat, Ensiklopedia Bahasa Isyarat, Konkordans Bahasa Isyarat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '419' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"419.03 Kamus Bahasa Isyarat, Ensiklopedia Bahasa Isyarat, Konkordans Bahasa Isyarat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '419.4 - 419.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '419.4 - 419.9',
            'Bahasa Isyarat di Lokasi Tertentu',
            NULL,
            '419.4 - 419.9 Bahasa Isyarat di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '419' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Tambahkan pada nomor dasar 419 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Bahasa isyarat Inggris 419.41, bahasa isyarat Spanyol 419.46, bahasa isyarat Amerika 419.7."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"419.4 - 419.9 Bahasa Isyarat di Lokasi Tertentu"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 419 notasi 4 - 9 dari Tabel 2 .
Contoh: Bahasa isyarat Inggris 419.41, bahasa isyarat Spanyol 419.46, bahasa isyarat Amerika 419.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '419.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '419.598',
            'Bahasa Isyarat di Indonesia',
            NULL,
            '419.598 Bahasa Isyarat di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '419' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Lebih direkomendasikan menggunakan 499.222 - 499.5 untuk bahasa-bahasa daerah di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"419.598 Bahasa Isyarat di Indonesia"}]'::jsonb,
            6,
            'Lebih direkomendasikan menggunakan 499.222 - 499.5 untuk bahasa-bahasa daerah di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.14',
            'Semiotik dalam Bahasa Inggris, Kosakata dalam Bahasa Inggris',
            NULL,
            '420.14 Semiotik dalam Bahasa Inggris, Kosakata dalam Bahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.14 Semiotik dalam Bahasa Inggris, Kosakata dalam Bahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.72',
            'Riset Penelitian Bahasa Inggris',
            NULL,
            '420.72 Riset Penelitian Bahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Sistem Penulisan Bahasa Inggris Baku"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.72 Riset Penelitian Bahasa Inggris"}]'::jsonb,
            1,
            'Sistem Penulisan Bahasa Inggris Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '421.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '421.5',
            'Fonologi dan Fonetik dalam Bahasa Inggris Baku',
            NULL,
            '421.5 Fonologi dan Fonetik dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":2,"raw_title":"421.5 Fonologi dan Fonetik dalam Bahasa Inggris Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '423.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '423.1',
            'Kamus Khusus dalam Bahasa Inggris Baku',
            NULL,
            '423.1 Kamus Khusus dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"423.1 Kamus Khusus dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '423.2 - 423.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '423.2 - 423.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Inggris',
            NULL,
            '423.2 - 423.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Tambahkan pada nomor dasar 423 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Inggris - Prancis 423.41, kamus bahasa Inggris - Jerman 423.31."},{"type":"example","text":"Contoh: kamus bahasa Inggris - Indonesia 423.99221 atau nomor opsional 423.1."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"423.2 - 423.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Inggris"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 423 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Inggris - Prancis 423.41, kamus bahasa Inggris - Jerman 423.31.
Contoh: kamus bahasa Inggris - Indonesia 423.99221 atau nomor opsional 423.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '423.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '423.028',
            'Leksikografi dalam Bahasa Inggris Baku',
            NULL,
            '423.028 Leksikografi dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"423.028 Leksikografi dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '425.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '425.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Inggris Baku',
            NULL,
            '425.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"425.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '425.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '425.6',
            'Kata Kerja dalam Bahasa Inggris Baku',
            NULL,
            '425.6 Kata Kerja dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"425.6 Kata Kerja dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '425.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '425.9',
            'Morfologi dalam Bahasa Inggris Baku',
            NULL,
            '425.9 Morfologi dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"425.9 Morfologi dalam Bahasa Inggris Baku"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '425.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '425.76',
            'Kata Keterangan dalam Bahasa Inggris Baku',
            NULL,
            '425.76 Kata Keterangan dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"425.76 Kata Keterangan dalam Bahasa Inggris Baku"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '427.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '427.02',
            'Bahasa Inggris Abad Pertengahan',
            NULL,
            '427.02 Bahasa Inggris Abad Pertengahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '427' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"427.02 Bahasa Inggris Abad Pertengahan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '427.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '427.9',
            'Dialek Bahasa Inggris Berdasarkan Letak Geografis',
            NULL,
            '427.9 Dialek Bahasa Inggris Berdasarkan Letak Geografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '427' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"427.9 Dialek Bahasa Inggris Berdasarkan Letak Geografis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '427.94 - 427.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '427.94 - 427.99',
            'Dialek Bahasa Inggris dari Lokasi Tertentu',
            NULL,
            '427.94 - 427.99 Dialek Bahasa Inggris dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '427' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Tambahkan pada nomor dasar 427.9 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Inggris dialek Kanada 427.971, bahasa Inggris dialek Australia 427.994."},{"type":"note","text":"Pemakaian Bahasa Inggris Baku"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"427.94 - 427.99 Dialek Bahasa Inggris dari Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 427.9 notasi 4 - 9 dari Tabel 2 .
Contoh: bahasa Inggris dialek Kanada 427.971, bahasa Inggris dialek Australia 427.994.
Pemakaian Bahasa Inggris Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '428.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '428.02',
            'Penerjemahan ke dalam Bahasa Inggris Baku',
            NULL,
            '428.02 Penerjemahan ke dalam Bahasa Inggris Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '428' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Penafsiran ke dalam bahasa Inggris baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":4,"raw_title":"428.02 Penerjemahan ke dalam Bahasa Inggris Baku"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Inggris baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '428.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '428.4',
            'Kemampuan Membaca dalam Bahasa Inggris',
            NULL,
            '428.4 Kemampuan Membaca dalam Bahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '428' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Keterampilan membaca dalam bahasa Inggris masuk ke kelas ini."},{"type":"note","text":"Bahasa Inggris Kuno, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":5,"raw_title":"428.4 Kemampuan Membaca dalam Bahasa Inggris"}]'::jsonb,
            5,
            'Keterampilan membaca dalam bahasa Inggris masuk ke kelas ini.
Bahasa Inggris Kuno, Anglo-Saxon'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '401.452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '401.452',
            'Gaya Berbahasa, Gaya Berbicara, Logat Bahasa',
            NULL,
            '401.452 Gaya Berbahasa, Gaya Berbicara, Logat Bahasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '401.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa, Kebahasaan, Filologi"},{"type":"note","text":"Kemampuan berbahasa, kemampuan berbicara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 400-409.pdf","page":2,"raw_title":"401.452 Gaya Berbahasa, Gaya Berbicara, Logat Bahasa"}]'::jsonb,
            2,
            'Kemampuan berbahasa, kemampuan berbicara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.143',
            'Semantik dalam Bahasa Baku',
            NULL,
            '410.143 Semantik dalam Bahasa Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk semantik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":1,"raw_title":"410.143 Semantik dalam Bahasa Baku"}]'::jsonb,
            1,
            'Jangan digunakan untuk semantik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '410.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '410.145',
            'Pragmatik dalam Bahasa Baku',
            NULL,
            '410.145 Pragmatik dalam Bahasa Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '410.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk pragmatik dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":1,"raw_title":"410.145 Pragmatik dalam Bahasa Baku"}]'::jsonb,
            1,
            'Jangan digunakan untuk pragmatik dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '413.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '413.17',
            'Kamus Bergambar dalam Bahasa Baku',
            NULL,
            '413.17 Kamus Bergambar dalam Bahasa Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '413.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus bergambar dalam bahasa-bahasa lain; kelaskan di 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":3,"raw_title":"413.17 Kamus Bergambar dalam Bahasa Baku"}]'::jsonb,
            3,
            'Jangan digunakan untuk kamus bergambar dalam bahasa-bahasa lain; kelaskan di 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '415.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '415.62',
            'Tenses dalam Bahasa Baku',
            NULL,
            '415.62 Tenses dalam Bahasa Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '415.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"exclusion_note","text":"Jangan digunakan untuk tenses dalam bahasa Inggris; kelaskan di 425.62."}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":4,"raw_title":"415.62 Tenses dalam Bahasa Baku"}]'::jsonb,
            4,
            'Jangan digunakan untuk tenses dalam bahasa Inggris; kelaskan di 425.62.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '418.4019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '418.4019',
            'Psikologi Membaca',
            NULL,
            '418.4019 Psikologi Membaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '418.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Linguistik"},{"type":"note","text":"Bahasa Isyarat"}]'::jsonb,
            '[{"file":"Kelas 410-419.pdf","page":6,"raw_title":"418.4019 Psikologi Membaca"}]'::jsonb,
            6,
            'Bahasa Isyarat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.143',
            'Semantik dalam Bahasa Inggris',
            NULL,
            '420.143 Semantik dalam Bahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.143 Semantik dalam Bahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '420.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '420.145',
            'Pragmatik dalam Bahasa Inggris',
            NULL,
            '420.145 Pragmatik dalam Bahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '420.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":1,"raw_title":"420.145 Pragmatik dalam Bahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '421.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '421.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Inggris Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Inggris Baku',
            NULL,
            '421.52 Ortografi dan Sistem Ejaan dalam Bahasa Inggris Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Inggris Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '421.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Ortografi: sistem ejaan suatu bahasa dan gambaran bunyi bahasa yang berupa tulisan."},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Inggris baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":2,"raw_title":"421.52 Ortografi dan Sistem Ejaan dalam Bahasa Inggris Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Inggris Baku"}]'::jsonb,
            2,
            'Ortografi: sistem ejaan suatu bahasa dan gambaran bunyi bahasa yang berupa tulisan.
Ejaan, lafal, ucapan dalam bahasa Inggris baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '421.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '421.54',
            'Sistem Ejaan dan Pengucapan Bahasa Inggris Amerika',
            NULL,
            '421.54 Sistem Ejaan dan Pengucapan Bahasa Inggris Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '421.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Pengejaan, pelafalan, pengucapan dalam bahasa Inggris Amerika, bahasa Inggris Amerika, ejaan A.S., bahasa Inggris aksen Amerika"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":2,"raw_title":"421.54 Sistem Ejaan dan Pengucapan Bahasa Inggris Amerika"}]'::jsonb,
            2,
            'Pengejaan, pelafalan, pengucapan dalam bahasa Inggris Amerika, bahasa Inggris Amerika, ejaan A.S., bahasa Inggris aksen Amerika
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '421.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '421.55',
            'Sistem Ejaan dan Pengucapan Bahasa Inggris Standar British',
            NULL,
            '421.55 Sistem Ejaan dan Pengucapan Bahasa Inggris Standar British',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '421.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"},{"type":"note","text":"Bahasa Inggris aksen British masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":2,"raw_title":"421.55 Sistem Ejaan dan Pengucapan Bahasa Inggris Standar British"}]'::jsonb,
            2,
            'Bahasa Inggris aksen British masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '423.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '423.17',
            'Kamus Bergambar dalam Bahasa Inggris Baku',
            NULL,
            '423.17 Kamus Bergambar dalam Bahasa Inggris Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '423.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"423.17 Kamus Bergambar dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '425.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '425.62',
            'Tenses dalam Bahasa Inggris Baku',
            NULL,
            '425.62 Tenses dalam Bahasa Inggris Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '425.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Inggris, Anglo-Saxon"}]'::jsonb,
            '[{"file":"Kelas 420-429.pdf","page":3,"raw_title":"425.62 Tenses dalam Bahasa Inggris Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 400.1–429 (Linguistik Umum, Bahasa Inggris & Anglo-Saxon) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
