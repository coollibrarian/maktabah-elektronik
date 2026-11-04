-- ====================================================================
-- Maktabah Elektronik — DDC 650–657 (Manajemen Perkantoran & Akuntansi) (Bagian 18 dari 24)
-- Total Entri: 92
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650',
            'Manajemen dan Ilmu yang Berkaitan, Bisnis',
            NULL,
            '650 Manajemen dan Ilmu yang Berkaitan, Bisnis',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya komprehensif tentang bisnis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen bisnis umum; kelaskan di 658."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen keamanan bisnis; kelaskan di 658.47."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650 Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            1,
            'Karya komprehensif tentang bisnis masuk ke kelas ini.
Jangan digunakan untuk manajemen bisnis umum; kelaskan di 658.
Jangan digunakan untuk manajemen keamanan bisnis; kelaskan di 658.47.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.01',
            'Filsafat dan Teori Bisnis',
            NULL,
            '650.01 Filsafat dan Teori Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.01 Filsafat dan Teori Bisnis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.1',
            'Kesuksesan Pribadi dalam Bisnis',
            NULL,
            '650.1 Kesuksesan Pribadi dalam Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya interdisipliner tentang sukses dan kesuksesan bisnis masuk ke kelas ini."},{"type":"note","text":"Begitu juga kreativitas bisnis, efisiensi bisnis, strategi bisnis, kiat-kiat bisnis."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.1 Kesuksesan Pribadi dalam Bisnis"}]'::jsonb,
            2,
            'Karya interdisipliner tentang sukses dan kesuksesan bisnis masuk ke kelas ini.
Begitu juga kreativitas bisnis, efisiensi bisnis, strategi bisnis, kiat-kiat bisnis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.01 - 650.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.01 - 650.09',
            'Subdivisi Standar dari Bisnis',
            NULL,
            '650.01 - 650.09 Subdivisi Standar dari Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.01 - 650.09 Subdivisi Standar dari Bisnis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.03',
            'Kamus Bisnis, Ensiklopedia Bisnis, Konkordans Bisnis',
            NULL,
            '650.03 Kamus Bisnis, Ensiklopedia Bisnis, Konkordans Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.03 Kamus Bisnis, Ensiklopedia Bisnis, Konkordans Bisnis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.05',
            'Terbitan Berseri Bisnis, Terbitan Berkala Bisnis',
            NULL,
            '650.05 Terbitan Berseri Bisnis, Terbitan Berkala Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Majalah bisnis, jurnal bisnis, buletin bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.05 Terbitan Berseri Bisnis, Terbitan Berkala Bisnis"}]'::jsonb,
            1,
            'Majalah bisnis, jurnal bisnis, buletin bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.07',
            'Pendidikan Bisnis, Pelatihan Bisnis',
            NULL,
            '650.07 Pendidikan Bisnis, Pelatihan Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.07 Pendidikan Bisnis, Pelatihan Bisnis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.09',
            'Sejarah Bisnis, Lokasi Geografis Tertentu Bisnis',
            NULL,
            '650.09 Sejarah Bisnis, Lokasi Geografis Tertentu Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: bisnis di Indonesia 650.09598, sejarah bisnis di Indonesia 650.09598."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.09 Sejarah Bisnis, Lokasi Geografis Tertentu Bisnis"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: bisnis di Indonesia 650.09598, sejarah bisnis di Indonesia 650.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.021',
            'Statistik Bisnis',
            NULL,
            '650.021 Statistik Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.021 Statistik Bisnis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.025',
            'Direktori Bisnis',
            NULL,
            '650.025 Direktori Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.025 Direktori Bisnis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.0285',
            'Pengolahan dan Analisis Data Bisnis',
            NULL,
            '650.0285 Pengolahan dan Analisis Data Bisnis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Proses komputerisasi bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":1,"raw_title":"650.0285 Pengolahan dan Analisis Data Bisnis"}]'::jsonb,
            1,
            'Proses komputerisasi bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651',
            'Layanan Kantor',
            NULL,
            '651 Layanan Kantor',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Administrasi kantor, administrasi niaga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651 Layanan Kantor"}]'::jsonb,
            3,
            'Administrasi kantor, administrasi niaga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '652',
            'Proses Komunikasi Tertulis di Perkantoran',
            NULL,
            '652 Proses Komunikasi Tertulis di Perkantoran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"652 Proses Komunikasi Tertulis di Perkantoran"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '653',
            'Penulisan Cepat, Penulisan dengan Tangan',
            NULL,
            '653 Penulisan Cepat, Penulisan dengan Tangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"653 Penulisan Cepat, Penulisan dengan Tangan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '654'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '654',
            'Tidak digunakan',
            NULL,
            '654 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"654 Tidak digunakan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '655'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '655',
            'Tidak digunakan',
            NULL,
            '655 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"655 Tidak digunakan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '656'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '656',
            'Tidak digunakan',
            NULL,
            '656 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"656 Tidak digunakan"}]'::jsonb,
            6,
            'Akuntansi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657',
            'Akuntansi',
            NULL,
            '657 Akuntansi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi pembukuan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk akuntansi manajemen; kelaskan di 658.1511."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657 Akuntansi"}]'::jsonb,
            6,
            'Akuntansi pembukuan masuk ke kelas ini.
Jangan digunakan untuk akuntansi manajemen; kelaskan di 658.1511.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.11',
            'Manajemen Waktu',
            NULL,
            '650.11 Manajemen Waktu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya interdisipliner tentang manajemen waktu, manajemen waktu dalam bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.11 Manajemen Waktu"}]'::jsonb,
            2,
            'Karya interdisipliner tentang manajemen waktu, manajemen waktu dalam bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.12',
            'Kesuksesan Finansial, Kaya',
            NULL,
            '650.12 Kesuksesan Finansial, Kaya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Kebebasan finansial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.12 Kesuksesan Finansial, Kaya"}]'::jsonb,
            2,
            'Kebebasan finansial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.072',
            'Riset Penelitian Bisnis',
            NULL,
            '650.072 Riset Penelitian Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Eksperimen bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.072 Riset Penelitian Bisnis"}]'::jsonb,
            2,
            'Eksperimen bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.092',
            'Ahli Manajemen dan Bisnis',
            NULL,
            '650.092 Ahli Manajemen dan Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Nomor opsional: 926.5 biografi ahli manajemen dan bisnis."},{"type":"note","text":"Kesuksesan Pribadi dalam Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.092 Ahli Manajemen dan Bisnis"}]'::jsonb,
            2,
            'Nomor opsional: 926.5 biografi ahli manajemen dan bisnis.
Kesuksesan Pribadi dalam Bisnis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.142',
            'Lamaran Pekerjaan, Lowongan Pekerjaan',
            NULL,
            '650.142 Lamaran Pekerjaan, Lowongan Pekerjaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pencari kerja, pencari pekerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.142 Lamaran Pekerjaan, Lowongan Pekerjaan"}]'::jsonb,
            2,
            'Pencari kerja, pencari pekerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.144'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.144',
            'Wawancara Pekerjaan',
            NULL,
            '650.144 Wawancara Pekerjaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"650.144 Wawancara Pekerjaan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.152',
            'Daftar Riwayat Hidup',
            NULL,
            '650.152 Daftar Riwayat Hidup',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Layanan Kantor"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"650.152 Daftar Riwayat Hidup"}]'::jsonb,
            3,
            'Layanan Kantor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.2',
            'Perlengkapan Kantor',
            NULL,
            '651.2 Perlengkapan Kantor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Perabotan kantor, form, nota, kuitansi kantor, stasioneri, dan alat tulis perkantoran, alat tulis kantor/ATK masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651.2 Perlengkapan Kantor"}]'::jsonb,
            3,
            'Perabotan kantor, form, nota, kuitansi kantor, stasioneri, dan alat tulis perkantoran, alat tulis kantor/ATK masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.3',
            'Manajemen Kantor, Manajemen Perkantoran',
            NULL,
            '651.3 Manajemen Kantor, Manajemen Perkantoran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651.3 Manajemen Kantor, Manajemen Perkantoran"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.5',
            'Manajemen Pencatatan Bisnis, Manajemen Kearsipan Bisnis',
            NULL,
            '651.5 Manajemen Pencatatan Bisnis, Manajemen Kearsipan Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651.5 Manajemen Pencatatan Bisnis, Manajemen Kearsipan Bisnis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.7',
            'Komunikasi Bisnis',
            NULL,
            '651.7 Komunikasi Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen komunikasi; kelaskan di 658.45."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.7 Komunikasi Bisnis"}]'::jsonb,
            4,
            'Jangan digunakan untuk manajemen komunikasi; kelaskan di 658.45.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.8',
            'Aplikasi Komputer untuk Manajemen Perkantoran',
            NULL,
            '651.8 Aplikasi Komputer untuk Manajemen Perkantoran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pengolahan dan analisa data manajemen perkantoran, komputerisasi perkantoran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.8 Aplikasi Komputer untuk Manajemen Perkantoran"}]'::jsonb,
            4,
            'Pengolahan dan analisa data manajemen perkantoran, komputerisasi perkantoran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.9',
            'Layanan Kantor untuk Perusahaan Tertentu',
            NULL,
            '651.9 Layanan Kantor untuk Perusahaan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.9 Layanan Kantor untuk Perusahaan Tertentu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '652.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '652.1',
            'Teknik Menulis Indah',
            NULL,
            '652.1 Teknik Menulis Indah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni kaligrafi, kelaskan di 745.61."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"652.1 Teknik Menulis Indah"}]'::jsonb,
            5,
            'Jangan digunakan untuk seni kaligrafi, kelaskan di 745.61.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '652.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '652.3',
            'Mengetik, Teknik Mengetik dan Teknik Pengetikan',
            NULL,
            '652.3 Mengetik, Teknik Mengetik dan Teknik Pengetikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"652.3 Mengetik, Teknik Mengetik dan Teknik Pengetikan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '652.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '652.4',
            'Metode Penduplikasian Dokumen',
            NULL,
            '652.4 Metode Penduplikasian Dokumen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Teknik stensil, zerografi, metode fotokopi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"652.4 Metode Penduplikasian Dokumen"}]'::jsonb,
            5,
            'Teknik stensil, zerografi, metode fotokopi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '652.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '652.8',
            'Kriptografi',
            NULL,
            '652.8 Kriptografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Kriptografi: ilmu yang mempelajari tentang sandi, pembacaan sandi dan kode rahasia."},{"type":"note","text":"Karya komprehensif tentang kriptografi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"652.8 Kriptografi"}]'::jsonb,
            5,
            'Kriptografi: ilmu yang mempelajari tentang sandi, pembacaan sandi dan kode rahasia.
Karya komprehensif tentang kriptografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '653.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '653.2',
            'Penulisan Surat Konvensional untuk Bisnis',
            NULL,
            '653.2 Penulisan Surat Konvensional untuk Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"653.2 Penulisan Surat Konvensional untuk Bisnis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '653.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '653.4',
            'Sistem Tulisan Tangan',
            NULL,
            '653.4 Sistem Tulisan Tangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Penulisan tangan sistem Pitman, sistem Lindsey, sistem Malone, sistem Gregg masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"653.4 Sistem Tulisan Tangan"}]'::jsonb,
            5,
            'Penulisan tangan sistem Pitman, sistem Lindsey, sistem Malone, sistem Gregg masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '653.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '653.14',
            'Stenografi',
            NULL,
            '653.14 Stenografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Stenografi: ilmu tentang penulisan cepat."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":5,"raw_title":"653.14 Stenografi"}]'::jsonb,
            5,
            'Stenografi: ilmu tentang penulisan cepat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.01',
            'Filsafat dan Teori Akuntansi',
            NULL,
            '657.01 Filsafat dan Teori Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.01 Filsafat dan Teori Akuntansi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.1',
            'Akuntansi Konstruktif, Akuntansi Pembangunan',
            NULL,
            '657.1 Akuntansi Konstruktif, Akuntansi Pembangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.1 Akuntansi Konstruktif, Akuntansi Pembangunan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.01 - 657.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.01 - 657.09',
            'Subdivisi Standar dari Akuntansi',
            NULL,
            '657.01 - 657.09 Subdivisi Standar dari Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.01 - 657.09 Subdivisi Standar dari Akuntansi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.2',
            'Tata Buku',
            NULL,
            '657.2 Tata Buku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.2 Tata Buku"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.03',
            'Kamus Akuntansi, Ensiklopedia Akuntansi, Konkordans Akuntansi',
            NULL,
            '657.03 Kamus Akuntansi, Ensiklopedia Akuntansi, Konkordans Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.03 Kamus Akuntansi, Ensiklopedia Akuntansi, Konkordans Akuntansi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.3',
            'Laporan Keuangan, Laporan Finansial',
            NULL,
            '657.3 Laporan Keuangan, Laporan Finansial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Persiapan laporan keuangan, pernyataan laporan keuangan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk auditing; kelaskan di 657.45."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.3 Laporan Keuangan, Laporan Finansial"}]'::jsonb,
            7,
            'Persiapan laporan keuangan, pernyataan laporan keuangan masuk ke kelas ini.
Jangan digunakan untuk auditing; kelaskan di 657.45.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.4',
            'Akuntansi dalam Bidang Khusus',
            NULL,
            '657.4 Akuntansi dalam Bidang Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi sumber daya manusia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.4 Akuntansi dalam Bidang Khusus"}]'::jsonb,
            7,
            'Akuntansi sumber daya manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.05',
            'Terbitan Berseri Akuntansi, Terbitan Berkala Akuntansi',
            NULL,
            '657.05 Terbitan Berseri Akuntansi, Terbitan Berkala Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Majalah akuntansi, jurnal akuntansi, buletin akuntansi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.05 Terbitan Berseri Akuntansi, Terbitan Berkala Akuntansi"}]'::jsonb,
            6,
            'Majalah akuntansi, jurnal akuntansi, buletin akuntansi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.07',
            'Pendidikan Akuntansi, Pelatihan Akuntansi',
            NULL,
            '657.07 Pendidikan Akuntansi, Pelatihan Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.07 Pendidikan Akuntansi, Pelatihan Akuntansi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.7',
            'Akuntansi untuk Fase Khusus dari Aktivitas Bisnis',
            NULL,
            '657.7 Akuntansi untuk Fase Khusus dari Aktivitas Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.7 Akuntansi untuk Fase Khusus dari Aktivitas Bisnis"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.8',
            'Akuntansi untuk Lembaga Khusus',
            NULL,
            '657.8 Akuntansi untuk Lembaga Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.8 Akuntansi untuk Lembaga Khusus"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.09',
            'Sejarah Bisnis, Lokasi Geografis Tertentu Akuntansi',
            NULL,
            '657.09 Sejarah Bisnis, Lokasi Geografis Tertentu Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: akuntansi di Indonesia 657.09598, sejarah akuntansi di Indonesia 657.09598."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.09 Sejarah Bisnis, Lokasi Geografis Tertentu Akuntansi"}]'::jsonb,
            7,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: akuntansi di Indonesia 657.09598, sejarah akuntansi di Indonesia 657.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.9',
            'Akuntansi untuk Organisasi Tertentu',
            NULL,
            '657.9 Akuntansi untuk Organisasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.9 Akuntansi untuk Organisasi Tertentu"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.025',
            'Direktori Akuntansi',
            NULL,
            '657.025 Direktori Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.025 Direktori Akuntansi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.042',
            'Akuntansi TIngkat Dasar, Dasar-dasar Akuntansi',
            NULL,
            '657.042 Akuntansi TIngkat Dasar, Dasar-dasar Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.042 Akuntansi TIngkat Dasar, Dasar-dasar Akuntansi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.044',
            'Akuntansi Intermediate, Akuntansi Tingkat Menengah',
            NULL,
            '657.044 Akuntansi Intermediate, Akuntansi Tingkat Menengah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.044 Akuntansi Intermediate, Akuntansi Tingkat Menengah"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.046',
            'Akuntansi Tingkat Lanjut, Akuntansi Lanjutan',
            NULL,
            '657.046 Akuntansi Tingkat Lanjut, Akuntansi Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.046 Akuntansi Tingkat Lanjut, Akuntansi Lanjutan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.61',
            'Akuntansi Publik, Akuntansi Pemerintah, Akuntansi Pemerintahan',
            NULL,
            '657.61 Akuntansi Publik, Akuntansi Pemerintah, Akuntansi Pemerintahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.61 Akuntansi Publik, Akuntansi Pemerintah, Akuntansi Pemerintahan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.63',
            'Akuntansi Privat, Akuntansi Swasta, Akuntansi Perusahaan',
            NULL,
            '657.63 Akuntansi Privat, Akuntansi Swasta, Akuntansi Perusahaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.63 Akuntansi Privat, Akuntansi Swasta, Akuntansi Perusahaan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.0285',
            'Pengolahan dan Analisa Data Akuntansi',
            NULL,
            '657.0285 Pengolahan dan Analisa Data Akuntansi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Proses komputerisasi akuntansi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":6,"raw_title":"657.0285 Pengolahan dan Analisa Data Akuntansi"}]'::jsonb,
            6,
            'Proses komputerisasi akuntansi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '650.0728'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '650.0728',
            'Presentasi Bisnis',
            NULL,
            '650.0728 Presentasi Bisnis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650.072' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":2,"raw_title":"650.0728 Presentasi Bisnis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.37',
            'Layanan Perkantoran',
            NULL,
            '651.37 Layanan Perkantoran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Kegiatan tata usaha, kegiatan kesekretariatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga stenografer, tukang ketik, sekretaris, resepsionis."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651.37 Layanan Perkantoran"}]'::jsonb,
            3,
            'Kegiatan tata usaha, kegiatan kesekretariatan masuk ke kelas ini.
Begitu juga stenografer, tukang ketik, sekretaris, resepsionis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.51',
            'Retensi Arsip, Disposisi Akhir Arsip',
            NULL,
            '651.51 Retensi Arsip, Disposisi Akhir Arsip',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.51 Retensi Arsip, Disposisi Akhir Arsip"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.53',
            'Sistem Berkas, Sistem Pemberkasan, Sistem Pengarsipan',
            NULL,
            '651.53 Sistem Berkas, Sistem Pemberkasan, Sistem Pengarsipan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Prosedur pemberkasan/prosedur pengarsipan masuk ke kelas ini."},{"type":"note","text":"Begitu juga lemari arsip."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.53 Sistem Berkas, Sistem Pemberkasan, Sistem Pengarsipan"}]'::jsonb,
            4,
            'Prosedur pemberkasan/prosedur pengarsipan masuk ke kelas ini.
Begitu juga lemari arsip.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.54',
            'Penyimpanan Arsip Dokumen Asli',
            NULL,
            '651.54 Penyimpanan Arsip Dokumen Asli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.54 Penyimpanan Arsip Dokumen Asli"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.56',
            'Penyimpanan Berkas Inaktif',
            NULL,
            '651.56 Penyimpanan Berkas Inaktif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.56 Penyimpanan Berkas Inaktif"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.58',
            'Pembuatan Berkas Mikro, Pembuatan Arsip Mikro',
            NULL,
            '651.58 Pembuatan Berkas Mikro, Pembuatan Arsip Mikro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Berkas mikro aktif dan inaktif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.58 Pembuatan Berkas Mikro, Pembuatan Arsip Mikro"}]'::jsonb,
            4,
            'Berkas mikro aktif dan inaktif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.59',
            'Digitalisasi Berkas, Digitalisasi Arsip',
            NULL,
            '651.59 Digitalisasi Berkas, Digitalisasi Arsip',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pembuatan arsip digital aktif dan inaktif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.59 Digitalisasi Berkas, Digitalisasi Arsip"}]'::jsonb,
            4,
            'Pembuatan arsip digital aktif dan inaktif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.75',
            'Korespondensi Bisnis',
            NULL,
            '651.75 Korespondensi Bisnis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Surat-menyurat bisnis masuk ke kelas ini."},{"type":"note","text":"Begitu juga korespondensi perkantoran, penanganan surat dan dokumen, form surat/bentuk surat."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":4,"raw_title":"651.75 Korespondensi Bisnis"}]'::jsonb,
            4,
            'Surat-menyurat bisnis masuk ke kelas ini.
Begitu juga korespondensi perkantoran, penanganan surat dan dokumen, form surat/bentuk surat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.5042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.5042',
            'Manajemen Pencatatan Perusahaan, Manajemen Kearsipan Perusahaan',
            NULL,
            '651.5042 Manajemen Pencatatan Perusahaan, Manajemen Kearsipan Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Arsip perusahaan, kearsipan perusahaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga dokumen kantor, dokumentasi kantor."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651.5042 Manajemen Pencatatan Perusahaan, Manajemen Kearsipan Perusahaan"}]'::jsonb,
            3,
            'Arsip perusahaan, kearsipan perusahaan masuk ke kelas ini.
Begitu juga dokumen kantor, dokumentasi kantor.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '651.504261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '651.504261',
            'Manajemen Pencatatan Medis, Manajemen Kearsipan Medis',
            NULL,
            '651.504261 Manajemen Pencatatan Medis, Manajemen Kearsipan Medis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '651.5042' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Arsip medis, rekam medis kedokteran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":3,"raw_title":"651.504261 Manajemen Pencatatan Medis, Manajemen Kearsipan Medis"}]'::jsonb,
            3,
            'Arsip medis, rekam medis kedokteran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.42',
            'Akuntansi Biaya',
            NULL,
            '657.42 Akuntansi Biaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.42 Akuntansi Biaya"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.45',
            'Audit Keuangan, Pemeriksaan Keuangan',
            NULL,
            '657.45 Audit Keuangan, Pemeriksaan Keuangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"exclusion_note","text":"Jangan digunakan untuk pemeriksaan keuangan pemerintahan; kelaskan di 657.835045."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.45 Audit Keuangan, Pemeriksaan Keuangan"}]'::jsonb,
            7,
            'Jangan digunakan untuk pemeriksaan keuangan pemerintahan; kelaskan di 657.835045.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.46',
            'Akuntansi Perpajakan, Akuntansi Pajak',
            NULL,
            '657.46 Akuntansi Perpajakan, Akuntansi Pajak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.46 Akuntansi Perpajakan, Akuntansi Pajak"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.47',
            'Akuntansi Gadai, Akuntansi Penggadaian',
            NULL,
            '657.47 Akuntansi Gadai, Akuntansi Penggadaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.47 Akuntansi Gadai, Akuntansi Penggadaian"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.48',
            'Akuntansi Inflasi',
            NULL,
            '657.48 Akuntansi Inflasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.48 Akuntansi Inflasi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.072',
            'Riset Penelitian Akuntansi',
            NULL,
            '657.072 Riset Penelitian Akuntansi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.072 Riset Penelitian Akuntansi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.72',
            'Akuntansi Aset Bergerak',
            NULL,
            '657.72 Akuntansi Aset Bergerak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi piutang, akuntansi kas, akuntansi inventaris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.72 Akuntansi Aset Bergerak"}]'::jsonb,
            8,
            'Akuntansi piutang, akuntansi kas, akuntansi inventaris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.73',
            'Akuntansi Aset Tidak Bergerak',
            NULL,
            '657.73 Akuntansi Aset Tidak Bergerak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi aset gedung, tanah, dan bangunan masuk ke kelas ini."},{"type":"note","text":"Begitu juga akuntansi asuransi."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.73 Akuntansi Aset Tidak Bergerak"}]'::jsonb,
            8,
            'Akuntansi aset gedung, tanah, dan bangunan masuk ke kelas ini.
Begitu juga akuntansi asuransi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.74',
            'Akuntansi Pembayaran Bergerak',
            NULL,
            '657.74 Akuntansi Pembayaran Bergerak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.74 Akuntansi Pembayaran Bergerak"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.75',
            'Akuntansi Pembayaran Tetap',
            NULL,
            '657.75 Akuntansi Pembayaran Tetap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Kuntansi leasing, akuntansi kontrak pembelian, akuntansi hipotek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.75 Akuntansi Pembayaran Tetap"}]'::jsonb,
            8,
            'Kuntansi leasing, akuntansi kontrak pembelian, akuntansi hipotek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.76',
            'Akuntansi Modal, Akuntansi Permodalan',
            NULL,
            '657.76 Akuntansi Modal, Akuntansi Permodalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.76 Akuntansi Modal, Akuntansi Permodalan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.91',
            'Akuntansi Perusahaan Pribadi',
            NULL,
            '657.91 Akuntansi Perusahaan Pribadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.91 Akuntansi Perusahaan Pribadi"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.092',
            'Akuntan',
            NULL,
            '657.092 Akuntan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Bagian-bagian Akuntansi"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":7,"raw_title":"657.092 Akuntan"}]'::jsonb,
            7,
            'Bagian-bagian Akuntansi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.95',
            'Akuntansi Korporasi',
            NULL,
            '657.95 Akuntansi Korporasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.95 Akuntansi Korporasi"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.97',
            'Akuntansi Koperasi',
            NULL,
            '657.97 Akuntansi Koperasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.97 Akuntansi Koperasi"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.98',
            'Akuntansi Organisasi Nirlaba',
            NULL,
            '657.98 Akuntansi Organisasi Nirlaba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen Umum"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.98 Akuntansi Organisasi Nirlaba"}]'::jsonb,
            9,
            'Manajemen Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.452',
            'Laporan Audit',
            NULL,
            '657.452 Laporan Audit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.452 Laporan Audit"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.742',
            'Akuntansi Pembuatan Daftar Gaji',
            NULL,
            '657.742 Akuntansi Pembuatan Daftar Gaji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":8,"raw_title":"657.742 Akuntansi Pembuatan Daftar Gaji"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.832',
            'Akuntansi Layanan Sosial, Akuntansi Lembaga Sosial',
            NULL,
            '657.832 Akuntansi Layanan Sosial, Akuntansi Lembaga Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi perpustakaan, akuntansi tempat ibadah, akuntansi rumah sakit, akuntansi lembaga pendidikan, akuntansi yayasan sosial"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.832 Akuntansi Layanan Sosial, Akuntansi Lembaga Sosial"}]'::jsonb,
            9,
            'Akuntansi perpustakaan, akuntansi tempat ibadah, akuntansi rumah sakit, akuntansi lembaga pendidikan, akuntansi yayasan sosial
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.836'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.836',
            'Akuntansi Pemerintah, Akuntansi Pemerintahan',
            NULL,
            '657.836 Akuntansi Pemerintah, Akuntansi Pemerintahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.836 Akuntansi Pemerintah, Akuntansi Pemerintahan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.904',
            'Akuntansi Perusahaan',
            NULL,
            '657.904 Akuntansi Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuntansi perusahaan kecil, akuntansi perusahaan besar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.904 Akuntansi Perusahaan"}]'::jsonb,
            9,
            'Akuntansi perusahaan kecil, akuntansi perusahaan besar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.8333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.8333',
            'Akuntansi Keuangan',
            NULL,
            '657.8333 Akuntansi Keuangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.8333 Akuntansi Keuangan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '657.835045'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '657.835045',
            'Pemeriksaan Keuangan Pemerintah, Pemeriksaan Keuangan Pemerintahan',
            NULL,
            '657.835045 Pemeriksaan Keuangan Pemerintah, Pemeriksaan Keuangan Pemerintahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '657.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pemeriksaan keuangan lembaga negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":9,"raw_title":"657.835045 Pemeriksaan Keuangan Pemerintah, Pemeriksaan Keuangan Pemerintahan"}]'::jsonb,
            9,
            'Pemeriksaan keuangan lembaga negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 650–657 (Manajemen Perkantoran & Akuntansi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
