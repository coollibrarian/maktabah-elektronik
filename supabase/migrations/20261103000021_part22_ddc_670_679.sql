-- ====================================================================
-- Maktabah Elektronik — DDC 670–679 (Manufaktur Pabrikasi, Kayu, Kertas & Tekstil) (Bagian 22 dari 24)
-- Total Entri: 73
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670',
            'Manufaktur, Perpabrikan',
            NULL,
            '670 Manufaktur, Perpabrikan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Perencanaan dan desain produk manufaktur, perencanaan dan desain produk pabrik, produk yang dihasilkan pabrik, pabrik-pabrik"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Begitu juga teknik industri/teknologi industri."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670 Manufaktur, Perpabrikan"}]'::jsonb,
            1,
            'Perencanaan dan desain produk manufaktur, perencanaan dan desain produk pabrik, produk yang dihasilkan pabrik, pabrik-pabrik
masuk ke kelas ini.
Begitu juga teknik industri/teknologi industri.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.1',
            'Filsafat dan Teori Manufaktur',
            NULL,
            '670.1 Filsafat dan Teori Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670.1 Filsafat dan Teori Manufaktur"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.1 - 670.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.1 - 670.09',
            'Subdivisi Standar dari Manufaktur',
            NULL,
            '670.1 - 670.09 Subdivisi Standar dari Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670.1 - 670.09 Subdivisi Standar dari Manufaktur"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.03',
            'Kamus Manufaktur, Ensiklopedia Manufaktur, Konkordans Manufaktur',
            NULL,
            '670.03 Kamus Manufaktur, Ensiklopedia Manufaktur, Konkordans Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Kamus perpabrikan, ensiklopedia perpabrikan, konkordans perpabrikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670.03 Kamus Manufaktur, Ensiklopedia Manufaktur, Konkordans Manufaktur"}]'::jsonb,
            1,
            'Kamus perpabrikan, ensiklopedia perpabrikan, konkordans perpabrikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.5',
            'Terbitan Berseri Manufaktur, Terbitan Berkala Manufaktur',
            NULL,
            '670.5 Terbitan Berseri Manufaktur, Terbitan Berkala Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Majalah manufaktur, jurnal manufaktur, buletin manufaktur, majalah perpabrikan, jurnal perpabrikan, buletin perpabrikan masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"670.5 Terbitan Berseri Manufaktur, Terbitan Berkala Manufaktur"}]'::jsonb,
            2,
            'Majalah manufaktur, jurnal manufaktur, buletin manufaktur, majalah perpabrikan, jurnal perpabrikan, buletin perpabrikan masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.9',
            'Sejarah Manufaktur, Lokasi Geografis Tertentu Manufaktur',
            NULL,
            '670.9 Sejarah Manufaktur, Lokasi Geografis Tertentu Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Sejarah perpabrikan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh:manufaktur di Indonesia 670.9598, sejarah perpabrikan di Indonesia 670.9598."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"670.9 Sejarah Manufaktur, Lokasi Geografis Tertentu Manufaktur"}]'::jsonb,
            2,
            'Sejarah perpabrikan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh:manufaktur di Indonesia 670.9598, sejarah perpabrikan di Indonesia 670.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.025',
            'Direktori Manufaktur',
            NULL,
            '670.025 Direktori Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670.025 Direktori Manufaktur"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.42',
            'Teknik Operasi Pabrik, Teknik Operasi Produksi',
            NULL,
            '670.42 Teknik Operasi Pabrik, Teknik Operasi Produksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Mesin pabrik, mesin assembling masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670.42 Teknik Operasi Pabrik, Teknik Operasi Produksi"}]'::jsonb,
            1,
            'Mesin pabrik, mesin assembling masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.0285',
            'Pengolahan dan Analisa Data Manufaktur',
            NULL,
            '670.0285 Pengolahan dan Analisa Data Manufaktur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pengolahan dan analisa data produksi pabrik masuk ke kelas ini."},{"type":"note","text":"Begitu juga sistem manufaktur terintegrasi komputer/CIM."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":1,"raw_title":"670.0285 Pengolahan dan Analisa Data Manufaktur"}]'::jsonb,
            1,
            'Pengolahan dan analisa data produksi pabrik masuk ke kelas ini.
Begitu juga sistem manufaktur terintegrasi komputer/CIM.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671',
            'Pemrosesan Logam dan Produk Utama Logam',
            NULL,
            '671 Pemrosesan Logam dan Produk Utama Logam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pabrik logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"671 Pemrosesan Logam dan Produk Utama Logam"}]'::jsonb,
            2,
            'Pabrik logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '672'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '672',
            'Pabrik Besi dan Baja',
            NULL,
            '672 Pabrik Besi dan Baja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Proses produksi besi dan baja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"672 Pabrik Besi dan Baja"}]'::jsonb,
            3,
            'Proses produksi besi dan baja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '673',
            'Pabrik Logam Bukan Besi',
            NULL,
            '673 Pabrik Logam Bukan Besi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Proses produksi logam bukan besi masuk ke kelas ini."},{"type":"note","text":"Teknologi Perkayuan"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"673 Pabrik Logam Bukan Besi"}]'::jsonb,
            3,
            'Proses produksi logam bukan besi masuk ke kelas ini.
Teknologi Perkayuan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674',
            'Teknologi Perkayuan, Teknologi Kayu',
            NULL,
            '674 Teknologi Perkayuan, Teknologi Kayu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Karya komprehensif tentang teknologi kayu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674 Teknologi Perkayuan, Teknologi Kayu"}]'::jsonb,
            4,
            'Karya komprehensif tentang teknologi kayu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '675'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '675',
            'Pemrosesan Kulit dan Bulu',
            NULL,
            '675 Pemrosesan Kulit dan Bulu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"exclusion_note","text":"Jangan digunakan untuk pemrosesan kulit saja; kelaskan di 675.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk pemrosesan bulu saja; kelaskan di 675.3."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"675 Pemrosesan Kulit dan Bulu"}]'::jsonb,
            5,
            'Jangan digunakan untuk pemrosesan kulit saja; kelaskan di 675.2.
Jangan digunakan untuk pemrosesan bulu saja; kelaskan di 675.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '676'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '676',
            'Teknologi Bubur Kayu dan Kertas',
            NULL,
            '676 Teknologi Bubur Kayu dan Kertas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Karya komprehensif tentang kertas, produk kertas, dan pemrosesan bahan kertas masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi bubur kayu saja; kelaskan di 676.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi kertas; kelaskan di 676.2."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"676 Teknologi Bubur Kayu dan Kertas"}]'::jsonb,
            5,
            'Karya komprehensif tentang kertas, produk kertas, dan pemrosesan bahan kertas masuk ke kelas ini.
Jangan digunakan untuk teknologi bubur kayu saja; kelaskan di 676.1.
Jangan digunakan untuk teknologi kertas; kelaskan di 676.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677',
            'Teknologi Tekstil',
            NULL,
            '677 Teknologi Tekstil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Karya komprehensif tentang manufaktur tekstil, pabrik tekstil, produksi tekstil, industri teksil masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"677 Teknologi Tekstil"}]'::jsonb,
            6,
            'Karya komprehensif tentang manufaktur tekstil, pabrik tekstil, produksi tekstil, industri teksil masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678',
            'Produk Elastometer',
            NULL,
            '678 Produk Elastometer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Produk berbahan elastis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678 Produk Elastometer"}]'::jsonb,
            8,
            'Produk berbahan elastis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '679'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '679',
            'Produk dari Bahan Khusus',
            NULL,
            '679 Produk dari Bahan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"679 Produk dari Bahan Khusus"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.92',
            'Ahli Manufaktur, Ahli Perpabrikan',
            NULL,
            '670.92 Ahli Manufaktur, Ahli Perpabrikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Nomor opsional: 926.7 biografi ahli manufaktur, biografi ahli perpabrikan."},{"type":"note","text":"Pemrosesan Logam dan Produk Utama Logam"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"670.92 Ahli Manufaktur, Ahli Perpabrikan"}]'::jsonb,
            2,
            'Nomor opsional: 926.7 biografi ahli manufaktur, biografi ahli perpabrikan.
Pemrosesan Logam dan Produk Utama Logam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '670.427'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '670.427',
            'Mekanisasi dan Otomatisasi Pabrik',
            NULL,
            '670.427 Mekanisasi dan Otomatisasi Pabrik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '670.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Robot pabrik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"670.427 Mekanisasi dan Otomatisasi Pabrik"}]'::jsonb,
            2,
            'Robot pabrik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.2',
            'Penuangan Logam',
            NULL,
            '671.2 Penuangan Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Perundagian, peleburan logam, pencairan logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"671.2 Penuangan Logam"}]'::jsonb,
            2,
            'Perundagian, peleburan logam, pencairan logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.3',
            'Pemrosesan Logam Secara Mekanis dan Proses yang Berkaitan',
            NULL,
            '671.3 Pemrosesan Logam Secara Mekanis dan Proses yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"671.3 Pemrosesan Logam Secara Mekanis dan Proses yang Berkaitan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.4',
            'Pemrosesan Logam Secara Elektronis',
            NULL,
            '671.4 Pemrosesan Logam Secara Elektronis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":2,"raw_title":"671.4 Pemrosesan Logam Secara Elektronis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.5',
            'Menyatukan dan Memotong Logam',
            NULL,
            '671.5 Menyatukan dan Memotong Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Menyatukan dan memotong logam atau menyatukan logam saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk memotong logam saja; kelaskan di 671.53."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.5 Menyatukan dan Memotong Logam"}]'::jsonb,
            3,
            'Menyatukan dan memotong logam atau menyatukan logam saja masuk ke kelas ini.
Jangan digunakan untuk memotong logam saja; kelaskan di 671.53.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.7',
            'Penyelesaian Pengerjaan Permukaan Logam',
            NULL,
            '671.7 Penyelesaian Pengerjaan Permukaan Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Melapisi permukaan logam, membersihkan permukaan logam, menggosok permukaan logam, menyemprot logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.7 Penyelesaian Pengerjaan Permukaan Logam"}]'::jsonb,
            3,
            'Melapisi permukaan logam, membersihkan permukaan logam, menggosok permukaan logam, menyemprot logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.8',
            'Produk Utama Pabrik Logam',
            NULL,
            '671.8 Produk Utama Pabrik Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Karya komprehensif tentang teknologi produksi logam masuk ke kelas ini."},{"type":"note","text":"Begitu juga logam press, tempa, produk pipa, produk kabel, bubuk logam."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.8 Produk Utama Pabrik Logam"}]'::jsonb,
            3,
            'Karya komprehensif tentang teknologi produksi logam masuk ke kelas ini.
Begitu juga logam press, tempa, produk pipa, produk kabel, bubuk logam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.1',
            'Struktur Kayu, Susunan Kimia Kayu, Tipe Kayu, Jenis Kayu',
            NULL,
            '674.1 Struktur Kayu, Susunan Kimia Kayu, Tipe Kayu, Jenis Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.1 Struktur Kayu, Susunan Kimia Kayu, Tipe Kayu, Jenis Kayu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.01 - 674.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.01 - 674.09',
            'Subdivisi Standar dari Teknologi Perkayuan',
            NULL,
            '674.01 - 674.09 Subdivisi Standar dari Teknologi Perkayuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.01 - 674.09 Subdivisi Standar dari Teknologi Perkayuan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.2',
            'Operasi Penggergajian Kayu',
            NULL,
            '674.2 Operasi Penggergajian Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.2 Operasi Penggergajian Kayu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.03',
            'Kamus Teknologi Perkayuan, Ensiklopedia Teknologi Perkayuan, Konkordans Teknologi Perkayuan',
            NULL,
            '674.03 Kamus Teknologi Perkayuan, Ensiklopedia Teknologi Perkayuan, Konkordans Teknologi Perkayuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.03 Kamus Teknologi Perkayuan, Ensiklopedia Teknologi Perkayuan, Konkordans Teknologi Perkayuan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.3',
            'Penyimpanan dan Pengeringan Kayu',
            NULL,
            '674.3 Penyimpanan dan Pengeringan Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.3 Penyimpanan dan Pengeringan Kayu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.4',
            'Hasil Produksi Kayu Olahan',
            NULL,
            '674.4 Hasil Produksi Kayu Olahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.4 Hasil Produksi Kayu Olahan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.05',
            'Terbitan Berseri Teknologi Perkayuan, Terbitan Berkala Teknologi Perkayuan',
            NULL,
            '674.05 Terbitan Berseri Teknologi Perkayuan, Terbitan Berkala Teknologi Perkayuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Majalah teknologi perkayuan, jurnal teknologi perkayuan, buletin teknologi perkayuan masuk ke kelas ini."},{"type":"note","text":"Aneka Ragam tentang Teknologi Perkayuan"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.05 Terbitan Berseri Teknologi Perkayuan, Terbitan Berkala Teknologi Perkayuan"}]'::jsonb,
            4,
            'Majalah teknologi perkayuan, jurnal teknologi perkayuan, buletin teknologi perkayuan masuk ke kelas ini.
Aneka Ragam tentang Teknologi Perkayuan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.5',
            'Penggolongan Kayu Menurut Mutu',
            NULL,
            '674.5 Penggolongan Kayu Menurut Mutu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Spesifikasi kayu, klasifikasi kayu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.5 Penggolongan Kayu Menurut Mutu"}]'::jsonb,
            4,
            'Spesifikasi kayu, klasifikasi kayu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.8',
            'Produk Kayu, Industri Kayu',
            NULL,
            '674.8 Produk Kayu, Industri Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Kayu lapis, tripleks, tusuk gigi, kayu untuk pensil, kayu untuk peralatan rumah tangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"674.8 Produk Kayu, Industri Kayu"}]'::jsonb,
            5,
            'Kayu lapis, tripleks, tusuk gigi, kayu untuk pensil, kayu untuk peralatan rumah tangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.9',
            'Teknologi Gabus',
            NULL,
            '674.9 Teknologi Gabus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Produksi gabus, industri gabus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"674.9 Teknologi Gabus"}]'::jsonb,
            5,
            'Produksi gabus, industri gabus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '674.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '674.025',
            'Direktori Teknologi Perkayuan',
            NULL,
            '674.025 Direktori Teknologi Perkayuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '674' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":4,"raw_title":"674.025 Direktori Teknologi Perkayuan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '675.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '675.2',
            'Pabrik Kulit',
            NULL,
            '675.2 Pabrik Kulit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '675' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pemrosesan kulit, pengolahan kulit, industri kulit masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk produk barang-barang dari kulit dan bulu; kelaskan di 685."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"675.2 Pabrik Kulit"}]'::jsonb,
            5,
            'Pemrosesan kulit, pengolahan kulit, industri kulit masuk ke kelas ini.
Jangan digunakan untuk produk barang-barang dari kulit dan bulu; kelaskan di 685.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '675.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '675.3',
            'Pabrik Bulu',
            NULL,
            '675.3 Pabrik Bulu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '675' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pemrosesan bulu, pengolahan bulu, industri bulu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk produk barang-barang dari kulit dan bulu; kelaskan di 685."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"675.3 Pabrik Bulu"}]'::jsonb,
            5,
            'Pemrosesan bulu, pengolahan bulu, industri bulu masuk ke kelas ini.
Jangan digunakan untuk produk barang-barang dari kulit dan bulu; kelaskan di 685.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '675.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '675.4',
            'Pabrik Kulit Imitasi',
            NULL,
            '675.4 Pabrik Kulit Imitasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '675' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pengolahan kulit imitasi, industri kulit imitasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"675.4 Pabrik Kulit Imitasi"}]'::jsonb,
            5,
            'Pengolahan kulit imitasi, industri kulit imitasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '676.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '676.1',
            'Teknologi Bubur Kayu',
            NULL,
            '676.1 Teknologi Bubur Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '676' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pengolahan bubur kayu, industri bubur kayu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":5,"raw_title":"676.1 Teknologi Bubur Kayu"}]'::jsonb,
            5,
            'Pengolahan bubur kayu, industri bubur kayu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '676.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '676.2',
            'Produk Kertas, Produksi Kertas',
            NULL,
            '676.2 Produk Kertas, Produksi Kertas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '676' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pabrik kertas, pengolahan kertas, industri kertas masuk ke kelas ini."},{"type":"note","text":"Begitu juga tipe dan jenis kertas (kertas untuk pencetakan uang, kertas untuk buku, kertas tissue)."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"676.2 Produk Kertas, Produksi Kertas"}]'::jsonb,
            6,
            'Pabrik kertas, pengolahan kertas, industri kertas masuk ke kelas ini.
Begitu juga tipe dan jenis kertas (kertas untuk pencetakan uang, kertas untuk buku, kertas tissue).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '676.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '676.3',
            'Kertas Kardus, Kardus',
            NULL,
            '676.3 Kertas Kardus, Kardus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '676' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"676.3 Kertas Kardus, Kardus"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.1',
            'Tekstil dari Serat Tumbuhan',
            NULL,
            '677.1 Tekstil dari Serat Tumbuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Tekstil dari yute dan rami masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.1 Tekstil dari Serat Tumbuhan"}]'::jsonb,
            7,
            'Tekstil dari yute dan rami masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.001 - 677.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.001 - 677.009',
            'Subdivisi Standar dari Tekstil',
            NULL,
            '677.001 - 677.009 Subdivisi Standar dari Tekstil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"677.001 - 677.009 Subdivisi Standar dari Tekstil"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.2',
            'Tekstil dari Kapas',
            NULL,
            '677.2 Tekstil dari Kapas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Tekstil tenunan dari kapas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.2 Tekstil dari Kapas"}]'::jsonb,
            7,
            'Tekstil tenunan dari kapas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.003',
            'Kamus Tekstil, Ensiklopedia Tekstil, Konkordans Tekstil',
            NULL,
            '677.003 Kamus Tekstil, Ensiklopedia Tekstil, Konkordans Tekstil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"677.003 Kamus Tekstil, Ensiklopedia Tekstil, Konkordans Tekstil"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.3',
            'Tekstil dari Serat Hewan',
            NULL,
            '677.3 Tekstil dari Serat Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Tekstil dari wol domba dan ulat sutera masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.3 Tekstil dari Serat Hewan"}]'::jsonb,
            7,
            'Tekstil dari wol domba dan ulat sutera masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.4',
            'Tekstil dari Serat Buatan',
            NULL,
            '677.4 Tekstil dari Serat Buatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Tekstil dari selulose, nylon, polyester, vinyl masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.4 Tekstil dari Serat Buatan"}]'::jsonb,
            7,
            'Tekstil dari selulose, nylon, polyester, vinyl masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.005',
            'Terbitan Berseri Tekstil, Terbitan Berkala Tekstil',
            NULL,
            '677.005 Terbitan Berseri Tekstil, Terbitan Berkala Tekstil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Majalah tekstil, jurnal tekstil, buletin tekstil masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"677.005 Terbitan Berseri Tekstil, Terbitan Berkala Tekstil"}]'::jsonb,
            6,
            'Majalah tekstil, jurnal tekstil, buletin tekstil masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.5',
            'Tekstil dari Serat Khusus',
            NULL,
            '677.5 Tekstil dari Serat Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Tekstil dari serat asbestos, tekstil dari fiber glass, tekstil dari bambu, tekstil dari rafia, tekstil dari rotan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.5 Tekstil dari Serat Khusus"}]'::jsonb,
            7,
            'Tekstil dari serat asbestos, tekstil dari fiber glass, tekstil dari bambu, tekstil dari rafia, tekstil dari rotan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.6',
            'Tekstil yang Diproses Khusus',
            NULL,
            '677.6 Tekstil yang Diproses Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Flanel, laken, karpet, permadani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.6 Tekstil yang Diproses Khusus"}]'::jsonb,
            7,
            'Flanel, laken, karpet, permadani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.7',
            'Produksi Tali-temali, Renda, dan Produk yang Berkaitan',
            NULL,
            '677.7 Produksi Tali-temali, Renda, dan Produk yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Benang, pita, renda buatan pabrik, sulam buatan pabrik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.7 Produksi Tali-temali, Renda, dan Produk yang Berkaitan"}]'::jsonb,
            7,
            'Benang, pita, renda buatan pabrik, sulam buatan pabrik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.8',
            'Kasa Perban, Pembalut, Serbet untuk Kesehatan',
            NULL,
            '677.8 Kasa Perban, Pembalut, Serbet untuk Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pembalut wanita masuk ke kelas ini."},{"type":"note","text":"Begitu juga diapers."},{"type":"note","text":"Produk Elastometer"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":7,"raw_title":"677.8 Kasa Perban, Pembalut, Serbet untuk Kesehatan"}]'::jsonb,
            7,
            'Pembalut wanita masuk ke kelas ini.
Begitu juga diapers.
Produk Elastometer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.009',
            'Sejarah Tekstil, Lokasi Geografis Tertentu Tekstil',
            NULL,
            '677.009 Sejarah Tekstil, Lokasi Geografis Tertentu Tekstil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh:tekstil di Indonesia 677.009598, sejarah tekstil di Indonesia 677.009598."},{"type":"note","text":"Tekstil dari Komposisi Khusus"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"677.009 Sejarah Tekstil, Lokasi Geografis Tertentu Tekstil"}]'::jsonb,
            6,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh:tekstil di Indonesia 677.009598, sejarah tekstil di Indonesia 677.009598.
Tekstil dari Komposisi Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '677.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '677.0025',
            'Direktori Tekstil',
            NULL,
            '677.0025 Direktori Tekstil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '677' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"677.0025 Direktori Tekstil"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.2',
            'Teknologi Karet',
            NULL,
            '678.2 Teknologi Karet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pengolahan karet, industri karet masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.2 Teknologi Karet"}]'::jsonb,
            8,
            'Pengolahan karet, industri karet masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.3',
            'Produk dari Karet, Produksi Karet, Industri Karet',
            NULL,
            '678.3 Produk dari Karet, Produksi Karet, Industri Karet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Ban, roda, gelang karet, sol karet, sepatu karet, sandal karet, boot karet masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.3 Produk dari Karet, Produksi Karet, Industri Karet"}]'::jsonb,
            8,
            'Ban, roda, gelang karet, sol karet, sepatu karet, sandal karet, boot karet masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.4',
            'Sifat-sifat Karet',
            NULL,
            '678.4 Sifat-sifat Karet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.4 Sifat-sifat Karet"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.5',
            'Lateks',
            NULL,
            '678.5 Lateks',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Teknologi lateks, produk dari lateks, produksi lateks, industri lateks masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.5 Lateks"}]'::jsonb,
            8,
            'Teknologi lateks, produk dari lateks, produksi lateks, industri lateks masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.6',
            'Bahan Karet Alami',
            NULL,
            '678.6 Bahan Karet Alami',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.6 Bahan Karet Alami"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.7',
            'Bahan Karet Sintetis',
            NULL,
            '678.7 Bahan Karet Sintetis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.7 Bahan Karet Sintetis"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '679.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '679.6',
            'Produk Sapu, Sikat, Alat Pengepel',
            NULL,
            '679.6 Produk Sapu, Sikat, Alat Pengepel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '679' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"679.6 Produk Sapu, Sikat, Alat Pengepel"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '679.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '679.7',
            'Produk Berbahan Tembakau, Produksi Tembakau, Produksi Rokok',
            NULL,
            '679.7 Produk Berbahan Tembakau, Produksi Tembakau, Produksi Rokok',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '679' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Produk rokok, sigaret, cerutu masuk ke kelas ini."},{"type":"note","text":"Begitu juga pabrik rokok, industri rokok."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":9,"raw_title":"679.7 Produk Berbahan Tembakau, Produksi Tembakau, Produksi Rokok"}]'::jsonb,
            9,
            'Produk rokok, sigaret, cerutu masuk ke kelas ini.
Begitu juga pabrik rokok, industri rokok.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '679.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '679.43',
            'Produk dari Gading',
            NULL,
            '679.43 Produk dari Gading',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '679' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"679.43 Produk dari Gading"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.52',
            'Las, Mengelas, Pengelasan',
            NULL,
            '671.52 Las, Mengelas, Pengelasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Pengelasan listrik, pengelasan karbit masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengelasan bawah air."}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.52 Las, Mengelas, Pengelasan"}]'::jsonb,
            3,
            'Pengelasan listrik, pengelasan karbit masuk ke kelas ini.
Begitu juga pengelasan bawah air.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.53',
            'Memotong Logam, Pemotongan Logam',
            NULL,
            '671.53 Memotong Logam, Pemotongan Logam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.53 Memotong Logam, Pemotongan Logam"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.56',
            'Solder, Menyolder, Penyolderan, Patri, Mematri, Pematrian',
            NULL,
            '671.56 Solder, Menyolder, Penyolderan, Patri, Mematri, Pematrian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.56 Solder, Menyolder, Penyolderan, Patri, Mematri, Pematrian"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.58',
            'Mengikat Logam',
            NULL,
            '671.58 Mengikat Logam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.58 Mengikat Logam"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '671.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '671.59',
            'Menarik Logam',
            NULL,
            '671.59 Menarik Logam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '671.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":3,"raw_title":"671.59 Menarik Logam"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '676.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '676.32',
            'Kertas Kotak dan Kertas Karton',
            NULL,
            '676.32 Kertas Kotak dan Kertas Karton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '676.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"},{"type":"note","text":"Teknologi Tekstil"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"676.32 Kertas Kotak dan Kertas Karton"}]'::jsonb,
            6,
            'Teknologi Tekstil'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '676.142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '676.142',
            'Daur Ulang Kertas',
            NULL,
            '676.142 Daur Ulang Kertas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '676.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":6,"raw_title":"676.142 Daur Ulang Kertas"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '678.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '678.71',
            'Bahan Lateks Sintetis',
            NULL,
            '678.71 Bahan Lateks Sintetis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '678.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manufaktur"}]'::jsonb,
            '[{"file":"Kelas 670-679.pdf","page":8,"raw_title":"678.71 Bahan Lateks Sintetis"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 670–679 (Manufaktur Pabrikasi, Kayu, Kertas & Tekstil) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
