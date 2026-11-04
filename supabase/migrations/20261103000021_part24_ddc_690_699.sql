-- ====================================================================
-- Maktabah Elektronik — DDC 690–699 (Konstruksi Bangunan & Utilitas Bangunan) (Bagian 24 dari 24)
-- Total Entri: 85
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690',
            'Konstruksi Bangunan, Perencanaan, Analisa, Desain Teknik Konstrtuksi Bangunan, Teknik Konstruksi Bangunan, dan',
            NULL,
            '690 Konstruksi Bangunan, Perencanaan, Analisa, Desain Teknik Konstrtuksi Bangunan, Teknik Konstruksi Bangunan, dan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik Dekonstruksi Bangunan"},{"type":"note","text":"Teknik pembuatan dan penghancuran bangunan masuk ke kelas ini."},{"type":"note","text":"Begitu juga teknik bangunan."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang desain dan konstuksi bangunan; kelaskan di 720."},{"type":"exclusion_note","text":"Jangan gunakan untuk teknik meruntuhtuhkan bangunan; kelaskan di 690.26."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690 Konstruksi Bangunan, Perencanaan, Analisa, Desain Teknik Konstrtuksi Bangunan, Teknik Konstruksi Bangunan, dan"}]'::jsonb,
            1,
            'Teknik Dekonstruksi Bangunan
Teknik pembuatan dan penghancuran bangunan masuk ke kelas ini.
Begitu juga teknik bangunan.
Jangan digunakan untuk karya interdisipliner tentang desain dan konstuksi bangunan; kelaskan di 720.
Jangan gunakan untuk teknik meruntuhtuhkan bangunan; kelaskan di 690.26.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.1',
            'Pertukangan Batu, Tukang Batu',
            NULL,
            '693.1 Pertukangan Batu, Tukang Batu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.1 Pertukangan Batu, Tukang Batu"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.8',
            'Teknik Konstruksi Bangunan untuk Tujuan Tertentu',
            NULL,
            '693.8 Teknik Konstruksi Bangunan untuk Tujuan Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.8 Teknik Konstruksi Bangunan untuk Tujuan Tertentu"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.9',
            'Konstruksi Bangunan Menggunakan Material Lainnya',
            NULL,
            '693.9 Konstruksi Bangunan Menggunakan Material Lainnya',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Konstruksi bangunan menggunakan es dan salju masuk ke kelas ini."},{"type":"example","text":"Contoh: igloo, rumah orang Eskimo."},{"type":"note","text":"Pertukangan Kayu"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"693.9 Konstruksi Bangunan Menggunakan Material Lainnya"}]'::jsonb,
            6,
            'Konstruksi bangunan menggunakan es dan salju masuk ke kelas ini.
Contoh: igloo, rumah orang Eskimo.
Pertukangan Kayu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.01',
            'Filsafat dan Teori Teknik Bangunan',
            NULL,
            '690.01 Filsafat dan Teori Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690.01 Filsafat dan Teori Teknik Bangunan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.1',
            'Struktur Bahan Dasar Teknik Bangunan',
            NULL,
            '690.1 Struktur Bahan Dasar Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.1 Struktur Bahan Dasar Teknik Bangunan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.01 - 690.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.01 - 690.09',
            'Subdivisi Standar dari Teknik Bangunan',
            NULL,
            '690.01 - 690.09 Subdivisi Standar dari Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690.01 - 690.09 Subdivisi Standar dari Teknik Bangunan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.2',
            'Aktivitas Umum Teknik Bangunan',
            NULL,
            '690.2 Aktivitas Umum Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.2 Aktivitas Umum Teknik Bangunan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.03',
            'Kamus Teknik Bangunan, Ensiklopedia Teknik Bangunan, Konkordans Teknik Bangunan',
            NULL,
            '690.03 Kamus Teknik Bangunan, Ensiklopedia Teknik Bangunan, Konkordans Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Kamus ilmu pemerintahan, ensiklopedia ilmu pemerintahan, konkordans ilmu pemerintahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690.03 Kamus Teknik Bangunan, Ensiklopedia Teknik Bangunan, Konkordans Teknik Bangunan"}]'::jsonb,
            1,
            'Kamus ilmu pemerintahan, ensiklopedia ilmu pemerintahan, konkordans ilmu pemerintahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.3',
            'Topik Khusus Teknik Bangunan',
            NULL,
            '690.3 Topik Khusus Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.3 Topik Khusus Teknik Bangunan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.4',
            'Bagian-bagian Khusus Teknik Bangunan',
            NULL,
            '690.4 Bagian-bagian Khusus Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Material Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.4 Bagian-bagian Khusus Teknik Bangunan"}]'::jsonb,
            3,
            'Material Bangunan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.05',
            'Terbitan Berseri Teknik Bangunan, Terbitan Berkala Teknik Bangunan',
            NULL,
            '690.05 Terbitan Berseri Teknik Bangunan, Terbitan Berkala Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Majalah teknik bangunan, jurnal teknik bangunan, buletin teknik bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.05 Terbitan Berseri Teknik Bangunan, Terbitan Berkala Teknik Bangunan"}]'::jsonb,
            2,
            'Majalah teknik bangunan, jurnal teknik bangunan, buletin teknik bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.06',
            'Organisasi dan Manajemen Teknik Bangunan',
            NULL,
            '690.06 Organisasi dan Manajemen Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.06 Organisasi dan Manajemen Teknik Bangunan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.07',
            'Pendidikan Teknik Bangunan, Pelatihan Teknik Bangunan',
            NULL,
            '690.07 Pendidikan Teknik Bangunan, Pelatihan Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.07 Pendidikan Teknik Bangunan, Pelatihan Teknik Bangunan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.09',
            'Sejarah Teknik Bangunan, Lokasi Geografis Tertentu Teknik Bangunan',
            NULL,
            '690.09 Sejarah Teknik Bangunan, Lokasi Geografis Tertentu Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: teknik bangunan di Indonesia 690.09598, sejarah teknik bangunan di Indonesia 690.09598."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.09 Sejarah Teknik Bangunan, Lokasi Geografis Tertentu Teknik Bangunan"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: teknik bangunan di Indonesia 690.09598, sejarah teknik bangunan di Indonesia 690.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.025',
            'Direktori Teknik Bangunan',
            NULL,
            '690.025 Direktori Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690.025 Direktori Teknik Bangunan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.028',
            'Alat-alat dan Perlengkapan Teknik Bangunan',
            NULL,
            '690.028 Alat-alat dan Perlengkapan Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690.028 Alat-alat dan Perlengkapan Teknik Bangunan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691',
            'Material Bangunan',
            NULL,
            '691 Material Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Pemilihan bahan material bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"691 Material Bangunan"}]'::jsonb,
            3,
            'Pemilihan bahan material bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '692',
            'Aneka Ragam yang Berhubungan dengan Pekerjaan Konstruksi Bangunan',
            NULL,
            '692 Aneka Ragam yang Berhubungan dengan Pekerjaan Konstruksi Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"692 Aneka Ragam yang Berhubungan dengan Pekerjaan Konstruksi Bangunan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.82',
            'Konstruksi Bangunan Tahan Api',
            NULL,
            '693.82 Konstruksi Bangunan Tahan Api',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.82 Konstruksi Bangunan Tahan Api"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.83',
            'Konstruksi Bangunan Terisolasi',
            NULL,
            '693.83 Konstruksi Bangunan Terisolasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Konstruksi bangunan kedap cuaca ekstrem, konstruksi bangunan kedap suara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.83 Konstruksi Bangunan Terisolasi"}]'::jsonb,
            5,
            'Konstruksi bangunan kedap cuaca ekstrem, konstruksi bangunan kedap suara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.84',
            'Konstruksi Bangunan Anti Hama',
            NULL,
            '693.84 Konstruksi Bangunan Anti Hama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Konstruksi bangunan anti rayap masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.84 Konstruksi Bangunan Anti Hama"}]'::jsonb,
            5,
            'Konstruksi bangunan anti rayap masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.85',
            'Konstruksi Bangunan Tahan Goncangan',
            NULL,
            '693.85 Konstruksi Bangunan Tahan Goncangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.85 Konstruksi Bangunan Tahan Goncangan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.892',
            'Konstruksi Bangunan Tahan Air',
            NULL,
            '693.892 Konstruksi Bangunan Tahan Air',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"693.892 Konstruksi Bangunan Tahan Air"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.893',
            'Konstruksi Bangunan Tahan Lembap',
            NULL,
            '693.893 Konstruksi Bangunan Tahan Lembap',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"693.893 Konstruksi Bangunan Tahan Lembap"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.898'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.898',
            'Konstruksi Bangunan Tahan Petir',
            NULL,
            '693.898 Konstruksi Bangunan Tahan Petir',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"693.898 Konstruksi Bangunan Tahan Petir"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '694'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '694',
            'Pertukangan Kayu, Tukang Kayu',
            NULL,
            '694 Pertukangan Kayu, Tukang Kayu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"694 Pertukangan Kayu, Tukang Kayu"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '695'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '695',
            'Konstruksi Pemasangan Atap',
            NULL,
            '695 Konstruksi Pemasangan Atap',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"695 Konstruksi Pemasangan Atap"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '696'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '696',
            'Pengaturan Energi dan Lingkungan Sekitar Bangunan',
            NULL,
            '696 Pengaturan Energi dan Lingkungan Sekitar Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"696 Pengaturan Energi dan Lingkungan Sekitar Bangunan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697',
            'Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan',
            NULL,
            '697 Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik pemanas ruangan, teknik ventilasi, dan teknik pendingin ruangan atau teknik pemanas ruangan saja masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang teknik pemanas rumah dan teknik pemanasan ruangan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik ventilasi saja; kelaskan di 697.92."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik pendingin ruangan saja; kelaskan di 697.93."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"697 Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan"}]'::jsonb,
            7,
            'Teknik pemanas ruangan, teknik ventilasi, dan teknik pendingin ruangan atau teknik pemanas ruangan saja masuk ke kelas ini.
Karya komprehensif tentang teknik pemanas rumah dan teknik pemanasan ruangan masuk ke kelas ini.
Jangan digunakan untuk teknik ventilasi saja; kelaskan di 697.92.
Jangan digunakan untuk teknik pendingin ruangan saja; kelaskan di 697.93.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698',
            'Penyelesaian dan Tahap Akhir Teknik Bangunan',
            NULL,
            '698 Penyelesaian dan Tahap Akhir Teknik Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"698 Penyelesaian dan Tahap Akhir Teknik Bangunan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '699',
            'Tidak digunakan',
            NULL,
            '699 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"699 Tidak digunakan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.21',
            'Analisis Struktural Teknik Bangunan',
            NULL,
            '690.21 Analisis Struktural Teknik Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Kekuatan bangunan, stabilitas bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.21 Analisis Struktural Teknik Bangunan"}]'::jsonb,
            2,
            'Kekuatan bangunan, stabilitas bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.22',
            'Teknik Keamanan Bangunan',
            NULL,
            '690.22 Teknik Keamanan Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik keamanan konstruksi bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.22 Teknik Keamanan Bangunan"}]'::jsonb,
            2,
            'Teknik keamanan konstruksi bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.24',
            'Perawatan dan Perbaikan Teknik Bangunan',
            NULL,
            '690.24 Perawatan dan Perbaikan Teknik Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Perawatan dan perbaikan bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.24 Perawatan dan Perbaikan Teknik Bangunan"}]'::jsonb,
            3,
            'Perawatan dan perbaikan bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.26',
            'Mengangkat dan Meruntuhkan Bangunan',
            NULL,
            '690.26 Mengangkat dan Meruntuhkan Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.26 Mengangkat dan Meruntuhkan Bangunan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.38',
            'Teknik Bangunan dengan Atrium',
            NULL,
            '690.38 Teknik Bangunan dengan Atrium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik bangunan melingkar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.38 Teknik Bangunan dengan Atrium"}]'::jsonb,
            3,
            'Teknik bangunan melingkar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.072',
            'Riset Penelitian Teknik Bangunan',
            NULL,
            '690.072 Riset Penelitian Teknik Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Eksperimen teknik bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.072 Riset Penelitian Teknik Bangunan"}]'::jsonb,
            2,
            'Eksperimen teknik bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.092',
            'Ahli Teknik Bangunan',
            NULL,
            '690.092 Ahli Teknik Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Nomor opsional: 926.9 biografi ahli teknik bangunan."},{"type":"note","text":"Topik Khusus tentang Teknik Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":2,"raw_title":"690.092 Ahli Teknik Bangunan"}]'::jsonb,
            2,
            'Nomor opsional: 926.9 biografi ahli teknik bangunan.
Topik Khusus tentang Teknik Bangunan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.0285',
            'Pengolahan dan Analisa Data Teknik Bangunan',
            NULL,
            '690.0285 Pengolahan dan Analisa Data Teknik Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Proses komputerisasi teknik bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":1,"raw_title":"690.0285 Pengolahan dan Analisa Data Teknik Bangunan"}]'::jsonb,
            1,
            'Proses komputerisasi teknik bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.338'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.338',
            'Teknik Bangunan Tinggi',
            NULL,
            '690.338 Teknik Bangunan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik pencakar langit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.338 Teknik Bangunan Tinggi"}]'::jsonb,
            3,
            'Teknik pencakar langit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.342',
            'Teknik Bangunan Portabel',
            NULL,
            '690.342 Teknik Bangunan Portabel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Bangunan yang dapat berpindah dan dipindahkan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.342 Teknik Bangunan Portabel"}]'::jsonb,
            3,
            'Bangunan yang dapat berpindah dan dipindahkan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '690.344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '690.344',
            'Teknik Bangunan Temporer',
            NULL,
            '690.344 Teknik Bangunan Temporer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '690.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Bangunan sementara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":3,"raw_title":"690.344 Teknik Bangunan Temporer"}]'::jsonb,
            3,
            'Bangunan sementara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.1',
            'Kayu untuk Bangunan',
            NULL,
            '691.1 Kayu untuk Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.1 Kayu untuk Bangunan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.2',
            'Batu Alami untuk Bangunan',
            NULL,
            '691.2 Batu Alami untuk Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.2 Batu Alami untuk Bangunan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.3',
            'Beton dan Batu Buatan untuk Bangunan',
            NULL,
            '691.3 Beton dan Batu Buatan untuk Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.3 Beton dan Batu Buatan untuk Bangunan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.4',
            'Keramik dan Bahan Bangunan dari Tanah Liat',
            NULL,
            '691.4 Keramik dan Bahan Bangunan dari Tanah Liat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Batu bata, terra-cotta, ubin, batako masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.4 Keramik dan Bahan Bangunan dari Tanah Liat"}]'::jsonb,
            4,
            'Batu bata, terra-cotta, ubin, batako masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.5',
            'Bahan-bahan Perekat untuk Tukang Batu',
            NULL,
            '691.5 Bahan-bahan Perekat untuk Tukang Batu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pertukangan batu; kelaskan di 693.1."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.5 Bahan-bahan Perekat untuk Tukang Batu"}]'::jsonb,
            4,
            'Jangan digunakan untuk pertukangan batu; kelaskan di 693.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.6',
            'Bahan Bangunan dari Kaca',
            NULL,
            '691.6 Bahan Bangunan dari Kaca',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.6 Bahan Bangunan dari Kaca"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.7',
            'Bahan Bangunan dari Logam Besi dan Baja',
            NULL,
            '691.7 Bahan Bangunan dari Logam Besi dan Baja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.7 Bahan Bangunan dari Logam Besi dan Baja"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.8',
            'Bahan Bangunan dari Metal Lainnya',
            NULL,
            '691.8 Bahan Bangunan dari Metal Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Tambahkan pada nomor dasar 691.8 dengan mengikuti angka 669 dalam 662.2 - 669.7."},{"type":"example","text":"Contoh: bahan bangunan dari aluminium 691.8772 (bukan 691.8669772)."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.8 Bahan Bangunan dari Metal Lainnya"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 691.8 dengan mengikuti angka 669 dalam 662.2 - 669.7.
Contoh: bahan bangunan dari aluminium 691.8772 (bukan 691.8669772).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '691.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '691.9',
            'Bahan Bangunan dari Material Lainnya',
            NULL,
            '691.9 Bahan Bangunan dari Material Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Asbes, plastik, aspal masuk ke kelas ini."},{"type":"note","text":"Aneka Ragam yang Berhubungan dengan Pekerjaan Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"691.9 Bahan Bangunan dari Material Lainnya"}]'::jsonb,
            4,
            'Asbes, plastik, aspal masuk ke kelas ini.
Aneka Ragam yang Berhubungan dengan Pekerjaan Konstruksi Bangunan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '692.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '692.1',
            'Rancangan dan Gambar Konstruksi Bangunan',
            NULL,
            '692.1 Rancangan dan Gambar Konstruksi Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Gambar teknik bangunan, sketsa bangunan, cetak biru bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":4,"raw_title":"692.1 Rancangan dan Gambar Konstruksi Bangunan"}]'::jsonb,
            4,
            'Gambar teknik bangunan, sketsa bangunan, cetak biru bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '692.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '692.2',
            'Detail Gambar Konstruksi Bangunan',
            NULL,
            '692.2 Detail Gambar Konstruksi Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Detail gambar teknik bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"692.2 Detail Gambar Konstruksi Bangunan"}]'::jsonb,
            5,
            'Detail gambar teknik bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '692.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '692.3',
            'Spesifikasi Konstruksi Bangunan',
            NULL,
            '692.3 Spesifikasi Konstruksi Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"692.3 Spesifikasi Konstruksi Bangunan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '692.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '692.5',
            'Perkiraan Biaya Tenaga Kerja, Waktu, dan Bahan-bahan',
            NULL,
            '692.5 Perkiraan Biaya Tenaga Kerja, Waktu, dan Bahan-bahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"692.5 Perkiraan Biaya Tenaga Kerja, Waktu, dan Bahan-bahan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '692.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '692.8',
            'Kontrak Karya',
            NULL,
            '692.8 Kontrak Karya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"692.8 Kontrak Karya"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.852',
            'Konstruksi Bangunan Tahan Gempa',
            NULL,
            '693.852 Konstruksi Bangunan Tahan Gempa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.852 Konstruksi Bangunan Tahan Gempa"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '693.854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '693.854',
            'Konstruksi Bangunan Tahan Ledakan',
            NULL,
            '693.854 Konstruksi Bangunan Tahan Ledakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '693.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":5,"raw_title":"693.854 Konstruksi Bangunan Tahan Ledakan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '694.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '694.1',
            'Perencanaan, Analisa, Desain Teknik Pertukangan Kayu',
            NULL,
            '694.1 Perencanaan, Analisa, Desain Teknik Pertukangan Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '694' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"694.1 Perencanaan, Analisa, Desain Teknik Pertukangan Kayu"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '694.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '694.2',
            'Pembuatan Bingkai dari Kayu',
            NULL,
            '694.2 Pembuatan Bingkai dari Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '694' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Konstruksi untuk langit-langit rumah, konstruksi untuk lantai, konstruksi untuk dinding dari kayu masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembuatan kusen, rangka, papan dari kayu."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"694.2 Pembuatan Bingkai dari Kayu"}]'::jsonb,
            6,
            'Konstruksi untuk langit-langit rumah, konstruksi untuk lantai, konstruksi untuk dinding dari kayu masuk ke kelas ini.
Begitu juga pembuatan kusen, rangka, papan dari kayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '694.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '694.6',
            'Pengerjaan Akhir',
            NULL,
            '694.6 Pengerjaan Akhir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '694' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Konstruksi pintu, tangga, jendela, balkon, beranda, pagar dari kayu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyelesaian akhir untuk bagian bangunan yang terbuat dari kayu; kelaskan di 698.3."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":6,"raw_title":"694.6 Pengerjaan Akhir"}]'::jsonb,
            6,
            'Konstruksi pintu, tangga, jendela, balkon, beranda, pagar dari kayu masuk ke kelas ini.
Jangan digunakan untuk penyelesaian akhir untuk bagian bangunan yang terbuat dari kayu; kelaskan di 698.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '696.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '696.1',
            'Pemasangan Pipa Leding',
            NULL,
            '696.1 Pemasangan Pipa Leding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '696' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Instalasi dan desain pipa leding masuk ke kelas ini."},{"type":"note","text":"Begitu juga pemasangan tandon air, pemasangan bak kamar mandi, pemasangan tempat mencuci."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"696.1 Pemasangan Pipa Leding"}]'::jsonb,
            7,
            'Instalasi dan desain pipa leding masuk ke kelas ini.
Begitu juga pemasangan tandon air, pemasangan bak kamar mandi, pemasangan tempat mencuci.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '696.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '696.2',
            'Pemasangan Pipa Gas',
            NULL,
            '696.2 Pemasangan Pipa Gas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '696' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"696.2 Pemasangan Pipa Gas"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '696.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '696.3',
            'Pemasangan Pipa Uap',
            NULL,
            '696.3 Pemasangan Pipa Uap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '696' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"696.3 Pemasangan Pipa Uap"}]'::jsonb,
            7,
            'Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.1',
            'Pemanas Ruangan Menggunakan Pendiangan dan Tungku Perapian',
            NULL,
            '697.1 Pemanas Ruangan Menggunakan Pendiangan dan Tungku Perapian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.1 Pemanas Ruangan Menggunakan Pendiangan dan Tungku Perapian"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.001 - 697.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.001 - 697.009',
            'Subdivisi Standar dari Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan',
            NULL,
            '697.001 - 697.009 Subdivisi Standar dari Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"697.001 - 697.009 Subdivisi Standar dari Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.2',
            'Pemanas Ruangan Menggunakan Pemanas Buatan',
            NULL,
            '697.2 Pemanas Ruangan Menggunakan Pemanas Buatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.2 Pemanas Ruangan Menggunakan Pemanas Buatan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.003',
            'Kamus Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Ensiklopedia Teknik Pemanas',
            NULL,
            '697.003 Kamus Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Ensiklopedia Teknik Pemanas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Konkordans Teknik Pemanas Ruangan, Teknik Ventilasi, dan"},{"type":"note","text":"Teknik Pendingin Ruangan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"697.003 Kamus Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Ensiklopedia Teknik Pemanas"}]'::jsonb,
            7,
            'Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Konkordans Teknik Pemanas Ruangan, Teknik Ventilasi, dan
Teknik Pendingin Ruangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.3',
            'Pemanas Udara',
            NULL,
            '697.3 Pemanas Udara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.3 Pemanas Udara"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.4',
            'Pemanas Air',
            NULL,
            '697.4 Pemanas Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.4 Pemanas Air"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.005',
            'Terbitan Berseri Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Terbitan Berkala Teknik',
            NULL,
            '697.005 Terbitan Berseri Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Terbitan Berkala Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan"},{"type":"note","text":"Majalah teknik pemanas ruangan, teknik ventilasi, dan teknik pendingin ruangan; jurnal teknik pemanas ruangan, teknik ventilasi, dan"},{"type":"note","text":"teknik pendingin ruangan; buletin teknik pemanas ruangan, teknik ventilasi, dan teknik pendingin ruangan masuk ke kelas ini."},{"type":"note","text":"Macam-macam Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":7,"raw_title":"697.005 Terbitan Berseri Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan; Terbitan Berkala Teknik"}]'::jsonb,
            7,
            'Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan
Majalah teknik pemanas ruangan, teknik ventilasi, dan teknik pendingin ruangan; jurnal teknik pemanas ruangan, teknik ventilasi, dan
teknik pendingin ruangan; buletin teknik pemanas ruangan, teknik ventilasi, dan teknik pendingin ruangan masuk ke kelas ini.
Macam-macam Teknik Pemanas Ruangan, Teknik Ventilasi, dan Teknik Pendingin Ruangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.5',
            'Pemanas Uap',
            NULL,
            '697.5 Pemanas Uap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.5 Pemanas Uap"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.7',
            'Alat Pemanas Lainnya',
            NULL,
            '697.7 Alat Pemanas Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Pemanas bertenaga matahari masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.7 Alat Pemanas Lainnya"}]'::jsonb,
            8,
            'Pemanas bertenaga matahari masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.92',
            'Teknik Ventilasi',
            NULL,
            '697.92 Teknik Ventilasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.92 Teknik Ventilasi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.93',
            'Teknik Pendingin Ruangan',
            NULL,
            '697.93 Teknik Pendingin Ruangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.93 Teknik Pendingin Ruangan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '697.95 - 697.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '697.95 - 697.98',
            'Teknik Pemanas, Teknik Ventilasi, Teknik Pendingin Ruangan untuk Gedung Tertentu',
            NULL,
            '697.95 - 697.98 Teknik Pemanas, Teknik Ventilasi, Teknik Pendingin Ruangan untuk Gedung Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '697' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Tambahkan pada nomor dasar 697.9 dengan mengikuti angka 72 dalam 725 - 728."},{"type":"example","text":"Contoh: pemanas, ventilasi, pendingin ruangan untuk gedung industri 697.954 (bukan 697.97254)."},{"type":"note","text":"Penyelesaian dan Tahap Akhir Teknik Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":8,"raw_title":"697.95 - 697.98 Teknik Pemanas, Teknik Ventilasi, Teknik Pendingin Ruangan untuk Gedung Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 697.9 dengan mengikuti angka 72 dalam 725 - 728.
Contoh: pemanas, ventilasi, pendingin ruangan untuk gedung industri 697.954 (bukan 697.97254).
Penyelesaian dan Tahap Akhir Teknik Bangunan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.1',
            'Teknik Mengecat dan Teknik Pengecatan Bangunan',
            NULL,
            '698.1 Teknik Mengecat dan Teknik Pengecatan Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.1 Teknik Mengecat dan Teknik Pengecatan Bangunan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.2',
            'Melabur dan Mengapur Bangunan',
            NULL,
            '698.2 Melabur dan Mengapur Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.2 Melabur dan Mengapur Bangunan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.3',
            'Penyelesaian Akhir untuk Bagian Bangunan yang Terbuat dari Kayu',
            NULL,
            '698.3 Penyelesaian Akhir untuk Bagian Bangunan yang Terbuat dari Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik pelitur, teknik vernis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.3 Penyelesaian Akhir untuk Bagian Bangunan yang Terbuat dari Kayu"}]'::jsonb,
            9,
            'Teknik pelitur, teknik vernis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.5',
            'Pemasangan Kaca Jendela Bangunan',
            NULL,
            '698.5 Pemasangan Kaca Jendela Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik memasang kaca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.5 Pemasangan Kaca Jendela Bangunan"}]'::jsonb,
            9,
            'Teknik memasang kaca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.6',
            'Pemasangan Kertas Dinding',
            NULL,
            '698.6 Pemasangan Kertas Dinding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik memasang wall paper masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.6 Pemasangan Kertas Dinding"}]'::jsonb,
            9,
            'Teknik memasang wall paper masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.9',
            'Pemasangan Penutup Lantai',
            NULL,
            '698.9 Pemasangan Penutup Lantai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"},{"type":"note","text":"Teknik memasang penutup lantai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.9 Pemasangan Penutup Lantai"}]'::jsonb,
            9,
            'Teknik memasang penutup lantai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.12',
            'Pengecatan Luar Ruangan',
            NULL,
            '698.12 Pengecatan Luar Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.12 Pengecatan Luar Ruangan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '698.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '698.14',
            'Pengecatan Dalam Ruangan',
            NULL,
            '698.14 Pengecatan Dalam Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '698.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Konstruksi Bangunan"}]'::jsonb,
            '[{"file":"Kelas 690-699.pdf","page":9,"raw_title":"698.14 Pengecatan Dalam Ruangan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 690–699 (Konstruksi Bangunan & Utilitas Bangunan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
