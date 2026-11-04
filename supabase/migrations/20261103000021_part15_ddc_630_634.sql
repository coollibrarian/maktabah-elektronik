-- ====================================================================
-- Maktabah Elektronik — DDC 630–634 (Pertanian, Agronomi & Hortikultura) (Bagian 15 dari 24)
-- Total Entri: 113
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630',
            'Agrikultur, Pertanian, Teknologi Pertanian, Pertanian dan Perkebunan',
            NULL,
            '630 Agrikultur, Pertanian, Teknologi Pertanian, Pertanian dan Perkebunan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya interdisipliner tentang tumbuhan pertanian, karya interdisipliner tentang tanaman pertanian masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang tanaman palawija."},{"type":"note","text":"Begitu juga agrobisnis, agribisnis, usaha tani, tanaman pangan, budidaya tanaman, budaya pertanian dan perkebunan."},{"type":"exclusion_note","text":"Jangan digunakan untuk perkebunan saja; kelaskan di 635."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630 Agrikultur, Pertanian, Teknologi Pertanian, Pertanian dan Perkebunan"}]'::jsonb,
            1,
            'Karya interdisipliner tentang tumbuhan pertanian, karya interdisipliner tentang tanaman pertanian masuk ke kelas ini.
Begitu juga karya komprehensif tentang tanaman palawija.
Begitu juga agrobisnis, agribisnis, usaha tani, tanaman pangan, budidaya tanaman, budaya pertanian dan perkebunan.
Jangan digunakan untuk perkebunan saja; kelaskan di 635.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.1',
            'Filsafat dan Teori Ilmu Pertanian',
            NULL,
            '630.1 Filsafat dan Teori Ilmu Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630.1 Filsafat dan Teori Ilmu Pertanian"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.1 - 630.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.1 - 630.9',
            'Subdivisi Standar dari Pertanian dan Teknologi yang Berkaitan',
            NULL,
            '630.1 - 630.9 Subdivisi Standar dari Pertanian dan Teknologi yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630.1 - 630.9 Subdivisi Standar dari Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.2',
            'Aneka Ragam dan Prinsip Ilmiah tentang Pertanian',
            NULL,
            '630.2 Aneka Ragam dan Prinsip Ilmiah tentang Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tabulasi dan ilustrasi pertanian, pengolahan dan analisa data pertanian masuk ke kelas ini."},{"type":"note","text":"Begitu juga proses komputerisasi pertanian."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630.2 Aneka Ragam dan Prinsip Ilmiah tentang Pertanian"}]'::jsonb,
            1,
            'Tabulasi dan ilustrasi pertanian, pengolahan dan analisa data pertanian masuk ke kelas ini.
Begitu juga proses komputerisasi pertanian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.3',
            'Kamus Pertanian, Ensiklopedia Pertanian, Konkordans Pertanian',
            NULL,
            '630.3 Kamus Pertanian, Ensiklopedia Pertanian, Konkordans Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630.3 Kamus Pertanian, Ensiklopedia Pertanian, Konkordans Pertanian"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.5',
            'Terbitan Berseri Pertanian, Terbitan Berkala Pertanian',
            NULL,
            '630.5 Terbitan Berseri Pertanian, Terbitan Berkala Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Majalah pertanian, jurnal pertanian, buletin pertanian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"630.5 Terbitan Berseri Pertanian, Terbitan Berkala Pertanian"}]'::jsonb,
            2,
            'Majalah pertanian, jurnal pertanian, buletin pertanian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.6',
            'Organisasi dan Manajemen Pertanian',
            NULL,
            '630.6 Organisasi dan Manajemen Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"630.6 Organisasi dan Manajemen Pertanian"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.7',
            'Pendidikan Pertanian, Pelatihan Pertanian',
            NULL,
            '630.7 Pendidikan Pertanian, Pelatihan Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penyuluhan pertanian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"630.7 Pendidikan Pertanian, Pelatihan Pertanian"}]'::jsonb,
            2,
            'Penyuluhan pertanian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.9',
            'Sejarah Pertanian, Lokasi Geografis Tertentu Pertanian',
            NULL,
            '630.9 Sejarah Pertanian, Lokasi Geografis Tertentu Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: pertanian di Indonesia 630.9598, sejarah pertanian di Indonesia 630.9598."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"630.9 Sejarah Pertanian, Lokasi Geografis Tertentu Pertanian"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: pertanian di Indonesia 630.9598, sejarah pertanian di Indonesia 630.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631',
            'Teknik Khusus tentang Pertanian',
            NULL,
            '631 Teknik Khusus tentang Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"631 Teknik Khusus tentang Pertanian"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632',
            'Kerusakan pada Tanaman Pertanian, Kerusakan pada Tumbuhan Pertanian',
            NULL,
            '632 Kerusakan pada Tanaman Pertanian, Kerusakan pada Tumbuhan Pertanian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kerusakan tanaman karena faktor alam, kerusakan tanaman karena karena suhu rendah, kerusakan tanaman karena suhu tinggi,"},{"type":"note","text":"kerusakan tanaman karena hujan, kerusakan tanaman karena banjir, kerusakan tanaman karena kebakaran, kerusakan tanaman"},{"type":"note","text":"karena polusi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"632 Kerusakan pada Tanaman Pertanian, Kerusakan pada Tumbuhan Pertanian"}]'::jsonb,
            6,
            'Kerusakan tanaman karena faktor alam, kerusakan tanaman karena karena suhu rendah, kerusakan tanaman karena suhu tinggi,
kerusakan tanaman karena hujan, kerusakan tanaman karena banjir, kerusakan tanaman karena kebakaran, kerusakan tanaman
karena polusi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633',
            'Tanaman Persawahan dan Tanaman Perkebunan',
            NULL,
            '633 Tanaman Persawahan dan Tanaman Perkebunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tumbuhan persawahan dan tumbuhan perkebunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"633 Tanaman Persawahan dan Tanaman Perkebunan"}]'::jsonb,
            7,
            'Tumbuhan persawahan dan tumbuhan perkebunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634',
            'Perkebunan Buah-buahan, Buah-buahan',
            NULL,
            '634 Perkebunan Buah-buahan, Buah-buahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman buah-buahan, karya komprehensif tentang buah-buahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634 Perkebunan Buah-buahan, Buah-buahan"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman buah-buahan, karya komprehensif tentang buah-buahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.21',
            'Statistik Pertanian',
            NULL,
            '630.21 Statistik Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630.21 Statistik Pertanian"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.25',
            'Direktori Pertanian',
            NULL,
            '630.25 Direktori Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":1,"raw_title":"630.25 Direktori Pertanian"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.72',
            'Riset Penelitian Pertanian',
            NULL,
            '630.72 Riset Penelitian Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Eksperimen pertanian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"630.72 Riset Penelitian Pertanian"}]'::jsonb,
            2,
            'Eksperimen pertanian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '630.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '630.92',
            'Ahli Pertanian',
            NULL,
            '630.92 Ahli Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Nomor opsional: 926.3 biografi ahli pertanian dan perkebunan."},{"type":"note","text":"Petani masuk ke kelas ini."},{"type":"note","text":"Teknik Khusus, Peralatan, Bahan Pertanian"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"630.92 Ahli Pertanian"}]'::jsonb,
            2,
            'Nomor opsional: 926.3 biografi ahli pertanian dan perkebunan.
Petani masuk ke kelas ini.
Teknik Khusus, Peralatan, Bahan Pertanian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.2',
            'Struktur Pertanian',
            NULL,
            '631.2 Struktur Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Konstruksi gudang dan bangunan pertanian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"631.2 Struktur Pertanian"}]'::jsonb,
            2,
            'Konstruksi gudang dan bangunan pertanian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.3',
            'Alat-alat, Mesin dan Perlengkapan Pertanian',
            NULL,
            '631.3 Alat-alat, Mesin dan Perlengkapan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Traktor, bajak sawah, cangkul, pacul, sabit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.3 Alat-alat, Mesin dan Perlengkapan Pertanian"}]'::jsonb,
            3,
            'Traktor, bajak sawah, cangkul, pacul, sabit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.4',
            'Ilmu Tanah',
            NULL,
            '631.4 Ilmu Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang tanah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.4 Ilmu Tanah"}]'::jsonb,
            3,
            'Karya komprehensif tentang tanah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.5',
            'Penanaman',
            NULL,
            '631.5 Penanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Bercocok tanam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.5 Penanaman"}]'::jsonb,
            4,
            'Bercocok tanam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.7',
            'Konservasi Air',
            NULL,
            '631.7 Konservasi Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"631.7 Konservasi Air"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.8',
            'Pupuk, Penyubur Tumbuhan, Penyubur Tanaman',
            NULL,
            '631.8 Pupuk, Penyubur Tumbuhan, Penyubur Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kimia pertanian masuk ke kelas ini."},{"type":"note","text":"Begitu juga pemberian pupuk, teknik pemupukan."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"631.8 Pupuk, Penyubur Tumbuhan, Penyubur Tanaman"}]'::jsonb,
            6,
            'Kimia pertanian masuk ke kelas ini.
Begitu juga pemberian pupuk, teknik pemupukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.61',
            'Pembukaan Lahan',
            NULL,
            '631.61 Pembukaan Lahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.61 Pembukaan Lahan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.62',
            'Drainase Pertanian',
            NULL,
            '631.62 Drainase Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.62 Drainase Pertanian"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.64',
            'Revegetasi',
            NULL,
            '631.64 Revegetasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.64 Revegetasi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.3',
            'Penyakit pada Tanaman Pertanian, Penyakit pada Tumbuhan Pertanian',
            NULL,
            '632.3 Penyakit pada Tanaman Pertanian, Penyakit pada Tumbuhan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kontrol dan pengawasan penyakit tanaman pertanian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"632.3 Penyakit pada Tanaman Pertanian, Penyakit pada Tumbuhan Pertanian"}]'::jsonb,
            6,
            'Kontrol dan pengawasan penyakit tanaman pertanian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.4',
            'Penyakit Jamur pada Tanaman Pertanian, Penyakit Jamur pada Tumbuhan Pertanian',
            NULL,
            '632.4 Penyakit Jamur pada Tanaman Pertanian, Penyakit Jamur pada Tumbuhan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penyakit busuk pada tanaman pertanian, penyakit busuk pada tumbuhan pertanian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"632.4 Penyakit Jamur pada Tanaman Pertanian, Penyakit Jamur pada Tumbuhan Pertanian"}]'::jsonb,
            6,
            'Penyakit busuk pada tanaman pertanian, penyakit busuk pada tumbuhan pertanian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.5',
            'Rumput Liar Pengganggu, Gulma pada Tanaman Pertanian, Gulma pada Tumbuhan Pertanian',
            NULL,
            '632.5 Rumput Liar Pengganggu, Gulma pada Tanaman Pertanian, Gulma pada Tumbuhan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"632.5 Rumput Liar Pengganggu, Gulma pada Tanaman Pertanian, Gulma pada Tumbuhan Pertanian"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.6',
            'Hama Binatang pada Tanaman Pertanian, Hama Binatang pada Tumbuhan Pertanian',
            NULL,
            '632.6 Hama Binatang pada Tanaman Pertanian, Hama Binatang pada Tumbuhan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"632.6 Hama Binatang pada Tanaman Pertanian, Hama Binatang pada Tumbuhan Pertanian"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.7',
            'Hama Serangga pada Tanaman Pertanian, Hama Serangga pada Tumbuhan Pertanian',
            NULL,
            '632.7 Hama Serangga pada Tanaman Pertanian, Hama Serangga pada Tumbuhan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"632.7 Hama Serangga pada Tanaman Pertanian, Hama Serangga pada Tumbuhan Pertanian"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.8',
            'Penyakit Virus pada Tanaman Pertanian, Penyakit Virus pada Tumbuhan Pertanian',
            NULL,
            '632.8 Penyakit Virus pada Tanaman Pertanian, Penyakit Virus pada Tumbuhan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"632.8 Penyakit Virus pada Tanaman Pertanian, Penyakit Virus pada Tumbuhan Pertanian"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '632.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '632.9',
            'Pembasmian Hama pada Tanaman Pertanian',
            NULL,
            '632.9 Pembasmian Hama pada Tanaman Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pembasmian hama pada tumbuhan pertanian masuk ke kelas ini."},{"type":"note","text":"Begitu juga penggunaan pestisida, insektisida, fungisida, DDT, fumigasi hama."},{"type":"note","text":"Tanaman Pertanian Khusus"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"632.9 Pembasmian Hama pada Tanaman Pertanian"}]'::jsonb,
            7,
            'Pembasmian hama pada tumbuhan pertanian masuk ke kelas ini.
Begitu juga penggunaan pestisida, insektisida, fungisida, DDT, fumigasi hama.
Tanaman Pertanian Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.1',
            'Biji-bijian',
            NULL,
            '633.1 Biji-bijian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman biji-bijian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"633.1 Biji-bijian"}]'::jsonb,
            7,
            'Penanaman dan pemanenan tanaman biji-bijian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.2',
            'Tanaman Pakan Ternak, Tumbuhan Pakan Ternak',
            NULL,
            '633.2 Tanaman Pakan Ternak, Tumbuhan Pakan Ternak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Rumput-rumputan, jerami masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.2 Tanaman Pakan Ternak, Tumbuhan Pakan Ternak"}]'::jsonb,
            8,
            'Rumput-rumputan, jerami masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.3',
            'Tanaman Kacang-kacangan,Tumbuhan Kacang-kacangan',
            NULL,
            '633.3 Tanaman Kacang-kacangan,Tumbuhan Kacang-kacangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Alfalfa, semanggi masuk ke kelas ini."},{"type":"note","text":"Penanaman dan pemanenan tanaman kacang-kacangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.3 Tanaman Kacang-kacangan,Tumbuhan Kacang-kacangan"}]'::jsonb,
            8,
            'Alfalfa, semanggi masuk ke kelas ini.
Penanaman dan pemanenan tanaman kacang-kacangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.5',
            'Tanaman Berserat, Tumbuhan Berserat',
            NULL,
            '633.5 Tanaman Berserat, Tumbuhan Berserat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman berserat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.5 Tanaman Berserat, Tumbuhan Berserat"}]'::jsonb,
            9,
            'Penanaman dan pemanenan tanaman berserat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.6',
            'Tanaman Gula, Sirup, dan Tepung',
            NULL,
            '633.6 Tanaman Gula, Sirup, dan Tepung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman gula, sirup, dan tepung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.6 Tanaman Gula, Sirup, dan Tepung"}]'::jsonb,
            9,
            'Penanaman dan pemanenan tanaman gula, sirup, dan tepung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.7',
            'Tanaman Alkaloidal, Tumbuhan Alkaloidal',
            NULL,
            '633.7 Tanaman Alkaloidal, Tumbuhan Alkaloidal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman alkaloidal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.7 Tanaman Alkaloidal, Tumbuhan Alkaloidal"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman alkaloidal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.8',
            'Tanaman untuk Keperluan Industri, Tumbuhan untuk Keperluan Industri',
            NULL,
            '633.8 Tanaman untuk Keperluan Industri, Tumbuhan untuk Keperluan Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman untuk keperluan industri masuk ke kelas ini."},{"type":"note","text":"Tanaman untuk minyak wangi dan parfum masuk ke kelas ini."},{"type":"note","text":"Begitu juga pohon karet."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.8 Tanaman untuk Keperluan Industri, Tumbuhan untuk Keperluan Industri"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman untuk keperluan industri masuk ke kelas ini.
Tanaman untuk minyak wangi dan parfum masuk ke kelas ini.
Begitu juga pohon karet.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.91',
            'Tebu',
            NULL,
            '633.91 Tebu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tebu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.91 Tebu"}]'::jsonb,
            9,
            'Penanaman dan pemanenan tebu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.1',
            'Kelompok Apel dan Pir',
            NULL,
            '634.1 Kelompok Apel dan Pir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman aper dan pir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.1 Kelompok Apel dan Pir"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman aper dan pir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.2',
            'Kelompok Aprikot, Plum, Cherry, Persik',
            NULL,
            '634.2 Kelompok Aprikot, Plum, Cherry, Persik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman aprikot, plum, cherry, persik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.2 Kelompok Aprikot, Plum, Cherry, Persik"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman aprikot, plum, cherry, persik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.3',
            'Kelompok Jeruk, Lemon, Limau, Sitrun',
            NULL,
            '634.3 Kelompok Jeruk, Lemon, Limau, Sitrun',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman jeruk, lemon, limau, sitrun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.3 Kelompok Jeruk, Lemon, Limau, Sitrun"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman jeruk, lemon, limau, sitrun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.4',
            'Jambu, Mangga',
            NULL,
            '634.4 Jambu, Mangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman jambu, mangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.4 Jambu, Mangga"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman jambu, mangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.6',
            'Buah-buahan Tropis dan Subtropis',
            NULL,
            '634.6 Buah-buahan Tropis dan Subtropis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kelapa, alpukat, pepaya, manggis, rambutan, durian, kurma, zaitun masuk ke kelas ini."},{"type":"note","text":"Penanaman dan pemanenan tanaman kelapa, alpukat, pepaya, manggis, rambutan, durian, kurma, zaitun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.6 Buah-buahan Tropis dan Subtropis"}]'::jsonb,
            11,
            'Kelapa, alpukat, pepaya, manggis, rambutan, durian, kurma, zaitun masuk ke kelas ini.
Penanaman dan pemanenan tanaman kelapa, alpukat, pepaya, manggis, rambutan, durian, kurma, zaitun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.7',
            'Kelompok Buah Arbei, Kismis, Stawberry, Cranberry',
            NULL,
            '634.7 Kelompok Buah Arbei, Kismis, Stawberry, Cranberry',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman arbei, kismis, strawberry, cranberry masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.7 Kelompok Buah Arbei, Kismis, Stawberry, Cranberry"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman arbei, kismis, strawberry, cranberry masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.8',
            'Anggur',
            NULL,
            '634.8 Anggur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman anggur masuk ke kelas ini."},{"type":"note","text":"Ilmu Kehutanan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.8 Anggur"}]'::jsonb,
            12,
            'Penanaman dan pemanenan tanaman anggur masuk ke kelas ini.
Ilmu Kehutanan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.9',
            'Ilmu Kehutanan',
            NULL,
            '634.9 Ilmu Kehutanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang ilmu hutan dan hutan hujan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk cagar alam, taman nasional dan hutan lindung; kelaskan di 719.3."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.9 Ilmu Kehutanan"}]'::jsonb,
            12,
            'Karya komprehensif tentang ilmu hutan dan hutan hujan masuk ke kelas ini.
Jangan digunakan untuk cagar alam, taman nasional dan hutan lindung; kelaskan di 719.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.21',
            'Rumah Pertanian',
            NULL,
            '631.21 Rumah Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat pertanian dan peternakan; kelaskan di 636.01."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":2,"raw_title":"631.21 Rumah Pertanian"}]'::jsonb,
            2,
            'Jangan digunakan untuk tempat pertanian dan peternakan; kelaskan di 636.01.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.22',
            'Lumbung',
            NULL,
            '631.22 Lumbung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.22 Lumbung"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.28',
            'Dam Pertanian, Bendungan Pertanian, Waduk Pertanian',
            NULL,
            '631.28 Dam Pertanian, Bendungan Pertanian, Waduk Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.28 Dam Pertanian, Bendungan Pertanian, Waduk Pertanian"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.41',
            'Kimia Tanah',
            NULL,
            '631.41 Kimia Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.41 Kimia Tanah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.43',
            'Fisika Tanah',
            NULL,
            '631.43 Fisika Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kelembapan tanah, tekstur tanah, susunan tanah, temperatur tanah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.43 Fisika Tanah"}]'::jsonb,
            3,
            'Kelembapan tanah, tekstur tanah, susunan tanah, temperatur tanah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.44',
            'Klasifikasi Tanah',
            NULL,
            '631.44 Klasifikasi Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.44 Klasifikasi Tanah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.45',
            'Konservasi Tanah',
            NULL,
            '631.45 Konservasi Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang konservasi tanah pertanian masuk ke kelas ini."},{"type":"note","text":"Begitu juga kontur tanah, petak tanah."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.45 Konservasi Tanah"}]'::jsonb,
            3,
            'Karya komprehensif tentang konservasi tanah pertanian masuk ke kelas ini.
Begitu juga kontur tanah, petak tanah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.47',
            'Survei Tanah dan Survei Penggunaan Tanah',
            NULL,
            '631.47 Survei Tanah dan Survei Penggunaan Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.47 Survei Tanah dan Survei Penggunaan Tanah"},{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.47 Survei Tanah dan Survei Penggunaan Tanah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.49',
            'Ilmu Tanah di Lokasi Tertentu',
            NULL,
            '631.49 Ilmu Tanah di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 631.49 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: ilmu tanah di Beijing Cina Tiongkok 631.4951156."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.49 Ilmu Tanah di Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 631.49 notasi 01 - 9 dari Tabel 2 .
Contoh: ilmu tanah di Beijing Cina Tiongkok 631.4951156.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.51',
            'Pengolahan Tanah, Sebelum dan Sesudah Penanaman',
            NULL,
            '631.51 Pengolahan Tanah, Sebelum dan Sesudah Penanaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Mencangkul, membajak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.51 Pengolahan Tanah, Sebelum dan Sesudah Penanaman"}]'::jsonb,
            4,
            'Mencangkul, membajak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.53',
            'Pengembangbiakan Tanaman Pertanian, Pengembangbiakan Tumbuhan Pertanian',
            NULL,
            '631.53 Pengembangbiakan Tanaman Pertanian, Pengembangbiakan Tumbuhan Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.53 Pengembangbiakan Tanaman Pertanian, Pengembangbiakan Tumbuhan Pertanian"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.54',
            'Okulasi, Pencangkokan, Pemangkasan',
            NULL,
            '631.54 Okulasi, Pencangkokan, Pemangkasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Cangkok, stek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.54 Okulasi, Pencangkokan, Pemangkasan"}]'::jsonb,
            5,
            'Cangkok, stek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.55',
            'Panen, Pemanenan',
            NULL,
            '631.55 Panen, Pemanenan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Hasil panen masuk ke kelas ini."},{"type":"note","text":"Begitu juga gabah."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.55 Panen, Pemanenan"}]'::jsonb,
            5,
            'Hasil panen masuk ke kelas ini.
Begitu juga gabah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.58',
            'Metode-metode Khusus Penanaman',
            NULL,
            '631.58 Metode-metode Khusus Penanaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Panen ganda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.58 Metode-metode Khusus Penanaman"}]'::jsonb,
            5,
            'Panen ganda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.86',
            'Pupuk Organik',
            NULL,
            '631.86 Pupuk Organik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pupuk kotoran hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"631.86 Pupuk Organik"}]'::jsonb,
            6,
            'Pupuk kotoran hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.89',
            'Regulator Tumbuhan Pertanian',
            NULL,
            '631.89 Regulator Tumbuhan Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kerusakan pada Tanaman Pertanian"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"631.89 Regulator Tumbuhan Pertanian"}]'::jsonb,
            6,
            'Kerusakan pada Tanaman Pertanian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.416',
            'Salinitas Tanah',
            NULL,
            '631.416 Salinitas Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kandungan kadar garam tanah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.416 Salinitas Tanah"}]'::jsonb,
            3,
            'Kandungan kadar garam tanah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.417'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.417',
            'Humus',
            NULL,
            '631.417 Humus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.417 Humus"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.422',
            'Kesuburan Tanah',
            NULL,
            '631.422 Kesuburan Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":3,"raw_title":"631.422 Kesuburan Tanah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.521',
            'Bibit, Pembibitan, Benih, Pembenihan',
            NULL,
            '631.521 Bibit, Pembibitan, Benih, Pembenihan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.521 Bibit, Pembibitan, Benih, Pembenihan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.523',
            'Varietas Baru, Pertanian Hibrida',
            NULL,
            '631.523 Varietas Baru, Pertanian Hibrida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.523 Varietas Baru, Pertanian Hibrida"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.584'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.584',
            'Pertanian Organik',
            NULL,
            '631.584 Pertanian Organik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pupuk organik; kelaskan di 631.86."},{"type":"exclusion_note","text":"Jangan digunakan untuk kebun organik; kelaskan di 635.987."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.584 Pertanian Organik"}]'::jsonb,
            5,
            'Jangan digunakan untuk pupuk organik; kelaskan di 631.86.
Jangan digunakan untuk kebun organik; kelaskan di 635.987.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.585'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.585',
            'Pertanian Tanpa Tanah, Hidroponik',
            NULL,
            '631.585 Pertanian Tanpa Tanah, Hidroponik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Akuaponik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.585 Pertanian Tanpa Tanah, Hidroponik"}]'::jsonb,
            5,
            'Akuaponik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.586'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.586',
            'Pertanian Lahan Kering',
            NULL,
            '631.586 Pertanian Lahan Kering',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.586 Pertanian Lahan Kering"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.587'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.587',
            'Irigasi Pertanian',
            NULL,
            '631.587 Irigasi Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":5,"raw_title":"631.587 Irigasi Pertanian"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.875'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.875',
            'Pupuk Kompos',
            NULL,
            '631.875 Pupuk Kompos',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":6,"raw_title":"631.875 Pupuk Kompos"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.5233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.5233',
            'Genetika Pertanian',
            NULL,
            '631.5233 Genetika Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.5233 Genetika Pertanian"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '631.49598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '631.49598',
            'Ilmu Tanah di Indonesia',
            NULL,
            '631.49598 Ilmu Tanah di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '631.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 631.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: ilmu tanah di Kabupaten Magetan 631.495982835."},{"type":"note","text":"Penanaman dan Pemanenan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":4,"raw_title":"631.49598 Ilmu Tanah di Indonesia"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 631.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: ilmu tanah di Kabupaten Magetan 631.495982835.
Penanaman dan Pemanenan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.11',
            'Gandum',
            NULL,
            '633.11 Gandum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan gandum masuk ke kelas ini."},{"type":"note","text":"Begitu juga tepung terigu."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"633.11 Gandum"}]'::jsonb,
            7,
            'Penanaman dan pemanenan gandum masuk ke kelas ini.
Begitu juga tepung terigu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.12',
            'Soba',
            NULL,
            '633.12 Soba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan soba masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"633.12 Soba"}]'::jsonb,
            7,
            'Penanaman dan pemanenan soba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.13',
            'Oat',
            NULL,
            '633.13 Oat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan oat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":7,"raw_title":"633.13 Oat"}]'::jsonb,
            7,
            'Penanaman dan pemanenan oat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.15',
            'Jagung',
            NULL,
            '633.15 Jagung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan jagung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.15 Jagung"}]'::jsonb,
            8,
            'Penanaman dan pemanenan jagung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.18',
            'Beras, Padi',
            NULL,
            '633.18 Beras, Padi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan padi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.18 Beras, Padi"}]'::jsonb,
            8,
            'Penanaman dan pemanenan padi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.34',
            'Kedelai',
            NULL,
            '633.34 Kedelai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan kedelai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.34 Kedelai"}]'::jsonb,
            8,
            'Penanaman dan pemanenan kedelai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.51',
            'Kapas',
            NULL,
            '633.51 Kapas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan kapas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.51 Kapas"}]'::jsonb,
            9,
            'Penanaman dan pemanenan kapas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.54',
            'Yute',
            NULL,
            '633.54 Yute',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan yute masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.54 Yute"}]'::jsonb,
            9,
            'Penanaman dan pemanenan yute masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.55',
            'Rami',
            NULL,
            '633.55 Rami',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan rami masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.55 Rami"}]'::jsonb,
            9,
            'Penanaman dan pemanenan rami masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.58',
            'Bambu, Rotan',
            NULL,
            '633.58 Bambu, Rotan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan bambu dan rotan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.58 Bambu, Rotan"}]'::jsonb,
            9,
            'Penanaman dan pemanenan bambu dan rotan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.68',
            'Sagu, Ararut',
            NULL,
            '633.68 Sagu, Ararut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan sagu dan ararut masuk ke kelas ini."},{"type":"note","text":"Begitu juga juwawut."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.68 Sagu, Ararut"}]'::jsonb,
            9,
            'Penanaman dan pemanenan sagu dan ararut masuk ke kelas ini.
Begitu juga juwawut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.71',
            'Tembakau',
            NULL,
            '633.71 Tembakau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman tembakau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.71 Tembakau"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman tembakau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.72',
            'Teh',
            NULL,
            '633.72 Teh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman teh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.72 Teh"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman teh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.73',
            'Kopi',
            NULL,
            '633.73 Kopi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman kopi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.73 Kopi"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman kopi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.74',
            'Kakao, Cokelat',
            NULL,
            '633.74 Kakao, Cokelat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman kakao dan cokelat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.74 Kakao, Cokelat"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman kakao dan cokelat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.76',
            'Kola',
            NULL,
            '633.76 Kola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman kola masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.76 Kola"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman kola masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.79',
            'Mariyuana',
            NULL,
            '633.79 Mariyuana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Hashish masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.79 Mariyuana"}]'::jsonb,
            10,
            'Hashish masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.83',
            'Tanaman Rempah-rempah. Tumbuhan Rempah-rempah',
            NULL,
            '633.83 Tanaman Rempah-rempah. Tumbuhan Rempah-rempah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman masuk ke kelas ini."},{"type":"note","text":"Begitu juga cengkih, jahe, lada, ketumbar, kemiri, pala, dan lain-lain."},{"type":"note","text":"Perkebunan Buah-buahan, Kebun Buah-buahan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":10,"raw_title":"633.83 Tanaman Rempah-rempah. Tumbuhan Rempah-rempah"}]'::jsonb,
            10,
            'Penanaman dan pemanenan tanaman masuk ke kelas ini.
Begitu juga cengkih, jahe, lada, ketumbar, kemiri, pala, dan lain-lain.
Perkebunan Buah-buahan, Kebun Buah-buahan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.174',
            'Biji Sorgum',
            NULL,
            '633.174 Biji Sorgum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan biji sorgum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.174 Biji Sorgum"}]'::jsonb,
            8,
            'Penanaman dan pemanenan biji sorgum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.208'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.208',
            'Penanaman dan Pemanenan Tanaman Pakan Ternak',
            NULL,
            '633.208 Penanaman dan Pemanenan Tanaman Pakan Ternak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan rumput-rumputan dan jerami masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.208 Penanaman dan Pemanenan Tanaman Pakan Ternak"}]'::jsonb,
            8,
            'Penanaman dan pemanenan rumput-rumputan dan jerami masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.368'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.368',
            'Kacang Tanah',
            NULL,
            '633.368 Kacang Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan kacang tanah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.368 Kacang Tanah"}]'::jsonb,
            8,
            'Penanaman dan pemanenan kacang tanah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.369'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.369',
            'Kacang Polong, Kacang Buncis, Kacang Ercis',
            NULL,
            '633.369 Kacang Polong, Kacang Buncis, Kacang Ercis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan kacang polong, kacang buncis, kacang ercis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":8,"raw_title":"633.369 Kacang Polong, Kacang Buncis, Kacang Ercis"}]'::jsonb,
            8,
            'Penanaman dan pemanenan kacang polong, kacang buncis, kacang ercis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '633.682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '633.682',
            'Singkong, Ubi Kayu',
            NULL,
            '633.682 Singkong, Ubi Kayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '633.68' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Ketela masuk ke kelas ini."},{"type":"note","text":"Penanaman dan pemanenan singkong dan ubi kayu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":9,"raw_title":"633.682 Singkong, Ubi Kayu"}]'::jsonb,
            9,
            'Ketela masuk ke kelas ini.
Penanaman dan pemanenan singkong dan ubi kayu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.77',
            'Kelompok Pisang, Nenas',
            NULL,
            '634.77 Kelompok Pisang, Nenas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penanaman dan pemanenan tanaman pisang, nenas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":11,"raw_title":"634.77 Kelompok Pisang, Nenas"}]'::jsonb,
            11,
            'Penanaman dan pemanenan tanaman pisang, nenas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.92',
            'Manajemen Kehutanan, Manajemen Hutan',
            NULL,
            '634.92 Manajemen Kehutanan, Manajemen Hutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pengelolaan hutan, manajemen produksi kehutanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.92 Manajemen Kehutanan, Manajemen Hutan"}]'::jsonb,
            12,
            'Pengelolaan hutan, manajemen produksi kehutanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.93',
            'Fasilitas Keamanan Hutan',
            NULL,
            '634.93 Fasilitas Keamanan Hutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Menara pengawas kehutanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.93 Fasilitas Keamanan Hutan"}]'::jsonb,
            12,
            'Menara pengawas kehutanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.95',
            'Penanaman Hutan',
            NULL,
            '634.95 Penanaman Hutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pemeliharaan hutan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.95 Penanaman Hutan"}]'::jsonb,
            12,
            'Pemeliharaan hutan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.96',
            'Kerusakan Hutan',
            NULL,
            '634.96 Kerusakan Hutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kebakaran hutan masuk ke kelas ini."},{"type":"note","text":"Begitu juga teknik penanggulangan kebakaran hutan."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.96 Kerusakan Hutan"}]'::jsonb,
            12,
            'Kebakaran hutan masuk ke kelas ini.
Begitu juga teknik penanggulangan kebakaran hutan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.97',
            'Jenis-jenis Pohon, Jenis-jenis Hutan',
            NULL,
            '634.97 Jenis-jenis Pohon, Jenis-jenis Hutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.97 Jenis-jenis Pohon, Jenis-jenis Hutan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.98',
            'Eksploitasi Hutan',
            NULL,
            '634.98 Eksploitasi Hutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penebangan hutan, perambah hutan masuk ke kelas ini."},{"type":"note","text":"Begitu juga penebangan liar/pembalakan liar."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"634.98 Eksploitasi Hutan"}]'::jsonb,
            13,
            'Penebangan hutan, perambah hutan masuk ke kelas ini.
Begitu juga penebangan liar/pembalakan liar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.99',
            'Kombinasi Pertanian dan Kehutanan',
            NULL,
            '634.99 Kombinasi Pertanian dan Kehutanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tanaman Kebun, Hortikultura"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"634.99 Kombinasi Pertanian dan Kehutanan"}]'::jsonb,
            13,
            'Tanaman Kebun, Hortikultura'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.956'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.956',
            'Penghijauan, Reboisasi',
            NULL,
            '634.956 Penghijauan, Reboisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":12,"raw_title":"634.956 Penghijauan, Reboisasi"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.972'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.972',
            'Hutan Pohon Dikotil, Hutan Pohon Berkayu Keras',
            NULL,
            '634.972 Hutan Pohon Dikotil, Hutan Pohon Berkayu Keras',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Oak, maple masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"634.972 Hutan Pohon Dikotil, Hutan Pohon Berkayu Keras"}]'::jsonb,
            13,
            'Oak, maple masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.973'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.973',
            'Hutan Pohon Dikotil Lainnya',
            NULL,
            '634.973 Hutan Pohon Dikotil Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Jati masuk ke kelas ini."},{"type":"note","text":"Begitu juga sengon."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"634.973 Hutan Pohon Dikotil Lainnya"}]'::jsonb,
            13,
            'Jati masuk ke kelas ini.
Begitu juga sengon.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.974'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.974',
            'Hutan Pohon Monokotil',
            NULL,
            '634.974 Hutan Pohon Monokotil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Palem, sawit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"634.974 Hutan Pohon Monokotil"}]'::jsonb,
            13,
            'Palem, sawit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '634.975'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '634.975',
            'Hutan Pohon Berbiji Telanjang',
            NULL,
            '634.975 Hutan Pohon Berbiji Telanjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '634.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pinus, cemara, cedar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"634.975 Hutan Pohon Berbiji Telanjang"}]'::jsonb,
            13,
            'Pinus, cemara, cedar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 630–634 (Pertanian, Agronomi & Hortikultura) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
