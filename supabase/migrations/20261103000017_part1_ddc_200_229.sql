-- ====================================================================
-- Maktabah Elektronik — Bagian 1 (DDC 200-229)
-- Total Entri: 159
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.1',
            'Sistem-sistem dalam Agama, Nilai-nilai dalam Agama, Prinsip Ilmu Pengetahuan dalam Agama',
            NULL,
            '200.1 Sistem-sistem dalam Agama, Nilai-nilai dalam Agama, Prinsip Ilmu Pengetahuan dalam Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Sistem religi, perbandingan agama masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":1,"raw_title":"200.1 Sistem-sistem dalam Agama, Nilai-nilai dalam Agama, Prinsip Ilmu Pengetahuan dalam Agama"}]'::jsonb,
            1,
            'Sistem religi, perbandingan agama masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.1 - 200.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.1 - 200.9',
            'Subdivisi Standar dari Agama',
            NULL,
            '200.1 - 200.9 Subdivisi Standar dari Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":1,"raw_title":"200.1 - 200.9 Subdivisi Standar dari Agama"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.3',
            'Kamus Agama, Ensiklopedia Agama, Konkordans Agama',
            NULL,
            '200.3 Kamus Agama, Ensiklopedia Agama, Konkordans Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus, ensiklopedia, konkordans agama tertentu; kelaskan ke dalam subjek utamanya masing-masing."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":1,"raw_title":"200.3 Kamus Agama, Ensiklopedia Agama, Konkordans Agama"}]'::jsonb,
            1,
            'Jangan digunakan untuk kamus, ensiklopedia, konkordans agama tertentu; kelaskan ke dalam subjek utamanya masing-masing.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.5',
            'Terbitan Berseri Agama, Terbitan Berkala Agama',
            NULL,
            '200.5 Terbitan Berseri Agama, Terbitan Berkala Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Majalah agama, jurnal agama, buletin agama masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk terbitan berseri agama tertentu; kelaskan ke dalam subjek utamanya masing-masing."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":1,"raw_title":"200.5 Terbitan Berseri Agama, Terbitan Berkala Agama"}]'::jsonb,
            1,
            'Majalah agama, jurnal agama, buletin agama masuk ke kelas ini.
Jangan digunakan untuk terbitan berseri agama tertentu; kelaskan ke dalam subjek utamanya masing-masing.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.9',
            'Sejarah Agama, Lokasi Geografis Tertentu Agama',
            NULL,
            '200.9 Sejarah Agama, Lokasi Geografis Tertentu Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: agama di Indonesia 200.9598, sejarah agama di indonesia 200.9598."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"200.9 Sejarah Agama, Lokasi Geografis Tertentu Agama"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: agama di Indonesia 200.9598, sejarah agama di indonesia 200.9598.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.25',
            'Direktori Agama',
            NULL,
            '200.25 Direktori Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk direktori agama tertentu; kelaskan ke dalam subjek utamanya masing-masing."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":1,"raw_title":"200.25 Direktori Agama"}]'::jsonb,
            1,
            'Jangan digunakan untuk direktori agama tertentu; kelaskan ke dalam subjek utamanya masing-masing.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201',
            'Mitologi Keagamaan, Mitologi Agama',
            NULL,
            '201 Mitologi Keagamaan, Mitologi Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk mitos yang berhubungan dengan cerita rakyat; kelaskan di 398.2."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201 Mitologi Keagamaan, Mitologi Agama"}]'::jsonb,
            2,
            'Jangan digunakan untuk mitos yang berhubungan dengan cerita rakyat; kelaskan di 398.2.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '202',
            'Doktrin-doktrin Agama',
            NULL,
            '202 Doktrin-doktrin Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"202 Doktrin-doktrin Agama"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203',
            'Praktik Keagamaan Lainnya',
            NULL,
            '203 Praktik Keagamaan Lainnya',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203 Praktik Keagamaan Lainnya"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '204',
            'Pengalaman Religius',
            NULL,
            '204 Pengalaman Religius',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Spiritualitas masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"204 Pengalaman Religius"}]'::jsonb,
            3,
            'Spiritualitas masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '205',
            'Etika Keagamaan, Etika Agama',
            NULL,
            '205 Etika Keagamaan, Etika Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"205 Etika Keagamaan, Etika Agama"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '206.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '206.1',
            'Pemimpin Agama',
            NULL,
            '206.1 Pemimpin Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Messiah, shaman masuk ke kelas ini."},{"type":"note","text":"Begitu juga penemu agama, pendiri agama."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"206.1 Pemimpin Agama"}]'::jsonb,
            4,
            'Messiah, shaman masuk ke kelas ini.
Begitu juga penemu agama, pendiri agama.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '206.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '206.5',
            'Organisasi Agama',
            NULL,
            '206.5 Organisasi Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Asosiasi keagamaan, kongres keagamaan, institusi keagamaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"206.5 Organisasi Agama"}]'::jsonb,
            4,
            'Asosiasi keagamaan, kongres keagamaan, institusi keagamaan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '207.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '207.2',
            'Misi Keagamaan',
            NULL,
            '207.2 Misi Keagamaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk misionaris Kristen; kelaskan di 266.0092."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"207.2 Misi Keagamaan"}]'::jsonb,
            4,
            'Jangan digunakan untuk misionaris Kristen; kelaskan di 266.0092.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '207.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '207.5',
            'Pendidikan Keagamaan, Pendidikan Agama',
            NULL,
            '207.5 Pendidikan Keagamaan, Pendidikan Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan agama tertentu; kelaskan ke dalam subjek utamanya masing-masing."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"207.5 Pendidikan Keagamaan, Pendidikan Agama"}]'::jsonb,
            4,
            'Jangan digunakan untuk pendidikan agama tertentu; kelaskan ke dalam subjek utamanya masing-masing.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '208'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '208',
            'Sumber-sumber Umum Agama',
            NULL,
            '208 Sumber-sumber Umum Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk Bible; kelaskan di 220."},{"type":"exclusion_note","text":"Jangan digunakan untuk Tripitaka; kelaskan di 294.38."},{"type":"exclusion_note","text":"Jangan digunakan untuk Weda; kelaskan di 294.59."},{"type":"exclusion_note","text":"Jangan digunakan untuk Taurat; kelaskan di 296.112."},{"type":"exclusion_note","text":"Jangan digunakan untuk Al-Qur''an; kelaskan di 297.122 atau 2X1."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":5,"raw_title":"208 Sumber-sumber Umum Agama"}]'::jsonb,
            5,
            'Jangan digunakan untuk Bible; kelaskan di 220.
Jangan digunakan untuk Tripitaka; kelaskan di 294.38.
Jangan digunakan untuk Weda; kelaskan di 294.59.
Jangan digunakan untuk Taurat; kelaskan di 296.112.
Jangan digunakan untuk Al-Qur''an; kelaskan di 297.122 atau 2X1.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '209',
            'Sekte-sekte Keagamaan',
            NULL,
            '209 Sekte-sekte Keagamaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":5,"raw_title":"209 Sekte-sekte Keagamaan"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '210'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '210',
            'Filsafat dan Teori Agama',
            NULL,
            '210 Filsafat dan Teori Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"210 Filsafat dan Teori Agama"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220',
            'Alkitab, Injil',
            NULL,
            '220 Alkitab, Injil',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220 Alkitab, Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.19',
            'Psikologi Agama',
            NULL,
            '200.19 Psikologi Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk psikologi agama tertentu; kelaskan ke dalam subjek utamanya masing-masing."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":1,"raw_title":"200.19 Psikologi Agama"}]'::jsonb,
            1,
            'Jangan digunakan untuk psikologi agama tertentu; kelaskan ke dalam subjek utamanya masing-masing.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '200.92',
            'Tokoh Agama, Pendeta',
            NULL,
            '200.92 Tokoh Agama, Pendeta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Aspek Tertentu dari Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"200.92 Tokoh Agama, Pendeta"}]'::jsonb,
            2,
            'Aspek Tertentu dari Agama',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.3',
            'Pondasi Mitologi, Dasar-dasar Mitologi',
            NULL,
            '201.3 Pondasi Mitologi, Dasar-dasar Mitologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201.3 Pondasi Mitologi, Dasar-dasar Mitologi"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.4',
            'Kelas Umum Agama',
            NULL,
            '201.4 Kelas Umum Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Monoteistik, nonteistik, panteistik, politeistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201.4 Kelas Umum Agama"}]'::jsonb,
            2,
            'Monoteistik, nonteistik, panteistik, politeistik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.5',
            'Hubungan Antaragama',
            NULL,
            '201.5 Hubungan Antaragama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Hubungan agama dengan yang tidak beragama masuk ke kelas ini."},{"type":"note","text":"Begitu juga toleransi antaragama, kerukunan antaragama."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201.5 Hubungan Antaragama"}]'::jsonb,
            2,
            'Hubungan agama dengan yang tidak beragama masuk ke kelas ini.
Begitu juga toleransi antaragama, kerukunan antaragama.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.6',
            'Hubungan Agama dengan Disiplin Ilmu Lainnya',
            NULL,
            '201.6 Hubungan Agama dengan Disiplin Ilmu Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Hubungan agama dengan ilmu komputer, hubungan agama dengan filsafat, hubungan agama dengan ilmu alam, hubungan agama"},{"type":"note","text":"dengan seni dan lain-lain masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk teori filsafat agama; kelaskan di 210.1."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201.6 Hubungan Agama dengan Disiplin Ilmu Lainnya"}]'::jsonb,
            2,
            'Hubungan agama dengan ilmu komputer, hubungan agama dengan filsafat, hubungan agama dengan ilmu alam, hubungan agama
dengan seni dan lain-lain masuk ke kelas ini.
Jangan digunakan untuk teori filsafat agama; kelaskan di 210.1.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.7',
            'Sikap Agama terhadap Isu-isu Sosial',
            NULL,
            '201.7 Sikap Agama terhadap Isu-isu Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Sikap agama terhadap masalah politik, kebudayaan dan agama, agama dan kebudayaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga teologi sosial."},{"type":"exclusion_note","text":"Jangan digunakan untuk teologi sosial dalam Kristen; kelaskan di 261."},{"type":"exclusion_note","text":"Jangan digunakan untuk teologi sosial dalam Islam; kelaskan di 297.27, 297.03, atau 2X0.3."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"201.7 Sikap Agama terhadap Isu-isu Sosial"}]'::jsonb,
            3,
            'Sikap agama terhadap masalah politik, kebudayaan dan agama, agama dan kebudayaan masuk ke kelas ini.
Begitu juga teologi sosial.
Jangan digunakan untuk teologi sosial dalam Kristen; kelaskan di 261.
Jangan digunakan untuk teologi sosial dalam Islam; kelaskan di 297.27, 297.03, atau 2X0.3.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '202.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '202.11',
            'Dewa dan Dewi',
            NULL,
            '202.11 Dewa dan Dewi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '202' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"202.11 Dewa dan Dewi"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203.4',
            'Pengorbanan',
            NULL,
            '203.4 Pengorbanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '203' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203.4 Pengorbanan"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203.5',
            'Tempat Suci',
            NULL,
            '203.5 Tempat Suci',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '203' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Kuil, candi, kelenteng, pagoda masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203.5 Tempat Suci"}]'::jsonb,
            3,
            'Kuil, candi, kelenteng, pagoda masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203.6',
            'Waktu Suci, Hari Suci',
            NULL,
            '203.6 Waktu Suci, Hari Suci',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '203' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203.6 Waktu Suci, Hari Suci"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203.7',
            'Jampi-jampi, Mantra',
            NULL,
            '203.7 Jampi-jampi, Mantra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '203' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203.7 Jampi-jampi, Mantra"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203.8',
            'Ritual dan Perayaan Keagamaan',
            NULL,
            '203.8 Ritual dan Perayaan Keagamaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '203' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203.8 Ritual dan Perayaan Keagamaan"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '204.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '204.2',
            'Pencerahan Spiritual',
            NULL,
            '204.2 Pencerahan Spiritual',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '204' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"204.2 Pencerahan Spiritual"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '204.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '204.3',
            'Pemujaan',
            NULL,
            '204.3 Pemujaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '204' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"},{"type":"note","text":"Karya komprehensif tentang pemujaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"204.3 Pemujaan"}]'::jsonb,
            4,
            'Karya komprehensif tentang pemujaan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '204.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '204.4',
            'Kehidupan Religius',
            NULL,
            '204.4 Kehidupan Religius',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '204' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"204.4 Kehidupan Religius"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '206.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '206.57',
            'Biarawan, Biarawati, Monastikisme',
            NULL,
            '206.57 Biarawan, Biarawati, Monastikisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '206.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"206.57 Biarawan, Biarawati, Monastikisme"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '210.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '210.1',
            'Teori Filsafat Agama, FIlsafat Keagamaan, Teologi Alam',
            NULL,
            '210.1 Teori Filsafat Agama, FIlsafat Keagamaan, Teologi Alam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Agama alam masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk hubungan agama dengan filsafat; kelaskan di 201.6."},{"type":"note","text":"Konsep tentang Tuhan"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"210.1 Teori Filsafat Agama, FIlsafat Keagamaan, Teologi Alam"}]'::jsonb,
            1,
            'Agama alam masuk ke kelas ini.
Jangan digunakan untuk hubungan agama dengan filsafat; kelaskan di 201.6.
Konsep tentang Tuhan',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211',
            'Konsep tentang Tuhan',
            NULL,
            '211 Konsep tentang Tuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Antropomorfisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"211 Konsep tentang Tuhan"}]'::jsonb,
            1,
            'Antropomorfisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '212',
            'Hakekat Tuhan',
            NULL,
            '212 Hakekat Tuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Eksistensi, bukti-bukti keberadaan Tuhan, sifat-sifat Tuhan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"212 Hakekat Tuhan"}]'::jsonb,
            2,
            'Eksistensi, bukti-bukti keberadaan Tuhan, sifat-sifat Tuhan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '213',
            'Ciptaan Tuhan',
            NULL,
            '213 Ciptaan Tuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Penciptaan kehidupan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"213 Ciptaan Tuhan"}]'::jsonb,
            2,
            'Penciptaan kehidupan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '214'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '214',
            'Teodisi, Teodesi',
            NULL,
            '214 Teodisi, Teodesi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Keadilan dan kebaikan Tuhan."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"214 Teodisi, Teodesi"}]'::jsonb,
            2,
            'Keadilan dan kebaikan Tuhan.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '215'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '215',
            'Sains, Ilmu Pengetahuan, dan Agama',
            NULL,
            '215 Sains, Ilmu Pengetahuan, dan Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Teknologi dan agama masuk ke kelas ini."},{"type":"note","text":"Begitu juga saintologi, agama sains."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"215 Sains, Ilmu Pengetahuan, dan Agama"}]'::jsonb,
            2,
            'Teknologi dan agama masuk ke kelas ini.
Begitu juga saintologi, agama sains.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '216'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '216',
            'Tidak digunakan',
            NULL,
            '216 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"216 Tidak digunakan"}]'::jsonb,
            2,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '217'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '217',
            'Tidak digunakan',
            NULL,
            '217 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":3,"raw_title":"217 Tidak digunakan"}]'::jsonb,
            3,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '218'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '218',
            'Umat Manusia',
            NULL,
            '218 Umat Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Kekekalan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":3,"raw_title":"218 Umat Manusia"}]'::jsonb,
            3,
            'Kekekalan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '219'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '219',
            'Tidak digunakan',
            NULL,
            '219 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '210' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":3,"raw_title":"219 Tidak digunakan"}]'::jsonb,
            3,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.01',
            'Teori dan Filsafat Alkitab, Teori dan Filsafat Injil',
            NULL,
            '220.01 Teori dan Filsafat Alkitab, Teori dan Filsafat Injil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.01 Teori dan Filsafat Alkitab, Teori dan Filsafat Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.1',
            'Asal Mula dan Keaslian Alkitab',
            NULL,
            '220.1 Asal Mula dan Keaslian Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.1 Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.01 - 220.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.01 - 220.08',
            'Subdivisi Standar dari Alkitab',
            NULL,
            '220.01 - 220.08 Subdivisi Standar dari Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.01 - 220.08 Subdivisi Standar dari Alkitab"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.02',
            'Bunga Rampai Alkitab, Bunga Rampai Injil',
            NULL,
            '220.02 Bunga Rampai Alkitab, Bunga Rampai Injil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.02 Bunga Rampai Alkitab, Bunga Rampai Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.3',
            'Ensiklopedia Alkitab, Kamus Alkitab',
            NULL,
            '220.3 Ensiklopedia Alkitab, Kamus Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Ensiklopedia Injil, kamus Injil masuk ke kelas ini."},{"type":"note","text":"Teks Asli, Versi dan Terjemahan Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.3 Ensiklopedia Alkitab, Kamus Alkitab"}]'::jsonb,
            2,
            'Ensiklopedia Injil, kamus Injil masuk ke kelas ini.
Teks Asli, Versi dan Terjemahan Alkitab',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.04',
            'Topik-topik Khusus tentang Alkitab, Topik-topik Khusus tentang Injil',
            NULL,
            '220.04 Topik-topik Khusus tentang Alkitab, Topik-topik Khusus tentang Injil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.04 Topik-topik Khusus tentang Alkitab, Topik-topik Khusus tentang Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.4',
            'Teks Asli, Versi dan Terjemahan Paling Awal',
            NULL,
            '220.4 Teks Asli, Versi dan Terjemahan Paling Awal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Konkordans Alkitab, konkordans Injil masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.4 Teks Asli, Versi dan Terjemahan Paling Awal"}]'::jsonb,
            2,
            'Konkordans Alkitab, konkordans Injil masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.05',
            'Terbitan Berseri Alkitab, Terbitan Berkala Alkitab',
            NULL,
            '220.05 Terbitan Berseri Alkitab, Terbitan Berkala Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"},{"type":"note","text":"Majalah Alkitab, jurnal Alkitab, buletin Alkitab, majalah Injil, jurnal Injil, buletin Injil masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.05 Terbitan Berseri Alkitab, Terbitan Berkala Alkitab"}]'::jsonb,
            1,
            'Majalah Alkitab, jurnal Alkitab, buletin Alkitab, majalah Injil, jurnal Injil, buletin Injil masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.5',
            'Versi dan Terjemahan Modern Alkitab',
            NULL,
            '220.5 Versi dan Terjemahan Modern Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.5 Versi dan Terjemahan Modern Alkitab"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.6',
            'Interpretasi Alkitab, Kritik Alkitab, Eksegesis',
            NULL,
            '220.6 Interpretasi Alkitab, Kritik Alkitab, Eksegesis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Interpretasi Injil, kritik Injil masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.6 Interpretasi Alkitab, Kritik Alkitab, Eksegesis"}]'::jsonb,
            3,
            'Interpretasi Injil, kritik Injil masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.07',
            'Pendidikan Alkitab, Pendidikan Injil',
            NULL,
            '220.07 Pendidikan Alkitab, Pendidikan Injil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.07 Pendidikan Alkitab, Pendidikan Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.7',
            'Komentar Alkitab, Penafsiran Alkitab, Tafsir Alkitab',
            NULL,
            '220.7 Komentar Alkitab, Penafsiran Alkitab, Tafsir Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Komentar Injil, penafsiran Injil, tafsir Injil masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.7 Komentar Alkitab, Penafsiran Alkitab, Tafsir Alkitab"}]'::jsonb,
            3,
            'Komentar Injil, penafsiran Injil, tafsir Injil masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.8',
            'Subjek Nonreligi dalam Alkitab',
            NULL,
            '220.8 Subjek Nonreligi dalam Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"220.8 Subjek Nonreligi dalam Alkitab"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.9',
            'Sejarah Alkitab, Lokasi Geografis Tertentu Alkitab',
            NULL,
            '220.9 Sejarah Alkitab, Lokasi Geografis Tertentu Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Sejarah Injil, lokasi geografis tertentu Injil masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: Alkitab di Indonesia 220.09598, sejarah Injil di indonesia 220.09598."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"220.9 Sejarah Alkitab, Lokasi Geografis Tertentu Alkitab"}]'::jsonb,
            4,
            'Sejarah Injil, lokasi geografis tertentu Injil masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: Alkitab di Indonesia 220.09598, sejarah Injil di indonesia 220.09598.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.53 - 220.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.53 - 220.59',
            'Versi Terjemahan Modern Alkitab dalam Bahasa Lain',
            NULL,
            '220.53 - 220.59 Versi Terjemahan Modern Alkitab dalam Bahasa Lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Tambahkan pada nomor dasar 220.5 notasi 3 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: terjemahan modern Alkitab berbahasa Jerman 220.531."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.53 - 220.59 Versi Terjemahan Modern Alkitab dalam Bahasa Lain"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 220.5 notasi 3 - 9 dari Tabel 6 .
Contoh: terjemahan modern Alkitab berbahasa Jerman 220.531.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.8001 - 220.8999'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.8001 - 220.8999',
            'Subjek Tertentu Nonreligi dalam Alkitab',
            NULL,
            '220.8001 - 220.8999 Subjek Tertentu Nonreligi dalam Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Tambahkan pada nomor dasar 220.8 notasi 001 - 999."},{"type":"example","text":"Contoh: ilmu pengetahuan alam dalam Alkitab 220.85, kedokteran dalam Alkitab 220.861, dan lain-lain."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"220.8001 - 220.8999 Subjek Tertentu Nonreligi dalam Alkitab"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 220.8 notasi 001 - 999.
Contoh: ilmu pengetahuan alam dalam Alkitab 220.85, kedokteran dalam Alkitab 220.861, dan lain-lain.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '221',
            'Perjanjian Lama',
            NULL,
            '221 Perjanjian Lama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Tanakh dalam agama Yahudi; kelaskan di 296.11."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"221 Perjanjian Lama"}]'::jsonb,
            4,
            'Jangan digunakan untuk Tanakh dalam agama Yahudi; kelaskan di 296.11.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222',
            'Kitab Sejarah Perjanjian Lama',
            NULL,
            '222 Kitab Sejarah Perjanjian Lama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"222 Kitab Sejarah Perjanjian Lama"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '223',
            'Kitab Pujian Perjanjian Lama',
            NULL,
            '223 Kitab Pujian Perjanjian Lama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Ketuvim, Hagiographa, Sastra Kebijaksanaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"223 Kitab Pujian Perjanjian Lama"}]'::jsonb,
            6,
            'Ketuvim, Hagiographa, Sastra Kebijaksanaan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224',
            'Kitab Nabi-Nabi Perjanjian Lama, Kitab Nubuat Perjanjian Lama',
            NULL,
            '224 Kitab Nabi-Nabi Perjanjian Lama, Kitab Nubuat Perjanjian Lama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Nabi Besar, Nevi''im masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk Nevi''im dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"224 Kitab Nabi-Nabi Perjanjian Lama, Kitab Nubuat Perjanjian Lama"}]'::jsonb,
            7,
            'Nabi Besar, Nevi''im masuk ke kelas ini.
Jangan digunakan untuk Nevi''im dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '225',
            'Perjanjian Baru',
            NULL,
            '225 Perjanjian Baru',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"225 Perjanjian Baru"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226',
            'Gospel dan Kisah Para Rasul',
            NULL,
            '226 Gospel dan Kisah Para Rasul',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Injil sinoptik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"226 Gospel dan Kisah Para Rasul"}]'::jsonb,
            8,
            'Injil sinoptik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227',
            'Surat-Surat Rasul',
            NULL,
            '227 Surat-Surat Rasul',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"227 Surat-Surat Rasul"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '228'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '228',
            'Wahyu, Firman, Apokalipse dalam Agama Kristen',
            NULL,
            '228 Wahyu, Firman, Apokalipse dalam Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"228 Wahyu, Firman, Apokalipse dalam Agama Kristen"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229',
            'Kitab-kitab Aprokrif, Kitab-kitab Apokripa',
            NULL,
            '229 Kitab-kitab Aprokrif, Kitab-kitab Apokripa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Apokiripa: karya yang diterima sebagai deuterokanonika pada beberapa Injil."},{"type":"note","text":"Pseudopigrafa: karya dari masa intertestamental dikaitkan dengan Alkitab namun tidak diterima sebagai kanonik."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"229 Kitab-kitab Aprokrif, Kitab-kitab Apokripa"}]'::jsonb,
            10,
            'Apokiripa: karya yang diterima sebagai deuterokanonika pada beberapa Injil.
Pseudopigrafa: karya dari masa intertestamental dikaitkan dengan Alkitab namun tidak diterima sebagai kanonik.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.42',
            'Agama Prasejarah',
            NULL,
            '201.42 Agama Prasejarah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201.42 Agama Prasejarah"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '201.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '201.44',
            'Shamanisme',
            NULL,
            '201.44 Shamanisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '201.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":2,"raw_title":"201.44 Shamanisme"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '203.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '203.42',
            'Pengorbanan Manusia',
            NULL,
            '203.42 Pengorbanan Manusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '203.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":3,"raw_title":"203.42 Pengorbanan Manusia"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '204.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '204.35',
            'Meditasi',
            NULL,
            '204.35 Meditasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '204.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"204.35 Meditasi"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '204.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '204.36',
            'Yoga',
            NULL,
            '204.36 Yoga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '204.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Mitologi Keagamaan, Teologi Sosial"}]'::jsonb,
            '[{"pdf_file":"Kelas 200-209.pdf","pdf_page":4,"raw_title":"204.36 Yoga"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.2',
            'Panteisme',
            NULL,
            '211.2 Panteisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"211.2 Panteisme"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.3',
            'Theisme, Aliran Ketuhanan',
            NULL,
            '211.3 Theisme, Aliran Ketuhanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"211.3 Theisme, Aliran Ketuhanan"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.4',
            'Rasionalisme, Pemikiran Bebas',
            NULL,
            '211.4 Rasionalisme, Pemikiran Bebas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"211.4 Rasionalisme, Pemikiran Bebas"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.5',
            'Deisme',
            NULL,
            '211.5 Deisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"211.5 Deisme"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.6',
            'Humanisme dan Sekularisme, Humanis dan Sekuler',
            NULL,
            '211.6 Humanisme dan Sekularisme, Humanis dan Sekuler',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"211.6 Humanisme dan Sekularisme, Humanis dan Sekuler"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.7',
            'Agnostisisme dan Skeptisisme, Agnostik, Skeptis',
            NULL,
            '211.7 Agnostisisme dan Skeptisisme, Agnostik, Skeptis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Kafir/kekafiran masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"211.7 Agnostisisme dan Skeptisisme, Agnostik, Skeptis"}]'::jsonb,
            2,
            'Kafir/kekafiran masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.8',
            'Ateisme, Ateis',
            NULL,
            '211.8 Ateisme, Ateis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"exclusion_note","text":"Jangan digunakan untuk ideologi komunis; kelaskan di 320.532."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":2,"raw_title":"211.8 Ateisme, Ateis"}]'::jsonb,
            2,
            'Jangan digunakan untuk ideologi komunis; kelaskan di 320.532.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.12',
            'Alkitab Kanonik',
            NULL,
            '220.12 Alkitab Kanonik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.12 Alkitab Kanonik"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.025',
            'Direktori Alkitab, Direktori Injil',
            NULL,
            '220.025 Direktori Alkitab, Direktori Injil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.025 Direktori Alkitab, Direktori Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.42',
            'Teks Asli Alkitab Berbahasa Aramaic',
            NULL,
            '220.42 Teks Asli Alkitab Berbahasa Aramaic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.42 Teks Asli Alkitab Berbahasa Aramaic"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.43',
            'Teks Asli Alkitab Berbahasa Syria',
            NULL,
            '220.43 Teks Asli Alkitab Berbahasa Syria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.43 Teks Asli Alkitab Berbahasa Syria"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.44',
            'Teks Asli Alkitab Berbahasa Hebrew',
            NULL,
            '220.44 Teks Asli Alkitab Berbahasa Hebrew',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.44 Teks Asli Alkitab Berbahasa Hebrew"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.45',
            'Teks Asli Alkitab Berbahasa Samaritan',
            NULL,
            '220.45 Teks Asli Alkitab Berbahasa Samaritan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.45 Teks Asli Alkitab Berbahasa Samaritan"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.046',
            'Bagian Apokaliptik Alkitab, Bagian Apokaliptik Injil',
            NULL,
            '220.046 Bagian Apokaliptik Alkitab, Bagian Apokaliptik Injil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":1,"raw_title":"220.046 Bagian Apokaliptik Alkitab, Bagian Apokaliptik Injil"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.46',
            'Teks Asli Alkitab dalam Bahasa Semit Lainnya',
            NULL,
            '220.46 Teks Asli Alkitab dalam Bahasa Semit Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Teks asli Alkitab berbahasa Arab, teks asli Alkitab berbahasa Ge''ez masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.46 Teks Asli Alkitab dalam Bahasa Semit Lainnya"}]'::jsonb,
            2,
            'Teks asli Alkitab berbahasa Arab, teks asli Alkitab berbahasa Ge''ez masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.47',
            'Teks Asli Alkitab Berbahasa Latin',
            NULL,
            '220.47 Teks Asli Alkitab Berbahasa Latin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.47 Teks Asli Alkitab Berbahasa Latin"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.48',
            'Teks Asli Alkitab Berbahasa Yunani',
            NULL,
            '220.48 Teks Asli Alkitab Berbahasa Yunani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":2,"raw_title":"220.48 Teks Asli Alkitab Berbahasa Yunani"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.49',
            'Teks Asli Alkitab dalam Bahasa Lainnya',
            NULL,
            '220.49 Teks Asli Alkitab dalam Bahasa Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Teks asli Alkitab berbahasa Armenia, teks asli Alkitab berbahasa Koptik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.49 Teks Asli Alkitab dalam Bahasa Lainnya"}]'::jsonb,
            3,
            'Teks asli Alkitab berbahasa Armenia, teks asli Alkitab berbahasa Koptik masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.51',
            'Alkitab Poliglot',
            NULL,
            '220.51 Alkitab Poliglot',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Alkitab dalam banyak bahasa, Injil dalam banyak bahasa masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.51 Alkitab Poliglot"}]'::jsonb,
            3,
            'Alkitab dalam banyak bahasa, Injil dalam banyak bahasa masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.52',
            'Versi Terjemahan Modern Alkitab Berbahasa Inggris',
            NULL,
            '220.52 Versi Terjemahan Modern Alkitab Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.52 Versi Terjemahan Modern Alkitab Berbahasa Inggris"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.92',
            'Kumpulan Biografi Ahli Agama Kristen, Kumpulan Biografi Ahli Alkitab',
            NULL,
            '220.92 Kumpulan Biografi Ahli Agama Kristen, Kumpulan Biografi Ahli Alkitab',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"220.92 Kumpulan Biografi Ahli Agama Kristen, Kumpulan Biografi Ahli Alkitab"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.9505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.9505',
            'Buku Cerita Alkitab',
            NULL,
            '220.9505 Buku Cerita Alkitab',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Alkitab untuk anak masuk ke kelas ini."},{"type":"note","text":"Begitu juga Alkitab dengan cerita bergambar."},{"type":"note","text":"Perjanjian Lama"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"220.9505 Buku Cerita Alkitab"}]'::jsonb,
            4,
            'Alkitab untuk anak masuk ke kelas ini.
Begitu juga Alkitab dengan cerita bergambar.
Perjanjian Lama',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.599221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.599221',
            'Versi Terjemahan Modern Alkitab dalam Bahasa Indonesia',
            NULL,
            '220.599221 Versi Terjemahan Modern Alkitab dalam Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Nomor opsional: 220.51 terjemahan modern Alkitab dalam bahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 220.599221 untuk terjemahan modern Alkitab dalam bahasa Indonesia."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.599221 Versi Terjemahan Modern Alkitab dalam Bahasa Indonesia"}]'::jsonb,
            3,
            'Nomor opsional: 220.51 terjemahan modern Alkitab dalam bahasa Indonesia.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 220.599221 untuk terjemahan modern Alkitab dalam bahasa Indonesia.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '221.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '221.044',
            'Megillot, Lima Naskah',
            NULL,
            '221.044 Megillot, Lima Naskah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Megillot dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":4,"raw_title":"221.044 Megillot, Lima Naskah"}]'::jsonb,
            4,
            'Jangan digunakan untuk Megillot dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.1',
            'Pentateuch, Taurat',
            NULL,
            '222.1 Pentateuch, Taurat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Taurat dalam agama Yahudi; kelaskan di 296.112."},{"type":"note","text":"Hexateuch masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.1 Pentateuch, Taurat"}]'::jsonb,
            5,
            'Jangan digunakan untuk Taurat dalam agama Yahudi; kelaskan di 296.112.
Hexateuch masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.2',
            'Kitab Joshua, Kitab Josue',
            NULL,
            '222.2 Kitab Joshua, Kitab Josue',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Joshua dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.2 Kitab Joshua, Kitab Josue"}]'::jsonb,
            5,
            'Jangan digunakan untuk Joshua dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.4',
            'Kitab Samuel',
            NULL,
            '222.4 Kitab Samuel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Samuel 1, Samuel 2 masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk Samuel dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.4 Kitab Samuel"}]'::jsonb,
            6,
            'Samuel 1, Samuel 2 masuk ke kelas ini.
Jangan digunakan untuk Samuel dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.5',
            'Kitab Raja-raja',
            NULL,
            '222.5 Kitab Raja-raja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Raja-raja dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.5 Kitab Raja-raja"}]'::jsonb,
            6,
            'Jangan digunakan untuk Raja-raja dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.6',
            'Kitab Ulangan',
            NULL,
            '222.6 Kitab Ulangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Tawarikh dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.6 Kitab Ulangan"}]'::jsonb,
            6,
            'Jangan digunakan untuk Tawarikh dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.7',
            'Kitab Ezra, Kitab Esdras 1',
            NULL,
            '222.7 Kitab Ezra, Kitab Esdras 1',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Ezra dalam agama Yahudi; kelaskan di 296.116."},{"type":"exclusion_note","text":"Jangan digunakan untuk Esdras 1 dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.7 Kitab Ezra, Kitab Esdras 1"}]'::jsonb,
            6,
            'Jangan digunakan untuk Ezra dalam agama Yahudi; kelaskan di 296.116.
Jangan digunakan untuk Esdras 1 dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.8',
            'Kitab Nehemiah, Kitab Nehemias, Kitab Esdras 2',
            NULL,
            '222.8 Kitab Nehemiah, Kitab Nehemias, Kitab Esdras 2',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Nehemiah dalam agama Yahudi; kelaskan di 296.116."},{"type":"exclusion_note","text":"Jangan digunakan untuk Esdras 2 dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.8 Kitab Nehemiah, Kitab Nehemias, Kitab Esdras 2"}]'::jsonb,
            6,
            'Jangan digunakan untuk Nehemiah dalam agama Yahudi; kelaskan di 296.116.
Jangan digunakan untuk Esdras 2 dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.9',
            'Kitab Esther',
            NULL,
            '222.9 Kitab Esther',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Esther dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.9 Kitab Esther"}]'::jsonb,
            6,
            'Jangan digunakan untuk Esther dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.32',
            'Kitab Hakim',
            NULL,
            '222.32 Kitab Hakim',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Hakim dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.32 Kitab Hakim"}]'::jsonb,
            5,
            'Jangan digunakan untuk Hakim dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.35',
            'Kitab Ruth',
            NULL,
            '222.35 Kitab Ruth',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Ruth dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"222.35 Kitab Ruth"}]'::jsonb,
            6,
            'Jangan digunakan untuk Ruth dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '223.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '223.1',
            'Kitab Ayub',
            NULL,
            '223.1 Kitab Ayub',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":6,"raw_title":"223.1 Kitab Ayub"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '223.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '223.2',
            'Kitab Mazmur',
            NULL,
            '223.2 Kitab Mazmur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Mazmur dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"223.2 Kitab Mazmur"}]'::jsonb,
            7,
            'Jangan digunakan untuk Mazmur dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '223.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '223.7',
            'Kitab Amsal',
            NULL,
            '223.7 Kitab Amsal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Amsal dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"223.7 Kitab Amsal"}]'::jsonb,
            7,
            'Jangan digunakan untuk Amsal dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '223.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '223.8',
            'Kitab Eklesiat, Kitab Qohelet',
            NULL,
            '223.8 Kitab Eklesiat, Kitab Qohelet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Pengkhotbah dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"223.8 Kitab Eklesiat, Kitab Qohelet"}]'::jsonb,
            7,
            'Jangan digunakan untuk Pengkhotbah dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '223.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '223.9',
            'Kidung Salomo, Kidung Agung',
            NULL,
            '223.9 Kidung Salomo, Kidung Agung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Kidung Agung dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"223.9 Kidung Salomo, Kidung Agung"}]'::jsonb,
            7,
            'Jangan digunakan untuk Kidung Agung dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.1',
            'Kitab Yesaya',
            NULL,
            '224.1 Kitab Yesaya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Yesaya dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"224.1 Kitab Yesaya"}]'::jsonb,
            7,
            'Jangan digunakan untuk Yesaya dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.2',
            'Kitab Yeremia',
            NULL,
            '224.2 Kitab Yeremia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Yeremia dalam agama Yahudi; kelaskan di 296.113."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"224.2 Kitab Yeremia"}]'::jsonb,
            7,
            'Jangan digunakan untuk Yeremia dalam agama Yahudi; kelaskan di 296.113.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.3',
            'Kitab Ratapan',
            NULL,
            '224.3 Kitab Ratapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Ratapan dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"224.3 Kitab Ratapan"}]'::jsonb,
            7,
            'Jangan digunakan untuk Ratapan dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.4',
            'Kitab Ezekiel, Kitab Ezechiel',
            NULL,
            '224.4 Kitab Ezekiel, Kitab Ezechiel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":7,"raw_title":"224.4 Kitab Ezekiel, Kitab Ezechiel"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.5',
            'Kitab Daniel',
            NULL,
            '224.5 Kitab Daniel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Daniel dalam agama Yahudi; kelaskan di 296.116."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"224.5 Kitab Daniel"}]'::jsonb,
            8,
            'Jangan digunakan untuk Daniel dalam agama Yahudi; kelaskan di 296.116.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.6',
            'Kitab Hosea, Kitab Osee',
            NULL,
            '224.6 Kitab Hosea, Kitab Osee',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Hosea dalam agama Yahudi; kelaskan di 296.114."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"224.6 Kitab Hosea, Kitab Osee"}]'::jsonb,
            8,
            'Jangan digunakan untuk Hosea dalam agama Yahudi; kelaskan di 296.114.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.7',
            'Kitab Yoel',
            NULL,
            '224.7 Kitab Yoel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Yoel dalam agama Yahudi; kelaskan di 296.114."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"224.7 Kitab Yoel"}]'::jsonb,
            8,
            'Jangan digunakan untuk Yoel dalam agama Yahudi; kelaskan di 296.114.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.8',
            'Kitab Amos',
            NULL,
            '224.8 Kitab Amos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Amos dalam agama Yahudi; kelaskan di 296.114."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"224.8 Kitab Amos"}]'::jsonb,
            8,
            'Jangan digunakan untuk Amos dalam agama Yahudi; kelaskan di 296.114.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '224.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '224.9',
            'Kitab Nabi-nabi Kecil',
            NULL,
            '224.9 Kitab Nabi-nabi Kecil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Obadiah/Abdias, Jonah/Jonas, Micah/Micheas/Mikha, Habakkuk/Habacuc, Haggai/Aggeus, Nahum, Zephaniah/Sophonias,"},{"type":"note","text":"Zechariah/Zacharias/Zakhariah, Malachi/Malachias/Mailaki masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk Obadiah, Yunus, Mikha, dalam agama Yahudi; kelaskan di 296.114."},{"type":"exclusion_note","text":"Jangan digunakan untuk Nahum, Habakuk dalam agama Yahudi; kelaskan di 296.114."},{"type":"exclusion_note","text":"Jangan digunakan untuk Hagai, Zefanya dalam agama Yahudi; kelaskan di 296.115."},{"type":"exclusion_note","text":"Jangan digunakan untuk Zakharia, Maleakhi dalam agama Yahudi; kelaskan di 296.115."},{"type":"note","text":"Perjanjian Baru"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":8,"raw_title":"224.9 Kitab Nabi-nabi Kecil"}]'::jsonb,
            8,
            'Obadiah/Abdias, Jonah/Jonas, Micah/Micheas/Mikha, Habakkuk/Habacuc, Haggai/Aggeus, Nahum, Zephaniah/Sophonias,
Zechariah/Zacharias/Zakhariah, Malachi/Malachias/Mailaki masuk ke kelas ini.
Jangan digunakan untuk Obadiah, Yunus, Mikha, dalam agama Yahudi; kelaskan di 296.114.
Jangan digunakan untuk Nahum, Habakuk dalam agama Yahudi; kelaskan di 296.114.
Jangan digunakan untuk Hagai, Zefanya dalam agama Yahudi; kelaskan di 296.115.
Jangan digunakan untuk Zakharia, Maleakhi dalam agama Yahudi; kelaskan di 296.115.
Perjanjian Baru',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.2',
            'Injil Matius',
            NULL,
            '226.2 Injil Matius',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.2 Injil Matius"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.3',
            'Injil Markus',
            NULL,
            '226.3 Injil Markus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.3 Injil Markus"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.4',
            'Injil Lukas',
            NULL,
            '226.4 Injil Lukas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.4 Injil Lukas"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.5',
            'Injil Yohannes, Injil Yahya',
            NULL,
            '226.5 Injil Yohannes, Injil Yahya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.5 Injil Yohannes, Injil Yahya"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.6',
            'Kisah Para Rasul',
            NULL,
            '226.6 Kisah Para Rasul',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.6 Kisah Para Rasul"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.7',
            'Mukjizat, Keajaiban',
            NULL,
            '226.7 Mukjizat, Keajaiban',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.7 Mukjizat, Keajaiban"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.8',
            'Amsal, Perumpamaan',
            NULL,
            '226.8 Amsal, Perumpamaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.8 Amsal, Perumpamaan"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '226.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '226.9',
            'Khotbah di Bukit',
            NULL,
            '226.9 Khotbah di Bukit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Beatitudes, Doa Bapa Kami masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"226.9 Khotbah di Bukit"}]'::jsonb,
            9,
            'Beatitudes, Doa Bapa Kami masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.1',
            'Surat Paulus kepada Jemaat di Roma',
            NULL,
            '227.1 Surat Paulus kepada Jemaat di Roma',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"227.1 Surat Paulus kepada Jemaat di Roma"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.2',
            'Korintus 1',
            NULL,
            '227.2 Korintus 1',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Karya komprehensif tentang Surat Korintus masuk ke kelas ini."},{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"227.2 Korintus 1"}]'::jsonb,
            9,
            'Karya komprehensif tentang Surat Korintus masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.4',
            'Galatia',
            NULL,
            '227.4 Galatia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":9,"raw_title":"227.4 Galatia"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.5',
            'Epesus, Efesus',
            NULL,
            '227.5 Epesus, Efesus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"227.5 Epesus, Efesus"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.6',
            'Filipi, Filipus',
            NULL,
            '227.6 Filipi, Filipus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"227.6 Filipi, Filipus"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.7',
            'Kolose',
            NULL,
            '227.7 Kolose',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"227.7 Kolose"}]'::jsonb,
            10,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.8',
            'Surat-Surat Paulus Lainnya',
            NULL,
            '227.8 Surat-Surat Paulus Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Tesalonika, Timotius, Titus, Filemon, Ibrani masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"227.8 Surat-Surat Paulus Lainnya"}]'::jsonb,
            10,
            'Tesalonika, Timotius, Titus, Filemon, Ibrani masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '227.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '227.9',
            'Surat-surat Rasul Katolik',
            NULL,
            '227.9 Surat-surat Rasul Katolik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '227' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"note","text":"Yakobus, Petrus, Yohanes, Yudas masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"227.9 Surat-surat Rasul Katolik"}]'::jsonb,
            10,
            'Yakobus, Petrus, Yohanes, Yudas masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.1',
            'Esdras 3 dan 4',
            NULL,
            '229.1 Esdras 3 dan 4',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Esdras 3 dan 4 dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"229.1 Esdras 3 dan 4"}]'::jsonb,
            10,
            'Jangan digunakan untuk Esdras 3 dan 4 dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.2',
            'Tobias, Judith, Deuterokanonika Bagian dari Esther',
            NULL,
            '229.2 Tobias, Judith, Deuterokanonika Bagian dari Esther',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Tobit, Yudit, Tambahan Ester dalam Agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"229.2 Tobias, Judith, Deuterokanonika Bagian dari Esther"}]'::jsonb,
            10,
            'Jangan digunakan untuk Tobit, Yudit, Tambahan Ester dalam Agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.3',
            'Kebijaksanaan Salomo',
            NULL,
            '229.3 Kebijaksanaan Salomo',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Kebijaksanaan Salomo dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":10,"raw_title":"229.3 Kebijaksanaan Salomo"}]'::jsonb,
            10,
            'Jangan digunakan untuk Kebijaksanaan Salomo dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.4',
            'Ecclesiasticus, Sirach',
            NULL,
            '229.4 Ecclesiasticus, Sirach',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Sirakh dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":11,"raw_title":"229.4 Ecclesiasticus, Sirach"}]'::jsonb,
            11,
            'Jangan digunakan untuk Sirakh dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.5',
            'Baruch dan Surat Yeremia',
            NULL,
            '229.5 Baruch dan Surat Yeremia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Barukh dan Surat Yeremia dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":11,"raw_title":"229.5 Baruch dan Surat Yeremia"}]'::jsonb,
            11,
            'Jangan digunakan untuk Barukh dan Surat Yeremia dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.6',
            'Kidung Tiga Kanak-kanak, Susanna, Bel dan Naga, Doa Manasseh',
            NULL,
            '229.6 Kidung Tiga Kanak-kanak, Susanna, Bel dan Naga, Doa Manasseh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Kidung Tiga Anak dalam agama Yahudi; kelaskan di 296.118."},{"type":"exclusion_note","text":"Jangan digunakan untuk Susanna, Bel dan Naga dalam agama Yahudi; kelaskan di 296.118."},{"type":"exclusion_note","text":"Jangan digunakan untuk Doa Manasye dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":11,"raw_title":"229.6 Kidung Tiga Kanak-kanak, Susanna, Bel dan Naga, Doa Manasseh"}]'::jsonb,
            11,
            'Jangan digunakan untuk Kidung Tiga Anak dalam agama Yahudi; kelaskan di 296.118.
Jangan digunakan untuk Susanna, Bel dan Naga dalam agama Yahudi; kelaskan di 296.118.
Jangan digunakan untuk Doa Manasye dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.7',
            'Makabi',
            NULL,
            '229.7 Makabi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Makabe dalam agama Yahudi; kelaskan di 296.118."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":11,"raw_title":"229.7 Makabi"}]'::jsonb,
            11,
            'Jangan digunakan untuk Makabe dalam agama Yahudi; kelaskan di 296.118.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.8',
            'Pseudo Injil',
            NULL,
            '229.8 Pseudo Injil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":11,"raw_title":"229.8 Pseudo Injil"}]'::jsonb,
            11,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '229.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '229.9',
            'Pseudofigrafa',
            NULL,
            '229.9 Pseudofigrafa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '229' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":11,"raw_title":"229.9 Pseudofigrafa"}]'::jsonb,
            11,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.32',
            'Politheisme',
            NULL,
            '211.32 Politheisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"211.32 Politheisme"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.33',
            'Dualisme',
            NULL,
            '211.33 Dualisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"},{"type":"note","text":"Pluralisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"211.33 Dualisme"}]'::jsonb,
            1,
            'Pluralisme masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '211.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '211.34',
            'Monotheisme',
            NULL,
            '211.34 Monotheisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '211.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat dan Teori Agama"}]'::jsonb,
            '[{"pdf_file":"Kelas 210-219.pdf","pdf_page":1,"raw_title":"211.34 Monotheisme"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '220.529'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '220.529',
            'Versi Terjemahan Modern Alkitab Berbahasa Anglo-Saxon',
            NULL,
            '220.529 Versi Terjemahan Modern Alkitab Berbahasa Anglo-Saxon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '220.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":3,"raw_title":"220.529 Versi Terjemahan Modern Alkitab Berbahasa Anglo-Saxon"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.11',
            'Kitab Kejadian',
            NULL,
            '222.11 Kitab Kejadian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Genesis dalam agama Yahudi; kelaskan di 296.1121."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.11 Kitab Kejadian"}]'::jsonb,
            5,
            'Jangan digunakan untuk Genesis dalam agama Yahudi; kelaskan di 296.1121.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.12',
            'Kitab Keluaran',
            NULL,
            '222.12 Kitab Keluaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Exodus dalam agama Yahudi; kelaskan di 296.1122."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.12 Kitab Keluaran"}]'::jsonb,
            5,
            'Jangan digunakan untuk Exodus dalam agama Yahudi; kelaskan di 296.1122.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.13',
            'Kitab Leviticus',
            NULL,
            '222.13 Kitab Leviticus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Leviticus dalam agama Yahudi; kelaskan di 296.1123."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.13 Kitab Leviticus"}]'::jsonb,
            5,
            'Jangan digunakan untuk Leviticus dalam agama Yahudi; kelaskan di 296.1123.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.14',
            'Kitab Bilangan',
            NULL,
            '222.14 Kitab Bilangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Numbers dalam agama Yahudi; kelaskan di 296.1124."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.14 Kitab Bilangan"}]'::jsonb,
            5,
            'Jangan digunakan untuk Numbers dalam agama Yahudi; kelaskan di 296.1124.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.15',
            'Kitab Deuteronika, Kitab Deuteronomi',
            NULL,
            '222.15 Kitab Deuteronika, Kitab Deuteronomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Deuteronomy dalam agama Yahudi; kelaskan di 296.1125."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.15 Kitab Deuteronika, Kitab Deuteronomi"}]'::jsonb,
            5,
            'Jangan digunakan untuk Deuteronomy dalam agama Yahudi; kelaskan di 296.1125.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '222.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '222.16',
            'Sepuluh Perintah Tuhan, Sepuluh Perintah Allah',
            NULL,
            '222.16 Sepuluh Perintah Tuhan, Sepuluh Perintah Allah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '222.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Asal Mula dan Keaslian Alkitab"},{"type":"exclusion_note","text":"Jangan digunakan untuk Sepuluh Perintah dalam agama Yahudi; kelaskan di 296.1126."}]'::jsonb,
            '[{"pdf_file":"Kelas 220-229.pdf","pdf_page":5,"raw_title":"222.16 Sepuluh Perintah Tuhan, Sepuluh Perintah Allah"}]'::jsonb,
            5,
            'Jangan digunakan untuk Sepuluh Perintah dalam agama Yahudi; kelaskan di 296.1126.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'Bagian 1 (DDC 200-229) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
