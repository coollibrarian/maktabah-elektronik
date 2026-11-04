-- ====================================================================
-- Maktabah Elektronik — DDC 796.0–796.3 (Olahraga Atletik, Basket, Voli & Sepak Bola) (Bagian 12 dari 13)
-- Total Entri: 112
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796',
            'Atletik dan Olahraga Luar Ruangan',
            NULL,
            '796 Atletik dan Olahraga Luar Ruangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Atletik dan olahraga luar ruangan atau atletik saja masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang olahraga masuk ke kelas ini."},{"type":"note","text":"Kebijakan pemerintah tentang olahraga, undang-undang olahraga masuk ke kelas ini."},{"type":"note","text":"Begitu juga pentathlon."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"796 Atletik dan Olahraga Luar Ruangan"}]'::jsonb,
            13,
            'Atletik dan olahraga luar ruangan atau atletik saja masuk ke kelas ini.
Karya komprehensif tentang olahraga masuk ke kelas ini.
Kebijakan pemerintah tentang olahraga, undang-undang olahraga masuk ke kelas ini.
Begitu juga pentathlon.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.01',
            'Filsafat dan Teori Olahraga',
            NULL,
            '796.01 Filsafat dan Teori Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.01 Filsafat dan Teori Olahraga"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.1',
            'Aneka Ragam Permainan',
            NULL,
            '796.1 Aneka Ragam Permainan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Olahraga permainan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.1 Aneka Ragam Permainan"}]'::jsonb,
            15,
            'Olahraga permainan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.01 - 796.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.01 - 796.09',
            'Subdivisi Standar dari Olahraga',
            NULL,
            '796.01 - 796.09 Subdivisi Standar dari Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.01 - 796.09 Subdivisi Standar dari Olahraga"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.2',
            'Permainan Olahraga yang Menggunakan Alat',
            NULL,
            '796.2 Permainan Olahraga yang Menggunakan Alat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Frisbee, marble, yo-yo, roller skating, skateboard/luncur papan, sepatu roda, petanque masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.2 Permainan Olahraga yang Menggunakan Alat"}]'::jsonb,
            16,
            'Frisbee, marble, yo-yo, roller skating, skateboard/luncur papan, sepatu roda, petanque masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.03',
            'Kamus Olahraga, Ensiklopedia Olahraga, Konkordans Olahraga',
            NULL,
            '796.03 Kamus Olahraga, Ensiklopedia Olahraga, Konkordans Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.03 Kamus Olahraga, Ensiklopedia Olahraga, Konkordans Olahraga"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.04',
            'Jenis-jenis Olahraga Umum dan Keolahragaan',
            NULL,
            '796.04 Jenis-jenis Olahraga Umum dan Keolahragaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Olahraga untuk amatir, olahraga untuk mahasiswa, olahraga untuk profesional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.04 Jenis-jenis Olahraga Umum dan Keolahragaan"}]'::jsonb,
            14,
            'Olahraga untuk amatir, olahraga untuk mahasiswa, olahraga untuk profesional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.05',
            'Terbitan Berseri Olahraga, Terbitan Berkala Olahraga',
            NULL,
            '796.05 Terbitan Berseri Olahraga, Terbitan Berkala Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah olahraga, jurnal olahraga, buletin olahraga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.05 Terbitan Berseri Olahraga, Terbitan Berkala Olahraga"}]'::jsonb,
            14,
            'Majalah olahraga, jurnal olahraga, buletin olahraga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.06',
            'Organisasi Olahraga',
            NULL,
            '796.06 Organisasi Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.060 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Komite Olahraga Nasional Indonesia/KONI Pusat 796.060598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 796.060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Komite Olahraga Nasional Indonesia cabang Kota Bandung 796.0605982432 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.06 Organisasi Olahraga"}]'::jsonb,
            14,
            'Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.060 notasi 3 - 9 dari Tabel 2 .
Contoh: Komite Olahraga Nasional Indonesia/KONI Pusat 796.060598 .
Tambahkan pada nomor dasar 796.060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Komite Olahraga Nasional Indonesia cabang Kota Bandung 796.0605982432 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.07',
            'Pendidikan Olahraga, Pelatihan Olahraga',
            NULL,
            '796.07 Pendidikan Olahraga, Pelatihan Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.07 Pendidikan Olahraga, Pelatihan Olahraga"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.09',
            'Sejarah Olahraga, Lokasi Geografis Tertentu Olahraga',
            NULL,
            '796.09 Sejarah Olahraga, Lokasi Geografis Tertentu Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: olahraga di Indonesia 796.09598 , sejarah olahraga di Indonesia 796.09598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.09 Sejarah Olahraga, Lokasi Geografis Tertentu Olahraga"}]'::jsonb,
            15,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: olahraga di Indonesia 796.09598 , sejarah olahraga di Indonesia 796.09598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.025',
            'Direktori Olahraga',
            NULL,
            '796.025 Direktori Olahraga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.025 Direktori Olahraga"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.087'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.087',
            'Olahraga untuk Disabilitas, Olahraga untuk Difabel',
            NULL,
            '796.087 Olahraga untuk Disabilitas, Olahraga untuk Difabel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Olahraga untuk penyandang cacat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.087 Olahraga untuk Disabilitas, Olahraga untuk Difabel"}]'::jsonb,
            15,
            'Olahraga untuk penyandang cacat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.312',
            'Bola Tangan',
            NULL,
            '796.312 Bola Tangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Taktik, strategi, dan peraturan permainan bola tangan masuk ke kelas ini."},{"type":"note","text":"Basket"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.312 Bola Tangan"}]'::jsonb,
            16,
            'Taktik, strategi, dan peraturan permainan bola tangan masuk ke kelas ini.
Basket'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.323',
            'Basket',
            NULL,
            '796.323 Basket',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan bola basket masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.323 Basket"}]'::jsonb,
            16,
            'Karya komprehensif tentang permainan bola basket masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.324',
            'Bola Jaring',
            NULL,
            '796.324 Bola Jaring',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Voli"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.324 Bola Jaring"}]'::jsonb,
            17,
            'Voli'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.325',
            'Voli',
            NULL,
            '796.325 Voli',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan bola voli masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.325 Voli"}]'::jsonb,
            17,
            'Karya komprehensif tentang permainan bola voli masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.332',
            'Sepak Bola Amerika',
            NULL,
            '796.332 Sepak Bola Amerika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan sepak bola amerika masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sepak bola; kelaskan di 796.334 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.332 Sepak Bola Amerika"}]'::jsonb,
            18,
            'Karya komprehensif tentang permainan sepak bola amerika masuk ke kelas ini.
Jangan digunakan untuk sepak bola; kelaskan di 796.334 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.333',
            'Rugby',
            NULL,
            '796.333 Rugby',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan rugby masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.333 Rugby"}]'::jsonb,
            20,
            'Karya komprehensif tentang permainan rugby masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.334',
            'Sepak Bola, Bola Kaki',
            NULL,
            '796.334 Sepak Bola, Bola Kaki',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan sepak bola masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.334 Sepak Bola, Bola Kaki"}]'::jsonb,
            21,
            'Karya komprehensif tentang permainan sepak bola masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.342',
            'Tenis',
            NULL,
            '796.342 Tenis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan tenis lapangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.342 Tenis"}]'::jsonb,
            23,
            'Karya komprehensif tentang permainan tenis lapangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.343',
            'Squash',
            NULL,
            '796.343 Squash',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 1 Subdivisi Standar dari squash."},{"type":"example","text":"Contoh: ensiklopedia suash, kamus suash, konkordans squash 796.34303 ; taktik, strategi, dan peraturan permainan squash 796.3432 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.343 Squash"}]'::jsonb,
            23,
            'Tambahkan notasi dari Tabel 1 Subdivisi Standar dari squash.
Contoh: ensiklopedia suash, kamus suash, konkordans squash 796.34303 ; taktik, strategi, dan peraturan permainan squash 796.3432 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.345',
            'Bulu Tangkis',
            NULL,
            '796.345 Bulu Tangkis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 1 Subdivisi Standar dari bulu tangkis."},{"type":"example","text":"Contoh: ensiklopedia bulu tangkis, kamus bulu tangkis, konkordans bulu tangkis 796.34503 ; taktik, strategi, dan peraturan permainan"},{"type":"note","text":"bulu tangkis 796.3452 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.345 Bulu Tangkis"}]'::jsonb,
            23,
            'Tambahkan notasi dari Tabel 1 Subdivisi Standar dari bulu tangkis.
Contoh: ensiklopedia bulu tangkis, kamus bulu tangkis, konkordans bulu tangkis 796.34503 ; taktik, strategi, dan peraturan permainan
bulu tangkis 796.3452 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.346'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.346',
            'Tenis Meja',
            NULL,
            '796.346 Tenis Meja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 1 Subdivisi Standar dari tenis meja."},{"type":"example","text":"Contoh: ensiklopedia tenis meja, kamus tenis meja, konkordans tenis meja 796.34603 ; taktik, strategi, dan peraturan permainan tenis"},{"type":"note","text":"meja 796.3462 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.346 Tenis Meja"}]'::jsonb,
            24,
            'Tambahkan notasi dari Tabel 1 Subdivisi Standar dari tenis meja.
Contoh: ensiklopedia tenis meja, kamus tenis meja, konkordans tenis meja 796.34603 ; taktik, strategi, dan peraturan permainan tenis
meja 796.3462 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.347'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.347',
            'Lacrosse',
            NULL,
            '796.347 Lacrosse',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 1 Subdivisi Standar dari lacrosse."},{"type":"example","text":"Contoh: ensiklopedia tenis meja, kamus tenis meja, konkordans lacrosse 796.34703 ; taktik, strategi, dan peraturan permainan lacrosse"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.347 Lacrosse"}]'::jsonb,
            24,
            'Tambahkan notasi dari Tabel 1 Subdivisi Standar dari lacrosse.
Contoh: ensiklopedia tenis meja, kamus tenis meja, konkordans lacrosse 796.34703 ; taktik, strategi, dan peraturan permainan lacrosse'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.352',
            'Golf',
            NULL,
            '796.352 Golf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan golf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.352 Golf"}]'::jsonb,
            24,
            'Karya komprehensif tentang permainan golf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.353',
            'Polo',
            NULL,
            '796.353 Polo',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 1 Subdivisi Standar dari polo."},{"type":"example","text":"Contoh: ensiklopedia polo, kamus polo, konkordans polo 796.35303 ; taktik, strategi, dan peraturan permainan polo 796.3532 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk polo air; kelaskan di 797.25 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.353 Polo"}]'::jsonb,
            25,
            'Tambahkan notasi dari Tabel 1 Subdivisi Standar dari polo.
Contoh: ensiklopedia polo, kamus polo, konkordans polo 796.35303 ; taktik, strategi, dan peraturan permainan polo 796.3532 .
Jangan digunakan untuk polo air; kelaskan di 797.25 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.355'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.355',
            'Hoki',
            NULL,
            '796.355 Hoki',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 1 Subdivisi Standar dari polo."},{"type":"example","text":"Contoh: ensiklopedia hoki, kamus hoki, konkordans hoki 796.35503 ; taktik, strategi, dan peraturan permainan hoki 796.3552 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk hoki es; kelaskan di 796.962 ."},{"type":"note","text":"Baseball dan Olahraga yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.355 Hoki"}]'::jsonb,
            25,
            'Tambahkan notasi dari Tabel 1 Subdivisi Standar dari polo.
Contoh: ensiklopedia hoki, kamus hoki, konkordans hoki 796.35503 ; taktik, strategi, dan peraturan permainan hoki 796.3552 .
Jangan digunakan untuk hoki es; kelaskan di 796.962 .
Baseball dan Olahraga yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.357'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.357',
            'Baseball',
            NULL,
            '796.357 Baseball',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang permainan baseball masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.357 Baseball"}]'::jsonb,
            25,
            'Karya komprehensif tentang permainan baseball masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.358'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.358',
            'Kriket',
            NULL,
            '796.358 Kriket',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Taktik, strategi, dan peraturan permainan kriket masuk ke kelas ini."},{"type":"note","text":"Olahraga Lainnya"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.358 Kriket"}]'::jsonb,
            26,
            'Taktik, strategi, dan peraturan permainan kriket masuk ke kelas ini.
Olahraga Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32301 - 796.32309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32301 - 796.32309',
            'Subdivisi Standar dari Basket',
            NULL,
            '796.32301 - 796.32309 Subdivisi Standar dari Basket',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.32301 - 796.32309 Subdivisi Standar dari Basket"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32501 - 796.32509'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32501 - 796.32509',
            'Subdivisi Standar dari Voli',
            NULL,
            '796.32501 - 796.32509 Subdivisi Standar dari Voli',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.32501 - 796.32509 Subdivisi Standar dari Voli"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33201 - 796.33209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33201 - 796.33209',
            'Subdivisi Standar dari Sepak Bola Amerika',
            NULL,
            '796.33201 - 796.33209 Subdivisi Standar dari Sepak Bola Amerika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.33201 - 796.33209 Subdivisi Standar dari Sepak Bola Amerika"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33301 - 796.33309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33301 - 796.33309',
            'Subdivisi Standar dari Rugby',
            NULL,
            '796.33301 - 796.33309 Subdivisi Standar dari Rugby',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.33301 - 796.33309 Subdivisi Standar dari Rugby"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33401 - 796.33409'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33401 - 796.33409',
            'Subdivisi Standar dari Sepak Bola',
            NULL,
            '796.33401 - 796.33409 Subdivisi Standar dari Sepak Bola',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.33401 - 796.33409 Subdivisi Standar dari Sepak Bola"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.34201 - 796.34209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.34201 - 796.34209',
            'Subdivisi Standar dari Tenis',
            NULL,
            '796.34201 - 796.34209 Subdivisi Standar dari Tenis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.34201 - 796.34209 Subdivisi Standar dari Tenis"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35201 - 796.35209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35201 - 796.35209',
            'Subdivisi Standar dari Golf',
            NULL,
            '796.35201 - 796.35209 Subdivisi Standar dari Golf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.35201 - 796.35209 Subdivisi Standar dari Golf"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35701 - 796.35709'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35701 - 796.35709',
            'Subdivisi Standar dari Baseball',
            NULL,
            '796.35701 - 796.35709 Subdivisi Standar dari Baseball',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.35701 - 796.35709 Subdivisi Standar dari Baseball"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.15',
            'Permainan dengan Kendaraan Remote-control, Bermain dengan Kendaraan Remote-control',
            NULL,
            '796.15 Permainan dengan Kendaraan Remote-control, Bermain dengan Kendaraan Remote-control',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.15 Permainan dengan Kendaraan Remote-control, Bermain dengan Kendaraan Remote-control"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.068',
            'Fasilitas Olahraga',
            NULL,
            '796.068 Fasilitas Olahraga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Stadion olahraga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.068 Fasilitas Olahraga"}]'::jsonb,
            15,
            'Stadion olahraga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.069',
            'Manajemen Olahraga',
            NULL,
            '796.069 Manajemen Olahraga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.069 Manajemen Olahraga"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.072',
            'Riset Penelitian Olahraga',
            NULL,
            '796.072 Riset Penelitian Olahraga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Eksperimen olahraga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.072 Riset Penelitian Olahraga"}]'::jsonb,
            15,
            'Eksperimen olahraga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.077'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.077',
            'Kepelatihan',
            NULL,
            '796.077 Kepelatihan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pendidikan pelatih dan kepelatihan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.077 Kepelatihan"}]'::jsonb,
            15,
            'Pendidikan pelatih dan kepelatihan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.092',
            'Atlet. Olahragawan',
            NULL,
            '796.092 Atlet. Olahragawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Aneka Ragam Olahraga Permainan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":15,"raw_title":"796.092 Atlet. Olahragawan"}]'::jsonb,
            15,
            'Aneka Ragam Olahraga Permainan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.158'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.158',
            'Permainan Layang-layang, Bermain Layangan',
            NULL,
            '796.158 Permainan Layang-layang, Bermain Layangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.158 Permainan Layang-layang, Bermain Layangan"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.0456'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.0456',
            'Olimpiade Khusus Disabilitas, Olimpiade Khusus Difabel',
            NULL,
            '796.0456 Olimpiade Khusus Disabilitas, Olimpiade Khusus Difabel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Olimpiade khusus penyandang cacat masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk olimpiade; kelaskan di 796.48 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk olimpiade musim dingin; kelaskan di 796.98 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":14,"raw_title":"796.0456 Olimpiade Khusus Disabilitas, Olimpiade Khusus Difabel"}]'::jsonb,
            14,
            'Olimpiade khusus penyandang cacat masuk ke kelas ini.
Jangan digunakan untuk olimpiade; kelaskan di 796.48 .
Jangan digunakan untuk olimpiade musim dingin; kelaskan di 796.98 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3232',
            'Taktik dan Strategi Basket',
            NULL,
            '796.3232 Taktik dan Strategi Basket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan basket masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.3232 Taktik dan Strategi Basket"}]'::jsonb,
            16,
            'Peraturan permainan basket masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3252',
            'Taktik dan Strategi Voli',
            NULL,
            '796.3252 Taktik dan Strategi Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan voli masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.3252 Taktik dan Strategi Voli"}]'::jsonb,
            18,
            'Peraturan permainan voli masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3322',
            'Taktik dan Strategi Sepak Bola Amerika',
            NULL,
            '796.3322 Taktik dan Strategi Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan sepak bola amerika masuk ke kelas ini."},{"type":"note","text":"Rugby"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.3322 Taktik dan Strategi Sepak Bola Amerika"}]'::jsonb,
            19,
            'Peraturan permainan sepak bola amerika masuk ke kelas ini.
Rugby'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3332',
            'Taktik dan Strategi Rugby',
            NULL,
            '796.3332 Taktik dan Strategi Rugby',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan rugby masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.3332 Taktik dan Strategi Rugby"}]'::jsonb,
            20,
            'Peraturan permainan rugby masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3338'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3338',
            'Liga Rugby',
            NULL,
            '796.3338 Liga Rugby',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 796.333809 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: liga rugby Australia 796.33380994 , liga rugby Indonesia 796.333809598 ."},{"type":"note","text":"Sepak Bola"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.3338 Liga Rugby"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 796.333809 notasi 3 - 9 dari Tabel 2 .
Contoh: liga rugby Australia 796.33380994 , liga rugby Indonesia 796.333809598 .
Sepak Bola'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3342',
            'Taktik dan Strategi Sepak Bola',
            NULL,
            '796.3342 Taktik dan Strategi Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan sepak bola masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.3342 Taktik dan Strategi Sepak Bola"}]'::jsonb,
            22,
            'Peraturan permainan sepak bola masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3348'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3348',
            'Variasi Sepak Bola',
            NULL,
            '796.3348 Variasi Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Futsal, sepak takraw masuk ke kelas ini."},{"type":"note","text":"Tenis dan Olahraga yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.3348 Variasi Sepak Bola"}]'::jsonb,
            22,
            'Futsal, sepak takraw masuk ke kelas ini.
Tenis dan Olahraga yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3422',
            'Taktik dan Strategi Tenis',
            NULL,
            '796.3422 Taktik dan Strategi Tenis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan tenis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.3422 Taktik dan Strategi Tenis"}]'::jsonb,
            23,
            'Peraturan permainan tenis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3472',
            '.',
            NULL,
            '796.3472 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Golf dan Olahraga yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.3472 ."}]'::jsonb,
            24,
            'Golf dan Olahraga yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3523',
            'Taktik dan Strategi Golf',
            NULL,
            '796.3523 Taktik dan Strategi Golf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan golf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.3523 Taktik dan Strategi Golf"}]'::jsonb,
            25,
            'Peraturan permainan golf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3572'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3572',
            'Taktik dan Strategi Baseball',
            NULL,
            '796.3572 Taktik dan Strategi Baseball',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Peraturan permainan baseball masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.3572 Taktik dan Strategi Baseball"}]'::jsonb,
            26,
            'Peraturan permainan baseball masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.3578'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.3578',
            'Variasi Baseball',
            NULL,
            '796.3578 Variasi Baseball',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Softball masuk ke kelas ini."},{"type":"note","text":"Begitu juga kasti."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.3578 Variasi Baseball"}]'::jsonb,
            26,
            'Softball masuk ke kelas ini.
Begitu juga kasti.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32303',
            'Kamus Basket, Ensiklopedia Basket, Konkordans Basket',
            NULL,
            '796.32303 Kamus Basket, Ensiklopedia Basket, Konkordans Basket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.32303 Kamus Basket, Ensiklopedia Basket, Konkordans Basket"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32305',
            'Terbitan Berseri Basket, Terbitan Berkala Basket',
            NULL,
            '796.32305 Terbitan Berseri Basket, Terbitan Berkala Basket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah basket, jurnal basket, buletin basket masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.32305 Terbitan Berseri Basket, Terbitan Berkala Basket"}]'::jsonb,
            16,
            'Majalah basket, jurnal basket, buletin basket masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32306'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32306',
            'Organisasi dan Manajemen Basket',
            NULL,
            '796.32306 Organisasi dan Manajemen Basket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Klub basket, liga basket masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.323060 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: klub basket LA Lakers 796.32306079494 , liga basket Amerika Serikat/NBA 796.32306073 , klub basket dari Indonesia"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":16,"raw_title":"796.32306 Organisasi dan Manajemen Basket"}]'::jsonb,
            16,
            'Klub basket, liga basket masuk ke kelas ini.
Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.323060 notasi 3 - 9 dari Tabel 2 .
Contoh: klub basket LA Lakers 796.32306079494 , liga basket Amerika Serikat/NBA 796.32306073 , klub basket dari Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32309',
            'Sejarah Basket, Lokasi Geografis Tertentu Basket',
            NULL,
            '796.32309 Sejarah Basket, Lokasi Geografis Tertentu Basket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: basket di Indonesia 796.32309598 , sejarah basket di Indonesia 796.32309598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.32309 Sejarah Basket, Lokasi Geografis Tertentu Basket"}]'::jsonb,
            17,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: basket di Indonesia 796.32309598 , sejarah basket di Indonesia 796.32309598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32362',
            'Bola Basket Prakampus',
            NULL,
            '796.32362 Bola Basket Prakampus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.32362 Bola Basket Prakampus"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32363',
            'Bola Basket Kampus',
            NULL,
            '796.32363 Bola Basket Kampus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.32363 Bola Basket Kampus"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32503',
            'Kamus Voli, Ensiklopedia Voli, Konkordans Voli',
            NULL,
            '796.32503 Kamus Voli, Ensiklopedia Voli, Konkordans Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.32503 Kamus Voli, Ensiklopedia Voli, Konkordans Voli"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32505',
            'Terbitan Berseri Voli, Terbitan Berkala Voli',
            NULL,
            '796.32505 Terbitan Berseri Voli, Terbitan Berkala Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah voli, jurnal voli, buletin voli masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.32505 Terbitan Berseri Voli, Terbitan Berkala Voli"}]'::jsonb,
            18,
            'Majalah voli, jurnal voli, buletin voli masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32506'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32506',
            'Organisasi Voli',
            NULL,
            '796.32506 Organisasi Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Klub voli, liga voli masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.325060 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: klub voli dari Indonesia 796.325060598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 796.325060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: klub voli dari Kota Denpasar 796.3250605986221 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.32506 Organisasi Voli"}]'::jsonb,
            18,
            'Klub voli, liga voli masuk ke kelas ini.
Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.325060 notasi 3 - 9 dari Tabel 2 .
Contoh: klub voli dari Indonesia 796.325060598 .
Tambahkan pada nomor dasar 796.325060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: klub voli dari Kota Denpasar 796.3250605986221 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32509'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32509',
            'Sejarah Voli, Lokasi Geografis Tertentu Voli',
            NULL,
            '796.32509 Sejarah Voli, Lokasi Geografis Tertentu Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: voli di Indonesia 796.32509598 , sejarah voli di Indonesia 796.32509598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.32509 Sejarah Voli, Lokasi Geografis Tertentu Voli"}]'::jsonb,
            18,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: voli di Indonesia 796.32509598 , sejarah voli di Indonesia 796.32509598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32582'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32582',
            'Voli Pantai',
            NULL,
            '796.32582 Voli Pantai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Sepak Bola Amerika"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.32582 Voli Pantai"}]'::jsonb,
            18,
            'Sepak Bola Amerika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33203',
            'Kamus Sepak Bola Amerika, Ensiklopedia Sepak Bola Amerika, Konkordans Sepak Bola Amerika',
            NULL,
            '796.33203 Kamus Sepak Bola Amerika, Ensiklopedia Sepak Bola Amerika, Konkordans Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.33203 Kamus Sepak Bola Amerika, Ensiklopedia Sepak Bola Amerika, Konkordans Sepak Bola Amerika"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33205',
            'Terbitan Berseri Sepak Bola Amerika, Terbitan Berkala Sepak Bola Amerika',
            NULL,
            '796.33205 Terbitan Berseri Sepak Bola Amerika, Terbitan Berkala Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah sepak bola amerika, jurnal sepak bola amerika, buletin sepak bola amerika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.33205 Terbitan Berseri Sepak Bola Amerika, Terbitan Berkala Sepak Bola Amerika"}]'::jsonb,
            19,
            'Majalah sepak bola amerika, jurnal sepak bola amerika, buletin sepak bola amerika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33206'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33206',
            'Organisasi Sepak Bola Amerika',
            NULL,
            '796.33206 Organisasi Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Klub sepak bola amerika, liga sepak bola amerika masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.332060 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: klub sepak bola amerika dari Texas 796.332060764 , klub sepak bola amerika dari Indonesia 796.332060598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 796.332060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: klub sepak bola amerika dari Kota Bogor 796.3320605982412 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.33206 Organisasi Sepak Bola Amerika"}]'::jsonb,
            19,
            'Klub sepak bola amerika, liga sepak bola amerika masuk ke kelas ini.
Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.332060 notasi 3 - 9 dari Tabel 2 .
Contoh: klub sepak bola amerika dari Texas 796.332060764 , klub sepak bola amerika dari Indonesia 796.332060598 .
Tambahkan pada nomor dasar 796.332060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: klub sepak bola amerika dari Kota Bogor 796.3320605982412 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33209',
            'Sejarah Sepak Bola Amerika, Lokasi Geografis Tertentu Sepak Bola Amerika',
            NULL,
            '796.33209 Sejarah Sepak Bola Amerika, Lokasi Geografis Tertentu Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sepak bola amerika di Indonesia 796.33209598 , sejarah sepak bola amerika di Indonesia 796.33209598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.33209 Sejarah Sepak Bola Amerika, Lokasi Geografis Tertentu Sepak Bola Amerika"}]'::jsonb,
            19,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sepak bola amerika di Indonesia 796.33209598 , sejarah sepak bola amerika di Indonesia 796.33209598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33303',
            'Kamus Rugby, Ensiklopedia Rugby, Konkordans Rugby',
            NULL,
            '796.33303 Kamus Rugby, Ensiklopedia Rugby, Konkordans Rugby',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.33303 Kamus Rugby, Ensiklopedia Rugby, Konkordans Rugby"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33305',
            'Terbitan Berseri Rugby, Terbitan Berkala Rugby',
            NULL,
            '796.33305 Terbitan Berseri Rugby, Terbitan Berkala Rugby',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah rugby, jurnal rugby, buletin rugby masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.33305 Terbitan Berseri Rugby, Terbitan Berkala Rugby"}]'::jsonb,
            20,
            'Majalah rugby, jurnal rugby, buletin rugby masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33309',
            'Sejarah Rugby, Lokasi Geografis Tertentu Rugby',
            NULL,
            '796.33309 Sejarah Rugby, Lokasi Geografis Tertentu Rugby',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: rugby di Indonesia 796.33309598 , sejarah rugby di Indonesia 796.33309598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.33309 Sejarah Rugby, Lokasi Geografis Tertentu Rugby"}]'::jsonb,
            20,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: rugby di Indonesia 796.33309598 , sejarah rugby di Indonesia 796.33309598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33362',
            'Klub Rugby',
            NULL,
            '796.33362 Klub Rugby',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 796.3336209 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: klub rugby dari Melbourne 796.33362099451 , klub rugby dari Indonesia 796.3336209598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 796.3336209598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: klub rugby dari DKI Jakarta 796.333620959822 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.33362 Klub Rugby"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 796.3336209 notasi 3 - 9 dari Tabel 2 .
Contoh: klub rugby dari Melbourne 796.33362099451 , klub rugby dari Indonesia 796.3336209598 .
Tambahkan pada nomor dasar 796.3336209598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: klub rugby dari DKI Jakarta 796.333620959822 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33365',
            'Rugby Internasional',
            NULL,
            '796.33365 Rugby Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":20,"raw_title":"796.33365 Rugby Internasional"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33403',
            'Kamus Sepak Bola, Ensiklopedia Sepak Bola, Konkordans Sepak Bola',
            NULL,
            '796.33403 Kamus Sepak Bola, Ensiklopedia Sepak Bola, Konkordans Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.33403 Kamus Sepak Bola, Ensiklopedia Sepak Bola, Konkordans Sepak Bola"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33405',
            'Terbitan Berseri Sepak Bola, Terbitan Berkala Sepak Bola',
            NULL,
            '796.33405 Terbitan Berseri Sepak Bola, Terbitan Berkala Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah sepak bola, jurnal sepak bola, buletin sepak bola masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.33405 Terbitan Berseri Sepak Bola, Terbitan Berkala Sepak Bola"}]'::jsonb,
            21,
            'Majalah sepak bola, jurnal sepak bola, buletin sepak bola masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33406'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33406',
            'Organisasi Sepak Bola',
            NULL,
            '796.33406 Organisasi Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Federation Internationale de Football Association/FIFA/Federasi Sepak Bola Internasional masuk ke kelas ini."},{"type":"note","text":"Klub sepak bola masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.334060 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh organisasi sepak bola: Football Association/FA/Organisasi Sepak Bola Inggris 796.33406042 , Persatuan Sepak Bola Seluruh"},{"type":"note","text":"Indonesia/PSSI 796.334060598 ."},{"type":"example","text":"Contoh klub sepak bola: Manchester United dari Inggris 796.3340604273 , Juventus dari Italia 796.33406045121 , Real Madrid dari"},{"type":"note","text":"Spanyol 796.3340604641 ."},{"type":"note","text":"Tambahkan pada nomor dasar 796.334060 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Persib Bandung 796.3340605982432 , Arema Malang 796.3340605982822 , Persebaya Surabaya 796.3340605982861 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.33406 Organisasi Sepak Bola"}]'::jsonb,
            21,
            'Federation Internationale de Football Association/FIFA/Federasi Sepak Bola Internasional masuk ke kelas ini.
Klub sepak bola masuk ke kelas ini.
Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 796.334060 notasi 3 - 9 dari Tabel 2 .
Contoh organisasi sepak bola: Football Association/FA/Organisasi Sepak Bola Inggris 796.33406042 , Persatuan Sepak Bola Seluruh
Indonesia/PSSI 796.334060598 .
Contoh klub sepak bola: Manchester United dari Inggris 796.3340604273 , Juventus dari Italia 796.33406045121 , Real Madrid dari
Spanyol 796.3340604641 .
Tambahkan pada nomor dasar 796.334060 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Persib Bandung 796.3340605982432 , Arema Malang 796.3340605982822 , Persebaya Surabaya 796.3340605982861 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33409'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33409',
            'Sejarah Sepak Bola, Lokasi Geografis Tertentu Sepak Bola',
            NULL,
            '796.33409 Sejarah Sepak Bola, Lokasi Geografis Tertentu Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sepak bola di Indonesia 796.33409598 , sejarah sepak bola di Indonesia 796.33409598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.33409 Sejarah Sepak Bola, Lokasi Geografis Tertentu Sepak Bola"}]'::jsonb,
            21,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sepak bola di Indonesia 796.33409598 , sejarah sepak bola di Indonesia 796.33409598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33422',
            'Formasi Sepak Bola',
            NULL,
            '796.33422 Formasi Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.3342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.33422 Formasi Sepak Bola"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33462',
            'Sepak Bola Amatir',
            NULL,
            '796.33462 Sepak Bola Amatir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.33462 Sepak Bola Amatir"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33463',
            'Liga Sepak Bola',
            NULL,
            '796.33463 Liga Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 796.3346309 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Liga Primer Inggris 796.334630942 , La Liga Spanyol 796.33463094641 , Liga Indonesia 796.3346309598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.33463 Liga Sepak Bola"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 796.3346309 notasi 3 - 9 dari Tabel 2 .
Contoh: Liga Primer Inggris 796.334630942 , La Liga Spanyol 796.33463094641 , Liga Indonesia 796.3346309598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33464'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33464',
            'Kompetisi Sepak Bola',
            NULL,
            '796.33464 Kompetisi Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kompetisi sepak bola tingkat lokal, kompetisi sepak bola tingkat nasional masuk ke kelas ini."},{"type":"note","text":"Teramasuk turnamen sepak bola tingkal lokal dan nasional."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.33464 Kompetisi Sepak Bola"}]'::jsonb,
            22,
            'Kompetisi sepak bola tingkat lokal, kompetisi sepak bola tingkat nasional masuk ke kelas ini.
Teramasuk turnamen sepak bola tingkal lokal dan nasional.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.33466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.33466',
            'Sepak Bola Internasional',
            NULL,
            '796.33466 Sepak Bola Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Turnamen sepak bola tingkat regional masuk ke kelas ini."},{"type":"note","text":"Begitu juga Piala Eropa, Piala Asia, Liga Champion, Piala Libertadores, Piala Dunia Antarklub."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.33466 Sepak Bola Internasional"}]'::jsonb,
            22,
            'Turnamen sepak bola tingkat regional masuk ke kelas ini.
Begitu juga Piala Eropa, Piala Asia, Liga Champion, Piala Libertadores, Piala Dunia Antarklub.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.34203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.34203',
            'Kamus Tenis, Ensiklopedia Tenis, Konkordans Tenis',
            NULL,
            '796.34203 Kamus Tenis, Ensiklopedia Tenis, Konkordans Tenis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.34203 Kamus Tenis, Ensiklopedia Tenis, Konkordans Tenis"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.34205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.34205',
            'Terbitan Berseri Tenis, Terbitan Berkala Tenis',
            NULL,
            '796.34205 Terbitan Berseri Tenis, Terbitan Berkala Tenis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah tenis, jurnal tenis, buletin tenis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.34205 Terbitan Berseri Tenis, Terbitan Berkala Tenis"}]'::jsonb,
            23,
            'Majalah tenis, jurnal tenis, buletin tenis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.34209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.34209',
            'Sejarah Tenis, Lokasi Geografis Tertentu Tenis',
            NULL,
            '796.34209 Sejarah Tenis, Lokasi Geografis Tertentu Tenis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: tenis di Indonesia 796.34209598 , sejarah tenis di Indonesia 796.34209598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":23,"raw_title":"796.34209 Sejarah Tenis, Lokasi Geografis Tertentu Tenis"}]'::jsonb,
            23,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: tenis di Indonesia 796.34209598 , sejarah tenis di Indonesia 796.34209598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35203',
            'Kamus Golf, Ensiklopedia Golf, Konkordans Golf',
            NULL,
            '796.35203 Kamus Golf, Ensiklopedia Golf, Konkordans Golf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.35203 Kamus Golf, Ensiklopedia Golf, Konkordans Golf"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35205',
            'Terbitan Berseri Golf, Terbitan Berkala Golf',
            NULL,
            '796.35205 Terbitan Berseri Golf, Terbitan Berkala Golf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah golf, jurnal golf, buletin golf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.35205 Terbitan Berseri Golf, Terbitan Berkala Golf"}]'::jsonb,
            24,
            'Majalah golf, jurnal golf, buletin golf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35209',
            'Sejarah Golf, Lokasi Geografis Tertentu Golf',
            NULL,
            '796.35209 Sejarah Golf, Lokasi Geografis Tertentu Golf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: golf di Indonesia 796.35209598 , sejarah golf di Indonesia 796.35209598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.35209 Sejarah Golf, Lokasi Geografis Tertentu Golf"}]'::jsonb,
            24,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: golf di Indonesia 796.35209598 , sejarah golf di Indonesia 796.35209598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35266',
            'Turnamen Golf',
            NULL,
            '796.35266 Turnamen Golf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.35266 Turnamen Golf"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35703',
            'Kamus Baseball, Ensiklopedia Baseball, Konkordans Baseball',
            NULL,
            '796.35703 Kamus Baseball, Ensiklopedia Baseball, Konkordans Baseball',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.35703 Kamus Baseball, Ensiklopedia Baseball, Konkordans Baseball"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35705'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35705',
            'Terbitan Berseri Baseball, Terbitan Berkala Baseball',
            NULL,
            '796.35705 Terbitan Berseri Baseball, Terbitan Berkala Baseball',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah baseball, jurnal baseball, buletin baseball masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.35705 Terbitan Berseri Baseball, Terbitan Berkala Baseball"}]'::jsonb,
            25,
            'Majalah baseball, jurnal baseball, buletin baseball masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35709'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35709',
            'Sejarah Baseball, Lokasi Geografis Tertentu Baseball',
            NULL,
            '796.35709 Sejarah Baseball, Lokasi Geografis Tertentu Baseball',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: baseball di Indonesia 796.35709598 , sejarah baseball di Indonesia 796.35709598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":25,"raw_title":"796.35709 Sejarah Baseball, Lokasi Geografis Tertentu Baseball"}]'::jsonb,
            25,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: baseball di Indonesia 796.35709598 , sejarah baseball di Indonesia 796.35709598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35762',
            'Baseball Prakampus',
            NULL,
            '796.35762 Baseball Prakampus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.35762 Baseball Prakampus"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35763'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35763',
            'Baseball Kampus',
            NULL,
            '796.35763 Baseball Kampus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.35763 Baseball Kampus"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.35764'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.35764',
            'Baseball Profesional dan Semiprofesional',
            NULL,
            '796.35764 Baseball Profesional dan Semiprofesional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.357' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.35764 Baseball Profesional dan Semiprofesional"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.323092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.323092',
            'Pemain Basket, Pebasket',
            NULL,
            '796.323092 Pemain Basket, Pebasket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.32309' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pelatih basket masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.323092 Pemain Basket, Pebasket"}]'::jsonb,
            17,
            'Pelatih basket masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.325069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.325069',
            'Manajemen Voli',
            NULL,
            '796.325069 Manajemen Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.32506' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.325069 Manajemen Voli"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.325092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.325092',
            'Pemain Voli',
            NULL,
            '796.325092 Pemain Voli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.32509' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pelatih voli masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":18,"raw_title":"796.325092 Pemain Voli"}]'::jsonb,
            18,
            'Pelatih voli masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.332069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.332069',
            'Manajemen Sepak Bola Amerika',
            NULL,
            '796.332069 Manajemen Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.33206' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.332069 Manajemen Sepak Bola Amerika"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.332092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.332092',
            'Pemain Sepak Bola Amerika',
            NULL,
            '796.332092 Pemain Sepak Bola Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.33209' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pelatih sepak bola amerika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":19,"raw_title":"796.332092 Pemain Sepak Bola Amerika"}]'::jsonb,
            19,
            'Pelatih sepak bola amerika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.334069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.334069',
            'Manajemen Sepak Bola',
            NULL,
            '796.334069 Manajemen Sepak Bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.33406' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":21,"raw_title":"796.334069 Manajemen Sepak Bola"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.334092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.334092',
            'Pemain Sepak Bola, Pesepakbola',
            NULL,
            '796.334092 Pemain Sepak Bola, Pesepakbola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.33409' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pelatih sepak bola masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.334092 Pemain Sepak Bola, Pesepakbola"}]'::jsonb,
            22,
            'Pelatih sepak bola masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.334668'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.334668',
            'Piala Dunia',
            NULL,
            '796.334668 Piala Dunia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.33466' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Turnamen sepak bola antarnegara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":22,"raw_title":"796.334668 Piala Dunia"}]'::jsonb,
            22,
            'Turnamen sepak bola antarnegara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.352092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.352092',
            'Pemain Golf',
            NULL,
            '796.352092 Pemain Golf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.35209' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pelatih golf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":24,"raw_title":"796.352092 Pemain Golf"}]'::jsonb,
            24,
            'Pelatih golf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.357092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.357092',
            'Pemain Baseball',
            NULL,
            '796.357092 Pemain Baseball',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.35709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pelatih baseball masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":26,"raw_title":"796.357092 Pemain Baseball"}]'::jsonb,
            26,
            'Pelatih baseball masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.32332364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.32332364',
            'Bola Basket Profesional dan Semiprofesional',
            NULL,
            '796.32332364 Bola Basket Profesional dan Semiprofesional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.32332364 Bola Basket Profesional dan Semiprofesional"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '796.323060598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '796.323060598',
            '.',
            NULL,
            '796.323060598 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '796.32306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 796.323060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: klub basket dari Kota Medan 796.3230605981211 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":17,"raw_title":"796.323060598 ."}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 796.323060598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: klub basket dari Kota Medan 796.3230605981211 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 796.0–796.3 (Olahraga Atletik, Basket, Voli & Sepak Bola) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
