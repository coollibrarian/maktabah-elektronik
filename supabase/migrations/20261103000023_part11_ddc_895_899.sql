-- ====================================================================
-- Maktabah Elektronik — DDC 895–899 (Kesusastraan Asia Timur, Afrika & Indonesia 899.221) (Bagian 11 dari 11)
-- Total Entri: 55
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895',
            'Sastra Asia Timur dan Asia Tenggara',
            NULL,
            '895 Sastra Asia Timur dan Asia Tenggara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Sino-Tibet, sastra Karen masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Asia Timur dan Asia Tenggara; kelaskan di nomor 495."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":20,"raw_title":"895 Sastra Asia Timur dan Asia Tenggara"},{"file":"Kelas 899.221.pdf","page":20,"raw_title":"895 Sastra Asia Timur dan Asia Tenggara"}]'::jsonb,
            20,
            'Sastra Sino-Tibet, sastra Karen masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Asia Timur dan Asia Tenggara; kelaskan di nomor 495.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896',
            'Sastra Afrika',
            NULL,
            '896 Sastra Afrika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afrika; kelaskan di nomor 496."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":22,"raw_title":"896 Sastra Afrika"},{"file":"Kelas 899.221.pdf","page":22,"raw_title":"896 Sastra Afrika"}]'::jsonb,
            22,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afrika; kelaskan di nomor 496.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897',
            'Sastra Asli Amerika Utara',
            NULL,
            '897 Sastra Asli Amerika Utara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Karya komprehensif tentang sastra asli Amerika Utara dan Selatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga sastra suku Indian asli Amerika."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra asli Amerika Utara; kelaskan di nomor 497."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":25,"raw_title":"897 Sastra Asli Amerika Utara"},{"file":"Kelas 899.221.pdf","page":25,"raw_title":"897 Sastra Asli Amerika Utara"}]'::jsonb,
            25,
            'Karya komprehensif tentang sastra asli Amerika Utara dan Selatan masuk ke kelas ini.
Begitu juga sastra suku Indian asli Amerika.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra asli Amerika Utara; kelaskan di nomor 497.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '898'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '898',
            'Sastra Asli Amerika Selatan',
            NULL,
            '898 Sastra Asli Amerika Selatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 898 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo 898.1; drama Inca, Quechua, Aymara, Shuar,"},{"type":"note","text":"Guarani, Tupi, Carib, Mupache, Yanomamo 898.3; esai Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo"},{"type":"note","text":"898.4; pidato Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo 898.5; surat-surat Inca, Quechua, Aymara,"},{"type":"note","text":"Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo 898.6; humor dan satire Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib,"},{"type":"note","text":"Mupache, Yanomamo 898.7; aneka ragam karya tulis Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo"},{"type":"note","text":"898.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra asli Amerika Selatan; kelaskan di nomor 498."},{"type":"note","text":"Aneka Ragam Kesusastraan Lainnya"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":28,"raw_title":"898 Sastra Asli Amerika Selatan"},{"file":"Kelas 899.221.pdf","page":28,"raw_title":"898 Sastra Asli Amerika Selatan"}]'::jsonb,
            28,
            'Sastra Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo masuk ke kelas ini.
Tambahkan pada nomor dasar 898 notasi dari Tabel 3 .
Contoh: puisi Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo 898.1; drama Inca, Quechua, Aymara, Shuar,
Guarani, Tupi, Carib, Mupache, Yanomamo 898.3; esai Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo
898.4; pidato Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo 898.5; surat-surat Inca, Quechua, Aymara,
Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo 898.6; humor dan satire Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib,
Mupache, Yanomamo 898.7; aneka ragam karya tulis Inca, Quechua, Aymara, Shuar, Guarani, Tupi, Carib, Mupache, Yanomamo
898.8.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra asli Amerika Selatan; kelaskan di nomor 498.
Aneka Ragam Kesusastraan Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.1',
            'Sastra Oseania Non-Austronesia',
            NULL,
            '899.1 Sastra Oseania Non-Austronesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Bayono-Awbono, sastra Mamberamo kuno masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oseania Non-Austronesia; kelaskan di nomor 499.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":28,"raw_title":"899.1 Sastra Oseania Non-Austronesia"},{"file":"Kelas 899.221.pdf","page":28,"raw_title":"899.1 Sastra Oseania Non-Austronesia"}]'::jsonb,
            28,
            'Sastra Bayono-Awbono, sastra Mamberamo kuno masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oseania Non-Austronesia; kelaskan di nomor 499.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.2',
            'Sastra Austronesia',
            NULL,
            '899.2 Sastra Austronesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Taiwan, sastra Formosa masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 899.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Austronesia, Taiwan, dan Formosa 899.21; drama Austronesia, Taiwan, dan Formosa 899.22; fiksi Austronesia, Taiwan,"},{"type":"note","text":"dan Formosa 899.23; esai Austronesia, Taiwan, dan Formosa 899.24; pidato Austronesia, Taiwan, dan Formosa 899.25; surat-surat"},{"type":"note","text":"Austronesia, Taiwan, dan Formosa 899.26; humor dan satire Austronesia, Taiwan, dan Formosa 899.27; aneka ragam karya tulis"},{"type":"note","text":"Austronesia, Taiwan, dan Formosa 899.28."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Austronesia; kelaskan di nomor 499.2."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":29,"raw_title":"899.2 Sastra Austronesia"},{"file":"Kelas 899.221.pdf","page":29,"raw_title":"899.2 Sastra Austronesia"}]'::jsonb,
            29,
            'Sastra Taiwan, sastra Formosa masuk ke kelas ini.
Tambahkan pada nomor dasar 899.2 notasi dari Tabel 3 .
Contoh: puisi Austronesia, Taiwan, dan Formosa 899.21; drama Austronesia, Taiwan, dan Formosa 899.22; fiksi Austronesia, Taiwan,
dan Formosa 899.23; esai Austronesia, Taiwan, dan Formosa 899.24; pidato Austronesia, Taiwan, dan Formosa 899.25; surat-surat
Austronesia, Taiwan, dan Formosa 899.26; humor dan satire Austronesia, Taiwan, dan Formosa 899.27; aneka ragam karya tulis
Austronesia, Taiwan, dan Formosa 899.28.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Austronesia; kelaskan di nomor 499.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.3',
            'Sastra Malagasi, Sastra Madagaskar',
            NULL,
            '899.3 Sastra Malagasi, Sastra Madagaskar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.3 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Madagaskar 899.31, drama Madagaskar 899.32, fiksi Madagaskar 899.33, esai Madagaskar 899.34, pidato Madagaskar"},{"type":"note","text":"899.35, surat-surat Madagaskar 899.36, humor dan satire Madagaskar 899.37, aneka ragam karya tulis Madagaskar 899.38."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Malagasi, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"Madagaskar; kelaskan di nomor 499.3."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":30,"raw_title":"899.3 Sastra Malagasi, Sastra Madagaskar"},{"file":"Kelas 899.221.pdf","page":30,"raw_title":"899.3 Sastra Malagasi, Sastra Madagaskar"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 899.3 notasi dari Tabel 3 .
Contoh: puisi Madagaskar 899.31, drama Madagaskar 899.32, fiksi Madagaskar 899.33, esai Madagaskar 899.34, pidato Madagaskar
899.35, surat-surat Madagaskar 899.36, humor dan satire Madagaskar 899.37, aneka ragam karya tulis Madagaskar 899.38.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Malagasi, karya komprehensif tentang bahasa dan sastra
Madagaskar; kelaskan di nomor 499.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.42',
            'Sastra Hawaii',
            NULL,
            '899.42 Sastra Hawaii',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.42 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Hawaii 899.421, drama Hawaii 899.422, fiksi Hawaii 899.423, esai Hawaii 899.424, pidato Hawaii 899.425, surat-surat"},{"type":"note","text":"Hawaii 899.426, humor dan satire Hawaii 899.427, aneka ragam karya tulis Hawaii 899.428."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Hawai; kelaskan di nomor 499.42."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":30,"raw_title":"899.42 Sastra Hawaii"},{"file":"Kelas 899.221.pdf","page":30,"raw_title":"899.42 Sastra Hawaii"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 899.42 notasi dari Tabel 3 .
Contoh: puisi Hawaii 899.421, drama Hawaii 899.422, fiksi Hawaii 899.423, esai Hawaii 899.424, pidato Hawaii 899.425, surat-surat
Hawaii 899.426, humor dan satire Hawaii 899.427, aneka ragam karya tulis Hawaii 899.428.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Hawai; kelaskan di nomor 499.42.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.52',
            'Sastra Mikronesia',
            NULL,
            '899.52 Sastra Mikronesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.52 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Mikronesia 899.521, drama Mikronesia 899.522, fiksi Mikronesia 899.533, esai Mikronesia 899.524, pidato Mikronesia"},{"type":"note","text":"899.525, surat-surat Mikronesia 899.526, humor dan satire Mikronesia 899.527, aneka ragam karya tulis Mikronesia 899.528."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mikronesia; kelaskan di nomor 499.52."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":32,"raw_title":"899.52 Sastra Mikronesia"},{"file":"Kelas 899.221.pdf","page":32,"raw_title":"899.52 Sastra Mikronesia"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 899.52 notasi dari Tabel 3 .
Contoh: puisi Mikronesia 899.521, drama Mikronesia 899.522, fiksi Mikronesia 899.533, esai Mikronesia 899.524, pidato Mikronesia
899.525, surat-surat Mikronesia 899.526, humor dan satire Mikronesia 899.527, aneka ragam karya tulis Mikronesia 899.528.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mikronesia; kelaskan di nomor 499.52.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.59',
            'Sastra Fiji',
            NULL,
            '899.59 Sastra Fiji',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.59 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Fiji 899.591, drama Fiji 899.592, fiksi Fiji 899.593, esai Fiji 899.594, pidato Fiji 899.595, surat-surat Fiji 899.596, humor"},{"type":"note","text":"dan satire Fiji 899.597, aneka ragam karya tulis Fiji 899.598."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Fiji; kelaskan di nomor 499.59."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":32,"raw_title":"899.59 Sastra Fiji"},{"file":"Kelas 899.221.pdf","page":32,"raw_title":"899.59 Sastra Fiji"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 899.59 notasi dari Tabel 3 .
Contoh: puisi Fiji 899.591, drama Fiji 899.592, fiksi Fiji 899.593, esai Fiji 899.594, pidato Fiji 899.595, surat-surat Fiji 899.596, humor
dan satire Fiji 899.597, aneka ragam karya tulis Fiji 899.598.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Fiji; kelaskan di nomor 499.59.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.92',
            'Sastra Basque',
            NULL,
            '899.92 Sastra Basque',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.92 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Basque 899.921, drama Basque 899.922, fiksi Basque 899.923, esai Basque 899.924, pidato Basque 899.925, surat-"},{"type":"note","text":"surat Basque 899.926, humor dan satire Basque 899.927, aneka ragam karya tulis Basque 899.928."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Basque; kelaskan di nomor 499.92."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":32,"raw_title":"899.92 Sastra Basque"},{"file":"Kelas 899.221.pdf","page":32,"raw_title":"899.92 Sastra Basque"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 899.92 notasi dari Tabel 3 .
Contoh: puisi Basque 899.921, drama Basque 899.922, fiksi Basque 899.923, esai Basque 899.924, pidato Basque 899.925, surat-
surat Basque 899.926, humor dan satire Basque 899.927, aneka ragam karya tulis Basque 899.928.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Basque; kelaskan di nomor 499.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.95',
            'Sastra Sumeria',
            NULL,
            '899.95 Sastra Sumeria',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.95 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Sumeria 899.951, drama Sumeria 899.952, fiksi Sumeria 899.953, esai Sumeria 899.954, pidato Sumeria 899.955, surat-"},{"type":"note","text":"surat Sumeria 899.956, humor dan satire Sumeria 899.957, aneka ragam karya tulis Sumeria 899.958."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sumeria; kelaskan di nomor 499.95."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":32,"raw_title":"899.95 Sastra Sumeria"},{"file":"Kelas 899.221.pdf","page":32,"raw_title":"899.95 Sastra Sumeria"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 899.95 notasi dari Tabel 3 .
Contoh: puisi Sumeria 899.951, drama Sumeria 899.952, fiksi Sumeria 899.953, esai Sumeria 899.954, pidato Sumeria 899.955, surat-
surat Sumeria 899.956, humor dan satire Sumeria 899.957, aneka ragam karya tulis Sumeria 899.958.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sumeria; kelaskan di nomor 499.95.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.222 -899.2264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.222 -899.2264',
            'dan apabila nomor 819 digunakan untuk sastra daerah di Indonesia maka kelaskan sastra daerah di Amerika di',
            NULL,
            '899.222 -899.2264 dan apabila nomor 819 digunakan untuk sastra daerah di Indonesia maka kelaskan sastra daerah di Amerika di',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"nomor 819.1 - 819.9."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.222 - 899.5 untuk sastra-sastra daerah di Indonesia."},{"type":"note","text":"Kesusastraan Daerah di Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":5,"raw_title":"899.222 -899.2264 dan apabila nomor 819 digunakan untuk sastra daerah di Indonesia maka kelaskan sastra daerah di Amerika di"}]'::jsonb,
            5,
            'nomor 819.1 - 819.9.
Lebih direkomendasikan menggunakan 899.222 - 899.5 untuk sastra-sastra daerah di Indonesia.
Kesusastraan Daerah di Amerika Berbahasa Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.442',
            'Sastra Maori',
            NULL,
            '899.442 Sastra Maori',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.442 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Maori 899.4421, drama Maori 899.4422, fiksi Maori 899.4423, esai Maori 899.4424, pidato Maori 899.4425, surat-surat"},{"type":"note","text":"Maori 899.4426, humor dan satire Maori 899.4427, aneka ragam karya tulis Maori 899.4428."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Maori; kelaskan di nomor 499.442."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":30,"raw_title":"899.442 Sastra Maori"},{"file":"Kelas 899.221.pdf","page":30,"raw_title":"899.442 Sastra Maori"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 899.442 notasi dari Tabel 3 .
Contoh: puisi Maori 899.4421, drama Maori 899.4422, fiksi Maori 899.4423, esai Maori 899.4424, pidato Maori 899.4425, surat-surat
Maori 899.4426, humor dan satire Maori 899.4427, aneka ragam karya tulis Maori 899.4428.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Maori; kelaskan di nomor 499.442.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.444',
            'Sastra Tahiti',
            NULL,
            '899.444 Sastra Tahiti',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.444 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tahiti 899.4441, drama Tahiti 899.4442, fiksi Tahiti 899.4443, esai Tahiti 899.4444, pidato Tahiti 899.4445, surat-surat"},{"type":"note","text":"Tahiti 899.4446, humor dan satire Tahiti 899.4447, aneka ragam karya tulis Tahiti 899.4448."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tahiti; kelaskan di nomor 499.444."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":31,"raw_title":"899.444 Sastra Tahiti"},{"file":"Kelas 899.221.pdf","page":31,"raw_title":"899.444 Sastra Tahiti"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 899.444 notasi dari Tabel 3 .
Contoh: puisi Tahiti 899.4441, drama Tahiti 899.4442, fiksi Tahiti 899.4443, esai Tahiti 899.4444, pidato Tahiti 899.4445, surat-surat
Tahiti 899.4446, humor dan satire Tahiti 899.4447, aneka ragam karya tulis Tahiti 899.4448.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tahiti; kelaskan di nomor 499.444.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.462',
            'Sastra Samoa',
            NULL,
            '899.462 Sastra Samoa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.462 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Samoa 899.4621, drama Samoa 899.4622, fiksi Samoa 899.4623, esai Samoa 899.4624, pidato Samoa 899.4625, surat-"},{"type":"note","text":"surat Samoa 899.4626, humor dan satire Samoa 899.4627, aneka ragam karya tulis Samoa 899.4628."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Samoa; kelaskan di nomor 499.462."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":31,"raw_title":"899.462 Sastra Samoa"},{"file":"Kelas 899.221.pdf","page":31,"raw_title":"899.462 Sastra Samoa"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 899.462 notasi dari Tabel 3 .
Contoh: puisi Samoa 899.4621, drama Samoa 899.4622, fiksi Samoa 899.4623, esai Samoa 899.4624, pidato Samoa 899.4625, surat-
surat Samoa 899.4626, humor dan satire Samoa 899.4627, aneka ragam karya tulis Samoa 899.4628.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Samoa; kelaskan di nomor 499.462.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.482',
            'Sastra Tonga',
            NULL,
            '899.482 Sastra Tonga',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.482 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tonga 899.4821, drama Tonga 899.4822, fiksi Tonga 899.4823, esai Tonga 899.4824, pidato Tonga 899.4825, surat-surat"},{"type":"note","text":"Tonga 899.4826, humor dan satire Tonga 899.4827, aneka ragam karya tulis Tonga 899.4828."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tonga; kelaskan di nomor 499.482."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":31,"raw_title":"899.482 Sastra Tonga"},{"file":"Kelas 899.221.pdf","page":31,"raw_title":"899.482 Sastra Tonga"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 899.482 notasi dari Tabel 3 .
Contoh: puisi Tonga 899.4821, drama Tonga 899.4822, fiksi Tonga 899.4823, esai Tonga 899.4824, pidato Tonga 899.4825, surat-surat
Tonga 899.4826, humor dan satire Tonga 899.4827, aneka ragam karya tulis Tonga 899.4828.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tonga; kelaskan di nomor 499.482.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.484',
            'Sastra Niue',
            NULL,
            '899.484 Sastra Niue',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.484 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Niue 899.4841, drama Niue 899.4842, fiksi Niue 899.4843, esai Niue 899.4844, pidato Niue 899.4845, surat-surat Niue"},{"type":"note","text":"899.4846, humor dan satire Niue 899.4847, aneka ragam karya tulis Niue 899.4848."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Niue; kelaskan di nomor 499.484."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":31,"raw_title":"899.484 Sastra Niue"},{"file":"Kelas 899.221.pdf","page":31,"raw_title":"899.484 Sastra Niue"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 899.484 notasi dari Tabel 3 .
Contoh: puisi Niue 899.4841, drama Niue 899.4842, fiksi Niue 899.4843, esai Niue 899.4844, pidato Niue 899.4845, surat-surat Niue
899.4846, humor dan satire Niue 899.4847, aneka ragam karya tulis Niue 899.4848.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Niue; kelaskan di nomor 499.484.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.969'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.969',
            'Sastra Georgia',
            NULL,
            '899.969 Sastra Georgia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.969 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Georgia 899.9691, drama Georgia 899.9692, fiksi Georgia 899.9693, esai Georgia 899.9694, pidato Georgia 899.9695,"},{"type":"note","text":"surat-surat Georgia 899.9696, humor dan satire Georgia 899.9697, aneka ragam karya tulis Georgia 899.9698."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Georgia; kelaskan di nomor 499.969."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":32,"raw_title":"899.969 Sastra Georgia"},{"file":"Kelas 899.221.pdf","page":32,"raw_title":"899.969 Sastra Georgia"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 899.969 notasi dari Tabel 3 .
Contoh: puisi Georgia 899.9691, drama Georgia 899.9692, fiksi Georgia 899.9693, esai Georgia 899.9694, pidato Georgia 899.9695,
surat-surat Georgia 899.9696, humor dan satire Georgia 899.9697, aneka ragam karya tulis Georgia 899.9698.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Georgia; kelaskan di nomor 499.969.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.992',
            'Sastra Esperanto, Sastra Bahasa Buatan',
            NULL,
            '899.992 Sastra Esperanto, Sastra Bahasa Buatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.992 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Esperanto 899.9921, drama Esperanto 899.9922, fiksi Esperanto 899.9923, esai Esperanto 899.9924, pidato Esperanto"},{"type":"note","text":"899.9925, surat-surat Esperanto 899.9926, humor dan satire Esperanto 899.9927, aneka ragam karya tulis Esperanto 899.9928."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Esperanto, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"bahasa buatan; kelaskan di nomor 499.992."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":33,"raw_title":"899.992 Sastra Esperanto, Sastra Bahasa Buatan"},{"file":"Kelas 899.221.pdf","page":33,"raw_title":"899.992 Sastra Esperanto, Sastra Bahasa Buatan"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 899.992 notasi dari Tabel 3 .
Contoh: puisi Esperanto 899.9921, drama Esperanto 899.9922, fiksi Esperanto 899.9923, esai Esperanto 899.9924, pidato Esperanto
899.9925, surat-surat Esperanto 899.9926, humor dan satire Esperanto 899.9927, aneka ragam karya tulis Esperanto 899.9928.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Esperanto, karya komprehensif tentang bahasa dan sastra
bahasa buatan; kelaskan di nomor 499.992.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.1',
            'Sastra Cina, Sastra Mandarin, Sastra Putonghua',
            NULL,
            '895.1 Sastra Cina, Sastra Mandarin, Sastra Putonghua',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Cina 895.11, drama Cina 895.12, fiksi Cina 895.13, esai Cina 895.14, pidato Cina 895.15, surat-surat Cina 895.16, humor"},{"type":"note","text":"dan satire Cina 895.17, aneka ragam karya tulis Cina 895.18."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Cina; kelaskan di nomor 495.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":20,"raw_title":"895.1 Sastra Cina, Sastra Mandarin, Sastra Putonghua"},{"file":"Kelas 899.221.pdf","page":20,"raw_title":"895.1 Sastra Cina, Sastra Mandarin, Sastra Putonghua"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 895.1 notasi dari Tabel 3 .
Contoh: puisi Cina 895.11, drama Cina 895.12, fiksi Cina 895.13, esai Cina 895.14, pidato Cina 895.15, surat-surat Cina 895.16, humor
dan satire Cina 895.17, aneka ragam karya tulis Cina 895.18.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Cina; kelaskan di nomor 495.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.6',
            'Sastra Jepang',
            NULL,
            '895.6 Sastra Jepang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.6 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Jepang 895.61, drama Jepang 895.62, fiksi Jepang 895.63, esai Jepang 895.64, pidato Jepang 895.65, surat-surat"},{"type":"note","text":"Jepang 895.66, humor dan satire Jepang 895.67, aneka ragam karya tulis Jepang 895.68."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Jepang; kelaskan di nomor 495.6."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":21,"raw_title":"895.6 Sastra Jepang"},{"file":"Kelas 899.221.pdf","page":21,"raw_title":"895.6 Sastra Jepang"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 895.6 notasi dari Tabel 3 .
Contoh: puisi Jepang 895.61, drama Jepang 895.62, fiksi Jepang 895.63, esai Jepang 895.64, pidato Jepang 895.65, surat-surat
Jepang 895.66, humor dan satire Jepang 895.67, aneka ragam karya tulis Jepang 895.68.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Jepang; kelaskan di nomor 495.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.7',
            'Sastra Korea',
            NULL,
            '895.7 Sastra Korea',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.7 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Korea 895.71, drama Korea 895.72, fiksi Korea 895.73, esai Korea 895.74, pidato Korea 895.75, surat-surat Korea"},{"type":"note","text":"895.76, humor dan satire Korea 895.77, aneka ragam karya tulis Korea 895.78."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Korea; kelaskan di nomor 495.7."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":21,"raw_title":"895.7 Sastra Korea"},{"file":"Kelas 899.221.pdf","page":21,"raw_title":"895.7 Sastra Korea"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 895.7 notasi dari Tabel 3 .
Contoh: puisi Korea 895.71, drama Korea 895.72, fiksi Korea 895.73, esai Korea 895.74, pidato Korea 895.75, surat-surat Korea
895.76, humor dan satire Korea 895.77, aneka ragam karya tulis Korea 895.78.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Korea; kelaskan di nomor 495.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.8',
            'Sastra Burma, Sastra Myanmar',
            NULL,
            '895.8 Sastra Burma, Sastra Myanmar',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.8 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Burma 895.81, drama Burma 895.82, fiksi Burma 895.83, esai Burma 895.84, pidato Burma 895.85, surat-surat Burma"},{"type":"note","text":"895.86, humor dan satire Burma 895.87, aneka ragam karya tulis Burma 895.88."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Burma, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"Myanmar; kelaskan di nomor 495.8."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":21,"raw_title":"895.8 Sastra Burma, Sastra Myanmar"},{"file":"Kelas 899.221.pdf","page":21,"raw_title":"895.8 Sastra Burma, Sastra Myanmar"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 895.8 notasi dari Tabel 3 .
Contoh: puisi Burma 895.81, drama Burma 895.82, fiksi Burma 895.83, esai Burma 895.84, pidato Burma 895.85, surat-surat Burma
895.86, humor dan satire Burma 895.87, aneka ragam karya tulis Burma 895.88.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Burma, karya komprehensif tentang bahasa dan sastra
Myanmar; kelaskan di nomor 495.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.49',
            'Sastra Himalaya Timur',
            NULL,
            '895.49 Sastra Himalaya Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.49 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Himalaya Timur 895.491, drama Himalaya Timur 895.492, fiksi Himalaya Timur 895.493, esai Himalaya Timur 895.494,"},{"type":"note","text":"pidato Himalaya Timur 895.495, surat-surat Himalaya Timur 895.496, humor dan satire Himalaya Timur 895.497, aneka ragam karya"},{"type":"note","text":"tulis Himalaya Timur 895.498."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Himalaya Timur; kelaskan di nomor 495.49."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":21,"raw_title":"895.49 Sastra Himalaya Timur"},{"file":"Kelas 899.221.pdf","page":21,"raw_title":"895.49 Sastra Himalaya Timur"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 895.49 notasi dari Tabel 3 .
Contoh: puisi Himalaya Timur 895.491, drama Himalaya Timur 895.492, fiksi Himalaya Timur 895.493, esai Himalaya Timur 895.494,
pidato Himalaya Timur 895.495, surat-surat Himalaya Timur 895.496, humor dan satire Himalaya Timur 895.497, aneka ragam karya
tulis Himalaya Timur 895.498.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Himalaya Timur; kelaskan di nomor 495.49.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.91',
            'Sastra Thai, Sastra Siam',
            NULL,
            '895.91 Sastra Thai, Sastra Siam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.91 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Thai 895.91, drama Thai 895.92, fiksi Thai 895.93, esai Thai 895.94, pidato Thai 895.95, surat-surat Thai 895.96, humor"},{"type":"note","text":"dan satire Thai 895.97, aneka ragam karya tulis Thai 895.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Thai, karya komprehensif tentang bahasa dan sastra Siam;"},{"type":"scope_note","text":"kelaskan di nomor 495.91."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":21,"raw_title":"895.91 Sastra Thai, Sastra Siam"},{"file":"Kelas 899.221.pdf","page":21,"raw_title":"895.91 Sastra Thai, Sastra Siam"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 895.91 notasi dari Tabel 3 .
Contoh: puisi Thai 895.91, drama Thai 895.92, fiksi Thai 895.93, esai Thai 895.94, pidato Thai 895.95, surat-surat Thai 895.96, humor
dan satire Thai 895.97, aneka ragam karya tulis Thai 895.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Thai, karya komprehensif tentang bahasa dan sastra Siam;
kelaskan di nomor 495.91.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.922',
            'Sastra Vietnam',
            NULL,
            '895.922 Sastra Vietnam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.922 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Vietnam 895.9221, drama Vietnam 895.9222, fiksi Vietnam 895.9223, esai Vietnam 895.9224, pidato Vietnam 895.9225,"},{"type":"note","text":"surat-surat Vietnam 895.9226, humor dan satire Vietnam 895.9227, aneka ragam karya tulis Vietnam 895.9228."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Vietnam; kelaskan di nomor 495.922."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":22,"raw_title":"895.922 Sastra Vietnam"},{"file":"Kelas 899.221.pdf","page":22,"raw_title":"895.922 Sastra Vietnam"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 895.922 notasi dari Tabel 3 .
Contoh: puisi Vietnam 895.9221, drama Vietnam 895.9222, fiksi Vietnam 895.9223, esai Vietnam 895.9224, pidato Vietnam 895.9225,
surat-surat Vietnam 895.9226, humor dan satire Vietnam 895.9227, aneka ragam karya tulis Vietnam 895.9228.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Vietnam; kelaskan di nomor 495.922.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.932',
            'Sastra Khmer, Sastra Kamboja',
            NULL,
            '895.932 Sastra Khmer, Sastra Kamboja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.932 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Khmer 895.9321, drama Khmer 895.9322, fiksi Khmer 895.9323, esai Khmer 895.9324, pidato Khmer 895.9325, surat-"},{"type":"note","text":"surat Khmer 895.9326, humor dan satire Khmer 895.9327, aneka ragam karya tulis Khmer 895.9328."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Khmer, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"Kamboja; kelaskan di nomor 495.932."},{"type":"note","text":"Kesusastraan Afrika"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":22,"raw_title":"895.932 Sastra Khmer, Sastra Kamboja"},{"file":"Kelas 899.221.pdf","page":22,"raw_title":"895.932 Sastra Khmer, Sastra Kamboja"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 895.932 notasi dari Tabel 3 .
Contoh: puisi Khmer 895.9321, drama Khmer 895.9322, fiksi Khmer 895.9323, esai Khmer 895.9324, pidato Khmer 895.9325, surat-
surat Khmer 895.9326, humor dan satire Khmer 895.9327, aneka ragam karya tulis Khmer 895.9328.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Khmer, karya komprehensif tentang bahasa dan sastra
Kamboja; kelaskan di nomor 495.932.
Kesusastraan Afrika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.1',
            'Sastra Khoi',
            NULL,
            '896.1 Sastra Khoi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Khoikhoi, sastra San masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Khoi 896.11, drama Khoi 896.12, fiksi Khoi 896.13, esai Khoi 896.14, pidato Khoi 896.15, surat-surat Khoi 896.16, humor"},{"type":"note","text":"dan satire Khoi 896.17, aneka ragam karya tulis Khoi 896.18."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Khoi; kelaskan di nomor 496.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":23,"raw_title":"896.1 Sastra Khoi"},{"file":"Kelas 899.221.pdf","page":23,"raw_title":"896.1 Sastra Khoi"}]'::jsonb,
            23,
            'Sastra Khoikhoi, sastra San masuk ke kelas ini.
Tambahkan pada nomor dasar 896.1 notasi dari Tabel 3 .
Contoh: puisi Khoi 896.11, drama Khoi 896.12, fiksi Khoi 896.13, esai Khoi 896.14, pidato Khoi 896.15, surat-surat Khoi 896.16, humor
dan satire Khoi 896.17, aneka ragam karya tulis Khoi 896.18.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Khoi; kelaskan di nomor 496.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.3',
            'Sastra Niger-Kongo',
            NULL,
            '896.3 Sastra Niger-Kongo',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Ijoid, sastra Kordofanian, sastra Dogon masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.3 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Niger-Kongo 896.31, drama Niger-Kongo 896.32, fiksi Niger-Kongo 896.33, esai Niger-Kongo 896.34, pidato Niger-Kongo"},{"type":"note","text":"896.35, surat-surat Niger-Kongo 896.36, humor dan satire Niger-Kongo 896.37, aneka ragam karya tulis Niger-Kongo 896.38."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Niger-Kongo; kelaskan di nomor 496.3."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":23,"raw_title":"896.3 Sastra Niger-Kongo"},{"file":"Kelas 899.221.pdf","page":23,"raw_title":"896.3 Sastra Niger-Kongo"}]'::jsonb,
            23,
            'Sastra Ijoid, sastra Kordofanian, sastra Dogon masuk ke kelas ini.
Tambahkan pada nomor dasar 896.3 notasi dari Tabel 3 .
Contoh: puisi Niger-Kongo 896.31, drama Niger-Kongo 896.32, fiksi Niger-Kongo 896.33, esai Niger-Kongo 896.34, pidato Niger-Kongo
896.35, surat-surat Niger-Kongo 896.36, humor dan satire Niger-Kongo 896.37, aneka ragam karya tulis Niger-Kongo 896.38.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Niger-Kongo; kelaskan di nomor 496.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.5',
            'Sastra Nil-Sahara',
            NULL,
            '896.5 Sastra Nil-Sahara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Nil, Nubia, Luo, Songhai, Chari-Nile masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.5 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Nil-Sahara 896.51, drama Nil-Sahara 896.52, fiksi Nil-Sahara 896.53, esai Nil-Sahara 896.54, pidato Nil-Sahara 896.55,"},{"type":"note","text":"surat-surat Nil-Sahara 896.56, humor dan satire Nil-Sahara 896.57, aneka ragam karya tulis Nil-Sahara 896.58."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Nil-Sahara; kelaskan di nomor 496.5."},{"type":"note","text":"Kesusastraan Asli Amerika"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":25,"raw_title":"896.5 Sastra Nil-Sahara"},{"file":"Kelas 899.221.pdf","page":25,"raw_title":"896.5 Sastra Nil-Sahara"}]'::jsonb,
            25,
            'Sastra Nil, Nubia, Luo, Songhai, Chari-Nile masuk ke kelas ini.
Tambahkan pada nomor dasar 896.5 notasi dari Tabel 3 .
Contoh: puisi Nil-Sahara 896.51, drama Nil-Sahara 896.52, fiksi Nil-Sahara 896.53, esai Nil-Sahara 896.54, pidato Nil-Sahara 896.55,
surat-surat Nil-Sahara 896.56, humor dan satire Nil-Sahara 896.57, aneka ragam karya tulis Nil-Sahara 896.58.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Nil-Sahara; kelaskan di nomor 496.5.
Kesusastraan Asli Amerika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.1',
            'Sastra Inuit, Yupik, Aleut',
            NULL,
            '897.1 Sastra Inuit, Yupik, Aleut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Eskimo masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 897.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Inuit, Yupik, Aleut, Eskimo 897.11; drama Inuit, Yupik, Aleut, Eskimo 897.12; fiksi Inuit, Yupik, Aleut, Eskimo 897.13; esai"},{"type":"note","text":"Inuit, Yupik, Aleut, Eskimo 897.14; pidato Inuit, Yupik, Aleut, Eskimo 897.15; surat-surat Inuit, Yupik, Aleut, Eskimo 897.16; humor dan"},{"type":"note","text":"satire Inuit, Yupik, Aleut, Eskimo 897.17; aneka ragam karya tulis Inuit, Yupik, Aleut, Eskimo 897.18."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra asli Inuit, Yupik, Aleut; kelaskan di nomor 497.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":26,"raw_title":"897.1 Sastra Inuit, Yupik, Aleut"},{"file":"Kelas 899.221.pdf","page":26,"raw_title":"897.1 Sastra Inuit, Yupik, Aleut"}]'::jsonb,
            26,
            'Sastra Eskimo masuk ke kelas ini.
Tambahkan pada nomor dasar 897.1 notasi dari Tabel 3 .
Contoh: puisi Inuit, Yupik, Aleut, Eskimo 897.11; drama Inuit, Yupik, Aleut, Eskimo 897.12; fiksi Inuit, Yupik, Aleut, Eskimo 897.13; esai
Inuit, Yupik, Aleut, Eskimo 897.14; pidato Inuit, Yupik, Aleut, Eskimo 897.15; surat-surat Inuit, Yupik, Aleut, Eskimo 897.16; humor dan
satire Inuit, Yupik, Aleut, Eskimo 897.17; aneka ragam karya tulis Inuit, Yupik, Aleut, Eskimo 897.18.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra asli Inuit, Yupik, Aleut; kelaskan di nomor 497.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.2',
            'Sastra Na-Dene',
            NULL,
            '897.2 Sastra Na-Dene',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Apache, Mescalero, Chiricahua, Navajo, Tlingit, Haida, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 897.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Na-Dene 897.21, drama Na-Dene 897.22, fiksi Na-Dene 897.23, esai Na-Dene 897.24, pidato Na-Dene 897.25, surat-"},{"type":"note","text":"surat Na-Dene 897.26, humor dan satire Na-Dene 897.27, aneka ragam karya tulis Na-Dene 897.28."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Na-Dene; kelaskan di nomor 497.2."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":26,"raw_title":"897.2 Sastra Na-Dene"},{"file":"Kelas 899.221.pdf","page":26,"raw_title":"897.2 Sastra Na-Dene"}]'::jsonb,
            26,
            'Sastra Apache, Mescalero, Chiricahua, Navajo, Tlingit, Haida, dan lain-lain masuk ke kelas ini.
Tambahkan pada nomor dasar 897.2 notasi dari Tabel 3 .
Contoh: puisi Na-Dene 897.21, drama Na-Dene 897.22, fiksi Na-Dene 897.23, esai Na-Dene 897.24, pidato Na-Dene 897.25, surat-
surat Na-Dene 897.26, humor dan satire Na-Dene 897.27, aneka ragam karya tulis Na-Dene 897.28.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Na-Dene; kelaskan di nomor 497.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.3',
            'Sastra Algic dan Muskogea',
            NULL,
            '897.3 Sastra Algic dan Muskogea',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Alqonquian, Lumbee, Yurok, Cree, Cheyenne, Creek, Choctaw, Mohegan, Shawnee, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 897.3 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Algic dan Muskogea 897.31, drama Algic dan Muskogea 897.32, fiksi Algic dan Muskogea 897.33, esai Algic dan"},{"type":"note","text":"Muskogea 897.34, pidato Algic dan Muskogea 897.35, surat-surat Algic dan Muskogea 897.36, humor dan satire Algic dan Muskogea"},{"type":"note","text":"897.37, aneka ragam karya tulis Algic dan Muskogea 897.38."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Algic dan Muskogea; kelaskan di nomor 497.3."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":26,"raw_title":"897.3 Sastra Algic dan Muskogea"},{"file":"Kelas 899.221.pdf","page":26,"raw_title":"897.3 Sastra Algic dan Muskogea"}]'::jsonb,
            26,
            'Sastra Alqonquian, Lumbee, Yurok, Cree, Cheyenne, Creek, Choctaw, Mohegan, Shawnee, dan lain-lain masuk ke kelas ini.
Tambahkan pada nomor dasar 897.3 notasi dari Tabel 3 .
Contoh: puisi Algic dan Muskogea 897.31, drama Algic dan Muskogea 897.32, fiksi Algic dan Muskogea 897.33, esai Algic dan
Muskogea 897.34, pidato Algic dan Muskogea 897.35, surat-surat Algic dan Muskogea 897.36, humor dan satire Algic dan Muskogea
897.37, aneka ragam karya tulis Algic dan Muskogea 897.38.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Algic dan Muskogea; kelaskan di nomor 497.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.4',
            'Sastra Maya, Penutia, Sastra Aztec, Kiowa Tano',
            NULL,
            '897.4 Sastra Maya, Penutia, Sastra Aztec, Kiowa Tano',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 897.4 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Maya, Penutia, Aztec, Kiowa Tano 897.41; drama Maya, Penutia, Aztec, Kiowa Tano 897.42; fiksi Maya, Penutia, Aztec,"},{"type":"note","text":"Kiowa Tano 897.43; esai Maya, Penutia, Aztec, Kiowa Tano 897.44; pidato Maya, Penutia, Aztec, Kiowa Tano 897.45; surat-surat Maya,"},{"type":"note","text":"Penutia, Aztec, Kiowa Tano 897.46; humor dan satire Maya, Penutia, Aztec, Kiowa Tano 897.47; aneka ragam karya tulis Maya,"},{"type":"note","text":"Penutia, Aztec, Kiowa Tano 897.48."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Maya, Penutia, Aztec, Kiowa Tano; kelaskan di nomor 497.4."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":26,"raw_title":"897.4 Sastra Maya, Penutia, Sastra Aztec, Kiowa Tano"},{"file":"Kelas 899.221.pdf","page":26,"raw_title":"897.4 Sastra Maya, Penutia, Sastra Aztec, Kiowa Tano"}]'::jsonb,
            26,
            'Tambahkan pada nomor dasar 897.4 notasi dari Tabel 3 .
Contoh: puisi Maya, Penutia, Aztec, Kiowa Tano 897.41; drama Maya, Penutia, Aztec, Kiowa Tano 897.42; fiksi Maya, Penutia, Aztec,
Kiowa Tano 897.43; esai Maya, Penutia, Aztec, Kiowa Tano 897.44; pidato Maya, Penutia, Aztec, Kiowa Tano 897.45; surat-surat Maya,
Penutia, Aztec, Kiowa Tano 897.46; humor dan satire Maya, Penutia, Aztec, Kiowa Tano 897.47; aneka ragam karya tulis Maya,
Penutia, Aztec, Kiowa Tano 897.48.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Maya, Penutia, Aztec, Kiowa Tano; kelaskan di nomor 497.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.5',
            'Sastra Sioux, Iroquo, Hoka, Chumas, Yuki',
            NULL,
            '897.5 Sastra Sioux, Iroquo, Hoka, Chumas, Yuki',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Dakota, Mohawk, Cherokee, Mohave, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 897.5 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Sioux, Iroquo, Hoka, Chumas, Yuki 897.51; drama Sioux, Iroquo, Hoka, Chumas, Yuki 897.52; fiksi Sioux, Iroquo, Hoka,"},{"type":"note","text":"Chumas, Yuki 897.53; esai Sioux, Iroquo, Hoka, Chumas, Yuki 897.54; pidato Sioux, Iroquo, Hoka, Chumas, Yuki 897.55; surat-surat"},{"type":"note","text":"Sioux, Iroquo, Hoka, Chumas, Yuki 897.56; humor dan satire Sioux, Iroquo, Hoka, Chumas, Yuki 897.57; aneka ragam karya tulis Sioux,"},{"type":"note","text":"Iroquo, Hoka, Chumas, Yuki 897.58."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sioux, Iroquo, Hoka, Chumas, Yuki; kelaskan di nomor 497.5."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":27,"raw_title":"897.5 Sastra Sioux, Iroquo, Hoka, Chumas, Yuki"},{"file":"Kelas 899.221.pdf","page":27,"raw_title":"897.5 Sastra Sioux, Iroquo, Hoka, Chumas, Yuki"}]'::jsonb,
            27,
            'Sastra Dakota, Mohawk, Cherokee, Mohave, dan lain-lain masuk ke kelas ini.
Tambahkan pada nomor dasar 897.5 notasi dari Tabel 3 .
Contoh: puisi Sioux, Iroquo, Hoka, Chumas, Yuki 897.51; drama Sioux, Iroquo, Hoka, Chumas, Yuki 897.52; fiksi Sioux, Iroquo, Hoka,
Chumas, Yuki 897.53; esai Sioux, Iroquo, Hoka, Chumas, Yuki 897.54; pidato Sioux, Iroquo, Hoka, Chumas, Yuki 897.55; surat-surat
Sioux, Iroquo, Hoka, Chumas, Yuki 897.56; humor dan satire Sioux, Iroquo, Hoka, Chumas, Yuki 897.57; aneka ragam karya tulis Sioux,
Iroquo, Hoka, Chumas, Yuki 897.58.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sioux, Iroquo, Hoka, Chumas, Yuki; kelaskan di nomor 497.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.6',
            'Sastra Oto-Manguean',
            NULL,
            '897.6 Sastra Oto-Manguean',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Zapotec, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 897.6 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Oto-Manguean 897.61, drama Oto-Manguean 897.62, fiksi Oto-Manguean 897.63, esai Oto-Manguean 897.64, pidato"},{"type":"note","text":"Oto-Manguean 897.65, surat-surat Oto-Manguean 897.66, humor dan satire Oto-Manguean 897.67, aneka ragam karya tulis Oto-"},{"type":"note","text":"Manguean 897.68."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oto-Manguean; kelaskan di nomor 497.6."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":27,"raw_title":"897.6 Sastra Oto-Manguean"},{"file":"Kelas 899.221.pdf","page":27,"raw_title":"897.6 Sastra Oto-Manguean"}]'::jsonb,
            27,
            'Sastra Zapotec, dan lain-lain masuk ke kelas ini.
Tambahkan pada nomor dasar 897.6 notasi dari Tabel 3 .
Contoh: puisi Oto-Manguean 897.61, drama Oto-Manguean 897.62, fiksi Oto-Manguean 897.63, esai Oto-Manguean 897.64, pidato
Oto-Manguean 897.65, surat-surat Oto-Manguean 897.66, humor dan satire Oto-Manguean 897.67, aneka ragam karya tulis Oto-
Manguean 897.68.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oto-Manguean; kelaskan di nomor 497.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.8',
            'Sastra Chibchan, Misumalpan',
            NULL,
            '897.8 Sastra Chibchan, Misumalpan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 897.8 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Chibchan dan Misumalpan 897.81, drama Chibchan dan Misumalpan 897.82, fiksi Chibchan dan Misumalpan 897.83, esai"},{"type":"note","text":"Chibchan dan Misumalpan 897.84, pidato Chibchan dan Misumalpan 897.85, surat-surat Chibchan dan Misumalpan 897.86, humor dan"},{"type":"note","text":"satire Chibchan dan Misumalpan 897.87, aneka ragam karya tulis Chibchan dan Misumalpan 897.88."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Chibchan, Misumalpan; kelaskan di nomor 497.8."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":27,"raw_title":"897.8 Sastra Chibchan, Misumalpan"},{"file":"Kelas 899.221.pdf","page":27,"raw_title":"897.8 Sastra Chibchan, Misumalpan"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 897.8 notasi dari Tabel 3 .
Contoh: puisi Chibchan dan Misumalpan 897.81, drama Chibchan dan Misumalpan 897.82, fiksi Chibchan dan Misumalpan 897.83, esai
Chibchan dan Misumalpan 897.84, pidato Chibchan dan Misumalpan 897.85, surat-surat Chibchan dan Misumalpan 897.86, humor dan
satire Chibchan dan Misumalpan 897.87, aneka ragam karya tulis Chibchan dan Misumalpan 897.88.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Chibchan, Misumalpan; kelaskan di nomor 497.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '897.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '897.9',
            'Sastra Amerika Utara Lainnya',
            NULL,
            '897.9 Sastra Amerika Utara Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '897' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Arawakan, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 897.9 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Arawakan 897.91, drama Arawakan 897.92, fiksi Arawakan 897.93, esai Arawakan 897.94, pidato Arawakan 897.95,"},{"type":"note","text":"surat-surat Arawakan 897.96, humor dan satire Arawakan 897.97, aneka Arawakan 897.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Amerika Utara Lainnya; kelaskan di nomor 497.9."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":28,"raw_title":"897.9 Sastra Amerika Utara Lainnya"},{"file":"Kelas 899.221.pdf","page":28,"raw_title":"897.9 Sastra Amerika Utara Lainnya"}]'::jsonb,
            28,
            'Sastra Arawakan, dan lain-lain masuk ke kelas ini.
Tambahkan pada nomor dasar 897.9 notasi dari Tabel 3 .
Contoh: puisi Arawakan 897.91, drama Arawakan 897.92, fiksi Arawakan 897.93, esai Arawakan 897.94, pidato Arawakan 897.95,
surat-surat Arawakan 897.96, humor dan satire Arawakan 897.97, aneka Arawakan 897.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Amerika Utara Lainnya; kelaskan di nomor 497.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.12',
            'Sastra Papua Nugini',
            NULL,
            '899.12 Sastra Papua Nugini',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.12 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Papua Nugini 899.121, drama Papua Nugini 899.122, fiksi Papua Nugini 899.123, esai Papua Nugini 899.124, pidato"},{"type":"note","text":"Papua Nugini 899.125, surat-surat Papua Nugini 899.126, humor dan satire Papua Nugini 899.127, aneka ragam karya tulis Papua"},{"type":"note","text":"Nugini 899.128."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Papua Nugini; kelaskan di nomor 499.12."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra Papua bagian dari sastra daerah di Indonesia; kelaskan di nomor 899.5 atau nomor opsional 819."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":28,"raw_title":"899.12 Sastra Papua Nugini"},{"file":"Kelas 899.221.pdf","page":28,"raw_title":"899.12 Sastra Papua Nugini"}]'::jsonb,
            28,
            'Tambahkan pada nomor dasar 899.12 notasi dari Tabel 3 .
Contoh: puisi Papua Nugini 899.121, drama Papua Nugini 899.122, fiksi Papua Nugini 899.123, esai Papua Nugini 899.124, pidato
Papua Nugini 899.125, surat-surat Papua Nugini 899.126, humor dan satire Papua Nugini 899.127, aneka ragam karya tulis Papua
Nugini 899.128.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Papua Nugini; kelaskan di nomor 499.12.
Jangan digunakan untuk sastra Papua bagian dari sastra daerah di Indonesia; kelaskan di nomor 899.5 atau nomor opsional 819.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.15',
            'Sastra Aborigin Australia and Tasmania',
            NULL,
            '899.15 Sastra Aborigin Australia and Tasmania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.15 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Aborigin Australia and Tasmania 899.151, drama Aborigin Australia and Tasmania 899.152, fiksi Aborigin Australia and"},{"type":"note","text":"Tasmania 899.153, esai Aborigin Australia and Tasmania 899.154, pidato Aborigin Australia and Tasmania 899.155, surat-surat Aborigin"},{"type":"note","text":"Australia and Tasmania 899.156, humor dan satire Aborigin Australia and Tasmania 899.157, aneka ragam karya tulis Aborigin Australia"},{"type":"note","text":"and Tasmania 899.158."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra Australia berbahasa Inggris; kelaskan di nomor 828.9934 atau nomor opsional A820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Aborigin Australia and Tasmania; kelaskan di nomor 499.15."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":29,"raw_title":"899.15 Sastra Aborigin Australia and Tasmania"},{"file":"Kelas 899.221.pdf","page":29,"raw_title":"899.15 Sastra Aborigin Australia and Tasmania"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 899.15 notasi dari Tabel 3 .
Contoh: puisi Aborigin Australia and Tasmania 899.151, drama Aborigin Australia and Tasmania 899.152, fiksi Aborigin Australia and
Tasmania 899.153, esai Aborigin Australia and Tasmania 899.154, pidato Aborigin Australia and Tasmania 899.155, surat-surat Aborigin
Australia and Tasmania 899.156, humor dan satire Aborigin Australia and Tasmania 899.157, aneka ragam karya tulis Aborigin Australia
and Tasmania 899.158.
Jangan digunakan untuk sastra Australia berbahasa Inggris; kelaskan di nomor 828.9934 atau nomor opsional A820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Aborigin Australia and Tasmania; kelaskan di nomor 499.15.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.28',
            'Sastra Melayu, Sastra Malaysia Baku',
            NULL,
            '899.28 Sastra Melayu, Sastra Malaysia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Singapura berbahasa Melayu, sastra Brunei berbahasa Melayu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 899.28 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Melayu 899.281, drama Melayu 899.282, fiksi Melayu 899.283, esai Melayu 899.284, pidato Melayu 899.285, surat-surat"},{"type":"note","text":"Melayu 899.286, humor dan satire Melayu 899.287, aneka ragam karya tulis Melayu 899.288."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Melayu; kelaskan di nomor 499.28."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":30,"raw_title":"899.28 Sastra Melayu, Sastra Malaysia Baku"},{"file":"Kelas 899.221.pdf","page":30,"raw_title":"899.28 Sastra Melayu, Sastra Malaysia Baku"}]'::jsonb,
            30,
            'Sastra Singapura berbahasa Melayu, sastra Brunei berbahasa Melayu masuk ke kelas ini.
Tambahkan pada nomor dasar 899.28 notasi dari Tabel 3 .
Contoh: puisi Melayu 899.281, drama Melayu 899.282, fiksi Melayu 899.283, esai Melayu 899.284, pidato Melayu 899.285, surat-surat
Melayu 899.286, humor dan satire Melayu 899.287, aneka ragam karya tulis Melayu 899.288.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Melayu; kelaskan di nomor 499.28.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.211',
            'Sastra Tagalog, Sastra Filipina',
            NULL,
            '899.211 Sastra Tagalog, Sastra Filipina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 899.211 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tagalog Filipina 899.2111, drama Tagalog Filipina 899.2112, fiksi Tagalog Filipina 899.2113, esai Tagalog Filipina"},{"type":"note","text":"899.2114, pidato Tagalog Filipina 899.2115, surat-surat Tagalog Filipina 899.2116, humor dan satire Tagalog Filipina 899.2117, aneka"},{"type":"note","text":"ragam karya tulis Tagalog Filipina 899.2118."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tagalog, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"Filipina; kelaskan di nomor 499.211."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":29,"raw_title":"899.211 Sastra Tagalog, Sastra Filipina"},{"file":"Kelas 899.221.pdf","page":29,"raw_title":"899.211 Sastra Tagalog, Sastra Filipina"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 899.211 notasi dari Tabel 3 .
Contoh: puisi Tagalog Filipina 899.2111, drama Tagalog Filipina 899.2112, fiksi Tagalog Filipina 899.2113, esai Tagalog Filipina
899.2114, pidato Tagalog Filipina 899.2115, surat-surat Tagalog Filipina 899.2116, humor dan satire Tagalog Filipina 899.2117, aneka
ragam karya tulis Tagalog Filipina 899.2118.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tagalog, karya komprehensif tentang bahasa dan sastra
Filipina; kelaskan di nomor 499.211.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.221',
            'Sastra Indonesia',
            NULL,
            '899.221 Sastra Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":30,"raw_title":"899.221 Sastra Indonesia"},{"file":"Kelas 899.221.pdf","page":30,"raw_title":"899.221 Sastra Indonesia"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '895.9191'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '895.9191',
            'Sastra Laos',
            NULL,
            '895.9191 Sastra Laos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '895.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 895.9191 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Laos 895.91911, drama Laos 895.91912, fiksi Laos 895.91913, esai Laos 895.91914, pidato Laos 895.91915, surat-surat"},{"type":"note","text":"Laos 895.91916, humor dan satire Laos 895.91917, aneka ragam karya tulis Laos 895.91918."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Laos; kelaskan di nomor 495.9191."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":22,"raw_title":"895.9191 Sastra Laos"},{"file":"Kelas 899.221.pdf","page":22,"raw_title":"895.9191 Sastra Laos"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 895.9191 notasi dari Tabel 3 .
Contoh: puisi Laos 895.91911, drama Laos 895.91912, fiksi Laos 895.91913, esai Laos 895.91914, pidato Laos 895.91915, surat-surat
Laos 895.91916, humor dan satire Laos 895.91917, aneka ragam karya tulis Laos 895.91918.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Laos; kelaskan di nomor 495.9191.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.32',
            'Sastra Atlantik Barat',
            NULL,
            '896.32 Sastra Atlantik Barat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Senegal, sastra Serer-Sine, sastra Wolof, sastra Fula masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.32 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Atlantik Barat 896.321, drama Atlantik Barat 896.322, fiksi Atlantik Barat 896.323, esai Atlantik Barat 896.324, pidato"},{"type":"note","text":"Atlantik Barat 896.325, surat-surat Atlantik Barat 896.326, humor dan satire Atlantik Barat 896.327, aneka ragam karya tulis Atlantik"},{"type":"note","text":"Barat 896.328."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Atlantik Barat; kelaskan di nomor 496.32."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":23,"raw_title":"896.32 Sastra Atlantik Barat"},{"file":"Kelas 899.221.pdf","page":23,"raw_title":"896.32 Sastra Atlantik Barat"}]'::jsonb,
            23,
            'Sastra Senegal, sastra Serer-Sine, sastra Wolof, sastra Fula masuk ke kelas ini.
Tambahkan pada nomor dasar 896.32 notasi dari Tabel 3 .
Contoh: puisi Atlantik Barat 896.321, drama Atlantik Barat 896.322, fiksi Atlantik Barat 896.323, esai Atlantik Barat 896.324, pidato
Atlantik Barat 896.325, surat-surat Atlantik Barat 896.326, humor dan satire Atlantik Barat 896.327, aneka ragam karya tulis Atlantik
Barat 896.328.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Atlantik Barat; kelaskan di nomor 496.32.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.33',
            'Sastra Kwa',
            NULL,
            '896.33 Sastra Kwa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Igboid, Defoid, Edoid, Idomoid, Nupoid, Akpes, Oko, Ukaan, Kru, Ibo, Yoruba, Ewe, Ga, Akan, Fante, Twi masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.33 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kwa 896.331, drama Kwa 896.332, fiksi Kwa 896.333, esai Kwa 896.334, pidato Kwa 896.335, surat-surat Kwa 896.336,"},{"type":"note","text":"humor dan satire Kwa 896.337, aneka ragam karya tulis Kwa 896.338."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kwa; kelaskan di nomor 496.33."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":23,"raw_title":"896.33 Sastra Kwa"},{"file":"Kelas 899.221.pdf","page":23,"raw_title":"896.33 Sastra Kwa"}]'::jsonb,
            23,
            'Sastra Igboid, Defoid, Edoid, Idomoid, Nupoid, Akpes, Oko, Ukaan, Kru, Ibo, Yoruba, Ewe, Ga, Akan, Fante, Twi masuk ke kelas ini.
Tambahkan pada nomor dasar 896.33 notasi dari Tabel 3 .
Contoh: puisi Kwa 896.331, drama Kwa 896.332, fiksi Kwa 896.333, esai Kwa 896.334, pidato Kwa 896.335, surat-surat Kwa 896.336,
humor dan satire Kwa 896.337, aneka ragam karya tulis Kwa 896.338.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kwa; kelaskan di nomor 496.33.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.34',
            'Sastra Mande',
            NULL,
            '896.34 Sastra Mande',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Manding-Mokole, Mandekan, Bambara, Mende-Bandi masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.34 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Mande 896.341, drama Mande 896.342, fiksi Mande 896.343, esai Mande 896.344, pidato Mande 896.345, surat-surat"},{"type":"note","text":"Mande 896.346, humor dan satire Mande 896.347, aneka ragam karya tulis Mande 896.348."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mande; kelaskan di nomor 496.34."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":24,"raw_title":"896.34 Sastra Mande"},{"file":"Kelas 899.221.pdf","page":24,"raw_title":"896.34 Sastra Mande"}]'::jsonb,
            24,
            'Sastra Manding-Mokole, Mandekan, Bambara, Mende-Bandi masuk ke kelas ini.
Tambahkan pada nomor dasar 896.34 notasi dari Tabel 3 .
Contoh: puisi Mande 896.341, drama Mande 896.342, fiksi Mande 896.343, esai Mande 896.344, pidato Mande 896.345, surat-surat
Mande 896.346, humor dan satire Mande 896.347, aneka ragam karya tulis Mande 896.348.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mande; kelaskan di nomor 496.34.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.35',
            'Sastra Gur',
            NULL,
            '896.35 Sastra Gur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Voltaic, Dagomba, More, Senufo masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.35 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Gur 896.351, drama Gur 896.352, fiksi Gur 896.353, esai Gur 896.354, pidato Gur 896.355, surat-surat Gur 896.356,"},{"type":"note","text":"humor dan satire Gur 896.357, aneka ragam karya tulis Gur 896.358."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Gur; kelaskan di nomor 496.35."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":24,"raw_title":"896.35 Sastra Gur"},{"file":"Kelas 899.221.pdf","page":24,"raw_title":"896.35 Sastra Gur"}]'::jsonb,
            24,
            'Sastra Voltaic, Dagomba, More, Senufo masuk ke kelas ini.
Tambahkan pada nomor dasar 896.35 notasi dari Tabel 3 .
Contoh: puisi Gur 896.351, drama Gur 896.352, fiksi Gur 896.353, esai Gur 896.354, pidato Gur 896.355, surat-surat Gur 896.356,
humor dan satire Gur 896.357, aneka ragam karya tulis Gur 896.358.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Gur; kelaskan di nomor 496.35.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.36',
            'Sastra Benue-Kongo dan Adamawa-Ubangi',
            NULL,
            '896.36 Sastra Benue-Kongo dan Adamawa-Ubangi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Bamileke, Bantoid, Mbam, Gbaya, Zande, Sango, Ibibio, Etik masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.36 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Benue-Kongo dan Adamawa-Ubangi 896.361, drama Benue-Kongo dan Adamawa-Ubangi 896.362, fiksi Benue-Kongo"},{"type":"note","text":"dan Adamawa-Ubangi 896.363, esai Benue-Kongo dan Adamawa-Ubangi 896.364, pidato Benue-Kongo dan Adamawa-Ubangi"},{"type":"note","text":"896.365, surat-surat Benue-Kongo dan Adamawa-Ubangi 896.366, humor dan satire Benue-Kongo dan Adamawa-Ubangi 896.367,"},{"type":"note","text":"aneka ragam karya tulis Benue-Kongo dan Adamawa-Ubangi 896.368."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Benue-Kongo dan Adamawa-Ubangi; kelaskan di nomor"},{"type":"note","text":"496.36."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":24,"raw_title":"896.36 Sastra Benue-Kongo dan Adamawa-Ubangi"},{"file":"Kelas 899.221.pdf","page":24,"raw_title":"896.36 Sastra Benue-Kongo dan Adamawa-Ubangi"}]'::jsonb,
            24,
            'Sastra Bamileke, Bantoid, Mbam, Gbaya, Zande, Sango, Ibibio, Etik masuk ke kelas ini.
Tambahkan pada nomor dasar 896.36 notasi dari Tabel 3 .
Contoh: puisi Benue-Kongo dan Adamawa-Ubangi 896.361, drama Benue-Kongo dan Adamawa-Ubangi 896.362, fiksi Benue-Kongo
dan Adamawa-Ubangi 896.363, esai Benue-Kongo dan Adamawa-Ubangi 896.364, pidato Benue-Kongo dan Adamawa-Ubangi
896.365, surat-surat Benue-Kongo dan Adamawa-Ubangi 896.366, humor dan satire Benue-Kongo dan Adamawa-Ubangi 896.367,
aneka ragam karya tulis Benue-Kongo dan Adamawa-Ubangi 896.368.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Benue-Kongo dan Adamawa-Ubangi; kelaskan di nomor
496.36.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.39',
            'Sastra Bantu',
            NULL,
            '896.39 Sastra Bantu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Bemba, Chewa, Swahili, Kongo, Mbundu, Rwanda, Rundi, Kikuyu, Ganda, Duala, Zulu, Liganda, Shona, Venda, Sotho, Tswana,"},{"type":"note","text":"Tsonga, Xhosa, Swazi, Ndebele masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 896.39 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bantu 896.391, drama Bantu 896.392, fiksi Bantu 896.393, esai Bantu 896.394, pidato Bantu 896.395, surat-surat Bantu"},{"type":"note","text":"896.396, humor dan satire Bantu 896.397, aneka ragam karya tulis Bantu 896.398."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Bantu; kelaskan di nomor 496.39."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":24,"raw_title":"896.39 Sastra Bantu"},{"file":"Kelas 899.221.pdf","page":24,"raw_title":"896.39 Sastra Bantu"}]'::jsonb,
            24,
            'Sastra Bemba, Chewa, Swahili, Kongo, Mbundu, Rwanda, Rundi, Kikuyu, Ganda, Duala, Zulu, Liganda, Shona, Venda, Sotho, Tswana,
Tsonga, Xhosa, Swazi, Ndebele masuk ke kelas ini.
Tambahkan pada nomor dasar 896.39 notasi dari Tabel 3 .
Contoh: puisi Bantu 896.391, drama Bantu 896.392, fiksi Bantu 896.393, esai Bantu 896.394, pidato Bantu 896.395, surat-surat Bantu
896.396, humor dan satire Bantu 896.397, aneka ragam karya tulis Bantu 896.398.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Bantu; kelaskan di nomor 496.39.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.2216'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.2216',
            'dan apabila nomor 816 digunakan untuk surat-surat Indonesia maka kelaskan surat-surat Amerika di nomor 826 bersama',
            NULL,
            '899.2216 dan apabila nomor 816 digunakan untuk surat-surat Indonesia maka kelaskan surat-surat Amerika di nomor 826 bersama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"surat-surat Inggris."},{"type":"note","text":"Kumpulan surat-surat Indonesia masuk ke kelas ini."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2216 untuk surat-surat Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":4,"raw_title":"899.2216 dan apabila nomor 816 digunakan untuk surat-surat Indonesia maka kelaskan surat-surat Amerika di nomor 826 bersama"}]'::jsonb,
            4,
            'surat-surat Inggris.
Kumpulan surat-surat Indonesia masuk ke kelas ini.
Lebih direkomendasikan menggunakan 899.2216 untuk surat-surat Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.2217'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.2217',
            'dan apabila nomor 817 digunakan untuk humor dan satire Indonesia maka kelaskan humor dan satire Amerika di nomor 827',
            NULL,
            '899.2217 dan apabila nomor 817 digunakan untuk humor dan satire Indonesia maka kelaskan humor dan satire Amerika di nomor 827',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"bersama humor dan satire Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2217 untuk humor dan satire Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":4,"raw_title":"899.2217 dan apabila nomor 817 digunakan untuk humor dan satire Indonesia maka kelaskan humor dan satire Amerika di nomor 827"}]'::jsonb,
            4,
            'bersama humor dan satire Inggris.
Lebih direkomendasikan menggunakan 899.2217 untuk humor dan satire Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '899.22109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '899.22109',
            'dan apabila nomor 810.9 digunakan untuk sejarah sastra Indonesia maka kelaskan sejarah sastra Amerika berbahasa',
            NULL,
            '899.22109 dan apabila nomor 810.9 digunakan untuk sejarah sastra Indonesia maka kelaskan sejarah sastra Amerika berbahasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '899.221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Inggris di nomor 820.9 bersama sejarah sastra Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.22109 untuk sejarah sastra Indonesia."},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":3,"raw_title":"899.22109 dan apabila nomor 810.9 digunakan untuk sejarah sastra Indonesia maka kelaskan sejarah sastra Amerika berbahasa"}]'::jsonb,
            3,
            'Inggris di nomor 820.9 bersama sejarah sastra Inggris.
Lebih direkomendasikan menggunakan 899.22109 untuk sejarah sastra Indonesia.
Bentuk Khusus dari Kesusastraan Amerika Berbahasa Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '896.3989'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '896.3989',
            'Sastra Afrika Selatan',
            NULL,
            '896.3989 Sastra Afrika Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '896.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 896.3989 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Afrika Selatan 896.39891, drama Afrika Selatan 896.39892, fiksi Afrika Selatan 896.39893, esai Afrika Selatan 896.39894,"},{"type":"note","text":"pidato Afrika Selatan 896.39895, surat-surat Afrika Selatan 896.39896, humor dan satire Afrika Selatan 896.39897, aneka ragam karya"},{"type":"note","text":"tulis Afrika Selatan 896.39898."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra Afrika Selatan berbahasa Inggris; kelaskan di nomor 828.9936 atau nomor opsional SA820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afrika Selatan; kelaskan di nomor 496.3989."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":25,"raw_title":"896.3989 Sastra Afrika Selatan"},{"file":"Kelas 899.221.pdf","page":25,"raw_title":"896.3989 Sastra Afrika Selatan"}]'::jsonb,
            25,
            'Tambahkan pada nomor dasar 896.3989 notasi dari Tabel 3 .
Contoh: puisi Afrika Selatan 896.39891, drama Afrika Selatan 896.39892, fiksi Afrika Selatan 896.39893, esai Afrika Selatan 896.39894,
pidato Afrika Selatan 896.39895, surat-surat Afrika Selatan 896.39896, humor dan satire Afrika Selatan 896.39897, aneka ragam karya
tulis Afrika Selatan 896.39898.
Jangan digunakan untuk sastra Afrika Selatan berbahasa Inggris; kelaskan di nomor 828.9936 atau nomor opsional SA820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afrika Selatan; kelaskan di nomor 496.3989.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 895–899 (Kesusastraan Asia Timur, Afrika & Indonesia 899.221) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
