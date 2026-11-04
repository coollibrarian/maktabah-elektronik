-- ====================================================================
-- Maktabah Elektronik — DDC 325–329 (Migrasi Internasional & Hubungan Internasional) (Bagian 03 dari 16)
-- Total Entri: 40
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '325',
            'Migrasi Internasional',
            NULL,
            '325 Migrasi Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"325 Migrasi Internasional"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '326'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '326',
            'Perbudakan',
            NULL,
            '326 Perbudakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"326 Perbudakan"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327',
            'Hubungan Internasional',
            NULL,
            '327 Hubungan Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"327 Hubungan Internasional"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328',
            'Proses Legislatif, Badan Legislatif, Parlemen',
            NULL,
            '328 Proses Legislatif, Badan Legislatif, Parlemen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"328 Proses Legislatif, Badan Legislatif, Parlemen"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '329'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '329',
            'Tidak digunakan',
            NULL,
            '329 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":22,"raw_title":"329 Tidak digunakan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '325.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '325.1',
            'Imigrasi',
            NULL,
            '325.1 Imigrasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"325.1 Imigrasi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '325.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '325.2',
            'Emigrasi',
            NULL,
            '325.2 Emigrasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"325.2 Emigrasi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '325.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '325.3',
            'Kolonisasi, Kolonialisme',
            NULL,
            '325.3 Kolonisasi, Kolonialisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Politik kolonisasi, politik kolonial masuk ke kelas ini."},{"type":"note","text":"Begitu juga dekolonisasi."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"325.3 Kolonisasi, Kolonialisme"}]'::jsonb,
            17,
            'Politik kolonisasi, politik kolonial masuk ke kelas ini.
Begitu juga dekolonisasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '325.33 - 325.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '325.33 - 325.39',
            'Kolonisasi yang Dilakukan Negara Tertentu',
            NULL,
            '325.33 - 325.39 Kolonisasi yang Dilakukan Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 325.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kolonisasi yang dilakukan Britania Raya 325.341."},{"type":"note","text":"Tambahkan \"09\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: kolonisasi yang dilakukan Britania Raya di Afrika Barat 325.3410966."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"325.33 - 325.39 Kolonisasi yang Dilakukan Negara Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 325.3 notasi 3 - 9 dari Tabel 2 .
Contoh: kolonisasi yang dilakukan Britania Raya 325.341.
Tambahkan "09" apabila melibatkan dua negara.
Contoh: kolonisasi yang dilakukan Britania Raya di Afrika Barat 325.3410966.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '326.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '326.8',
            'Emansipasi, Gerakan Antiperbudakan',
            NULL,
            '326.8 Emansipasi, Gerakan Antiperbudakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '326' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Emansipasi wanita masuk ke kelas ini."},{"type":"note","text":"Hubungan Internasional"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"326.8 Emansipasi, Gerakan Antiperbudakan"}]'::jsonb,
            18,
            'Emansipasi wanita masuk ke kelas ini.
Hubungan Internasional'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.1',
            'Politik Internasional, Politik Luar Negeri',
            NULL,
            '327.1 Politik Internasional, Politik Luar Negeri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kerjasama internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.1 Politik Internasional, Politik Luar Negeri"}]'::jsonb,
            19,
            'Kerjasama internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.2',
            'Politik Diplomasi',
            NULL,
            '327.2 Politik Diplomasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Protokol diplomasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.2 Politik Diplomasi"}]'::jsonb,
            19,
            'Protokol diplomasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.02 - 327.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.02 - 327.09',
            'Subdivisi Standar dari Hubungan Internasional',
            NULL,
            '327.02 - 327.09 Subdivisi Standar dari Hubungan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"327.02 - 327.09 Subdivisi Standar dari Hubungan Internasional"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.03',
            'Kamus Hubungan Internasional, Ensiklopedia Hubungan Internasional, Konkordans Hubungan Internasional',
            NULL,
            '327.03 Kamus Hubungan Internasional, Ensiklopedia Hubungan Internasional, Konkordans Hubungan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"327.03 Kamus Hubungan Internasional, Ensiklopedia Hubungan Internasional, Konkordans Hubungan Internasional"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.3 - 327.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.3 - 327.9',
            'Politik Luar Negeri di Negara Tertentu',
            NULL,
            '327.3 - 327.9 Politik Luar Negeri di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 327 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: politik luar negeri Brazil 327.81."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: hubungan politik luar negeri Indonesia dan Amerika Serikat 327.598073."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"327.3 - 327.9 Politik Luar Negeri di Negara Tertentu"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 327 notasi 3 - 9 dari Tabel 2 .
Contoh: politik luar negeri Brazil 327.81.
Tambahkan "0" apabila melibatkan dua negara.
Contoh: hubungan politik luar negeri Indonesia dan Amerika Serikat 327.598073.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.05',
            'Terbitan Berseri Hubungan Internasional, Terbitan Berkala Hubungan Internasional',
            NULL,
            '327.05 Terbitan Berseri Hubungan Internasional, Terbitan Berkala Hubungan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Majalah hubungan internasional, jurnal hubungan internasional, buletin hubungan internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"327.05 Terbitan Berseri Hubungan Internasional, Terbitan Berkala Hubungan Internasional"}]'::jsonb,
            18,
            'Majalah hubungan internasional, jurnal hubungan internasional, buletin hubungan internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.09',
            'Sejarah Hubungan Internasional, Lokasi Geografis Tertentu Hubungan Internasional',
            NULL,
            '327.09 Sejarah Hubungan Internasional, Lokasi Geografis Tertentu Hubungan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: hubungan internasional di Indonesia 327.09598, sejarah hubungan internasional di indonesia 327.09598."},{"type":"note","text":"Politik Internasional, Politik Luar Negeri"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"327.09 Sejarah Hubungan Internasional, Lokasi Geografis Tertentu Hubungan Internasional"}]'::jsonb,
            18,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: hubungan internasional di Indonesia 327.09598, sejarah hubungan internasional di indonesia 327.09598.
Politik Internasional, Politik Luar Negeri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.123 - 327.129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.123 - 327.129',
            'Spionase dan Subversi oleh dan di Negara Tertentu',
            NULL,
            '327.123 - 327.129 Spionase dan Subversi oleh dan di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 327.12 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kegiatan spionase oleh Prancis 327.1244."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: spionase Prancis di negara berkembang 327.124401724."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.123 - 327.129 Spionase dan Subversi oleh dan di Negara Tertentu"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 327.12 notasi 3 - 9 dari Tabel 2 .
Contoh: kegiatan spionase oleh Prancis 327.1244.
Tambahkan "0" apabila melibatkan dua negara.
Contoh: spionase Prancis di negara berkembang 327.124401724.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.598',
            'Politik Luar Negeri Indonesia',
            NULL,
            '327.598 Politik Luar Negeri Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Politik luar negeri bebas aktif masuk ke kelas ini."},{"type":"note","text":"Proses Legislatif"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"327.598 Politik Luar Negeri Indonesia"}]'::jsonb,
            20,
            'Politik luar negeri bebas aktif masuk ke kelas ini.
Proses Legislatif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.01',
            'Filsafat dan Teori Legislatif',
            NULL,
            '328.01 Filsafat dan Teori Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"328.01 Filsafat dan Teori Legislatif"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.1',
            'Aturan dan Prosedur Badan Legislatif',
            NULL,
            '328.1 Aturan dan Prosedur Badan Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.1 Aturan dan Prosedur Badan Legislatif"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.01 - 327.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.01 - 327.06',
            'Subdivisi Standar dari Legislatif',
            NULL,
            '328.01 - 327.06 Subdivisi Standar dari Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"328.01 - 327.06 Subdivisi Standar dari Legislatif"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.2',
            'Inisiatif dan Referendum',
            NULL,
            '328.2 Inisiatif dan Referendum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.2 Inisiatif dan Referendum"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.03',
            'Kamus Legislatif, Ensiklopedia Legislatif, Konkordans Legislatif',
            NULL,
            '328.03 Kamus Legislatif, Ensiklopedia Legislatif, Konkordans Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"328.03 Kamus Legislatif, Ensiklopedia Legislatif, Konkordans Legislatif"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.3',
            'Topik Tertentu tentang Badan Legislatif',
            NULL,
            '328.3 Topik Tertentu tentang Badan Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.3 Topik Tertentu tentang Badan Legislatif"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.4 - 328.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.4 - 328.9',
            'Legislatif di Lokasi Tertentu',
            NULL,
            '328.4 - 328.9 Legislatif di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 328 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: parlemen di Kanada 328.71."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.4 - 328.9 Legislatif di Lokasi Tertentu"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 328 notasi 4 - 9 dari Tabel 2 .
Contoh: parlemen di Kanada 328.71.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.05',
            'Terbitan Berseri Legislatif, Terbitan Berkala Legislatif',
            NULL,
            '328.05 Terbitan Berseri Legislatif, Terbitan Berkala Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Majalah legislatif, jurnal legislatif, buletin legislatif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"328.05 Terbitan Berseri Legislatif, Terbitan Berkala Legislatif"}]'::jsonb,
            20,
            'Majalah legislatif, jurnal legislatif, buletin legislatif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.06',
            'Organisasi dan Manajemen Legislatif',
            NULL,
            '328.06 Organisasi dan Manajemen Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Aturan dan Prosedur Badan Legislatif"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":20,"raw_title":"328.06 Organisasi dan Manajemen Legislatif"}]'::jsonb,
            20,
            'Aturan dan Prosedur Badan Legislatif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.598',
            'Legislatif di Indonesia',
            NULL,
            '328.598 Legislatif di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Sejarah legislatif di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Majelis Permusyawaratan Rakyat/MPR, Dewan Perwakilan Rakyat/DPR."},{"type":"note","text":"Begitu juga Dewan Perwakilan Rakyat Daerah/DPRD, Dewan Perwakilan Daerah/DPD."},{"type":"note","text":"Tambahkan pada nomor dasar 328 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: DPRD Kabupaten Bogor 328.5982411, DPRD Nusa Tenggara Barat 328.59865."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.598 Legislatif di Indonesia"}]'::jsonb,
            21,
            'Sejarah legislatif di Indonesia masuk ke kelas ini.
Begitu juga Majelis Permusyawaratan Rakyat/MPR, Dewan Perwakilan Rakyat/DPR.
Begitu juga Dewan Perwakilan Rakyat Daerah/DPRD, Dewan Perwakilan Daerah/DPD.
Tambahkan pada nomor dasar 328 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: DPRD Kabupaten Bogor 328.5982411, DPRD Nusa Tenggara Barat 328.59865.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '325.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '325.32',
            'Imperialisme',
            NULL,
            '325.32 Imperialisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '325.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":18,"raw_title":"325.32 Imperialisme"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.12',
            'Spionase dan Subversi, Kegiatan Subversif',
            NULL,
            '327.12 Spionase dan Subversi, Kegiatan Subversif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Karya interdisipliner tentang spionase masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.12 Spionase dan Subversi, Kegiatan Subversif"}]'::jsonb,
            19,
            'Karya interdisipliner tentang spionase masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.16',
            'Konflik Internasional, Konfrontasi',
            NULL,
            '327.16 Konflik Internasional, Konfrontasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah perang secara spesifik; kelaskan di 940 - 999."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.16 Konflik Internasional, Konfrontasi"}]'::jsonb,
            19,
            'Jangan digunakan untuk sejarah perang secara spesifik; kelaskan di 940 - 999.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.17',
            'Internasionalisme, Resolusi Konflik Internasional',
            NULL,
            '327.17 Internasionalisme, Resolusi Konflik Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.17 Internasionalisme, Resolusi Konflik Internasional"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.101',
            'Filsafat dan Teori Hubungan Internasional',
            NULL,
            '327.101 Filsafat dan Teori Hubungan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.101 Filsafat dan Teori Hubungan Internasional"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.111',
            'Bantuan Internasional',
            NULL,
            '327.111 Bantuan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.111 Bantuan Internasional"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '327.2092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '327.2092',
            'Duta, Kedutaan, Diplomat',
            NULL,
            '327.2092 Duta, Kedutaan, Diplomat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '327.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hak imunitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":19,"raw_title":"327.2092 Duta, Kedutaan, Diplomat"}]'::jsonb,
            19,
            'Hak imunitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.33',
            'Anggota Dewan, Keanggotaan Legislatif',
            NULL,
            '328.33 Anggota Dewan, Keanggotaan Legislatif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Anggota senat, senator masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.33 Anggota Dewan, Keanggotaan Legislatif"}]'::jsonb,
            21,
            'Anggota senat, senator masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.34',
            'Hak dan Kewajiban Anggota Legislatif',
            NULL,
            '328.34 Hak dan Kewajiban Anggota Legislatif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hak dengar pendapat, hak imunitas, hak investigasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.34 Hak dan Kewajiban Anggota Legislatif"}]'::jsonb,
            21,
            'Hak dengar pendapat, hak imunitas, hak investigasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.38',
            'Lobi Legislatif, Lobi Politik',
            NULL,
            '328.38 Lobi Legislatif, Lobi Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.38 Lobi Legislatif, Lobi Politik"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '328.365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '328.365',
            'Komite Legislatif',
            NULL,
            '328.365 Komite Legislatif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '328.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Badan komisi legislatif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":21,"raw_title":"328.365 Komite Legislatif"}]'::jsonb,
            21,
            'Badan komisi legislatif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 325–329 (Migrasi Internasional & Hubungan Internasional) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
