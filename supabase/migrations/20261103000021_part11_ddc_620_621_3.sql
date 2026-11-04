-- ====================================================================
-- Maktabah Elektronik — DDC 620–621.3 (Rekayasa Umum & Teknik Tenaga Listrik) (Bagian 11 dari 24)
-- Total Entri: 154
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620',
            'Teknik dan Ilmu yang Berkaitan',
            NULL,
            '620 Teknik dan Ilmu yang Berkaitan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620 Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.001',
            'Filsafat dan Teori Teknik',
            NULL,
            '620.001 Filsafat dan Teori Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.001 Filsafat dan Teori Teknik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.1',
            'Mekanika Teknik',
            NULL,
            '620.1 Mekanika Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mekanika terapan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.1 Mekanika Teknik"}]'::jsonb,
            2,
            'mekanika terapan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.001 - 620.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.001 - 620.009',
            'Subdivisi Standar dari Teknik ( Tabel 1 )',
            NULL,
            '620.001 - 620.009 Subdivisi Standar dari Teknik ( Tabel 1 )',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.001 - 620.009 Subdivisi Standar dari Teknik ( Tabel 1 )"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.2',
            'Suara, Bunyi dan Getaran yang Berkaitan',
            NULL,
            '620.2 Suara, Bunyi dan Getaran yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik akustikal masuk ke kelas ini Akustikal: ilmu tentang bunyi"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.2 Suara, Bunyi dan Getaran yang Berkaitan"}]'::jsonb,
            5,
            'teknik akustikal masuk ke kelas ini Akustikal: ilmu tentang bunyi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.003',
            'Kamus Teknik, Ensiklopedia Teknik, Konkordans Teknik',
            NULL,
            '620.003 Kamus Teknik, Ensiklopedia Teknik, Konkordans Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.003 Kamus Teknik, Ensiklopedia Teknik, Konkordans Teknik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.3',
            'Getaran Mekanis, Teknik Getaran Mekanis',
            NULL,
            '620.3 Getaran Mekanis, Teknik Getaran Mekanis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang getaran masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.3 Getaran Mekanis, Teknik Getaran Mekanis"}]'::jsonb,
            5,
            'karya komprehensif tentang getaran masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.004'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.004',
            'Topik-topik Khusus tentang Teknik',
            NULL,
            '620.004 Topik-topik Khusus tentang Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.004 Topik-topik Khusus tentang Teknik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.005',
            'Terbitan Berseri Teknik, Terbitan Berkala Teknik',
            NULL,
            '620.005 Terbitan Berseri Teknik, Terbitan Berkala Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"majalah teknik, jurnal teknik, buletin teknik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.005 Terbitan Berseri Teknik, Terbitan Berkala Teknik"}]'::jsonb,
            2,
            'majalah teknik, jurnal teknik, buletin teknik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.5',
            'Nanoteknologi, Teknologi Nano',
            NULL,
            '620.5 Nanoteknologi, Teknologi Nano',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Nanoteknologi: teknologi yang memanipulasi zat atau materi menjadi seukuran atom atau molekul"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.5 Nanoteknologi, Teknologi Nano"}]'::jsonb,
            6,
            'Nanoteknologi: teknologi yang memanipulasi zat atau materi menjadi seukuran atom atau molekul'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.006'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.006',
            'Organisasi dan Manajemen Teknik',
            NULL,
            '620.006 Organisasi dan Manajemen Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.006 Organisasi dan Manajemen Teknik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.007',
            'Pendidikan Teknik, Pelatihan Teknik',
            NULL,
            '620.007 Pendidikan Teknik, Pelatihan Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.007 Pendidikan Teknik, Pelatihan Teknik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.8',
            'Teknik yang Berhubungan dengan Faktor Manusia',
            NULL,
            '620.8 Teknik yang Berhubungan dengan Faktor Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.8 Teknik yang Berhubungan dengan Faktor Manusia"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.009',
            'Sejarah Teknik, Lokasi Geografis Tertentu Teknik',
            NULL,
            '620.009 Sejarah Teknik, Lokasi Geografis Tertentu Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan"},{"type":"example","text":"Contoh: teknik di Indonesia 620.009598, sejarah teknik di Indonesia 620.009598"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.009 Sejarah Teknik, Lokasi Geografis Tertentu Teknik"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan
Contoh: teknik di Indonesia 620.009598, sejarah teknik di Indonesia 620.009598'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0021',
            'Statistik Teknik',
            NULL,
            '620.0021 Statistik Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.0021 Statistik Teknik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0025',
            'Direktori Teknik',
            NULL,
            '620.0025 Direktori Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.0025 Direktori Teknik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.41',
            'Teknik untuk Jenis Lingkungan Khusus',
            NULL,
            '620.41 Teknik untuk Jenis Lingkungan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.41 Teknik untuk Jenis Lingkungan Khusus"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.43',
            'Teknologi Partikel Halus',
            NULL,
            '620.43 Teknologi Partikel Halus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"debu, teknologi bubuk/powder masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.43 Teknologi Partikel Halus"}]'::jsonb,
            6,
            'debu, teknologi bubuk/powder masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.44',
            'Teknik Permukaan',
            NULL,
            '620.44 Teknik Permukaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.44 Teknik Permukaan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.46',
            'Pengendali Jarak Jauh',
            NULL,
            '620.46 Pengendali Jarak Jauh',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.46 Pengendali Jarak Jauh"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.00285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.00285',
            'Pengolahan dan Analisis Data Teknik',
            NULL,
            '620.00285 Pengolahan dan Analisis Data Teknik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"proses komputerisasi teknik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.00285 Pengolahan dan Analisis Data Teknik"}]'::jsonb,
            1,
            'proses komputerisasi teknik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.411 - 620.417'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.411 - 620.417',
            'Teknik di Lingkungan Tertentu',
            NULL,
            '620.411 - 620.417 Teknik di Lingkungan Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 620.41 dengan mengikuti angka 1 notasi 11 - 17 dari Tabel 2"},{"type":"example","text":"Contoh: teknik di daerah laut 620.4162 (bukan 620.41162)"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.411 - 620.417 Teknik di Lingkungan Tertentu"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 620.41 dengan mengikuti angka 1 notasi 11 - 17 dari Tabel 2
Contoh: teknik di daerah laut 620.4162 (bukan 620.41162)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.1001 - 620.1009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.1001 - 620.1009',
            'Subdivisi Standar dari Mekanika Teknik ( Tabel 1 )',
            NULL,
            '620.1001 - 620.1009 Subdivisi Standar dari Mekanika Teknik ( Tabel 1 )',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.1001 - 620.1009 Subdivisi Standar dari Mekanika Teknik ( Tabel 1 )"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621',
            'Fisika Terapan',
            NULL,
            '621 Fisika Terapan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik mekanika masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"621 Fisika Terapan"}]'::jsonb,
            6,
            'teknik mekanika masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.11',
            'Material Teknik, Bahan Teknik',
            NULL,
            '620.11 Material Teknik, Bahan Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang material dan bahan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.11 Material Teknik, Bahan Teknik"}]'::jsonb,
            3,
            'karya komprehensif tentang material dan bahan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.12',
            'Kayu',
            NULL,
            '620.12 Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.12 Kayu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.13',
            'Material Pertukangan',
            NULL,
            '620.13 Material Pertukangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"bahan-bahan bangunan, batu kali, semen, bahan perekat, abu masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.13 Material Pertukangan"}]'::jsonb,
            4,
            'bahan-bahan bangunan, batu kali, semen, bahan perekat, abu masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.14',
            'Keramik dan Material Sejenisnya',
            NULL,
            '620.14 Keramik dan Material Sejenisnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"batu bata, terra-cotta, ubin, batako, fiber glass, enamel, porselen masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.14 Keramik dan Material Sejenisnya"}]'::jsonb,
            4,
            'batu bata, terra-cotta, ubin, batako, fiber glass, enamel, porselen masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.16',
            'Material Logam',
            NULL,
            '620.16 Material Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alloy/logam campuran masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.16 Material Logam"}]'::jsonb,
            4,
            'alloy/logam campuran masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.17',
            'Material Besi dan Baja',
            NULL,
            '620.17 Material Besi dan Baja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.17 Material Besi dan Baja"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.18',
            'Material Logam Bukan Besi',
            NULL,
            '620.18 Material Logam Bukan Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.18 Material Logam Bukan Besi"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.19',
            'Material Teknik Lainnya',
            NULL,
            '620.19 Material Teknik Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"tanah, pasir, polymer, plastik, kertas, tali, tekstil masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.19 Material Teknik Lainnya"}]'::jsonb,
            4,
            'tanah, pasir, polymer, plastik, kertas, tali, tekstil masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.21',
            'Pantulan dan Pembiasan Bunyi',
            NULL,
            '620.21 Pantulan dan Pembiasan Bunyi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.21 Pantulan dan Pembiasan Bunyi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.23',
            'Suara Bising, Kebisingan dan Tindakan Pencegahannya',
            NULL,
            '620.23 Suara Bising, Kebisingan dan Tindakan Pencegahannya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.23 Suara Bising, Kebisingan dan Tindakan Pencegahannya"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.25',
            'Ilmu Bunyi di Lingkungan Fisik Tertentu',
            NULL,
            '620.25 Ilmu Bunyi di Lingkungan Fisik Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"bunyi di bawah air masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.25 Ilmu Bunyi di Lingkungan Fisik Tertentu"}]'::jsonb,
            5,
            'bunyi di bawah air masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.28',
            'Subsonik dan Ultrasonik Terapan',
            NULL,
            '620.28 Subsonik dan Ultrasonik Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk senjata ultrasonik; kelaskan di nomor 623.445"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.28 Subsonik dan Ultrasonik Terapan"}]'::jsonb,
            5,
            'Jangan digunakan untuk senjata ultrasonik; kelaskan di nomor 623.445'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.31',
            'Pembangkit dan Penyebaran Getaran Mekanis',
            NULL,
            '620.31 Pembangkit dan Penyebaran Getaran Mekanis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.31 Pembangkit dan Penyebaran Getaran Mekanis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.37',
            'Pengaruh Getaran Mekanis dan Tindakan Pencegahannya',
            NULL,
            '620.37 Pengaruh Getaran Mekanis dan Tindakan Pencegahannya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.37 Pengaruh Getaran Mekanis dan Tindakan Pencegahannya"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0042',
            'Desain Teknik',
            NULL,
            '620.0042 Desain Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.0042 Desain Teknik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0044',
            'Teknik Pengujian dan Pengukuran',
            NULL,
            '620.0044 Teknik Pengujian dan Pengukuran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"inspeksi dan simulasi teknik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.0044 Teknik Pengujian dan Pengukuran"}]'::jsonb,
            1,
            'inspeksi dan simulasi teknik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0045'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0045',
            'Kualitas Teknik',
            NULL,
            '620.0045 Kualitas Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"reabilitas/keandalan teknik, durabilitas/daya tahan teknik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":1,"raw_title":"620.0045 Kualitas Teknik"}]'::jsonb,
            1,
            'reabilitas/keandalan teknik, durabilitas/daya tahan teknik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0046',
            'Perawatan dan Pemeliharaan Teknik, Perbaikan dan Reparasi Teknik',
            NULL,
            '620.0046 Perawatan dan Pemeliharaan Teknik, Perbaikan dan Reparasi Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya interdisipliner tentang perawatan dan pemeliharaan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.0046 Perawatan dan Pemeliharaan Teknik, Perbaikan dan Reparasi Teknik"}]'::jsonb,
            2,
            'karya interdisipliner tentang perawatan dan pemeliharaan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0072',
            'Riset Penelitian Teknik',
            NULL,
            '620.0072 Riset Penelitian Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"eksperimen teknik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.0072 Riset Penelitian Teknik"}]'::jsonb,
            2,
            'eksperimen teknik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.82',
            'Desain Antropometri, Ergonomika',
            NULL,
            '620.82 Desain Antropometri, Ergonomika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Ergonomika: studi tentang penerapan ilmu biologi pada hubungan antara pekerja dengan lingkungan biomimetika masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.82 Desain Antropometri, Ergonomika"}]'::jsonb,
            6,
            'Ergonomika: studi tentang penerapan ilmu biologi pada hubungan antara pekerja dengan lingkungan biomimetika masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.86',
            'Teknik dan Mesin yang Aman',
            NULL,
            '620.86 Teknik dan Mesin yang Aman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Fisika Terapan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"620.86 Teknik dan Mesin yang Aman"}]'::jsonb,
            6,
            'Fisika Terapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.0092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.0092',
            'Insinyur, Ahli Teknik, Ahli Teknologi, Teknokrat',
            NULL,
            '620.0092 Insinyur, Ahli Teknik, Ahli Teknologi, Teknokrat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.009' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Nomor opsional: 926.2 untuk biografi ahli teknik insinyur masuk ke kelas ini"},{"type":"note","text":"Mekanika Teknik dan Material Teknik"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":2,"raw_title":"620.0092 Insinyur, Ahli Teknik, Ahli Teknologi, Teknokrat"}]'::jsonb,
            2,
            'Nomor opsional: 926.2 untuk biografi ahli teknik insinyur masuk ke kelas ini
Mekanika Teknik dan Material Teknik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.103',
            'Statika Terapan',
            NULL,
            '620.103 Statika Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.103 Statika Terapan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.104',
            'Dinamika Terapan',
            NULL,
            '620.104 Dinamika Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.104 Dinamika Terapan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.105',
            'Mekanika Solid Terapan, Mekanika Benda Padat Terapan',
            NULL,
            '620.105 Mekanika Solid Terapan, Mekanika Benda Padat Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.105 Mekanika Solid Terapan, Mekanika Benda Padat Terapan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.106'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.106',
            'Mekanika Fluida Terapan, Mekanika Zat Cair Terapan',
            NULL,
            '620.106 Mekanika Fluida Terapan, Mekanika Zat Cair Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang teknologi tenaga air, hidromekanik terapan, kavitasi, tekanan air, aliran air masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.106 Mekanika Fluida Terapan, Mekanika Zat Cair Terapan"}]'::jsonb,
            3,
            'karya komprehensif tentang teknologi tenaga air, hidromekanik terapan, kavitasi, tekanan air, aliran air masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.107'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.107',
            'Mekanika Gas Terapan',
            NULL,
            '620.107 Mekanika Gas Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"aeromekanik terapan, aeromekanika terapan masuk ke kelas ini"},{"type":"note","text":"Material Teknik, Bahan Teknik"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.107 Mekanika Gas Terapan"}]'::jsonb,
            3,
            'aeromekanik terapan, aeromekanika terapan masuk ke kelas ini
Material Teknik, Bahan Teknik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.419'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.419',
            'Teknik di Dunia Extraterrestrial',
            NULL,
            '620.419 Teknik di Dunia Extraterrestrial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":5,"raw_title":"620.419 Teknik di Dunia Extraterrestrial"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.1003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.1003',
            'Kamus Mekanika Teknik, Ensiklopedia Mekanika Teknik, Konkordans Mekanika Teknik',
            NULL,
            '620.1003 Kamus Mekanika Teknik, Ensiklopedia Mekanika Teknik, Konkordans Mekanika Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.1003 Kamus Mekanika Teknik, Ensiklopedia Mekanika Teknik, Konkordans Mekanika Teknik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.1005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.1005',
            'Terbitan Berseri Mekanika Teknik, Terbitan Berkala Mekanika Teknik',
            NULL,
            '620.1005 Terbitan Berseri Mekanika Teknik, Terbitan Berkala Mekanika Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"majalah mekanika teknik, jurnal mekanika teknik, buletin mekanika teknik masuk ke kelas ini"},{"type":"note","text":"Statika dan Dinamika Terapan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.1005 Terbitan Berseri Mekanika Teknik, Terbitan Berkala Mekanika Teknik"}]'::jsonb,
            3,
            'majalah mekanika teknik, jurnal mekanika teknik, buletin mekanika teknik masuk ke kelas ini
Statika dan Dinamika Terapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.1',
            'Teknik Uap',
            NULL,
            '621.1 Teknik Uap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang teknologi tenaga fluida, teknologi tenaga zat cair masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.1 Teknik Uap"}]'::jsonb,
            7,
            'karya komprehensif tentang teknologi tenaga fluida, teknologi tenaga zat cair masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3',
            'Teknik Kelistrikan, Teknik Listrik',
            NULL,
            '621.3 Teknik Kelistrikan, Teknik Listrik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.3 Teknik Kelistrikan, Teknik Listrik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.21',
            'Kincir Air',
            NULL,
            '621.21 Kincir Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.21 Kincir Air"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.24',
            'Turbin Air',
            NULL,
            '621.24 Turbin Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk mesin turbin; kelaskan di nomor 621.406"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.24 Turbin Air"}]'::jsonb,
            7,
            'Jangan digunakan untuk mesin turbin; kelaskan di nomor 621.406'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.25',
            'Pompa Air dan Akumulator',
            NULL,
            '621.25 Pompa Air dan Akumulator',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.25 Pompa Air dan Akumulator"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.26',
            'Transmisi Hidraulik',
            NULL,
            '621.26 Transmisi Hidraulik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Kelistrikan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.26 Transmisi Hidraulik"}]'::jsonb,
            7,
            'Teknik Kelistrikan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.042',
            'Teknik Energi',
            NULL,
            '621.042 Teknik Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik energi alternatif, teknik sumber energi yang dapat diperbaharui masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknologi hemat energi"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"621.042 Teknik Energi"}]'::jsonb,
            6,
            'teknik energi alternatif, teknik sumber energi yang dapat diperbaharui masuk ke kelas ini
Begitu juga teknologi hemat energi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.044',
            'Teknik Plasma',
            NULL,
            '621.044 Teknik Plasma',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Tenaga Fluida, Teknologi Tenaga Zat Cair"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":6,"raw_title":"621.044 Teknik Plasma"}]'::jsonb,
            6,
            'Teknologi Tenaga Fluida, Teknologi Tenaga Zat Cair'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.204',
            'Tenaga Air',
            NULL,
            '621.204 Tenaga Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.204 Tenaga Air"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.301 - 621.309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.301 - 621.309',
            'Subdivisi Standar dari Teknik Kelistrikan ( Tabel 1 )',
            NULL,
            '621.301 - 621.309 Subdivisi Standar dari Teknik Kelistrikan ( Tabel 1 )',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.301 - 621.309 Subdivisi Standar dari Teknik Kelistrikan ( Tabel 1 )"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.112',
            'Sifat-sifat Material dan Pengujian Nondestruktif',
            NULL,
            '620.112 Sifat-sifat Material dan Pengujian Nondestruktif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"ketahanan bahan terhadap tekanan suhu, ketahanan terhadap korosi/karat, ketahanan terhadap tekanan materi seperti kompresi, torsi,"},{"type":"note","text":"maupun vibrasi/getaran, ketahanan terhadap radiasi dan fraktur masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":3,"raw_title":"620.112 Sifat-sifat Material dan Pengujian Nondestruktif"}]'::jsonb,
            3,
            'ketahanan bahan terhadap tekanan suhu, ketahanan terhadap korosi/karat, ketahanan terhadap tekanan materi seperti kompresi, torsi,
maupun vibrasi/getaran, ketahanan terhadap radiasi dan fraktur masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.115',
            'Bahan Nano Terstruktur',
            NULL,
            '620.115 Bahan Nano Terstruktur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi nano; kelaskan di nomor 620.5"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.115 Bahan Nano Terstruktur"}]'::jsonb,
            4,
            'Jangan digunakan untuk teknologi nano; kelaskan di nomor 620.5'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.116',
            'Material yang Berpori-pori',
            NULL,
            '620.116 Material yang Berpori-pori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.116 Material yang Berpori-pori"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.117',
            'Material Organik',
            NULL,
            '620.117 Material Organik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.117 Material Organik"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '620.118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '620.118',
            'Material Komposit',
            NULL,
            '620.118 Material Komposit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":4,"raw_title":"620.118 Material Komposit"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.18',
            'Pembangkit Uap dan Pemancar Uap',
            NULL,
            '621.18 Pembangkit Uap dan Pemancar Uap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.18 Pembangkit Uap dan Pemancar Uap"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.31',
            'Transmisi Tenaga Listrik, Teknik Arus Bolak-Balik',
            NULL,
            '621.31 Transmisi Tenaga Listrik, Teknik Arus Bolak-Balik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penyebaran tenaga listrik, daya listrik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.31 Transmisi Tenaga Listrik, Teknik Arus Bolak-Balik"}]'::jsonb,
            8,
            'penyebaran tenaga listrik, daya listrik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.32',
            'Teknik Iluminasi, Penerangan',
            NULL,
            '621.32 Teknik Iluminasi, Penerangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik penerangan listrik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.32 Teknik Iluminasi, Penerangan"}]'::jsonb,
            9,
            'teknik penerangan listrik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.33',
            'Transmisi Tenaga Listrik untuk Kereta Api',
            NULL,
            '621.33 Transmisi Tenaga Listrik untuk Kereta Api',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik kereta api; kelaskan di nomor 625.2"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.33 Transmisi Tenaga Listrik untuk Kereta Api"}]'::jsonb,
            10,
            'Jangan digunakan untuk teknik kereta api; kelaskan di nomor 625.2'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.34',
            'Teknik Magnetik, Elektromagnet',
            NULL,
            '621.34 Teknik Magnetik, Elektromagnet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"magnet buatan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.34 Teknik Magnetik, Elektromagnet"}]'::jsonb,
            10,
            'magnet buatan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.35',
            'Superconductortivitas, Superkonduktor',
            NULL,
            '621.35 Superconductortivitas, Superkonduktor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Optik, Teknologi Optik Terapan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.35 Superconductortivitas, Superkonduktor"}]'::jsonb,
            10,
            'Teknik Optik, Teknologi Optik Terapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.36',
            'Teknik Optik, Teknologi Optik Terapan',
            NULL,
            '621.36 Teknik Optik, Teknologi Optik Terapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.36 Teknik Optik, Teknologi Optik Terapan"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.37',
            'Pengujian dan Pengukuran Listrik',
            NULL,
            '621.37 Pengujian dan Pengukuran Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"instrumen listrik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.37 Pengujian dan Pengukuran Listrik"}]'::jsonb,
            11,
            'instrumen listrik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38',
            'Teknik Elektronika dan Teknik Komunikasi',
            NULL,
            '621.38 Teknik Elektronika dan Teknik Komunikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik elektronika saja; kelaskan di nomor 621.381"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik komunikasi saja; kelaskan di nomor 621.382"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.38 Teknik Elektronika dan Teknik Komunikasi"}]'::jsonb,
            12,
            'Jangan digunakan untuk teknik elektronika saja; kelaskan di nomor 621.381
Jangan digunakan untuk teknik komunikasi saja; kelaskan di nomor 621.382'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.39',
            'Teknik Komputer',
            NULL,
            '621.39 Teknik Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik elektronik komputer digital masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknik digital, teknologi digital"},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu komputer dan informatika; kelaskan di 004 - 006"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik audio digital; kelaskan di nomor 621.3893"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik otomatisasi yang dikontrol komputer; kelaskan di nomor 629.89"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni komputer dan seni digital; kelaskan di nomor 776"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":16,"raw_title":"621.39 Teknik Komputer"}]'::jsonb,
            16,
            'teknik elektronik komputer digital masuk ke kelas ini
Begitu juga teknik digital, teknologi digital
Jangan digunakan untuk ilmu komputer dan informatika; kelaskan di 004 - 006
Jangan digunakan untuk teknik audio digital; kelaskan di nomor 621.3893
Jangan digunakan untuk teknik otomatisasi yang dikontrol komputer; kelaskan di nomor 629.89
Jangan digunakan untuk seni komputer dan seni digital; kelaskan di nomor 776'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.165'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.165',
            'Turbin Uap',
            NULL,
            '621.165 Turbin Uap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk mesin turbin; kelaskan di nomor 621.406"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":7,"raw_title":"621.165 Turbin Uap"}]'::jsonb,
            7,
            'Jangan digunakan untuk mesin turbin; kelaskan di nomor 621.406'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.303',
            'Kamus Fisika Teknik Kelistrikan, Ensiklopedia Teknik Kelistrikan, Konkordans Teknik Kelistrikan, Kamus Fisika Teknik',
            NULL,
            '621.303 Kamus Fisika Teknik Kelistrikan, Ensiklopedia Teknik Kelistrikan, Konkordans Teknik Kelistrikan, Kamus Fisika Teknik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Listrik, Ensiklopedia Teknik Listrik, Konkordans Teknik Listrik"},{"type":"note","text":"Alat Penggerak Utama dan Teknik Panas"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.303 Kamus Fisika Teknik Kelistrikan, Ensiklopedia Teknik Kelistrikan, Konkordans Teknik Kelistrikan, Kamus Fisika Teknik"},{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.303 Kamus Alat Penggerak Utama dan Teknik Panas, Ensiklopedia Alat Penggerak Utama dan Teknik Panas, Konkordans"}]'::jsonb,
            8,
            'Listrik, Ensiklopedia Teknik Listrik, Konkordans Teknik Listrik
Alat Penggerak Utama dan Teknik Panas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.305',
            'Terbitan Berseri Teknik Kelistrikan, Terbitan Berkala Teknik Kelistrikan, Terbitan Berseri Teknik Listrik, Terbitan',
            NULL,
            '621.305 Terbitan Berseri Teknik Kelistrikan, Terbitan Berkala Teknik Kelistrikan, Terbitan Berseri Teknik Listrik, Terbitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Berkala Teknik Listrik"},{"type":"note","text":"majalah teknik kelistrikan, jurnal teknik kelistrikan, buletin teknik kelistrikan masuk ke kelas ini majalah teknik listrik, jurnal teknik listrik,"},{"type":"note","text":"buletin teknik listrik masuk ke kelas ini"},{"type":"note","text":"Tenaga Listrik"},{"type":"note","text":"majalah alat penggerak utama dan teknik panas, jurnal alat penggerak utama dan teknik panas, buletin alat penggerak utama dan"},{"type":"note","text":"teknik panas masuk ke kelas ini"},{"type":"note","text":"Teknik Panas"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.305 Terbitan Berseri Teknik Kelistrikan, Terbitan Berkala Teknik Kelistrikan, Terbitan Berseri Teknik Listrik, Terbitan"},{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.305 Terbitan Berseri Alat Penggerak Utama dan Teknik Panas, Terbitan Berkala Alat Penggerak Utama dan Teknik Panas"}]'::jsonb,
            8,
            'Berkala Teknik Listrik
majalah teknik kelistrikan, jurnal teknik kelistrikan, buletin teknik kelistrikan masuk ke kelas ini majalah teknik listrik, jurnal teknik listrik,
buletin teknik listrik masuk ke kelas ini
Tenaga Listrik
majalah alat penggerak utama dan teknik panas, jurnal alat penggerak utama dan teknik panas, buletin alat penggerak utama dan
teknik panas masuk ke kelas ini
Teknik Panas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.312',
            'Pembangkit, Modifikasi, Penyimpanan Tenaga Listrik',
            NULL,
            '621.312 Pembangkit, Modifikasi, Penyimpanan Tenaga Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pembangkit listrik saja; kelaskan di nomor 621.3121"},{"type":"exclusion_note","text":"Jangan digunakan untuk modifikasi dan penyimpanan tenaga listrik saja; kelaskan di nomor 621.3126"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.312 Pembangkit, Modifikasi, Penyimpanan Tenaga Listrik"}]'::jsonb,
            8,
            'Jangan digunakan untuk pembangkit listrik saja; kelaskan di nomor 621.3121
Jangan digunakan untuk modifikasi dan penyimpanan tenaga listrik saja; kelaskan di nomor 621.3126'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.313',
            'Mesin Pembangkit dan Pengkonversi Listrik',
            NULL,
            '621.313 Mesin Pembangkit dan Pengkonversi Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang generator listrik masuk ke kelas ini"},{"type":"note","text":"Begitu juga rectifiers, dinamo listrik"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.313 Mesin Pembangkit dan Pengkonversi Listrik"}]'::jsonb,
            9,
            'karya komprehensif tentang generator listrik masuk ke kelas ini
Begitu juga rectifiers, dinamo listrik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.314',
            'Transformator',
            NULL,
            '621.314 Transformator',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.314 Transformator"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.315',
            'Kapasitor, Kondenser',
            NULL,
            '621.315 Kapasitor, Kondenser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.315 Kapasitor, Kondenser"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.317'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.317',
            'Alat-alat Kontrol Listrik',
            NULL,
            '621.317 Alat-alat Kontrol Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pemutus listrik/sekring, relay, perlengkapan switching, tombol pengontrol listrik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.317 Alat-alat Kontrol Listrik"}]'::jsonb,
            9,
            'pemutus listrik/sekring, relay, perlengkapan switching, tombol pengontrol listrik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.319'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.319',
            'Transmisi dan Distribusi Listrik',
            NULL,
            '621.319 Transmisi dan Distribusi Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"elektrifikasi masuk ke kelas ini"},{"type":"note","text":"Begitu juga pemadaman listrik"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.319 Transmisi dan Distribusi Listrik"}]'::jsonb,
            9,
            'elektrifikasi masuk ke kelas ini
Begitu juga pemadaman listrik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.321',
            'Prinsip-prinsip dalam Penerangan',
            NULL,
            '621.321 Prinsip-prinsip dalam Penerangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik penataan listrik, tata penerangan, tata pencahayaan, penghitungan pencahayaan masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknik fotometri"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.321 Prinsip-prinsip dalam Penerangan"}]'::jsonb,
            10,
            'teknik penataan listrik, tata penerangan, tata pencahayaan, penghitungan pencahayaan masuk ke kelas ini
Begitu juga teknik fotometri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.322',
            'Penerangan Interior',
            NULL,
            '621.322 Penerangan Interior',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik penerangan interior, teknik penerangan dalam ruangan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.322 Penerangan Interior"}]'::jsonb,
            10,
            'teknik penerangan interior, teknik penerangan dalam ruangan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.323',
            'Penerangan Non Elektrik',
            NULL,
            '621.323 Penerangan Non Elektrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penerangan dengan gas, penerangan dengan uap air masuk ke kelas ini"},{"type":"note","text":"Begitu juga lilin, lampu gas, lentera, petromaks, obor, senter"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.323 Penerangan Non Elektrik"}]'::jsonb,
            10,
            'penerangan dengan gas, penerangan dengan uap air masuk ke kelas ini
Begitu juga lilin, lampu gas, lentera, petromaks, obor, senter'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.361',
            'Teknik Spektroskopi',
            NULL,
            '621.361 Teknik Spektroskopi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.361 Teknik Spektroskopi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.362',
            'Teknologi Inframerah, Teknologi Sinar Inframerah',
            NULL,
            '621.362 Teknologi Inframerah, Teknologi Sinar Inframerah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.362 Teknologi Inframerah, Teknologi Sinar Inframerah"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.364',
            'Teknologi Ultraviolet, Teknologi Sinar Ultraviolet',
            NULL,
            '621.364 Teknologi Ultraviolet, Teknologi Sinar Ultraviolet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.364 Teknologi Ultraviolet, Teknologi Sinar Ultraviolet"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.365',
            'Teknologi Fotonik',
            NULL,
            '621.365 Teknologi Fotonik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.365 Teknologi Fotonik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.366'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.366',
            'Teknologi Laser',
            NULL,
            '621.366 Teknologi Laser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk senjata laser; kelaskan di nomor 623.445"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.366 Teknologi Laser"}]'::jsonb,
            11,
            'Jangan digunakan untuk senjata laser; kelaskan di nomor 623.445'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.367'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.367',
            'Teknologi Fotografi, Spektrografi',
            NULL,
            '621.367 Teknologi Fotografi, Spektrografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pemrosesan gambar masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.367 Teknologi Fotografi, Spektrografi"}]'::jsonb,
            11,
            'pemrosesan gambar masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.372'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.372',
            'Unit dan Standar Pengukuran Listrik',
            NULL,
            '621.372 Unit dan Standar Pengukuran Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.372 Unit dan Standar Pengukuran Listrik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.381',
            'Teknik Elektronika, Teknologi Elektronika',
            NULL,
            '621.381 Teknik Elektronika, Teknologi Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik elektro, teknologi elektro masuk ke kelas ini mikroelektronik/mikroelektronika, molekul elektronik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.381 Teknik Elektronika, Teknologi Elektronika"}]'::jsonb,
            12,
            'teknik elektro, teknologi elektro masuk ke kelas ini mikroelektronik/mikroelektronika, molekul elektronik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.382',
            'Teknik Komunikasi, Teknik Telekomunikasi',
            NULL,
            '621.382 Teknik Komunikasi, Teknik Telekomunikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"komunikasi analog, komunikasi digital, komunikasi elektronik, sistem teknik komunikasi masuk ke kelas ini karya komprehensif tentang"},{"type":"note","text":"teknik data digital dan telekomunikasi digital masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.382 Teknik Komunikasi, Teknik Telekomunikasi"}]'::jsonb,
            13,
            'komunikasi analog, komunikasi digital, komunikasi elektronik, sistem teknik komunikasi masuk ke kelas ini karya komprehensif tentang
teknik data digital dan telekomunikasi digital masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.383',
            'Teknik Telegrafi',
            NULL,
            '621.383 Teknik Telegrafi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.383 Teknik Telegrafi"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.384',
            'Teknik Radio',
            NULL,
            '621.384 Teknik Radio',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang teknik radio dan teknik televisi masuk ke kelas ini"},{"type":"note","text":"Begitu juga siaran audio digital"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik televisi; kelaskan di nomor 621.388"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.384 Teknik Radio"}]'::jsonb,
            14,
            'karya komprehensif tentang teknik radio dan teknik televisi masuk ke kelas ini
Begitu juga siaran audio digital
Jangan digunakan untuk teknik televisi; kelaskan di nomor 621.388'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.385',
            'Teknik Telefoni',
            NULL,
            '621.385 Teknik Telefoni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik sistem telepon masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.385 Teknik Telefoni"}]'::jsonb,
            15,
            'teknik sistem telepon masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.386'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.386',
            'Teknik Perlengkapan Terminal Telepon',
            NULL,
            '621.386 Teknik Perlengkapan Terminal Telepon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"dialing transmitting, receiving equipment masuk ke kelas ini"},{"type":"note","text":"Begitu juga alat perekam pesan, mesin penjawab otomatis"},{"type":"note","text":"Begitu juga telepon berbayar"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.386 Teknik Perlengkapan Terminal Telepon"}]'::jsonb,
            15,
            'dialing transmitting, receiving equipment masuk ke kelas ini
Begitu juga alat perekam pesan, mesin penjawab otomatis
Begitu juga telepon berbayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.387'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.387',
            'Pemancar Telepon, Transmisi Telepon',
            NULL,
            '621.387 Pemancar Telepon, Transmisi Telepon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.387 Pemancar Telepon, Transmisi Telepon"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.388'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.388',
            'Teknik Televisi',
            NULL,
            '621.388 Teknik Televisi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perawatan dan reparasi televisi, pemancar televisi, antena televisi, televisi hitam putih, televisi berwarna, televisi digital, televisi satelit"},{"type":"note","text":"masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.388 Teknik Televisi"}]'::jsonb,
            15,
            'perawatan dan reparasi televisi, pemancar televisi, antena televisi, televisi hitam putih, televisi berwarna, televisi digital, televisi satelit
masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.389'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.389',
            'Teknik Sekuriti, Perekam Suara dan Topik yang Berkaitan',
            NULL,
            '621.389 Teknik Sekuriti, Perekam Suara dan Topik yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sistem alarm, sistem sirine masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk sound recording saja; kelaskan di nomor 621.3893"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.389 Teknik Sekuriti, Perekam Suara dan Topik yang Berkaitan"}]'::jsonb,
            15,
            'sistem alarm, sistem sirine masuk ke kelas ini
Jangan digunakan untuk sound recording saja; kelaskan di nomor 621.3893'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.391',
            'Teknik Komputer Tipe-tipe Khusus',
            NULL,
            '621.391 Teknik Komputer Tipe-tipe Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik superkomputer, teknik mainframe komputer, teknik midrange komputer, teknik komputer mini, teknik komputer personal, teknik"},{"type":"note","text":"komputer mikro masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknik komputer analog dan komputer hibrida"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":16,"raw_title":"621.391 Teknik Komputer Tipe-tipe Khusus"}]'::jsonb,
            16,
            'teknik superkomputer, teknik mainframe komputer, teknik midrange komputer, teknik komputer mini, teknik komputer personal, teknik
komputer mikro masuk ke kelas ini
Begitu juga teknik komputer analog dan komputer hibrida'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.392',
            'Teknik Sistem Analisis dan Desain Komputer, Teknik Arsitektur Komputer',
            NULL,
            '621.392 Teknik Sistem Analisis dan Desain Komputer, Teknik Arsitektur Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik bahasa deskripsi hadrware masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":16,"raw_title":"621.392 Teknik Sistem Analisis dan Desain Komputer, Teknik Arsitektur Komputer"}]'::jsonb,
            16,
            'teknik bahasa deskripsi hadrware masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.395'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.395',
            'Sirkuitri',
            NULL,
            '621.395 Sirkuitri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"logic circuits, logic design of circuits masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":16,"raw_title":"621.395 Sirkuitri"}]'::jsonb,
            16,
            'logic circuits, logic design of circuits masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.397'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.397',
            'Teknik Penyimpanan',
            NULL,
            '621.397 Teknik Penyimpanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik penyimpanan internal komputer, teknik penyimpanan eksternal komputer masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":16,"raw_title":"621.397 Teknik Penyimpanan"}]'::jsonb,
            16,
            'teknik penyimpanan internal komputer, teknik penyimpanan eksternal komputer masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.398'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.398',
            'Teknik Antarmuka Komputer',
            NULL,
            '621.398 Teknik Antarmuka Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.398 Teknik Antarmuka Komputer"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.399'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.399',
            'Teknik Device untuk Metode Komputer Khusus',
            NULL,
            '621.399 Teknik Device untuk Metode Komputer Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Alat Penggerak Utama dan Teknik Panas"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.399 Teknik Device untuk Metode Komputer Khusus"}]'::jsonb,
            17,
            'Alat Penggerak Utama dan Teknik Panas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3121',
            'Pembangkit Tenaga Listrik',
            NULL,
            '621.3121 Pembangkit Tenaga Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.3121 Pembangkit Tenaga Listrik"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3124',
            'Konversi Tenaga Arus Langsung',
            NULL,
            '621.3124 Konversi Tenaga Arus Langsung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"magnetohydrodynamic, thermoelectronic masuk ke kelas ini"},{"type":"note","text":"Begitu juga solar batteries, solar cell, batu baterai, accu/aki, fuel cells"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.3124 Konversi Tenaga Arus Langsung"}]'::jsonb,
            8,
            'magnetohydrodynamic, thermoelectronic masuk ke kelas ini
Begitu juga solar batteries, solar cell, batu baterai, accu/aki, fuel cells'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3126',
            'Modifikasi dan Penyimpanan Tenaga Listrik',
            NULL,
            '621.3126 Modifikasi dan Penyimpanan Tenaga Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.3126 Modifikasi dan Penyimpanan Tenaga Listrik"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3191'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3191',
            'Sistem Transmisi Listrik',
            NULL,
            '621.3191 Sistem Transmisi Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.319' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sistem arus langsung, sistem arus bolak-balik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.3191 Sistem Transmisi Listrik"}]'::jsonb,
            9,
            'sistem arus langsung, sistem arus bolak-balik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3192',
            'Jaringan Transmisi listrik, Sirkuit Listrik',
            NULL,
            '621.3192 Jaringan Transmisi listrik, Sirkuit Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.319' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kawat listrik, kabel listrik, rangkaian listrik, insulator/penyekat masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk sirkuit elektronika; kelaskan di nomor 621.38132"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":9,"raw_title":"621.3192 Jaringan Transmisi listrik, Sirkuit Listrik"}]'::jsonb,
            9,
            'kawat listrik, kabel listrik, rangkaian listrik, insulator/penyekat masuk ke kelas ini
Jangan digunakan untuk sirkuit elektronika; kelaskan di nomor 621.38132'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3229'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3229',
            'Penerangan Eksterior',
            NULL,
            '621.3229 Penerangan Eksterior',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik penerangan eksterior, teknik penerangan luar ruangan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":10,"raw_title":"621.3229 Penerangan Eksterior"}]'::jsonb,
            10,
            'teknik penerangan eksterior, teknik penerangan luar ruangan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3673',
            'Teknik Radiografi Sinar Gamma dan Sinar X',
            NULL,
            '621.3673 Teknik Radiografi Sinar Gamma dan Sinar X',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.367' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.3673 Teknik Radiografi Sinar Gamma dan Sinar X"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3675'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3675',
            'Teknologi Holografi',
            NULL,
            '621.3675 Teknologi Holografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.367' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik hologram masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.3675 Teknologi Holografi"}]'::jsonb,
            11,
            'teknik hologram masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3692',
            'Serat Optik',
            NULL,
            '621.3692 Serat Optik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Pengujian dan Pengukuran Listrik"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.3692 Serat Optik"}]'::jsonb,
            11,
            'Pengujian dan Pengukuran Listrik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3742',
            'Ohmmeter',
            NULL,
            '621.3742 Ohmmeter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":11,"raw_title":"621.3742 Ohmmeter"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3743',
            'Elektrometer, Potensiometer, Voltmeter',
            NULL,
            '621.3743 Elektrometer, Potensiometer, Voltmeter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3743 Elektrometer, Potensiometer, Voltmeter"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3744'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3744',
            'Ammeter, Ampere-hour Meter, Coulometer, Galvanometer, Milliammeter, Voltameter',
            NULL,
            '621.3744 Ammeter, Ampere-hour Meter, Coulometer, Galvanometer, Milliammeter, Voltameter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3744 Ammeter, Ampere-hour Meter, Coulometer, Galvanometer, Milliammeter, Voltameter"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3745'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3745',
            'Electric Meter, Watt-hour Meter',
            NULL,
            '621.3745 Electric Meter, Watt-hour Meter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3745 Electric Meter, Watt-hour Meter"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3746'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3746',
            'Elektrodinamometer, Volt-ammeter, Wattmeter',
            NULL,
            '621.3746 Elektrodinamometer, Volt-ammeter, Wattmeter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"elektrodinamometer masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3746 Elektrodinamometer, Volt-ammeter, Wattmeter"}]'::jsonb,
            12,
            'elektrodinamometer masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3747'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3747',
            'Oscillograph',
            NULL,
            '621.3747 Oscillograph',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3747 Oscillograph"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3749'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3749',
            'Power-factor Meter, Synchroscope',
            NULL,
            '621.3749 Power-factor Meter, Synchroscope',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Elektronika dan Teknik Komunikasi"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3749 Power-factor Meter, Synchroscope"}]'::jsonb,
            12,
            'Teknik Elektronika dan Teknik Komunikasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3813',
            'Teknik Elektronika Gelombang Mikro',
            NULL,
            '621.3813 Teknik Elektronika Gelombang Mikro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi elektronika gelombang mikro masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.3813 Teknik Elektronika Gelombang Mikro"}]'::jsonb,
            12,
            'teknologi elektronika gelombang mikro masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3815',
            'Komponen Elektronika dan Sirkuit Elektronika',
            NULL,
            '621.3815 Komponen Elektronika dan Sirkuit Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sirkuit analog, sirkuit digital masuk ke kelas ini"},{"type":"note","text":"Begitu juga superkonduktor"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.3815 Komponen Elektronika dan Sirkuit Elektronika"}]'::jsonb,
            13,
            'sirkuit analog, sirkuit digital masuk ke kelas ini
Begitu juga superkonduktor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3821',
            'Teknik Jaringan Komunikasi',
            NULL,
            '621.3821 Teknik Jaringan Komunikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"protokol jaringan komunikasi, arsitektur jaringan komunikasi, topologi jaringan komunikasi, konfigurasi jaringan komunikasi, analisis"},{"type":"note","text":"sistem jaringan komunikasi masuk ke kelas ini"},{"type":"note","text":"Begitu juga General Packet Radio Services/GPRS, jaringan sinyal 3G, jaringan sinyal 4G"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.3821 Teknik Jaringan Komunikasi"}]'::jsonb,
            14,
            'protokol jaringan komunikasi, arsitektur jaringan komunikasi, topologi jaringan komunikasi, konfigurasi jaringan komunikasi, analisis
sistem jaringan komunikasi masuk ke kelas ini
Begitu juga General Packet Radio Services/GPRS, jaringan sinyal 3G, jaringan sinyal 4G'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3822',
            'Proses Sinyal, Teknik Teori Informasi, Teknologi Teori Informasi',
            NULL,
            '621.3822 Proses Sinyal, Teknik Teori Informasi, Teknologi Teori Informasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"gangguan sinyal masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.3822 Proses Sinyal, Teknik Teori Informasi, Teknologi Teori Informasi"}]'::jsonb,
            14,
            'gangguan sinyal masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3823',
            'Aneka Ragam Topik Teknik Komunikasi',
            NULL,
            '621.3823 Aneka Ragam Topik Teknik Komunikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik telefaksimile, teknik pemancar faksimile, teknik komunikasi satelit, teknik komunikasi angkasa, teknik relay, antena, teknik"},{"type":"note","text":"komunikasi optik, mikropon, speaker/pengeras suara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.3823 Aneka Ragam Topik Teknik Komunikasi"}]'::jsonb,
            14,
            'teknik telefaksimile, teknik pemancar faksimile, teknik komunikasi satelit, teknik komunikasi angkasa, teknik relay, antena, teknik
komunikasi optik, mikropon, speaker/pengeras suara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3841',
            'Topik Khusus tentang Radio',
            NULL,
            '621.3841 Topik Khusus tentang Radio',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perawatan dan reparasi radio, pemancar radio, antena radio, frekuensi radio, radio amatir, radio control, radio portable, walkie-talkie,"},{"type":"note","text":"handy-talkie masuk ke kelas ini"},{"type":"note","text":"Begitu juga Ultra High Frequency/UHF, Very High Frequency/VHF, Very Low Frequency/VLF, radio band tunggal"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.3841 Topik Khusus tentang Radio"}]'::jsonb,
            14,
            'perawatan dan reparasi radio, pemancar radio, antena radio, frekuensi radio, radio amatir, radio control, radio portable, walkie-talkie,
handy-talkie masuk ke kelas ini
Begitu juga Ultra High Frequency/UHF, Very High Frequency/VHF, Very Low Frequency/VLF, radio band tunggal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3845'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3845',
            'Teknik Radiotelefon',
            NULL,
            '621.3845 Teknik Radiotelefon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik radiotelefoni masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":14,"raw_title":"621.3845 Teknik Radiotelefon"}]'::jsonb,
            14,
            'teknik radiotelefoni masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3848'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3848',
            'Teknik Radar',
            NULL,
            '621.3848 Teknik Radar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"antena radar, sistem radar, continous system, monopulse, pulse-modulated systems masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik radar militer; kelaskan di nomor 623.7"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.3848 Teknik Radar"}]'::jsonb,
            15,
            'antena radar, sistem radar, continous system, monopulse, pulse-modulated systems masuk ke kelas ini
Jangan digunakan untuk teknik radar militer; kelaskan di nomor 623.7'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3893',
            'Teknik Perekam Suara, Teknik Audio Digital',
            NULL,
            '621.3893 Teknik Perekam Suara, Teknik Audio Digital',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.389' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"recorder/perekam suara, kaset, disc/disk, compact disc, megaphone/megafone, jukebox, phonograph/fonograf, high-fidelity system/hi-fi,"},{"type":"note","text":"sonar, piringan hitam, mp3 player, mp4 player masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik digital; kelaskan di nomor 621.39"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.3893 Teknik Perekam Suara, Teknik Audio Digital"}]'::jsonb,
            15,
            'recorder/perekam suara, kaset, disc/disk, compact disc, megaphone/megafone, jukebox, phonograph/fonograf, high-fidelity system/hi-fi,
sonar, piringan hitam, mp3 player, mp4 player masuk ke kelas ini
Jangan digunakan untuk teknik digital; kelaskan di nomor 621.39'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3897'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3897',
            'Teknik Audiovisual',
            NULL,
            '621.3897 Teknik Audiovisual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.389' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Komputer"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":16,"raw_title":"621.3897 Teknik Audiovisual"}]'::jsonb,
            16,
            'Teknik Komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3984',
            'Teknik Periferal Komputer',
            NULL,
            '621.3984 Teknik Periferal Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.3984 Teknik Periferal Komputer"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3985'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3985',
            'Teknik Terminal Komputer',
            NULL,
            '621.3985 Teknik Terminal Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.3985 Teknik Terminal Komputer"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3986'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3986',
            'Teknik Periferal Input',
            NULL,
            '621.3986 Teknik Periferal Input',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi layar sentuh masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.3986 Teknik Periferal Input"}]'::jsonb,
            17,
            'teknologi layar sentuh masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.3987'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.3987',
            'Teknik Periferal Output',
            NULL,
            '621.3987 Teknik Periferal Output',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.3987 Teknik Periferal Output"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.31042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.31042',
            'Mesin Listrik, Perlengkapan Listrik',
            NULL,
            '621.31042 Mesin Listrik, Perlengkapan Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang mesin listrik, karya komprehensif tentang perlengkapan dan peralatan listrik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.31042 Mesin Listrik, Perlengkapan Listrik"}]'::jsonb,
            8,
            'karya komprehensif tentang mesin listrik, karya komprehensif tentang perlengkapan dan peralatan listrik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.31213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.31213',
            'Pembangkit Listrik Tenaga Mekanis',
            NULL,
            '621.31213 Pembangkit Listrik Tenaga Mekanis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pembangkit listrik tenaga uap, pembangkit listrik hidroelektrik, pembangkit listrik tenaga gelombang pasang, pembangkit listrik tenaga"},{"type":"note","text":"angin masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":8,"raw_title":"621.31213 Pembangkit Listrik Tenaga Mekanis"}]'::jsonb,
            8,
            'pembangkit listrik tenaga uap, pembangkit listrik hidroelektrik, pembangkit listrik tenaga gelombang pasang, pembangkit listrik tenaga
angin masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38104',
            'Topik Khusus tentang Teknik Elektronika',
            NULL,
            '621.38104 Topik Khusus tentang Teknik Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"optoelektronika masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":12,"raw_title":"621.38104 Topik Khusus tentang Teknik Elektronika"}]'::jsonb,
            12,
            'optoelektronika masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38132',
            'Sirkuit Elektronika',
            NULL,
            '621.38132 Sirkuit Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"rangkaian elektronika masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.38132 Sirkuit Elektronika"}]'::jsonb,
            13,
            'rangkaian elektronika masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38133',
            'Komponen Elektronika dan Alat Elektronika',
            NULL,
            '621.38133 Komponen Elektronika dan Alat Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"cavity resonators, klystrons, magnetrons, masers masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.38133 Komponen Elektronika dan Alat Elektronika"}]'::jsonb,
            13,
            'cavity resonators, klystrons, magnetrons, masers masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38151',
            'Tabung Elektronika',
            NULL,
            '621.38151 Tabung Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.38151 Tabung Elektronika"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38152',
            'Semikonduktor',
            NULL,
            '621.38152 Semikonduktor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"dioda, thyristors, mikrolitografi, konventer, oscillators masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.38152 Semikonduktor"}]'::jsonb,
            13,
            'dioda, thyristors, mikrolitografi, konventer, oscillators masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38154',
            'Komponen Tambahan Elektronika',
            NULL,
            '621.38154 Komponen Tambahan Elektronika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"instrumentasi elektronik, fotoelektrik, fotoelektronik, thermistors, oskiloskop, oskilograf masuk ke kelas ini"},{"type":"note","text":"Begitu juga LCD/liquid crystal displays, frequency synthesizers"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.38154 Komponen Tambahan Elektronika"}]'::jsonb,
            13,
            'instrumentasi elektronik, fotoelektrik, fotoelektronik, thermistors, oskiloskop, oskilograf masuk ke kelas ini
Begitu juga LCD/liquid crystal displays, frequency synthesizers'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.38456'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.38456',
            'Sistem Telepon Seluler',
            NULL,
            '621.38456 Sistem Telepon Seluler',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3845' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"telepon seluler/ponsel, handphone, telepon genggam masuk ke kelas ini"},{"type":"note","text":"Begitu juga smartphone, pager, mobile phone, gadget/gawai, pulsa handphone"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":15,"raw_title":"621.38456 Sistem Telepon Seluler"}]'::jsonb,
            15,
            'telepon seluler/ponsel, handphone, telepon genggam masuk ke kelas ini
Begitu juga smartphone, pager, mobile phone, gadget/gawai, pulsa handphone'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.381535'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.381535',
            'Amplifier dan Sirkuit Umpan Balik',
            NULL,
            '621.381535 Amplifier dan Sirkuit Umpan Balik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.381535 Amplifier dan Sirkuit Umpan Balik"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.381536'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.381536',
            'Modulator dan Demodulator, Modem',
            NULL,
            '621.381536 Modulator dan Demodulator, Modem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.3815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"amplitudo masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":13,"raw_title":"621.381536 Modulator dan Demodulator, Modem"}]'::jsonb,
            13,
            'amplitudo masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 620–621.3 (Rekayasa Umum & Teknik Tenaga Listrik) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
