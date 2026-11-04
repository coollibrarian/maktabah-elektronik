-- ====================================================================
-- Maktabah Elektronik — DDC 380–389 (Perdagangan, Komunikasi & Transportasi) (Bagian 15 dari 16)
-- Total Entri: 127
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380',
            'Perdagangan, Komunikasi, Transportasi',
            NULL,
            '380 Perdagangan, Komunikasi, Transportasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380 Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.1',
            'Filsafat dan Teori Perdagangan, Filsafat dan Teori Komunikasi, Filsafat dan Teori Transportasi',
            NULL,
            '380.1 Filsafat dan Teori Perdagangan, Filsafat dan Teori Komunikasi, Filsafat dan Teori Transportasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380.1 Filsafat dan Teori Perdagangan, Filsafat dan Teori Komunikasi, Filsafat dan Teori Transportasi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.1 - 380.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.1 - 380.9',
            'Subdivisi Standar dari Perdagangan, Komunikasi, Transportasi',
            NULL,
            '380.1 - 380.9 Subdivisi Standar dari Perdagangan, Komunikasi, Transportasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380.1 - 380.9 Subdivisi Standar dari Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.2',
            'Aneka Ragam tentang Perdagangan, Komunikasi, Transportasi',
            NULL,
            '380.2 Aneka Ragam tentang Perdagangan, Komunikasi, Transportasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Statistik perdagangan, statistik komunikasi, statistik transportasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380.2 Aneka Ragam tentang Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            1,
            'Statistik perdagangan, statistik komunikasi, statistik transportasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.3',
            'Kamus Perdagangan, Ensiklopedia Perdagangan, Konkordans Perdagangan',
            NULL,
            '380.3 Kamus Perdagangan, Ensiklopedia Perdagangan, Konkordans Perdagangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kamus komunikasi, ensiklopedia komunikasi, konkordans komunikasi, kamus transportasi, ensiklopedia transportasi, konkordans"},{"type":"note","text":"transportasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380.3 Kamus Perdagangan, Ensiklopedia Perdagangan, Konkordans Perdagangan"}]'::jsonb,
            1,
            'Kamus komunikasi, ensiklopedia komunikasi, konkordans komunikasi, kamus transportasi, ensiklopedia transportasi, konkordans
transportasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.5',
            'Terbitan Berseri Perdagangan, Komunikasi, Transportasi, Terbitan Berkala Perdagangan, Komunikasi, Transportasi',
            NULL,
            '380.5 Terbitan Berseri Perdagangan, Komunikasi, Transportasi, Terbitan Berkala Perdagangan, Komunikasi, Transportasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Majalah perdagangan, jurnal perdagangan, buletin perdagangan, majalah komunikasi, jurnal komunikasi, buletin komunikasi, majalah"},{"type":"note","text":"transportasi, jurnal transportasi, buletin transportasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380.5 Terbitan Berseri Perdagangan, Komunikasi, Transportasi, Terbitan Berkala Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            1,
            'Majalah perdagangan, jurnal perdagangan, buletin perdagangan, majalah komunikasi, jurnal komunikasi, buletin komunikasi, majalah
transportasi, jurnal transportasi, buletin transportasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.6',
            'Organisasi dan Manajemen Perdagangan, Organisasi dan Manajemen Komunikasi, Organisasi dan Manajemen',
            NULL,
            '380.6 Organisasi dan Manajemen Perdagangan, Organisasi dan Manajemen Komunikasi, Organisasi dan Manajemen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"380.6 Organisasi dan Manajemen Perdagangan, Organisasi dan Manajemen Komunikasi, Organisasi dan Manajemen"}]'::jsonb,
            2,
            'Transportasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.7',
            'Pendidikan Perdagangan, Pendidikan Komunikasi, Pendidikan Transportasi, Pelatihan Perdagangan, Pelatihan',
            NULL,
            '380.7 Pendidikan Perdagangan, Pendidikan Komunikasi, Pendidikan Transportasi, Pelatihan Perdagangan, Pelatihan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Komunikasi, Pelatihan Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"380.7 Pendidikan Perdagangan, Pendidikan Komunikasi, Pendidikan Transportasi, Pelatihan Perdagangan, Pelatihan"}]'::jsonb,
            2,
            'Komunikasi, Pelatihan Transportasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.9',
            'Sejarah Perdagangan, Sejarah Komunikasi, Sejarah Transportasi, Lokasi Geografis Tertentu Perdagangan, Lokasi',
            NULL,
            '380.9 Sejarah Perdagangan, Sejarah Komunikasi, Sejarah Transportasi, Lokasi Geografis Tertentu Perdagangan, Lokasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Geografis Tertentu Komunikasi, Lokasi Geografis Tertentu Transportasi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: perdagangan, komunikasi, transportasi di Indonesia 380.9598; sejarah perdagangan, komunikasi, transportasi di Indonesia"},{"type":"note","text":"380.9598."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"380.9 Sejarah Perdagangan, Sejarah Komunikasi, Sejarah Transportasi, Lokasi Geografis Tertentu Perdagangan, Lokasi"}]'::jsonb,
            2,
            'Geografis Tertentu Komunikasi, Lokasi Geografis Tertentu Transportasi
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: perdagangan, komunikasi, transportasi di Indonesia 380.9598; sejarah perdagangan, komunikasi, transportasi di Indonesia
380.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381',
            'Perdagangan, Perniagaan',
            NULL,
            '381 Perdagangan, Perniagaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Perdagangan domestik masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang pasar dan perdagangan."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen perdagangan; kelaskan di 658.8."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"381 Perdagangan, Perniagaan"}]'::jsonb,
            2,
            'Perdagangan domestik masuk ke kelas ini.
Begitu juga karya komprehensif tentang pasar dan perdagangan.
Jangan digunakan untuk manajemen perdagangan; kelaskan di 658.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382',
            'Perdagangan Internasional',
            NULL,
            '382 Perdagangan Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Perdagangan antarnegara masuk ke kelas ini."},{"type":"note","text":"Begitu juga jalur perdagangan."},{"type":"example","text":"Contoh: jalur sutera."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"382 Perdagangan Internasional"}]'::jsonb,
            4,
            'Perdagangan antarnegara masuk ke kelas ini.
Begitu juga jalur perdagangan.
Contoh: jalur sutera.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383',
            'Komunikasi Pos',
            NULL,
            '383 Komunikasi Pos',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang komunikasi; kelaskan di 302.2."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383 Komunikasi Pos"}]'::jsonb,
            7,
            'Jangan digunakan untuk karya interdisipliner tentang komunikasi; kelaskan di 302.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384',
            'Komunikasi Telekomunikasi',
            NULL,
            '384 Komunikasi Telekomunikasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang telekomunikasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"384 Komunikasi Telekomunikasi"}]'::jsonb,
            8,
            'Karya interdisipliner tentang telekomunikasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385',
            'Transportasi Kereta Api, Angkutan Kereta Api',
            NULL,
            '385 Transportasi Kereta Api, Angkutan Kereta Api',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang transportasi dan angkutan; kelaskan di 388."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":10,"raw_title":"385 Transportasi Kereta Api, Angkutan Kereta Api"}]'::jsonb,
            10,
            'Jangan digunakan untuk karya interdisipliner tentang transportasi dan angkutan; kelaskan di 388.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386',
            'Transportasi Perairan Darat dan Transportasi Feri',
            NULL,
            '386 Transportasi Perairan Darat dan Transportasi Feri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan perairan darat dan transportasi feri atau transportasi perairan darat saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan angkutan di daerah pedalaman."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang transportasi dan angkutan; kelaskan di 388."},{"type":"exclusion_note","text":"Jangan digunakan untuk transportasi feri saja; kelaskan di 386.6."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"386 Transportasi Perairan Darat dan Transportasi Feri"}]'::jsonb,
            11,
            'Angkutan perairan darat dan transportasi feri atau transportasi perairan darat saja masuk ke kelas ini.
Begitu juga layanan angkutan di daerah pedalaman.
Jangan digunakan untuk karya interdisipliner tentang transportasi dan angkutan; kelaskan di 388.
Jangan digunakan untuk transportasi feri saja; kelaskan di 386.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387',
            'Transportasi Air, Laut, dan Udara',
            NULL,
            '387 Transportasi Air, Laut, dan Udara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan air, laut, dan udara masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang transportasi air dan angkutan air."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang transportasi dan angkutan; kelaskan di 388."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"387 Transportasi Air, Laut, dan Udara"}]'::jsonb,
            12,
            'Angkutan air, laut, dan udara masuk ke kelas ini.
Begitu juga karya komprehensif tentang transportasi air dan angkutan air.
Jangan digunakan untuk karya interdisipliner tentang transportasi dan angkutan; kelaskan di 388.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388',
            'Transportasi Darat',
            NULL,
            '388 Transportasi Darat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang transportasi dan angkutan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang angkutan darat dan angkutan massal, transportasi massa."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"388 Transportasi Darat"}]'::jsonb,
            14,
            'Karya interdisipliner tentang transportasi dan angkutan masuk ke kelas ini.
Begitu juga karya komprehensif tentang angkutan darat dan angkutan massal, transportasi massa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '389'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '389',
            'Metrologi dan Standarisasi',
            NULL,
            '389 Metrologi dan Standarisasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"389 Metrologi dan Standarisasi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.25',
            'Direktori Perdagangan, Direktori Perdagangan, Direktori Transportasi',
            NULL,
            '380.25 Direktori Perdagangan, Direktori Perdagangan, Direktori Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":1,"raw_title":"380.25 Direktori Perdagangan, Direktori Perdagangan, Direktori Transportasi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.72',
            'Metode Riset Penelitian Perdagangan, Metode Riset Penelitian Komunikasi, Metode Riset Penelitian Transportasi',
            NULL,
            '380.72 Metode Riset Penelitian Perdagangan, Metode Riset Penelitian Komunikasi, Metode Riset Penelitian Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Eksperimen perdagangan, eksperimen komunikasi, eksperimen transportasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"380.72 Metode Riset Penelitian Perdagangan, Metode Riset Penelitian Komunikasi, Metode Riset Penelitian Transportasi"}]'::jsonb,
            2,
            'Eksperimen perdagangan, eksperimen komunikasi, eksperimen transportasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '380.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '380.92',
            'Ahli Perdagangan, Ahli Komunikasi, Ahli Transportasi',
            NULL,
            '380.92 Ahli Perdagangan, Ahli Komunikasi, Ahli Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '380.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Nomor opsional: 923.8 biografi ahli ahli perdagangan, biografi ahli komunikasi, biografi ahli transportasi."},{"type":"note","text":"Perdagangan, Perniagaan"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"380.92 Ahli Perdagangan, Ahli Komunikasi, Ahli Transportasi"}]'::jsonb,
            2,
            'Nomor opsional: 923.8 biografi ahli ahli perdagangan, biografi ahli komunikasi, biografi ahli transportasi.
Perdagangan, Perniagaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.1',
            'Jalur Perdagangan, Perdagangan Ritail, Pedagang Eceran',
            NULL,
            '381.1 Jalur Perdagangan, Perdagangan Ritail, Pedagang Eceran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang jalur perdagangan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pasar tradisional, perdagangan eceran, toko."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.1 Jalur Perdagangan, Perdagangan Ritail, Pedagang Eceran"}]'::jsonb,
            3,
            'Karya komprehensif tentang jalur perdagangan masuk ke kelas ini.
Begitu juga pasar tradisional, perdagangan eceran, toko.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.2',
            'Perdagangan Grosir',
            NULL,
            '381.2 Perdagangan Grosir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang perdagangan grosir masuk ke kelas ini."},{"type":"note","text":"Begitu juga pedagang grosir."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"381.2 Perdagangan Grosir"}]'::jsonb,
            4,
            'Karya komprehensif tentang perdagangan grosir masuk ke kelas ini.
Begitu juga pedagang grosir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.3',
            'Kebijakan Perdagangan',
            NULL,
            '381.3 Kebijakan Perdagangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Konsumerisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"381.3 Kebijakan Perdagangan"}]'::jsonb,
            4,
            'Konsumerisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.4',
            'Perdagangan Khusus',
            NULL,
            '381.4 Perdagangan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Perdagangan hasil pertanian, perdagangan hasil peternakan dan perikanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga perdagangan hasil tambang."},{"type":"note","text":"Begitu juga perdagangan elektronik/e-commerce."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"381.4 Perdagangan Khusus"}]'::jsonb,
            4,
            'Perdagangan hasil pertanian, perdagangan hasil peternakan dan perikanan masuk ke kelas ini.
Begitu juga perdagangan hasil tambang.
Begitu juga perdagangan elektronik/e-commerce.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.5',
            'Perdagangan Antara Provinsi dan Negara Bagian',
            NULL,
            '381.5 Perdagangan Antara Provinsi dan Negara Bagian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Perdagangan Internasional"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"381.5 Perdagangan Antara Provinsi dan Negara Bagian"}]'::jsonb,
            4,
            'Perdagangan Internasional'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.029'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.029',
            'Bunga Rampai Perdagangan dan Perniagaan',
            NULL,
            '381.029 Bunga Rampai Perdagangan dan Perniagaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang perdagangan dan perniagaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":2,"raw_title":"381.029 Bunga Rampai Perdagangan dan Perniagaan"}]'::jsonb,
            2,
            'Karya interdisipliner tentang perdagangan dan perniagaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.3',
            'Politik Perdagangan',
            NULL,
            '382.3 Politik Perdagangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Politik dumping masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.3 Politik Perdagangan"}]'::jsonb,
            5,
            'Politik dumping masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.5',
            'Impor',
            NULL,
            '382.5 Impor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kebijakan non tarif bea masuk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.5 Impor"}]'::jsonb,
            5,
            'Kebijakan non tarif bea masuk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.6',
            'Ekspor',
            NULL,
            '382.6 Ekspor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.6 Ekspor"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.7',
            'Kebijakan Tarif, Bea Cukai',
            NULL,
            '382.7 Kebijakan Tarif, Bea Cukai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Bea cukai dan layanan bea cukai, pabean, kepabeanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.7 Kebijakan Tarif, Bea Cukai"}]'::jsonb,
            6,
            'Bea cukai dan layanan bea cukai, pabean, kepabeanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.09',
            'Impor Ekspor, Perdagangan Antara Dua Negara',
            NULL,
            '382.09 Impor Ekspor, Perdagangan Antara Dua Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.09 Impor Ekspor, Perdagangan Antara Dua Negara"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.9',
            'Persetujuan Perdagangan, Perjanjian Perdagangan',
            NULL,
            '382.9 Persetujuan Perdagangan, Perjanjian Perdagangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Perjanjian dagang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.9 Persetujuan Perdagangan, Perjanjian Perdagangan"}]'::jsonb,
            6,
            'Perjanjian dagang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.17',
            'Neraca Perdagangan',
            NULL,
            '382.17 Neraca Perdagangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Neraca pembayaran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.17 Neraca Perdagangan"}]'::jsonb,
            5,
            'Neraca pembayaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.093 - 382.099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.093 - 382.099',
            'Perdagangan Internasional di Lokasi Tertentu',
            NULL,
            '382.093 - 382.099 Perdagangan Internasional di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Tambahkan pada nomor dasar 382.09 notasi 3 - 9 dari Tabel 2 ."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: perdagangan antara Inggris dan Meksiko 382.0942072, perdagangan antara Indonesia dan Jepang 392.09598052,"},{"type":"note","text":"perdagangan antara Indonesia dan Singapura 392.0959805957."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.093 - 382.099 Perdagangan Internasional di Lokasi Tertentu"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 382.09 notasi 3 - 9 dari Tabel 2 .
Tambahkan "0" apabila melibatkan dua negara.
Contoh: perdagangan antara Inggris dan Meksiko 382.0942072, perdagangan antara Indonesia dan Jepang 392.09598052,
perdagangan antara Indonesia dan Singapura 392.0959805957.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.93 - 382.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.93 - 382.99',
            'Persetujuan Perdagangan di Negara Tertentu',
            NULL,
            '382.93 - 382.99 Persetujuan Perdagangan di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Tambahkan pada nomor dasar 382.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perjanjian dagang di Britania Raya 382.941."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: perjanjian dagang antara Britania Raya dan Prancis 382.941044."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.93 - 382.99 Persetujuan Perdagangan di Negara Tertentu"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 382.9 notasi 3 - 9 dari Tabel 2 .
Contoh: perjanjian dagang di Britania Raya 382.941.
Tambahkan "0" apabila melibatkan dua negara.
Contoh: perjanjian dagang antara Britania Raya dan Prancis 382.941044.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.915 - 382.919'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.915 - 382.919',
            'Kerjasama Perdagangan di Lokasi Tertentu',
            NULL,
            '382.915 - 382.919 Kerjasama Perdagangan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Tambahkan pada nomor dasar 382.91 notasi 5 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kerjasama perdagangan di Asia 382.915."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.915 - 382.919 Kerjasama Perdagangan di Lokasi Tertentu"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 382.91 notasi 5 - 9 dari Tabel 2 .
Contoh: kerjasama perdagangan di Asia 382.915.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.4',
            'Organisasi Pos',
            NULL,
            '383.4 Organisasi Pos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Sistem dan layanan pos masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"383.4 Organisasi Pos"}]'::jsonb,
            8,
            'Sistem dan layanan pos masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.122',
            'Korespondensi, Persuratan, Surat Menyurat, Kartu Pos, Benda-benda Pos',
            NULL,
            '383.122 Korespondensi, Persuratan, Surat Menyurat, Kartu Pos, Benda-benda Pos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang korespondensi masuk ke kelas ini."},{"type":"note","text":"Begitu juga surat pos, perangko, kartu pos, materai."},{"type":"note","text":"Begitu juga sahabat pena."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383.122 Korespondensi, Persuratan, Surat Menyurat, Kartu Pos, Benda-benda Pos"}]'::jsonb,
            7,
            'Karya komprehensif tentang korespondensi masuk ke kelas ini.
Begitu juga surat pos, perangko, kartu pos, materai.
Begitu juga sahabat pena.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.125',
            'Parsel',
            NULL,
            '383.125 Parsel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383.125 Parsel"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.141',
            'Layanan Faksimile, Layanan Faks',
            NULL,
            '383.141 Layanan Faksimile, Layanan Faks',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383.141 Layanan Faksimile, Layanan Faks"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.142',
            'Sea Mail',
            NULL,
            '383.142 Sea Mail',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383.142 Sea Mail"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.144'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.144',
            'Air Mail',
            NULL,
            '383.144 Air Mail',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383.144 Air Mail"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.1455'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.1455',
            'Kode Pos',
            NULL,
            '383.1455 Kode Pos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kode pos masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"383.1455 Kode Pos"}]'::jsonb,
            7,
            'Kode pos masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.1',
            'Telegrafi',
            NULL,
            '384.1 Telegrafi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Telegram masuk ke kelas ini."},{"type":"note","text":"Begitu juga telegraf kabel bawah laut."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"384.1 Telegrafi"}]'::jsonb,
            8,
            'Telegram masuk ke kelas ini.
Begitu juga telegraf kabel bawah laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.5',
            'Komunikasi Tanpa Kabel, Komunikasi Nirkabel',
            NULL,
            '384.5 Komunikasi Tanpa Kabel, Komunikasi Nirkabel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.5 Komunikasi Tanpa Kabel, Komunikasi Nirkabel"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.6',
            'Telefoni, Telepon',
            NULL,
            '384.6 Telefoni, Telepon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang komunikasi kawat dan kabel, karya komprehensif tentang telepon masuk ke kelas ini."},{"type":"note","text":"Begitu juga aspek ekonomi dari telepon, layanan telepon, fasilitas telepon, operator telepon."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":10,"raw_title":"384.6 Telefoni, Telepon"}]'::jsonb,
            10,
            'Karya komprehensif tentang komunikasi kawat dan kabel, karya komprehensif tentang telepon masuk ke kelas ini.
Begitu juga aspek ekonomi dari telepon, layanan telepon, fasilitas telepon, operator telepon.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.1',
            'Aspek Ekonomi Transportasi Kereta Api',
            NULL,
            '385.1 Aspek Ekonomi Transportasi Kereta Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Aspek ekonomi angkutan kereta api masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"385.1 Aspek Ekonomi Transportasi Kereta Api"}]'::jsonb,
            11,
            'Aspek ekonomi angkutan kereta api masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.2',
            'Layanan dan Aktivitas Transportasi Kereta Api',
            NULL,
            '385.2 Layanan dan Aktivitas Transportasi Kereta Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan penumpang, layanan pengangkutan barang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"385.2 Layanan dan Aktivitas Transportasi Kereta Api"}]'::jsonb,
            11,
            'Layanan penumpang, layanan pengangkutan barang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.3',
            'Fasilitas Stasiun Kereta Api',
            NULL,
            '385.3 Fasilitas Stasiun Kereta Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Stasiun kereta api, jembatan kereta api, terowongan kereta api, peron stasiun, sinyal kereta api, pintu perlintasan kereta api masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"385.3 Fasilitas Stasiun Kereta Api"}]'::jsonb,
            11,
            'Stasiun kereta api, jembatan kereta api, terowongan kereta api, peron stasiun, sinyal kereta api, pintu perlintasan kereta api masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.5',
            'Kereta Api Khusus',
            NULL,
            '385.5 Kereta Api Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kereta api untuk keperluan industri, kereta api pertambangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"385.5 Kereta Api Khusus"}]'::jsonb,
            11,
            'Kereta api untuk keperluan industri, kereta api pertambangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.6',
            'Kereta Api Khusus Daerah Pegunungan',
            NULL,
            '385.6 Kereta Api Khusus Daerah Pegunungan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kereta gantung, kereta kabel masuk ke kelas ini."},{"type":"note","text":"Transportasi Perairan Darat dan Feri"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"385.6 Kereta Api Khusus Daerah Pegunungan"}]'::jsonb,
            11,
            'Kereta gantung, kereta kabel masuk ke kelas ini.
Transportasi Perairan Darat dan Feri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.065',
            'Perusahaan Kereta Api',
            NULL,
            '385.065 Perusahaan Kereta Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":10,"raw_title":"385.065 Perusahaan Kereta Api"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.1',
            'Aspek Ekonomi Transportasi Perairan Darat',
            NULL,
            '386.1 Aspek Ekonomi Transportasi Perairan Darat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Aspek ekonomi transportasi perairan darat dan angkutan feri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"386.1 Aspek Ekonomi Transportasi Perairan Darat"}]'::jsonb,
            11,
            'Aspek ekonomi transportasi perairan darat dan angkutan feri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.3',
            'Transportasi Sungai',
            NULL,
            '386.3 Transportasi Sungai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan sungai, pengangkutan melalui sungai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"386.3 Transportasi Sungai"}]'::jsonb,
            12,
            'Angkutan sungai, pengangkutan melalui sungai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.4',
            'Transportasi Kanal',
            NULL,
            '386.4 Transportasi Kanal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan terusan, pengangkutan melalui terusan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"386.4 Transportasi Kanal"}]'::jsonb,
            12,
            'Angkutan terusan, pengangkutan melalui terusan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.5',
            'Transportasi Danau',
            NULL,
            '386.5 Transportasi Danau',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan danau, pengangkutan melalui danau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"386.5 Transportasi Danau"}]'::jsonb,
            12,
            'Angkutan danau, pengangkutan melalui danau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.6',
            'Transportasi Feri',
            NULL,
            '386.6 Transportasi Feri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan feri, pengangkutan menggunakan feri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"386.6 Transportasi Feri"}]'::jsonb,
            12,
            'Angkutan feri, pengangkutan menggunakan feri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.065',
            'Perusahaan Transportasi Perairan Darat dan Transportasi Feri',
            NULL,
            '386.065 Perusahaan Transportasi Perairan Darat dan Transportasi Feri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":11,"raw_title":"386.065 Perusahaan Transportasi Perairan Darat dan Transportasi Feri"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.1',
            'Pelabuhan',
            NULL,
            '387.1 Pelabuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan pelabuhan, pelabuhan dagang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.1 Pelabuhan"}]'::jsonb,
            13,
            'Layanan pelabuhan, pelabuhan dagang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.2',
            'Transportasi Kapal, Angkutan Kapal',
            NULL,
            '387.2 Transportasi Kapal, Angkutan Kapal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.2 Transportasi Kapal, Angkutan Kapal"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.5',
            'Transportasi Lautan, Transportasi Samudra',
            NULL,
            '387.5 Transportasi Lautan, Transportasi Samudra',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan laut, layanan transportasi lautan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.5 Transportasi Lautan, Transportasi Samudra"}]'::jsonb,
            13,
            'Angkutan laut, layanan transportasi lautan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.7',
            'Transportasi Udara',
            NULL,
            '387.7 Transportasi Udara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan angkutan udara, penerbangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.7 Transportasi Udara"}]'::jsonb,
            13,
            'Layanan angkutan udara, penerbangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.8',
            'Transportasi Luar Angkasa',
            NULL,
            '387.8 Transportasi Luar Angkasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan angkutan luar angkasa masuk ke kelas ini."},{"type":"note","text":"Transportasi Darat, Angkutan Darat"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"387.8 Transportasi Luar Angkasa"}]'::jsonb,
            14,
            'Layanan angkutan luar angkasa masuk ke kelas ini.
Transportasi Darat, Angkutan Darat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.1',
            'Jalan Raya, Transportasi Jalan Raya',
            NULL,
            '388.1 Jalan Raya, Transportasi Jalan Raya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan transportasi jalan raya, karya interdisipliner tentang jalan raya masuk ke kelas ini."},{"type":"note","text":"Begitu juga jenis jalan, jalan besar, jalan bebas hambatan, jalan berbayar, jalan tol, jalur khusus sepeda, trotoar, jalur khusus pejalan"},{"type":"note","text":"kaki."},{"type":"exclusion_note","text":"Jangan digunakan untuk lalu lintas pejalan kaki; kelaskan di 388.41."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.1 Jalan Raya, Transportasi Jalan Raya"}]'::jsonb,
            15,
            'Layanan transportasi jalan raya, karya interdisipliner tentang jalan raya masuk ke kelas ini.
Begitu juga jenis jalan, jalan besar, jalan bebas hambatan, jalan berbayar, jalan tol, jalur khusus sepeda, trotoar, jalur khusus pejalan
kaki.
Jangan digunakan untuk lalu lintas pejalan kaki; kelaskan di 388.41.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.3',
            'Transportasi Kendaraan Bermotor, Angkutan Kendaraan Bermotor',
            NULL,
            '388.3 Transportasi Kendaraan Bermotor, Angkutan Kendaraan Bermotor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Rute kendaraan, jalur lalu lintas, rambu-rambu lalu lintas, lampu lalu lintas, batas kecepatan, informasi berkendara, volume lalu lintas,"},{"type":"note","text":"kemacetan lalu lintas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.3 Transportasi Kendaraan Bermotor, Angkutan Kendaraan Bermotor"}]'::jsonb,
            15,
            'Rute kendaraan, jalur lalu lintas, rambu-rambu lalu lintas, lampu lalu lintas, batas kecepatan, informasi berkendara, volume lalu lintas,
kemacetan lalu lintas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.04',
            'Kendaraan Bermotor',
            NULL,
            '388.04 Kendaraan Bermotor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang kendaraan bermotor masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk transportasi kendaraan bermotor; kelaskan di 388.3."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"388.04 Kendaraan Bermotor"}]'::jsonb,
            14,
            'Karya komprehensif tentang kendaraan bermotor masuk ke kelas ini.
Jangan digunakan untuk transportasi kendaraan bermotor; kelaskan di 388.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.4',
            'Transportasi Lokal, Angkutan Lokal',
            NULL,
            '388.4 Transportasi Lokal, Angkutan Lokal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Transpostasi massal, angkutan massal, transportasi perkotaan, transportasi pedesaan, angkutan kota, angkutan desa, angkutan"},{"type":"note","text":"taxi/taksi, angkutan busway masuk ke kelas ini."},{"type":"note","text":"Begitu juga ojek, ojek online/ojol."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"388.4 Transportasi Lokal, Angkutan Lokal"}]'::jsonb,
            16,
            'Transpostasi massal, angkutan massal, transportasi perkotaan, transportasi pedesaan, angkutan kota, angkutan desa, angkutan
taxi/taksi, angkutan busway masuk ke kelas ini.
Begitu juga ojek, ojek online/ojol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.5',
            'Transportasi Perpipaan',
            NULL,
            '388.5 Transportasi Perpipaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Angkutan pipa masuk ke kelas ini."},{"type":"note","text":"Metrologi dan Standarisasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"388.5 Transportasi Perpipaan"}]'::jsonb,
            16,
            'Angkutan pipa masuk ke kelas ini.
Metrologi dan Standarisasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.065',
            'Perusahaan Transportasi Darat',
            NULL,
            '388.065 Perusahaan Transportasi Darat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.065 Perusahaan Transportasi Darat"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '389.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '389.1',
            'Metrologi',
            NULL,
            '389.1 Metrologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '389' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Sistem-sistem ukuran, sistem metrik masuk ke kelas ini."},{"type":"note","text":"Begitu juga neraca pengukuran."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"389.1 Metrologi"}]'::jsonb,
            16,
            'Sistem-sistem ukuran, sistem metrik masuk ke kelas ini.
Begitu juga neraca pengukuran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '389.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '389.6',
            'Standarisasi',
            NULL,
            '389.6 Standarisasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '389' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang standarisasi, standarisasi kuantitas dan ukuran, standarisasi kualitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":17,"raw_title":"389.6 Standarisasi"}]'::jsonb,
            17,
            'Karya interdisipliner tentang standarisasi, standarisasi kuantitas dan ukuran, standarisasi kualitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.11',
            'Pusat Pertokoan',
            NULL,
            '381.11 Pusat Pertokoan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang pertokoan dan mal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.11 Pusat Pertokoan"}]'::jsonb,
            3,
            'Karya komprehensif tentang pertokoan dan mal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.13',
            'Bisnis Franchise, Bisnis Waralaba',
            NULL,
            '381.13 Bisnis Franchise, Bisnis Waralaba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang bisnis franchise dan bisnis waralaba masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.13 Bisnis Franchise, Bisnis Waralaba"}]'::jsonb,
            3,
            'Karya komprehensif tentang bisnis franchise dan bisnis waralaba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.15',
            'Factory Outlet',
            NULL,
            '381.15 Factory Outlet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang factory outlet masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.15 Factory Outlet"}]'::jsonb,
            3,
            'Karya komprehensif tentang factory outlet masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.18',
            'Perdagangan di Jalanan',
            NULL,
            '381.18 Perdagangan di Jalanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Pedagang kaki lima masuk ke kelas ini."},{"type":"note","text":"Begitu juga pedagang asongan, bazar."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.18 Perdagangan di Jalanan"}]'::jsonb,
            3,
            'Pedagang kaki lima masuk ke kelas ini.
Begitu juga pedagang asongan, bazar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.19',
            'Pedagangan Barang Bekas',
            NULL,
            '381.19 Pedagangan Barang Bekas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Pedagang barang loakan, pasar loak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.19 Pedagangan Barang Bekas"}]'::jsonb,
            3,
            'Pedagang barang loakan, pasar loak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.33',
            'Pendidikan Konsumen',
            NULL,
            '381.33 Pendidikan Konsumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang evaluasi produk dan jasa masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang evaluasi dan panduan pembelian barang."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"381.33 Pendidikan Konsumen"}]'::jsonb,
            4,
            'Karya komprehensif tentang evaluasi produk dan jasa masuk ke kelas ini.
Begitu juga karya interdisipliner tentang evaluasi dan panduan pembelian barang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.34',
            'Perlindungan Konsumen',
            NULL,
            '381.34 Perlindungan Konsumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Lembaga perlindungan konsumen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":4,"raw_title":"381.34 Perlindungan Konsumen"}]'::jsonb,
            4,
            'Lembaga perlindungan konsumen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.141',
            'Department Store',
            NULL,
            '381.141 Department Store',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang department store masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.141 Department Store"}]'::jsonb,
            3,
            'Karya komprehensif tentang department store masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '381.142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '381.142',
            'Belanja Jarak Jauh, E-Commerce, Perdagangan Online, Perdagangan Digital, Ekonomi Digital, Pemasaran Jarak Jauh',
            NULL,
            '381.142 Belanja Jarak Jauh, E-Commerce, Perdagangan Online, Perdagangan Digital, Ekonomi Digital, Pemasaran Jarak Jauh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '381.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya komprehensif tentang belanja jarak jauh, karya komprehensif tentang e-commerce, karya komprehensif tentang electronic"},{"type":"note","text":"commerce, karya komprehensif tentang bisnis online, toko online, dan bisnis digital, karya komprehensif tentang telemarketing masuk"},{"type":"note","text":"ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":3,"raw_title":"381.142 Belanja Jarak Jauh, E-Commerce, Perdagangan Online, Perdagangan Digital, Ekonomi Digital, Pemasaran Jarak Jauh"}]'::jsonb,
            3,
            'Karya komprehensif tentang belanja jarak jauh, karya komprehensif tentang e-commerce, karya komprehensif tentang electronic
commerce, karya komprehensif tentang bisnis online, toko online, dan bisnis digital, karya komprehensif tentang telemarketing masuk
ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.53',
            'Embargo Perdagangan, Embargo Ekonomi',
            NULL,
            '382.53 Embargo Perdagangan, Embargo Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.53 Embargo Perdagangan, Embargo Ekonomi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.54',
            'Lisensi Impor, Perizinan Impor',
            NULL,
            '382.54 Lisensi Impor, Perizinan Impor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.54 Lisensi Impor, Perizinan Impor"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.63',
            'Kebijakan Ekspor',
            NULL,
            '382.63 Kebijakan Ekspor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Subsidi ekspor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.63 Kebijakan Ekspor"}]'::jsonb,
            5,
            'Subsidi ekspor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.64',
            'Pengawasan Ekspor, Pembatasan Ekspor',
            NULL,
            '382.64 Pengawasan Ekspor, Pembatasan Ekspor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Larangan ekspor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":5,"raw_title":"382.64 Pengawasan Ekspor, Pembatasan Ekspor"}]'::jsonb,
            5,
            'Larangan ekspor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.71',
            'Perdagangan Bebas',
            NULL,
            '382.71 Perdagangan Bebas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Pasar bebas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.71 Perdagangan Bebas"}]'::jsonb,
            6,
            'Pasar bebas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.91',
            'Kerjasama Perdagangan Multilateral',
            NULL,
            '382.91 Kerjasama Perdagangan Multilateral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kerjasama dagang multilateral masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.91 Kerjasama Perdagangan Multilateral"}]'::jsonb,
            6,
            'Kerjasama dagang multilateral masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.92',
            'Organisasi Perdagangan Dunia',
            NULL,
            '382.92 Organisasi Perdagangan Dunia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Persetujuan Umum tentang Tarif dan Perdagangan/GATT masuk ke kelas ini."},{"type":"note","text":"Begitu juga Organisasi Negara-negara Pengekspor Minyak/OPEC."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.92 Organisasi Perdagangan Dunia"}]'::jsonb,
            6,
            'Persetujuan Umum tentang Tarif dan Perdagangan/GATT masuk ke kelas ini.
Begitu juga Organisasi Negara-negara Pengekspor Minyak/OPEC.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.915'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.915',
            'Asosiasi Pasar Bebas Asia',
            NULL,
            '382.915 Asosiasi Pasar Bebas Asia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.915 Asosiasi Pasar Bebas Asia"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.9142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.9142',
            'Perdagangan Uni Eropa',
            NULL,
            '382.9142 Perdagangan Uni Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.9142 Perdagangan Uni Eropa"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.9143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.9143',
            'Asosiasi Pasar Bebas Eropa',
            NULL,
            '382.9143 Asosiasi Pasar Bebas Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":6,"raw_title":"382.9143 Asosiasi Pasar Bebas Eropa"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '382.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '382.9598',
            'Persetujuan Perdagangan di Indonesia',
            NULL,
            '382.9598 Persetujuan Perdagangan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '382.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Perjanjian perdagangan di Indonesia, perjanjian dagang di Indonesia masuk ke kelas ini."},{"type":"note","text":"Komunikasi Pos"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":7,"raw_title":"382.9598 Persetujuan Perdagangan di Indonesia"}]'::jsonb,
            7,
            'Perjanjian perdagangan di Indonesia, perjanjian dagang di Indonesia masuk ke kelas ini.
Komunikasi Pos'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.42',
            'Kantor Pos',
            NULL,
            '383.42 Kantor Pos',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"383.42 Kantor Pos"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.49',
            'Sejarah, Geografis, Biografi Tokoh Komunikasi Pos di Lokasi Tertentu',
            NULL,
            '383.49 Sejarah, Geografis, Biografi Tokoh Komunikasi Pos di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Tambahkan pada nomor dasar 389.49 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah komunikasi pos di Eropa 383.494, komunikasi pos di Belgia 383.494931."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"383.49 Sejarah, Geografis, Biografi Tokoh Komunikasi Pos di Lokasi Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 389.49 notasi 1 - 9 dari Tabel 2 .
Contoh: sejarah komunikasi pos di Eropa 383.494, komunikasi pos di Belgia 383.494931.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '383.49598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '383.49598',
            'Komunikasi Pos di Indonesia',
            NULL,
            '383.49598 Komunikasi Pos di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '383.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Sejarah komunikasi pos di Indonesia, biografi tokoh komunikasi pos di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan kantor pos di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 383.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: layanan kantor pos di Manokwari 383.495988323."},{"type":"note","text":"Komunikasi Telekomunikasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"383.49598 Komunikasi Pos di Indonesia"}]'::jsonb,
            8,
            'Sejarah komunikasi pos di Indonesia, biografi tokoh komunikasi pos di Indonesia masuk ke kelas ini.
Begitu juga layanan kantor pos di Indonesia.
Tambahkan pada nomor dasar 383.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: layanan kantor pos di Manokwari 383.495988323.
Komunikasi Telekomunikasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.14',
            'Aktivitas dan Layanan Telegrafi',
            NULL,
            '384.14 Aktivitas dan Layanan Telegrafi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Morse dan kode telegrafi lainnya, teletype, telex, transmisi faksimile masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":8,"raw_title":"384.14 Aktivitas dan Layanan Telegrafi"}]'::jsonb,
            8,
            'Morse dan kode telegrafi lainnya, teletype, telex, transmisi faksimile masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.51',
            'Komunikasi Satelit',
            NULL,
            '384.51 Komunikasi Satelit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.51 Komunikasi Satelit"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.52',
            'Radiotelegraf',
            NULL,
            '384.52 Radiotelegraf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.52 Radiotelegraf"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.53',
            'Radiotelefon',
            NULL,
            '384.53 Radiotelefon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Telepon portabel, telepon tanpa kabel masuk ke kelas ini."},{"type":"note","text":"Begitu juga komunikasi radio antarpenduduk."},{"type":"exclusion_note","text":"Jangan digunakan untuk telepon kabel; kelaskan di 384.6."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.53 Radiotelefon"}]'::jsonb,
            9,
            'Telepon portabel, telepon tanpa kabel masuk ke kelas ini.
Begitu juga komunikasi radio antarpenduduk.
Jangan digunakan untuk telepon kabel; kelaskan di 384.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.54',
            'Siaran Radio',
            NULL,
            '384.54 Siaran Radio',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang siaran radio, penyiaran radio masuk ke kelas ini."},{"type":"note","text":"Begitu juga organisasi radio, program acara radio, stasiun radio, radio pemerintah, radio swasta, radio AM, radio FM."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.54 Siaran Radio"}]'::jsonb,
            9,
            'Karya interdisipliner tentang siaran radio, penyiaran radio masuk ke kelas ini.
Begitu juga organisasi radio, program acara radio, stasiun radio, radio pemerintah, radio swasta, radio AM, radio FM.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.55',
            'Siaran Televisi, Siaran TV',
            NULL,
            '384.55 Siaran Televisi, Siaran TV',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang siaran televisi, penyiaran televisi masuk ke kelas ini."},{"type":"note","text":"Begitu juga organisasi televisi, penyiaran umum, tinjauan acara televisi, televisi berbayar, televisi berlangganan, televisi kabel, rating"},{"type":"note","text":"siaran televisi, stasiun televisi, televisi pemerintah, televisi swasta."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.55 Siaran Televisi, Siaran TV"}]'::jsonb,
            9,
            'Karya interdisipliner tentang siaran televisi, penyiaran televisi masuk ke kelas ini.
Begitu juga organisasi televisi, penyiaran umum, tinjauan acara televisi, televisi berbayar, televisi berlangganan, televisi kabel, rating
siaran televisi, stasiun televisi, televisi pemerintah, televisi swasta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.609598',
            'Telefoni, Telepon di Indonesia',
            NULL,
            '384.609598 Telefoni, Telepon di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Aspek ekonomi dari telepon, layanan telepon, fasilitas telepon, operator telepon di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga PT Telkom."},{"type":"note","text":"Tambahkan pada nomor dasar 384.609 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: layanan telkom di Kota Mojokerto 384.6095982852."},{"type":"note","text":"Transportasi Kereta Api"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":10,"raw_title":"384.609598 Telefoni, Telepon di Indonesia"}]'::jsonb,
            10,
            'Aspek ekonomi dari telepon, layanan telepon, fasilitas telepon, operator telepon di Indonesia masuk ke kelas ini.
Begitu juga PT Telkom.
Tambahkan pada nomor dasar 384.609 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: layanan telkom di Kota Mojokerto 384.6095982852.
Transportasi Kereta Api'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.5409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.5409598',
            'Siaran Radio di Indonesia, Penyiaran Radio di Indonesia',
            NULL,
            '384.5409598 Siaran Radio di Indonesia, Penyiaran Radio di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Organisasi radio, program acara radio, stasiun radio di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Radio Republik Indonesia/RRI dan radio-radio swasta di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 384.5409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: siaran radio di Kabupaten Magetan 384.54095982835."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.5409598 Siaran Radio di Indonesia, Penyiaran Radio di Indonesia"}]'::jsonb,
            9,
            'Organisasi radio, program acara radio, stasiun radio di Indonesia masuk ke kelas ini.
Begitu juga Radio Republik Indonesia/RRI dan radio-radio swasta di Indonesia.
Tambahkan pada nomor dasar 384.5409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: siaran radio di Kabupaten Magetan 384.54095982835.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '384.5509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '384.5509598',
            'Siaran Televisi di Indonesia, Siaran TV di Indonesia, Penyiaran Televisi di Indonesia, Penyiaran TV di Indonesia',
            NULL,
            '384.5509598 Siaran Televisi di Indonesia, Siaran TV di Indonesia, Penyiaran Televisi di Indonesia, Penyiaran TV di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '384.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Organisasi televisi, penyiaran umum, tinjauan acara televisi, televisi berbayar, televisi berlangganan, televisi kabel, rating siaran televisi,"},{"type":"note","text":"stasiun televisi di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Televisi Republik Indonesia/TVRI dan televisi-televisi swasta di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 384.5409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: siaran televisi di Palangka Raya 384.55095983441."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":9,"raw_title":"384.5509598 Siaran Televisi di Indonesia, Siaran TV di Indonesia, Penyiaran Televisi di Indonesia, Penyiaran TV di Indonesia"}]'::jsonb,
            9,
            'Organisasi televisi, penyiaran umum, tinjauan acara televisi, televisi berbayar, televisi berlangganan, televisi kabel, rating siaran televisi,
stasiun televisi di Indonesia masuk ke kelas ini.
Begitu juga Televisi Republik Indonesia/TVRI dan televisi-televisi swasta di Indonesia.
Tambahkan pada nomor dasar 384.5409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: siaran televisi di Palangka Raya 384.55095983441.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '385.06509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '385.06509598',
            'Perusahaan Kereta Api di Indonesia',
            NULL,
            '385.06509598 Perusahaan Kereta Api di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '385.065' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"PT Kereta Api Indonesia/PT KAI masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 385.06509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: layanan PT KAI di Kota Semarang 385.065095982652."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":10,"raw_title":"385.06509598 Perusahaan Kereta Api di Indonesia"}]'::jsonb,
            10,
            'PT Kereta Api Indonesia/PT KAI masuk ke kelas ini.
Tambahkan pada nomor dasar 385.06509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: layanan PT KAI di Kota Semarang 385.065095982652.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.309598',
            'Transportasi Sungai di Indonesia',
            NULL,
            '386.309598 Transportasi Sungai di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Transportasi sungai di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 386.309 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: layanan angkutan sungai di Kota Banjarmasin 386.3095983611."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"386.309598 Transportasi Sungai di Indonesia"}]'::jsonb,
            12,
            'Transportasi sungai di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 386.309 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: layanan angkutan sungai di Kota Banjarmasin 386.3095983611.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '386.609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '386.609598',
            'Transportasi Feri di Indonesia',
            NULL,
            '386.609598 Transportasi Feri di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '386.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Transportasi feri di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 386.609 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: layanan angkutan feri di Kota Palembang 386.60959816162."},{"type":"note","text":"Transportasi Air, Laut dan Udara"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":12,"raw_title":"386.609598 Transportasi Feri di Indonesia"}]'::jsonb,
            12,
            'Transportasi feri di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 386.609 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: layanan angkutan feri di Kota Palembang 386.60959816162.
Transportasi Air, Laut dan Udara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.51',
            'Aspek Ekonomi Transportasi Lautan',
            NULL,
            '387.51 Aspek Ekonomi Transportasi Lautan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Aspek ekonomi angkutan laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.51 Aspek Ekonomi Transportasi Lautan"}]'::jsonb,
            13,
            'Aspek ekonomi angkutan laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.52',
            'Rute Transportasi Lautan',
            NULL,
            '387.52 Rute Transportasi Lautan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Rute angkutan laut, rute pelayaran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.52 Rute Transportasi Lautan"}]'::jsonb,
            13,
            'Rute angkutan laut, rute pelayaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.55',
            'Pengapalan',
            NULL,
            '387.55 Pengapalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.55 Pengapalan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.71',
            'Aspek Ekonomi Transportasi Udara',
            NULL,
            '387.71 Aspek Ekonomi Transportasi Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Aspek ekonomi angkutan udara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"387.71 Aspek Ekonomi Transportasi Udara"}]'::jsonb,
            14,
            'Aspek ekonomi angkutan udara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.72',
            'Rute Transportasi Udara',
            NULL,
            '387.72 Rute Transportasi Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Rute angkutan laut, rute penerbangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"387.72 Rute Transportasi Udara"}]'::jsonb,
            14,
            'Rute angkutan laut, rute penerbangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.736'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.736',
            'Bandar Udara, Bandara',
            NULL,
            '387.736 Bandar Udara, Bandara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan maskapai penerbangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"387.736 Bandar Udara, Bandara"}]'::jsonb,
            14,
            'Layanan maskapai penerbangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.5065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.5065',
            'Perusahaan Transportasi Laut dan Samudra',
            NULL,
            '387.5065 Perusahaan Transportasi Laut dan Samudra',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.5065 Perusahaan Transportasi Laut dan Samudra"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.5092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.5092',
            'Pelaut',
            NULL,
            '387.5092 Pelaut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Kapten kapal, kelasi dan awak kapal, nakhoda/juru mudi, markonis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.5092 Pelaut"}]'::jsonb,
            13,
            'Kapten kapal, kelasi dan awak kapal, nakhoda/juru mudi, markonis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.7065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.7065',
            'Perusahaan Transportasi Udara',
            NULL,
            '387.7065 Perusahaan Transportasi Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"387.7065 Perusahaan Transportasi Udara"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.506509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.506509598',
            'Perusahaan Transportasi Laut dan Samudra di Indonesia',
            NULL,
            '387.506509598 Perusahaan Transportasi Laut dan Samudra di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.5065' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"PT Pelayanan Nasional Indonesia/PT Pelni masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":13,"raw_title":"387.506509598 Perusahaan Transportasi Laut dan Samudra di Indonesia"}]'::jsonb,
            13,
            'PT Pelayanan Nasional Indonesia/PT Pelni masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '387.706509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '387.706509598',
            'Perusahaan Transportasi Udara di Indonesia',
            NULL,
            '387.706509598 Perusahaan Transportasi Udara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '387.7065' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Garuda Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":14,"raw_title":"387.706509598 Perusahaan Transportasi Udara di Indonesia"}]'::jsonb,
            14,
            'Garuda Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.13',
            'Terowongan',
            NULL,
            '388.13 Terowongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang terowongan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.13 Terowongan"}]'::jsonb,
            15,
            'Karya interdisipliner tentang terowongan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.32',
            'Layanan dan Aktivitas Transportasi Kendaraan Bermotor',
            NULL,
            '388.32 Layanan dan Aktivitas Transportasi Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan angkutan bus, layanan angkutan truk, layanan angkutan sepeda motor masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan travel, rute dan jurusan bus, layanan persewaan mobil."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.32 Layanan dan Aktivitas Transportasi Kendaraan Bermotor"}]'::jsonb,
            15,
            'Layanan angkutan bus, layanan angkutan truk, layanan angkutan sepeda motor masuk ke kelas ini.
Begitu juga layanan travel, rute dan jurusan bus, layanan persewaan mobil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.33',
            'Terminal',
            NULL,
            '388.33 Terminal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Layanan terminal bus, layanan terminal truk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.33 Terminal"}]'::jsonb,
            15,
            'Layanan terminal bus, layanan terminal truk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.41',
            'Kendaraan dan Lalu Lintas Pejalan Kaki',
            NULL,
            '388.41 Kendaraan dan Lalu Lintas Pejalan Kaki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Pejalan kaki masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk jalur khusus pejalan kaki; kelaskan di 388.1."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"388.41 Kendaraan dan Lalu Lintas Pejalan Kaki"}]'::jsonb,
            16,
            'Pejalan kaki masuk ke kelas ini.
Jangan digunakan untuk jalur khusus pejalan kaki; kelaskan di 388.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.42',
            'Transportasi Lokal Menggunkan Rel, Angkutan Lokal Menggunkan Rel',
            NULL,
            '388.42 Transportasi Lokal Menggunkan Rel, Angkutan Lokal Menggunkan Rel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Monorel masuk ke kelas ini."},{"type":"note","text":"Begitu juga angkutan trem, angkutan subway, angkutan commuter line, angkutan MRT/mass rapid transit, angkutan kereta rel listrik."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"388.42 Transportasi Lokal Menggunkan Rel, Angkutan Lokal Menggunkan Rel"}]'::jsonb,
            16,
            'Monorel masuk ke kelas ini.
Begitu juga angkutan trem, angkutan subway, angkutan commuter line, angkutan MRT/mass rapid transit, angkutan kereta rel listrik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.46',
            'Transportasi Lokal Menggunkan Kereta Ringan, Angkutan Lokal Menggunkan Kereta Ringan',
            NULL,
            '388.46 Transportasi Lokal Menggunkan Kereta Ringan, Angkutan Lokal Menggunkan Kereta Ringan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Troli, kereta kuda, delman, pedati, dokar, cikar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"388.46 Transportasi Lokal Menggunkan Kereta Ringan, Angkutan Lokal Menggunkan Kereta Ringan"}]'::jsonb,
            16,
            'Troli, kereta kuda, delman, pedati, dokar, cikar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.132',
            'Jembatan',
            NULL,
            '388.132 Jembatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang jembatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.132 Jembatan"}]'::jsonb,
            15,
            'Karya interdisipliner tentang jembatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.474'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.474',
            'Fasilitas Parkir',
            NULL,
            '388.474 Fasilitas Parkir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Karya interdisipliner tentang pakir dan perparkiran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":16,"raw_title":"388.474 Fasilitas Parkir"}]'::jsonb,
            16,
            'Karya interdisipliner tentang pakir dan perparkiran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '388.06509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '388.06509598',
            'Perusahaan Transportasi Darat di Indonesia',
            NULL,
            '388.06509598 Perusahaan Transportasi Darat di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '388.065' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perdagangan, Komunikasi, Transportasi"},{"type":"note","text":"Damri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 380-389.pdf","page":15,"raw_title":"388.06509598 Perusahaan Transportasi Darat di Indonesia"}]'::jsonb,
            15,
            'Damri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 380–389 (Perdagangan, Komunikasi & Transportasi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
