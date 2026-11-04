-- ====================================================================
-- Maktabah Elektronik — DDC 660–664 (Teknologi Kimia, Bioteknologi & Pengolahan Makanan) (Bagian 20 dari 24)
-- Total Entri: 91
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660',
            'Teknologi Kimia dan Ilmu yang Berkaitan',
            NULL,
            '660 Teknologi Kimia dan Ilmu yang Berkaitan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik kimia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi industri kimia; kelaskan di 661."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660 Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            1,
            'Teknik kimia masuk ke kelas ini.
Jangan digunakan untuk teknologi industri kimia; kelaskan di 661.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.01',
            'Filsafat dan Teori Teknologi Kimia',
            NULL,
            '660.01 Filsafat dan Teori Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660.01 Filsafat dan Teori Teknologi Kimia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.01 - 660.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.01 - 660.09',
            'Subdivisi Standar dari Teknologi Kimia',
            NULL,
            '660.01 - 660.09 Subdivisi Standar dari Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660.01 - 660.09 Subdivisi Standar dari Teknologi Kimia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.2',
            'Topik Umum Teknologi Kimia',
            NULL,
            '660.2 Topik Umum Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.2 Topik Umum Teknologi Kimia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.03',
            'Kamus Teknologi Kimia, Ensiklopedia Teknologi Kimia, Konkordans Teknologi Kimia',
            NULL,
            '660.03 Kamus Teknologi Kimia, Ensiklopedia Teknologi Kimia, Konkordans Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Kamus teknik kimia, ensiklopedia teknik kimia, konkordans teknik kimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660.03 Kamus Teknologi Kimia, Ensiklopedia Teknologi Kimia, Konkordans Teknologi Kimia"}]'::jsonb,
            1,
            'Kamus teknik kimia, ensiklopedia teknik kimia, konkordans teknik kimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.05',
            'Terbitan Berseri Teknologi Kimia, Terbitan Berkala Teknologi Kimia',
            NULL,
            '660.05 Terbitan Berseri Teknologi Kimia, Terbitan Berkala Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Majalah teknologi kimia, jurnal teknologi kimia, buletin teknologi kimia, majalah teknik kimia, jurnal teknik kimia, buletin teknik kimia"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660.05 Terbitan Berseri Teknologi Kimia, Terbitan Berkala Teknologi Kimia"}]'::jsonb,
            1,
            'Majalah teknologi kimia, jurnal teknologi kimia, buletin teknologi kimia, majalah teknik kimia, jurnal teknik kimia, buletin teknik kimia
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.06',
            'Organisasi dan Manajemen Teknologi Kimia',
            NULL,
            '660.06 Organisasi dan Manajemen Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Organisasi dan manajemen teknik kimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660.06 Organisasi dan Manajemen Teknologi Kimia"}]'::jsonb,
            1,
            'Organisasi dan manajemen teknik kimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.6',
            'Bioteknologi',
            NULL,
            '660.6 Bioteknologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Bioteknologi: penggunaan proses biologi dalam produksi industri."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"660.6 Bioteknologi"}]'::jsonb,
            3,
            'Bioteknologi: penggunaan proses biologi dalam produksi industri.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.07',
            'Pendidikan Teknologi Kimia, Pendidikan Teknik Kimia, Pelatihan Teknologi Kimia, Pelatihan Teknik Kimia',
            NULL,
            '660.07 Pendidikan Teknologi Kimia, Pendidikan Teknik Kimia, Pelatihan Teknologi Kimia, Pelatihan Teknik Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.07 Pendidikan Teknologi Kimia, Pendidikan Teknik Kimia, Pelatihan Teknologi Kimia, Pelatihan Teknik Kimia"},{"file":"Kelas 660-669.pdf","page":17,"raw_title":"660.07 Pendidikan Metalurgi, Pelatihan Metalurgi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.7',
            'Industri Stoikiometri',
            NULL,
            '660.7 Industri Stoikiometri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Industri Kimia"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"660.7 Industri Stoikiometri"}]'::jsonb,
            3,
            'Teknologi Industri Kimia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.09',
            'Sejarah Teknologi Kimia, Sejarah Teknik Kimia, Lokasi Geografis Tertentu Teknologi Kimia, Lokasi Geografis Tertentu',
            NULL,
            '660.09 Sejarah Teknologi Kimia, Sejarah Teknik Kimia, Lokasi Geografis Tertentu Teknologi Kimia, Lokasi Geografis Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Kimia"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: teknologi kimia di Indonesia 660.09598, sejarah teknik kimia di Indonesia 660.09598."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.09 Sejarah Teknologi Kimia, Sejarah Teknik Kimia, Lokasi Geografis Tertentu Teknologi Kimia, Lokasi Geografis Tertentu"}]'::jsonb,
            2,
            'Teknik Kimia
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: teknologi kimia di Indonesia 660.09598, sejarah teknik kimia di Indonesia 660.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.025',
            'Direktori Teknologi Kimia',
            NULL,
            '660.025 Direktori Teknologi Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":1,"raw_title":"660.025 Direktori Teknologi Kimia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661',
            'Teknologi Industri Kimia',
            NULL,
            '661 Teknologi Industri Kimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Produksi bahan-bahan kimia yang digunakan sebagai bahan mentah untuk memproduksi barang lain."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"661 Teknologi Industri Kimia"}]'::jsonb,
            3,
            'Produksi bahan-bahan kimia yang digunakan sebagai bahan mentah untuk memproduksi barang lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662',
            'Teknologi Bahan Peledak, Bahan Bakar, dan Produksi yang Berkaitan',
            NULL,
            '662 Teknologi Bahan Peledak, Bahan Bakar, dan Produksi yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"662 Teknologi Bahan Peledak, Bahan Bakar, dan Produksi yang Berkaitan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663',
            'Teknologi Industri Minuman Komersial',
            NULL,
            '663 Teknologi Industri Minuman Komersial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang pembuatan, pengawetan, dan pengepakan minuman masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri minuman komersial."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"663 Teknologi Industri Minuman Komersial"}]'::jsonb,
            7,
            'Karya komprehensif tentang pembuatan, pengawetan, dan pengepakan minuman masuk ke kelas ini.
Begitu juga industri minuman komersial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664',
            'Teknologi Pangan, Teknologi Industri Makanan Komersial',
            NULL,
            '664 Teknologi Pangan, Teknologi Industri Makanan Komersial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang teknologi industri makanan dan minuman komersial masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri makanan komersial."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664 Teknologi Pangan, Teknologi Industri Makanan Komersial"}]'::jsonb,
            8,
            'Karya komprehensif tentang teknologi industri makanan dan minuman komersial masuk ke kelas ini.
Begitu juga industri makanan komersial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.29',
            'Kimia Fisik Terapan',
            NULL,
            '660.29 Kimia Fisik Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.29 Kimia Fisik Terapan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.62',
            'Industri Mikrobiologi, Mikrobiologi Industri',
            NULL,
            '660.62 Industri Mikrobiologi, Mikrobiologi Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"660.62 Industri Mikrobiologi, Mikrobiologi Industri"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.63',
            'Teknologi Biokimia, Teknik Biokimia',
            NULL,
            '660.63 Teknologi Biokimia, Teknik Biokimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"660.63 Teknologi Biokimia, Teknik Biokimia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.65',
            'Teknologi Genetik, Teknologi Genetika',
            NULL,
            '660.65 Teknologi Genetik, Teknologi Genetika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"660.65 Teknologi Genetik, Teknologi Genetika"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.072',
            'Riset Penelitian Teknologi Kimia, Riset Penelitian Teknik Kimia',
            NULL,
            '660.072 Riset Penelitian Teknologi Kimia, Riset Penelitian Teknik Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Eksperimen teknologi kimia, eksperimen teknik kimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.072 Riset Penelitian Teknologi Kimia, Riset Penelitian Teknik Kimia"}]'::jsonb,
            2,
            'Eksperimen teknologi kimia, eksperimen teknik kimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.092',
            'Ahli Teknologi Kimia, Ahli Teknik Kimia',
            NULL,
            '660.092 Ahli Teknologi Kimia, Ahli Teknik Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Nomor opsional: 926.6 biografi ahli teknologi kimia, biografi ahli teknik kimia."},{"type":"note","text":"Topik Umum Teknologi Kimia"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.092 Ahli Teknologi Kimia, Ahli Teknik Kimia"}]'::jsonb,
            2,
            'Nomor opsional: 926.6 biografi ahli teknologi kimia, biografi ahli teknik kimia.
Topik Umum Teknologi Kimia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.281',
            'Proses Desain Teknologi Kimia, Pengawasan Teknologi Kimia',
            NULL,
            '660.281 Proses Desain Teknologi Kimia, Pengawasan Teknologi Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pengolahan dan analisa data teknologi kimia, proses komputerisasi teknologi kimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.281 Proses Desain Teknologi Kimia, Pengawasan Teknologi Kimia"}]'::jsonb,
            2,
            'Pengolahan dan analisa data teknologi kimia, proses komputerisasi teknologi kimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.282',
            'Bahan-bahan Teknologi Kimia',
            NULL,
            '660.282 Bahan-bahan Teknologi Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Alat-alat, perlengkapan, bahan-bahan teknik kimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.282 Bahan-bahan Teknologi Kimia"}]'::jsonb,
            2,
            'Alat-alat, perlengkapan, bahan-bahan teknik kimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.284',
            'Operasi Teknologi Kimia, Pemrosesan Teknologi Kimia',
            NULL,
            '660.284 Operasi Teknologi Kimia, Pemrosesan Teknologi Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.284 Operasi Teknologi Kimia, Pemrosesan Teknologi Kimia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.2832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.2832',
            'Reaktor Kimia',
            NULL,
            '660.2832 Reaktor Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":2,"raw_title":"660.2832 Reaktor Kimia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.1',
            'Teknologi Industri Kimia dengan Unsur-unsur Non Metalik',
            NULL,
            '661.1 Teknologi Industri Kimia dengan Unsur-unsur Non Metalik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi industri kimia dengan unsur bukan logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.1 Teknologi Industri Kimia dengan Unsur-unsur Non Metalik"}]'::jsonb,
            4,
            'Teknologi industri kimia dengan unsur bukan logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.001 - 661.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.001 - 661.009',
            'Subdivisi Standar dari Teknologi Industri Kimia',
            NULL,
            '661.001 - 661.009 Subdivisi Standar dari Teknologi Industri Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"661.001 - 661.009 Subdivisi Standar dari Teknologi Industri Kimia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.2',
            'Teknologi Industri Asam',
            NULL,
            '661.2 Teknologi Industri Asam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.2 Teknologi Industri Asam"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.003',
            'Kamus Teknologi Industri Kimia, Ensiklopedia Teknologi Industri Kimia, Konkordans Teknologi Industri Kimia',
            NULL,
            '661.003 Kamus Teknologi Industri Kimia, Ensiklopedia Teknologi Industri Kimia, Konkordans Teknologi Industri Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"661.003 Kamus Teknologi Industri Kimia, Ensiklopedia Teknologi Industri Kimia, Konkordans Teknologi Industri Kimia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.03',
            'Teknologi Industri Kimia dengan Unsur-unsur Metalik, Teknologi Industri Kimia dengan Unsur Anorganik',
            NULL,
            '661.03 Teknologi Industri Kimia dengan Unsur-unsur Metalik, Teknologi Industri Kimia dengan Unsur Anorganik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi industri kimia dengan unsur logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.03 Teknologi Industri Kimia dengan Unsur-unsur Metalik, Teknologi Industri Kimia dengan Unsur Anorganik"}]'::jsonb,
            4,
            'Teknologi industri kimia dengan unsur logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.3',
            'Teknologi Industri Basa',
            NULL,
            '661.3 Teknologi Industri Basa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Soda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.3 Teknologi Industri Basa"}]'::jsonb,
            4,
            'Soda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.04',
            'Teknologi Industri Kimia dengan Unsur Anorganik Lainnya',
            NULL,
            '661.04 Teknologi Industri Kimia dengan Unsur Anorganik Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.04 Teknologi Industri Kimia dengan Unsur Anorganik Lainnya"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.4',
            'Teknologi Industri Garam',
            NULL,
            '661.4 Teknologi Industri Garam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.4 Teknologi Industri Garam"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.005',
            'Terbitan Berseri Teknologi Industri Kimia, Terbitan Berkala Teknologi Industri Kimia',
            NULL,
            '661.005 Terbitan Berseri Teknologi Industri Kimia, Terbitan Berkala Teknologi Industri Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Majalah teknologi industri kimia, jurnal teknologi industri kimia, buletin teknologi industri kimia masuk ke kelas ini."},{"type":"note","text":"Unsur Anorganik"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"661.005 Terbitan Berseri Teknologi Industri Kimia, Terbitan Berkala Teknologi Industri Kimia"}]'::jsonb,
            3,
            'Majalah teknologi industri kimia, jurnal teknologi industri kimia, buletin teknologi industri kimia masuk ke kelas ini.
Unsur Anorganik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.5',
            'Teknologi Industri Garam Amonium',
            NULL,
            '661.5 Teknologi Industri Garam Amonium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.5 Teknologi Industri Garam Amonium"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.6',
            'Teknologi Industri Belerang dan Garam Nitrogen',
            NULL,
            '661.6 Teknologi Industri Belerang dan Garam Nitrogen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Unsur Organik"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.6 Teknologi Industri Belerang dan Garam Nitrogen"}]'::jsonb,
            4,
            'Unsur Organik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.08',
            'Teknologi Industri Kimia Hidrogen',
            NULL,
            '661.08 Teknologi Industri Kimia Hidrogen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.08 Teknologi Industri Kimia Hidrogen"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.8',
            'Teknologi Industri Kimia dengan Unsur Organik',
            NULL,
            '661.8 Teknologi Industri Kimia dengan Unsur Organik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk kimia organik; kelaskan di 547."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":4,"raw_title":"661.8 Teknologi Industri Kimia dengan Unsur Organik"}]'::jsonb,
            4,
            'Jangan digunakan untuk kimia organik; kelaskan di 547.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.1',
            'Teknologi Petasan, Piroteknik',
            NULL,
            '662.1 Teknologi Petasan, Piroteknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Piroteknik: industri pembuatan petasan."},{"type":"note","text":"Mercon, kembang api masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"662.1 Teknologi Petasan, Piroteknik"}]'::jsonb,
            5,
            'Piroteknik: industri pembuatan petasan.
Mercon, kembang api masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.2',
            'Teknologi Bahan Peledak',
            NULL,
            '662.2 Teknologi Bahan Peledak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.2 Teknologi Bahan Peledak"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.3',
            'Teknologi Detonator',
            NULL,
            '662.3 Teknologi Detonator',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Booster masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.3 Teknologi Detonator"}]'::jsonb,
            6,
            'Booster masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.5',
            'Teknologi Korek Api',
            NULL,
            '662.5 Teknologi Korek Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Geretan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.5 Teknologi Korek Api"}]'::jsonb,
            6,
            'Geretan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.6',
            'Teknologi Industri Bahan Bakar',
            NULL,
            '662.6 Teknologi Industri Bahan Bakar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Minyak industri, bahan bakar dari batubara, bahan bakar sintetis, gasohol, methanol masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk bahan bakar bensin; kelaskan di 665.53827."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.6 Teknologi Industri Bahan Bakar"}]'::jsonb,
            6,
            'Minyak industri, bahan bakar dari batubara, bahan bakar sintetis, gasohol, methanol masuk ke kelas ini.
Jangan digunakan untuk bahan bakar bensin; kelaskan di 665.53827.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.7',
            'Teknologi Industri Batu Arang dan Arang Kayu',
            NULL,
            '662.7 Teknologi Industri Batu Arang dan Arang Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Kayu bakar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.7 Teknologi Industri Batu Arang dan Arang Kayu"}]'::jsonb,
            6,
            'Kayu bakar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.8',
            'Teknologi Industri Bahan Bakar Lainnya',
            NULL,
            '662.8 Teknologi Industri Bahan Bakar Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.8 Teknologi Industri Bahan Bakar Lainnya"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.9',
            'Industri Karbon Bukan Bahan Bakar',
            NULL,
            '662.9 Industri Karbon Bukan Bahan Bakar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Industri Minuman Komersial"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"662.9 Industri Karbon Bukan Bahan Bakar"}]'::jsonb,
            7,
            'Teknologi Industri Minuman Komersial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663.1',
            'Teknologi Industri Minuman Beralkohol',
            NULL,
            '663.1 Teknologi Industri Minuman Beralkohol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri minuman beralkohol, industri minuman keras masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"663.1 Teknologi Industri Minuman Beralkohol"}]'::jsonb,
            7,
            'Industri minuman beralkohol, industri minuman keras masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663.2',
            'Teknologi Industri Minuman Wine',
            NULL,
            '663.2 Teknologi Industri Minuman Wine',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri wine masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"663.2 Teknologi Industri Minuman Wine"}]'::jsonb,
            7,
            'Industri wine masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663.4',
            'Teknologi Industri Minuman Bir dan Sake',
            NULL,
            '663.4 Teknologi Industri Minuman Bir dan Sake',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"663.4 Teknologi Industri Minuman Bir dan Sake"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663.5',
            'Teknologi Industri Minuman yang Disuling',
            NULL,
            '663.5 Teknologi Industri Minuman yang Disuling',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri whiskey, tequila, vodka, bourbon, brandy, rum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"663.5 Teknologi Industri Minuman yang Disuling"}]'::jsonb,
            7,
            'Industri whiskey, tequila, vodka, bourbon, brandy, rum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663.6',
            'Teknologi Industri Minuman Non Alkohol',
            NULL,
            '663.6 Teknologi Industri Minuman Non Alkohol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri air berkarbonansi, minuman berkarbonat, minuman bersoda, air mineral, santan kelapa, susu kedelai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"663.6 Teknologi Industri Minuman Non Alkohol"}]'::jsonb,
            7,
            'Industri air berkarbonansi, minuman berkarbonat, minuman bersoda, air mineral, santan kelapa, susu kedelai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '663.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '663.9',
            'Teknologi Industri Minuman Lainnya',
            NULL,
            '663.9 Teknologi Industri Minuman Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri minuman teh, kopi, kokoa, dan cokelat masuk ke kelas ini."},{"type":"note","text":"Teknologi Pangan, Teknologi Industri Makanan Komersial"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"663.9 Teknologi Industri Minuman Lainnya"}]'::jsonb,
            8,
            'Industri minuman teh, kopi, kokoa, dan cokelat masuk ke kelas ini.
Teknologi Pangan, Teknologi Industri Makanan Komersial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.1',
            'Teknologi Industri Gula dan Sirup',
            NULL,
            '664.1 Teknologi Industri Gula dan Sirup',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri selai, jelly, sorghum masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri gula dan sirup."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.1 Teknologi Industri Gula dan Sirup"}]'::jsonb,
            9,
            'Industri selai, jelly, sorghum masuk ke kelas ini.
Begitu juga industri gula dan sirup.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.001 - 664.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.001 - 664.009',
            'Subdivisi Standar dari Teknologi Industri Makanan dan Minuman',
            NULL,
            '664.001 - 664.009 Subdivisi Standar dari Teknologi Industri Makanan dan Minuman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664.001 - 664.009 Subdivisi Standar dari Teknologi Industri Makanan dan Minuman"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.2',
            'Teknologi Industri Pektin dan Gelatin',
            NULL,
            '664.2 Teknologi Industri Pektin dan Gelatin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.2 Teknologi Industri Pektin dan Gelatin"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.003',
            'Kamus Teknologi Industri Makanan dan Minuman, Ensiklopedia Teknologi Industri Makanan dan Minuman,',
            NULL,
            '664.003 Kamus Teknologi Industri Makanan dan Minuman, Ensiklopedia Teknologi Industri Makanan dan Minuman,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Konkordans Teknologi Industri Makanan dan Minuman"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664.003 Kamus Teknologi Industri Makanan dan Minuman, Ensiklopedia Teknologi Industri Makanan dan Minuman,"}]'::jsonb,
            8,
            'Konkordans Teknologi Industri Makanan dan Minuman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.3',
            'Teknologi Industri Lemak dan Minyak untuk Memasak',
            NULL,
            '664.3 Teknologi Industri Lemak dan Minyak untuk Memasak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri margarin, mayonnaise, minyak zaitun masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk minyak kelapa dan minyak kelapa sawit; kelaskan di 665.3."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.3 Teknologi Industri Lemak dan Minyak untuk Memasak"}]'::jsonb,
            9,
            'Industri margarin, mayonnaise, minyak zaitun masuk ke kelas ini.
Jangan digunakan untuk minyak kelapa dan minyak kelapa sawit; kelaskan di 665.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.4',
            'Teknologi Industri Garam Dapur',
            NULL,
            '664.4 Teknologi Industri Garam Dapur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Garam beryodium, garam yodium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.4 Teknologi Industri Garam Dapur"}]'::jsonb,
            9,
            'Garam beryodium, garam yodium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.005',
            'Terbitan Berseri Teknologi Industri Makanan dan Minuman, Terbitan Berkala Teknologi Industri Makanan dan Minuman',
            NULL,
            '664.005 Terbitan Berseri Teknologi Industri Makanan dan Minuman, Terbitan Berkala Teknologi Industri Makanan dan Minuman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Majalah teknologi industri makanan dan minuman, jurnal teknologi industri makanan dan minuman, buletin teknologi industri makanan"},{"type":"note","text":"dan minuman masuk ke kelas ini."},{"type":"note","text":"Macam-macam Teknologi Industri Makanan dan Minuman"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664.005 Terbitan Berseri Teknologi Industri Makanan dan Minuman, Terbitan Berkala Teknologi Industri Makanan dan Minuman"}]'::jsonb,
            8,
            'Majalah teknologi industri makanan dan minuman, jurnal teknologi industri makanan dan minuman, buletin teknologi industri makanan
dan minuman masuk ke kelas ini.
Macam-macam Teknologi Industri Makanan dan Minuman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.5',
            'Teknologi Industri Bumbu Masakan',
            NULL,
            '664.5 Teknologi Industri Bumbu Masakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri bumbu dari rempah-rempah, cuka, saus, kecap masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.5 Teknologi Industri Bumbu Masakan"}]'::jsonb,
            9,
            'Industri bumbu dari rempah-rempah, cuka, saus, kecap masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.6',
            'Teknologi Industri Makanan Khusus',
            NULL,
            '664.6 Teknologi Industri Makanan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri makanan bayi, industri makanan hewan peliharaan, industri makanan baking powder, industri makanan ragi dan peragian"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.6 Teknologi Industri Makanan Khusus"}]'::jsonb,
            9,
            'Industri makanan bayi, industri makanan hewan peliharaan, industri makanan baking powder, industri makanan ragi dan peragian
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.7',
            'Teknologi Industri Makanan dari Padi dan Biji-bijian',
            NULL,
            '664.7 Teknologi Industri Makanan dari Padi dan Biji-bijian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.7 Teknologi Industri Makanan dari Padi dan Biji-bijian"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.8',
            'Teknologi Industri Makanan dari Buah-buahan dan Sayuran',
            NULL,
            '664.8 Teknologi Industri Makanan dari Buah-buahan dan Sayuran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"664.8 Teknologi Industri Makanan dari Buah-buahan dan Sayuran"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.09',
            'Teknologi Pengepakan Makanan',
            NULL,
            '664.09 Teknologi Pengepakan Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664.09 Teknologi Pengepakan Makanan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.9',
            'Teknologi Industri Makanan dari Daging dan Sejenisnya',
            NULL,
            '664.9 Teknologi Industri Makanan dari Daging dan Sejenisnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"664.9 Teknologi Industri Makanan dari Daging dan Sejenisnya"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.024',
            'Teknologi Fermentasi Makanan',
            NULL,
            '664.024 Teknologi Fermentasi Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664.024 Teknologi Fermentasi Makanan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.028',
            'Teknologi Pengawetan Pangan, Teknologi Pengawetan Bahan Makanan',
            NULL,
            '664.028 Teknologi Pengawetan Pangan, Teknologi Pengawetan Bahan Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya interdisipliner tentang teknik pengawetan makanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":8,"raw_title":"664.028 Teknologi Pengawetan Pangan, Teknologi Pengawetan Bahan Makanan"}]'::jsonb,
            8,
            'Karya interdisipliner tentang teknik pengawetan makanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '660.634'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '660.634',
            'Teknologi Enzim',
            NULL,
            '660.634 Teknologi Enzim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":3,"raw_title":"660.634 Teknologi Enzim"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.81',
            'Teknologi Industri Kimia Organik Hidrokarbon',
            NULL,
            '661.81 Teknologi Industri Kimia Organik Hidrokarbon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.81 Teknologi Industri Kimia Organik Hidrokarbon"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.82',
            'Teknologi Industri Kimia Organik Alkohol dan Phenol',
            NULL,
            '661.82 Teknologi Industri Kimia Organik Alkohol dan Phenol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.82 Teknologi Industri Kimia Organik Alkohol dan Phenol"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.83',
            'Teknologi Industri Kimia Organik Ester',
            NULL,
            '661.83 Teknologi Industri Kimia Organik Ester',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.83 Teknologi Industri Kimia Organik Ester"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.84',
            'Teknologi Industri Kimia Organik Ether',
            NULL,
            '661.84 Teknologi Industri Kimia Organik Ether',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.84 Teknologi Industri Kimia Organik Ether"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.85',
            'Teknologi Industri Kimia Organik Aldehydes',
            NULL,
            '661.85 Teknologi Industri Kimia Organik Aldehydes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Bahan Peledak, Bahan Bakar, dan Produksi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.85 Teknologi Industri Kimia Organik Aldehydes"}]'::jsonb,
            5,
            'Teknologi Bahan Peledak, Bahan Bakar, dan Produksi yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.802',
            'Teknologi Industri Kimia Selulosa',
            NULL,
            '661.802 Teknologi Industri Kimia Selulosa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.802 Teknologi Industri Kimia Selulosa"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.804',
            'Petrokimia',
            NULL,
            '661.804 Petrokimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri kimia yang memproduksi bahan-bahan dari petrokimia."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.804 Petrokimia"}]'::jsonb,
            5,
            'Industri kimia yang memproduksi bahan-bahan dari petrokimia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.805'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.805',
            'Teknologi Industri Kimia Sintetis',
            NULL,
            '661.805 Teknologi Industri Kimia Sintetis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.805 Teknologi Industri Kimia Sintetis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.814',
            'Hidrokarbon Alifatik',
            NULL,
            '661.814 Hidrokarbon Alifatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.814 Hidrokarbon Alifatik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.815',
            'Hidrokarbon Alisiklik',
            NULL,
            '661.815 Hidrokarbon Alisiklik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.815 Hidrokarbon Alisiklik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '661.816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '661.816',
            'Hidrokarbon Aromatik',
            NULL,
            '661.816 Hidrokarbon Aromatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '661.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":5,"raw_title":"661.816 Hidrokarbon Aromatik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.26',
            'Teknolologi Bahan Pembakar',
            NULL,
            '662.26 Teknolologi Bahan Pembakar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Bahan peledak bertenaga rendah masuk ke kelas ini."},{"type":"note","text":"Begitu juga bubuk mesiu."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.26 Teknolologi Bahan Pembakar"}]'::jsonb,
            6,
            'Bahan peledak bertenaga rendah masuk ke kelas ini.
Begitu juga bubuk mesiu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.27',
            'Teknologi Bahan Peledak Bertenaga Tinggi',
            NULL,
            '662.27 Teknologi Bahan Peledak Bertenaga Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.27 Teknologi Bahan Peledak Bertenaga Tinggi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.87',
            'Teknologi Industri Berbahan Bakar Sampah',
            NULL,
            '662.87 Teknologi Industri Berbahan Bakar Sampah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"662.87 Teknologi Industri Berbahan Bakar Sampah"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.88',
            'Teknologi Industri Berbahan Bakar Biomassa',
            NULL,
            '662.88 Teknologi Industri Berbahan Bakar Biomassa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi bio energi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk biogas; kelaskan di 665.776."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":7,"raw_title":"662.88 Teknologi Industri Berbahan Bakar Biomassa"}]'::jsonb,
            7,
            'Teknologi bio energi masuk ke kelas ini.
Jangan digunakan untuk biogas; kelaskan di 665.776.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '662.60286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '662.60286',
            'Teknologi Hijau, Teknologi Lingkungan',
            NULL,
            '662.60286 Teknologi Hijau, Teknologi Lingkungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '662.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi industri berbasis lingkungan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":6,"raw_title":"662.60286 Teknologi Hijau, Teknologi Lingkungan"}]'::jsonb,
            6,
            'Teknologi industri berbasis lingkungan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.72',
            'Produksi Makanan yang Digiling, Produksi Makanan Pokok',
            NULL,
            '664.72 Produksi Makanan yang Digiling, Produksi Makanan Pokok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi industri makanan pokok masuk ke kelas ini."},{"type":"note","text":"Begitu juga teknologi industri makanan dari gandum dan jagung, teknologi industri makanan dari nasi."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.72 Produksi Makanan yang Digiling, Produksi Makanan Pokok"}]'::jsonb,
            9,
            'Teknologi industri makanan pokok masuk ke kelas ini.
Begitu juga teknologi industri makanan dari gandum dan jagung, teknologi industri makanan dari nasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.75',
            'Produksi Makanan Sekunder',
            NULL,
            '664.75 Produksi Makanan Sekunder',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi industri makanan sekunder masuk ke kelas ini."},{"type":"note","text":"Begitu juga teknologi industri roti, mie, pasta, sereal, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":9,"raw_title":"664.75 Produksi Makanan Sekunder"}]'::jsonb,
            9,
            'Teknologi industri makanan sekunder masuk ke kelas ini.
Begitu juga teknologi industri roti, mie, pasta, sereal, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.93',
            'Teknologi Industri Makanan dari Unggas',
            NULL,
            '664.93 Teknologi Industri Makanan dari Unggas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"664.93 Teknologi Industri Makanan dari Unggas"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.94',
            'Teknologi Industri Makanan dari Hewan Laut',
            NULL,
            '664.94 Teknologi Industri Makanan dari Hewan Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Industri Minyak, Lilin, Lemak, Gas"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"664.94 Teknologi Industri Makanan dari Hewan Laut"}]'::jsonb,
            10,
            'Teknologi Industri Minyak, Lilin, Lemak, Gas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.804',
            'Teknologi Industri Makanan dari Buah-buahan Tertentu',
            NULL,
            '664.804 Teknologi Industri Makanan dari Buah-buahan Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"664.804 Teknologi Industri Makanan dari Buah-buahan Tertentu"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '664.805'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '664.805',
            'Teknologi Industri Makanan dari Sayuran Tertentu',
            NULL,
            '664.805 Teknologi Industri Makanan dari Sayuran Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '664.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi industri makanan dari kacang-kacangan dan kedelai masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri tahu, industri tempe."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"664.805 Teknologi Industri Makanan dari Sayuran Tertentu"}]'::jsonb,
            10,
            'Teknologi industri makanan dari kacang-kacangan dan kedelai masuk ke kelas ini.
Begitu juga industri tahu, industri tempe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 660–664 (Teknologi Kimia, Bioteknologi & Pengolahan Makanan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
