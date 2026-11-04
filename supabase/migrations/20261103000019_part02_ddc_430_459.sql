-- ====================================================================
-- Maktabah Elektronik — DDC 430–459 (Bahasa Jerman, Roman, Prancis, Italia) (Bagian 02 dari 04)
-- Total Entri: 122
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430',
            'Bahasa Jerman dan Bahasa-bahasa yang Berkaitan dengan Bahasa Jerman',
            NULL,
            '430 Bahasa Jerman dan Bahasa-bahasa yang Berkaitan dengan Bahasa Jerman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa Jerman, Deutsch masuk ke kelas ini."},{"type":"note","text":"Bahasa-bahasa Jermanik masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Jerman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430 Bahasa Jerman dan Bahasa-bahasa yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Jerman, Deutsch masuk ke kelas ini.
Bahasa-bahasa Jermanik masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Jerman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440',
            'Bahasa Prancis dan Bahasa-bahasa Roman',
            NULL,
            '440 Bahasa Prancis dan Bahasa-bahasa Roman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Karya komprehensif tentang bahasa Prancis dan bahasa-bahasa Roman masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Prancis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440 Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Prancis dan bahasa-bahasa Roman masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Prancis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450',
            'Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika',
            NULL,
            '450 Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa Italia masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Italia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450 Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Italia masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Italia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.1',
            'Filsafat dan Teori dalam Bahasa Jerman',
            NULL,
            '430.1 Filsafat dan Teori dalam Bahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.1 Filsafat dan Teori dalam Bahasa Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.1 - 430.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.1 - 430.9',
            'Subdivisi Standar dari Bahasa Jerman',
            NULL,
            '430.1 - 430.9 Subdivisi Standar dari Bahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.1 - 430.9 Subdivisi Standar dari Bahasa Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.5',
            'Terbitan Berseri Bahasa Jerman, Terbitan Berkala Bahasa Jerman',
            NULL,
            '430.5 Terbitan Berseri Bahasa Jerman, Terbitan Berkala Bahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Majalah bahasa Jerman, jurnal bahasa Jerman, buletin bahasa Jerman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.5 Terbitan Berseri Bahasa Jerman, Terbitan Berkala Bahasa Jerman"}]'::jsonb,
            1,
            'Majalah bahasa Jerman, jurnal bahasa Jerman, buletin bahasa Jerman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.7',
            'Pendidikan Bahasa Jerman, Pelatihan Bahasa Jerman',
            NULL,
            '430.7 Pendidikan Bahasa Jerman, Pelatihan Bahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.7 Pendidikan Bahasa Jerman, Pelatihan Bahasa Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '431',
            'Sistem Tulisan dalam Bahasa Jerman Baku, Sistem Penulisan dalam Bahasa Jerman Baku',
            NULL,
            '431 Sistem Tulisan dalam Bahasa Jerman Baku, Sistem Penulisan dalam Bahasa Jerman Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Kemampuan menulis dalam bahasa Jerman masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 43 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Jerman 431.5 (bukan 430.15)."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"431 Sistem Tulisan dalam Bahasa Jerman Baku, Sistem Penulisan dalam Bahasa Jerman Baku"}]'::jsonb,
            2,
            'Kemampuan menulis dalam bahasa Jerman masuk ke kelas ini.
Tambahkan pada nomor dasar 43 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Jerman 431.5 (bukan 430.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '432',
            'Etimologi Bahasa Jerman Baku',
            NULL,
            '432 Etimologi Bahasa Jerman Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Kamus Bahasa Jerman Baku"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"432 Etimologi Bahasa Jerman Baku"}]'::jsonb,
            2,
            'Kamus Bahasa Jerman Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '433',
            'Kamus Bahasa Jerman Baku',
            NULL,
            '433 Kamus Bahasa Jerman Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"433 Kamus Bahasa Jerman Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '434',
            'Tidak Digunakan',
            NULL,
            '434 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Tata Bahasa dalam Bahasa Jerman Baku"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"434 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Jerman Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '435',
            'Tata Bahasa dalam Bahasa Jerman Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Jerman Baku',
            NULL,
            '435 Tata Bahasa dalam Bahasa Jerman Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Jerman Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"435 Tata Bahasa dalam Bahasa Jerman Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Jerman Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '436',
            'Tidak Digunakan',
            NULL,
            '436 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Sejarah dan Variasi Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"436 Tidak Digunakan"}]'::jsonb,
            3,
            'Sejarah dan Variasi Bahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '437',
            'Sejarah Bahasa Jerman, Variasi dalam Bahasa Jerman',
            NULL,
            '437 Sejarah Bahasa Jerman, Variasi dalam Bahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"437 Sejarah Bahasa Jerman, Variasi dalam Bahasa Jerman"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '438'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '438',
            'Pemakaian Bahasa Jerman Baku, Penggunaan Bahasa Jerman Baku',
            NULL,
            '438 Pemakaian Bahasa Jerman Baku, Penggunaan Bahasa Jerman Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Percakapan dengan bahasa Jerman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"438 Pemakaian Bahasa Jerman Baku, Penggunaan Bahasa Jerman Baku"}]'::jsonb,
            4,
            'Percakapan dengan bahasa Jerman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439',
            'Bahasa-bahasa Jermanik Lainnya *',
            NULL,
            '439 Bahasa-bahasa Jermanik Lainnya *',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Jermanik Lainnya masuk ke kelas ini."},{"type":"note","text":"Bahasa Teutonic masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"439 Bahasa-bahasa Jermanik Lainnya *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Jermanik Lainnya masuk ke kelas ini.
Bahasa Teutonic masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.1',
            'Filsafat dan Teori dalam Bahasa Prancis',
            NULL,
            '440.1 Filsafat dan Teori dalam Bahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.1 Filsafat dan Teori dalam Bahasa Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.1 - 440.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.1 - 440.9',
            'Subdivisi Standar dari Bahasa Prancis',
            NULL,
            '440.1 - 440.9 Subdivisi Standar dari Bahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.1 - 440.9 Subdivisi Standar dari Bahasa Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.5',
            'Terbitan Berseri Bahasa Prancis, Terbitan Berkala Bahasa Prancis',
            NULL,
            '440.5 Terbitan Berseri Bahasa Prancis, Terbitan Berkala Bahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Majalah bahasa Prancis, jurnal bahasa Prancis, buletin bahasa Prancis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.5 Terbitan Berseri Bahasa Prancis, Terbitan Berkala Bahasa Prancis"}]'::jsonb,
            1,
            'Majalah bahasa Prancis, jurnal bahasa Prancis, buletin bahasa Prancis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.7',
            'Pendidikan Bahasa Prancis, Pelatihan Bahasa Prancis',
            NULL,
            '440.7 Pendidikan Bahasa Prancis, Pelatihan Bahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.7 Pendidikan Bahasa Prancis, Pelatihan Bahasa Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '441',
            'Sistem Tulisan dalam Bahasa Prancis Baku, Sistem Penulisan dalam Bahasa Prancis Baku',
            NULL,
            '441 Sistem Tulisan dalam Bahasa Prancis Baku, Sistem Penulisan dalam Bahasa Prancis Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Kemampuan menulis dalam bahasa Prancis masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 44 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Prancis 441.5 (bukan 440.15)."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"441 Sistem Tulisan dalam Bahasa Prancis Baku, Sistem Penulisan dalam Bahasa Prancis Baku"}]'::jsonb,
            2,
            'Kemampuan menulis dalam bahasa Prancis masuk ke kelas ini.
Tambahkan pada nomor dasar 44 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Prancis 441.5 (bukan 440.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '442',
            'Etimologi Bahasa Prancis Baku',
            NULL,
            '442 Etimologi Bahasa Prancis Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Kamus Bahasa Prancis Baku"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"442 Etimologi Bahasa Prancis Baku"}]'::jsonb,
            2,
            'Kamus Bahasa Prancis Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '443',
            'Kamus Bahasa Prancis Baku',
            NULL,
            '443 Kamus Bahasa Prancis Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"443 Kamus Bahasa Prancis Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '444',
            'Tidak Digunakan',
            NULL,
            '444 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Tata Bahasa dalam Bahasa Prancis Baku"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"444 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Prancis Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '445',
            'Tata Bahasa dalam Bahasa Prancis Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Prancis Baku',
            NULL,
            '445 Tata Bahasa dalam Bahasa Prancis Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Prancis Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"445 Tata Bahasa dalam Bahasa Prancis Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Prancis Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '446'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '446',
            'Tidak Digunakan',
            NULL,
            '446 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Sejarah dan Variasi Bahasa Prancis"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"446 Tidak Digunakan"}]'::jsonb,
            3,
            'Sejarah dan Variasi Bahasa Prancis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '447'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '447',
            'Sejarah Bahasa Prancis, Variasi dalam Bahasa Prancis',
            NULL,
            '447 Sejarah Bahasa Prancis, Variasi dalam Bahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"447 Sejarah Bahasa Prancis, Variasi dalam Bahasa Prancis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '448'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '448',
            'Pemakaian Bahasa Prancis Baku, Penggunaan Bahasa Prancis Baku',
            NULL,
            '448 Pemakaian Bahasa Prancis Baku, Penggunaan Bahasa Prancis Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Percakapan dengan bahasa Prancis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"448 Pemakaian Bahasa Prancis Baku, Penggunaan Bahasa Prancis Baku"}]'::jsonb,
            4,
            'Percakapan dengan bahasa Prancis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '449'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '449',
            'Bahasa-bahasa Oksitan, Franco-Provencal, Langue D''oc *',
            NULL,
            '449 Bahasa-bahasa Oksitan, Franco-Provencal, Langue D''oc *',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Oksitan, Franco-Provencal, Langue D''oc masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: tata bahasa Oksitan 449.5."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"449 Bahasa-bahasa Oksitan, Franco-Provencal, Langue D''oc *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Oksitan, Franco-Provencal, Langue D''oc masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: tata bahasa Oksitan 449.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.1',
            'Filsafat dan Teori dalam Bahasa Italia',
            NULL,
            '450.1 Filsafat dan Teori dalam Bahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.1 Filsafat dan Teori dalam Bahasa Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.1 - 450.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.1 - 450.9',
            'Subdivisi Standar dari Bahasa Italia',
            NULL,
            '450.1 - 450.9 Subdivisi Standar dari Bahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.1 - 450.9 Subdivisi Standar dari Bahasa Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.5',
            'Terbitan Berseri Bahasa Italia, Terbitan Berkala Bahasa Italia',
            NULL,
            '450.5 Terbitan Berseri Bahasa Italia, Terbitan Berkala Bahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Majalah bahasa Italia, jurnal bahasa Italia, buletin bahasa Italia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.5 Terbitan Berseri Bahasa Italia, Terbitan Berkala Bahasa Italia"}]'::jsonb,
            1,
            'Majalah bahasa Italia, jurnal bahasa Italia, buletin bahasa Italia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.7',
            'Pendidikan Bahasa Italia, Pelatihan Bahasa Italia',
            NULL,
            '450.7 Pendidikan Bahasa Italia, Pelatihan Bahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.7 Pendidikan Bahasa Italia, Pelatihan Bahasa Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '451',
            'Sistem Tulisan dalam Bahasa Italia Baku, Sistem Penulisan dalam Bahasa Italia Baku',
            NULL,
            '451 Sistem Tulisan dalam Bahasa Italia Baku, Sistem Penulisan dalam Bahasa Italia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Kemampuan menulis dalam bahasa Italia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 45 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Italia 451.5 (bukan 450.15)."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"451 Sistem Tulisan dalam Bahasa Italia Baku, Sistem Penulisan dalam Bahasa Italia Baku"}]'::jsonb,
            2,
            'Kemampuan menulis dalam bahasa Italia masuk ke kelas ini.
Tambahkan pada nomor dasar 45 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Italia 451.5 (bukan 450.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '452',
            'Etimologi Bahasa Italia Baku',
            NULL,
            '452 Etimologi Bahasa Italia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Kamus Bahasa Italia Baku"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"452 Etimologi Bahasa Italia Baku"}]'::jsonb,
            2,
            'Kamus Bahasa Italia Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '453',
            'Kamus Bahasa Italia Baku',
            NULL,
            '453 Kamus Bahasa Italia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"453 Kamus Bahasa Italia Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '454',
            'Tidak Digunakan',
            NULL,
            '454 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Tata Bahasa dalam Bahasa Italia Baku"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"454 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Italia Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '455'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '455',
            'Tata Bahasa dalam Bahasa Italia Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Italia Baku',
            NULL,
            '455 Tata Bahasa dalam Bahasa Italia Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Italia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"455 Tata Bahasa dalam Bahasa Italia Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Italia Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '456'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '456',
            'Tidak Digunakan',
            NULL,
            '456 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Sejarah dan Variasi Bahasa Italia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"456 Tidak Digunakan"}]'::jsonb,
            3,
            'Sejarah dan Variasi Bahasa Italia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '457'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '457',
            'Sejarah Bahasa Italia, Variasi dalam Bahasa Italia',
            NULL,
            '457 Sejarah Bahasa Italia, Variasi dalam Bahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"457 Sejarah Bahasa Italia, Variasi dalam Bahasa Italia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '458'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '458',
            'Pemakaian Bahasa Italia Baku, Penggunaan Bahasa Italia Baku',
            NULL,
            '458 Pemakaian Bahasa Italia Baku, Penggunaan Bahasa Italia Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Percakapan dengan bahasa Italia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"458 Pemakaian Bahasa Italia Baku, Penggunaan Bahasa Italia Baku"}]'::jsonb,
            4,
            'Percakapan dengan bahasa Italia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459',
            'Bahasa-bahasa Romania *',
            NULL,
            '459 Bahasa-bahasa Romania *',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Romania masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: tata bahasa Romania 459.5."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"459 Bahasa-bahasa Romania *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Romania masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: tata bahasa Romania 459.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.14',
            'Semiotik dalam Bahasa Jerman, Kosakata dalam Bahasa Jerman',
            NULL,
            '430.14 Semiotik dalam Bahasa Jerman, Kosakata dalam Bahasa Jerman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.14 Semiotik dalam Bahasa Jerman, Kosakata dalam Bahasa Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.72',
            'Riset Penelitian Bahasa Jerman',
            NULL,
            '430.72 Riset Penelitian Bahasa Jerman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Sistem Penulisan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"430.72 Riset Penelitian Bahasa Jerman"}]'::jsonb,
            2,
            'Sistem Penulisan Bahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '431.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '431.5',
            'Fonologi dan Fonetik dalam Bahasa Jerman Baku',
            NULL,
            '431.5 Fonologi dan Fonetik dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"431.5 Fonologi dan Fonetik dalam Bahasa Jerman Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '433.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '433.1',
            'Kamus Khusus dalam Bahasa Jerman Baku',
            NULL,
            '433.1 Kamus Khusus dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"433.1 Kamus Khusus dalam Bahasa Jerman Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '433.2 - 433.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '433.2 - 433.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Jerman',
            NULL,
            '433.2 - 433.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Jerman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 433 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Jerman - Prancis 433.41, kamus bahasa Jerman - Inggris 433.21."},{"type":"example","text":"Contoh: kamus bahasa Jerman - Indonesia 433.99221 atau nomor opsional 433.1."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"433.2 - 433.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Jerman"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 433 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Jerman - Prancis 433.41, kamus bahasa Jerman - Inggris 433.21.
Contoh: kamus bahasa Jerman - Indonesia 433.99221 atau nomor opsional 433.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '433.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '433.028',
            'Leksikografi dalam Bahasa Jerman Baku',
            NULL,
            '433.028 Leksikografi dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"433.028 Leksikografi dalam Bahasa Jerman Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '435.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '435.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Jerman Baku',
            NULL,
            '435.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '435' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"435.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Jerman Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '435.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '435.6',
            'Kata Kerja dalam Bahasa Jerman Baku',
            NULL,
            '435.6 Kata Kerja dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '435' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"435.6 Kata Kerja dalam Bahasa Jerman Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '435.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '435.9',
            'Morfologi dalam Bahasa Jerman Baku',
            NULL,
            '435.9 Morfologi dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '435' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"435.9 Morfologi dalam Bahasa Jerman Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '435.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '435.76',
            'Kata Keterangan dalam Bahasa Jerman Baku',
            NULL,
            '435.76 Kata Keterangan dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '435' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"435.76 Kata Keterangan dalam Bahasa Jerman Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '437.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '437.01',
            'Bahasa Jerman Kuno sampai Tahun 1100',
            NULL,
            '437.01 Bahasa Jerman Kuno sampai Tahun 1100',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '437' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":3,"raw_title":"437.01 Bahasa Jerman Kuno sampai Tahun 1100"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '437.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '437.02',
            'Bahasa Jerman Abad Pertengahan',
            NULL,
            '437.02 Bahasa Jerman Abad Pertengahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '437' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"437.02 Bahasa Jerman Abad Pertengahan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '437.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '437.9',
            'Dialek Bahasa Jerman Berdasarkan Letak Geografis',
            NULL,
            '437.9 Dialek Bahasa Jerman Berdasarkan Letak Geografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '437' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"437.9 Dialek Bahasa Jerman Berdasarkan Letak Geografis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '437.94 - 437.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '437.94 - 437.99',
            'Dialek Bahasa Jerman dari Lokasi Tertentu',
            NULL,
            '437.94 - 437.99 Dialek Bahasa Jerman dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '437' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 437.9 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Jerman dialek Austria 437.9436."},{"type":"note","text":"Pemakaian Bahasa Jerman Baku"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"437.94 - 437.99 Dialek Bahasa Jerman dari Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 437.9 notasi 4 - 9 dari Tabel 2 .
Contoh: bahasa Jerman dialek Austria 437.9436.
Pemakaian Bahasa Jerman Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '438.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '438.02',
            'Penerjemahan ke dalam Bahasa Jerman Baku',
            NULL,
            '438.02 Penerjemahan ke dalam Bahasa Jerman Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '438' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Penafsiran ke dalam bahasa Jerman baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"438.02 Penerjemahan ke dalam Bahasa Jerman Baku"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Jerman baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '438.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '438.4',
            'Kemampuan Membaca dalam Bahasa Jerman',
            NULL,
            '438.4 Kemampuan Membaca dalam Bahasa Jerman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '438' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Bahasa-bahasa Jermanik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"438.4 Kemampuan Membaca dalam Bahasa Jerman"}]'::jsonb,
            4,
            'Bahasa-bahasa Jermanik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.1',
            'Bahasa Yiddish *',
            NULL,
            '439.1 Bahasa Yiddish *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Bahasa Jermanik Barat masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Yiddish masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":4,"raw_title":"439.1 Bahasa Yiddish *"}]'::jsonb,
            4,
            'Bahasa Jermanik Barat masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Yiddish masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.2',
            'Bahasa Frisia *',
            NULL,
            '439.2 Bahasa Frisia *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Bahasa Frisia Kuno masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Frisia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":5,"raw_title":"439.2 Bahasa Frisia *"}]'::jsonb,
            5,
            'Bahasa Frisia Kuno masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Frisia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.4',
            'Bahasa Jerman Tua, Bahasa Plattdeutsch *',
            NULL,
            '439.4 Bahasa Jerman Tua, Bahasa Plattdeutsch *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Plattdeutsch masuk ke kelas ini."},{"type":"note","text":"Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":5,"raw_title":"439.4 Bahasa Jerman Tua, Bahasa Plattdeutsch *"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Plattdeutsch masuk ke kelas ini.
Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.5',
            'Bahasa-bahasa Nordik, Bahasa Skandinavia *',
            NULL,
            '439.5 Bahasa-bahasa Nordik, Bahasa Skandinavia *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"note","text":"Karya komprehensif bahasa-bahasa Skandinavia masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Nordik, karya komprehensif tentang bahasa dan sastra Skandinavia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Proto-Nordik."},{"type":"example","text":"Contoh: etimologi bahasa Nordik 439.52."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":5,"raw_title":"439.5 Bahasa-bahasa Nordik, Bahasa Skandinavia *"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Karya komprehensif bahasa-bahasa Skandinavia masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Nordik, karya komprehensif tentang bahasa dan sastra Skandinavia masuk ke kelas ini.
Begitu juga Proto-Nordik.
Contoh: etimologi bahasa Nordik 439.52.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.7',
            'Bahasa Swedia *',
            NULL,
            '439.7 Bahasa Swedia *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Swedia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: tata bahasa bahasa Swedia 439.75."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":6,"raw_title":"439.7 Bahasa Swedia *"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Swedia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: tata bahasa bahasa Swedia 439.75.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.9',
            'Bahasa Jerman Timur *',
            NULL,
            '439.9 Bahasa Jerman Timur *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Jerman Timur masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"note","text":"Burgundian, bahasa Gothic, bahasa Vandalic masuk ke kelas ini."},{"type":"note","text":"Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":7,"raw_title":"439.9 Bahasa Jerman Timur *"}]'::jsonb,
            7,
            'Karya komprehensif tentang bahasa dan sastra Jerman Timur masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Burgundian, bahasa Gothic, bahasa Vandalic masuk ke kelas ini.
Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.31',
            'Bahasa Belanda *',
            NULL,
            '439.31 Bahasa Belanda *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Frankonia Rendah Kuno, Flemish masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Belanda masuk ke kelas ini."},{"type":"note","text":"Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: pelafalan dan lafal dalam bahasa Belanda 439.3115; etimologi bahasa Belanda 439.312; kamus bahasa Belanda 439.313; tata"},{"type":"note","text":"bahasa Belanda 439.315; percakapan dengan bahasa Belanda 439.318, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":5,"raw_title":"439.31 Bahasa Belanda *"}]'::jsonb,
            5,
            'Frankonia Rendah Kuno, Flemish masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Belanda masuk ke kelas ini.
Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: pelafalan dan lafal dalam bahasa Belanda 439.3115; etimologi bahasa Belanda 439.312; kamus bahasa Belanda 439.313; tata
bahasa Belanda 439.315; percakapan dengan bahasa Belanda 439.318, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.36',
            'Bahasa Afrikaan *',
            NULL,
            '439.36 Bahasa Afrikaan *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Bahasa Belanda-Afrika Selatan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Afrikaan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":5,"raw_title":"439.36 Bahasa Afrikaan *"}]'::jsonb,
            5,
            'Bahasa Belanda-Afrika Selatan masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Afrikaan masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.61',
            'Bahasa Norse Tua, Bahasa Islandia Kuno *',
            NULL,
            '439.61 Bahasa Norse Tua, Bahasa Islandia Kuno *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Islandia Kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":6,"raw_title":"439.61 Bahasa Norse Tua, Bahasa Islandia Kuno *"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Islandia Kuno masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.69',
            'Bahasa Islandia *',
            NULL,
            '439.69 Bahasa Islandia *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Islandia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":6,"raw_title":"439.69 Bahasa Islandia *"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Islandia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.81',
            'Bahasa Denmark *',
            NULL,
            '439.81 Bahasa Denmark *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Denmark masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: sejarah bahasa Denmark 439.817."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":6,"raw_title":"439.81 Bahasa Denmark *"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Denmark masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: sejarah bahasa Denmark 439.817.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.82',
            'Bahasa Norwegia *',
            NULL,
            '439.82 Bahasa Norwegia *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Norwegia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: fonologi bahasa Norwegia 439.8215."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":6,"raw_title":"439.82 Bahasa Norwegia *"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Norwegia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: fonologi bahasa Norwegia 439.8215.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.14',
            'Semiotik dalam Bahasa Prancis, Kosakata dalam Bahasa Prancis',
            NULL,
            '440.14 Semiotik dalam Bahasa Prancis, Kosakata dalam Bahasa Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.14 Semiotik dalam Bahasa Prancis, Kosakata dalam Bahasa Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.72',
            'Riset Penelitian Bahasa Prancis',
            NULL,
            '440.72 Riset Penelitian Bahasa Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Sistem Penulisan Bahasa Prancis"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.72 Riset Penelitian Bahasa Prancis"}]'::jsonb,
            1,
            'Sistem Penulisan Bahasa Prancis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '441.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '441.5',
            'Fonologi dan Fonetik dalam Bahasa Prancis Baku, Pelafalan dan Lafal dalam Bahasa Prancis Baku',
            NULL,
            '441.5 Fonologi dan Fonetik dalam Bahasa Prancis Baku, Pelafalan dan Lafal dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"441.5 Fonologi dan Fonetik dalam Bahasa Prancis Baku, Pelafalan dan Lafal dalam Bahasa Prancis Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '443.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '443.1',
            'Kamus Khusus dalam Bahasa Prancis Baku',
            NULL,
            '443.1 Kamus Khusus dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"443.1 Kamus Khusus dalam Bahasa Prancis Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '443.2 - 443.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '443.2 - 443.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Prancis',
            NULL,
            '443.2 - 443.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Tambahkan pada nomor dasar 443 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Prancis - Jerman 443.31, kamus bahasa Prancis - Inggris 443.21."},{"type":"example","text":"Contoh: kamus bahasa Prancis - Indonesia 443.99221 atau nomor opsional 443.1."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"443.2 - 443.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Prancis"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 443 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Prancis - Jerman 443.31, kamus bahasa Prancis - Inggris 443.21.
Contoh: kamus bahasa Prancis - Indonesia 443.99221 atau nomor opsional 443.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '443.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '443.028',
            'Leksikografi dalam Bahasa Prancis Baku',
            NULL,
            '443.028 Leksikografi dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"443.028 Leksikografi dalam Bahasa Prancis Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '445.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '445.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Prancis Baku',
            NULL,
            '445.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"445.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Prancis Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '445.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '445.6',
            'Kata Kerja dalam Bahasa Prancis Baku',
            NULL,
            '445.6 Kata Kerja dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"445.6 Kata Kerja dalam Bahasa Prancis Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '445.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '445.9',
            'Morfologi dalam Bahasa Prancis Baku',
            NULL,
            '445.9 Morfologi dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"445.9 Morfologi dalam Bahasa Prancis Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '445.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '445.76',
            'Kata Keterangan dalam Bahasa Prancis Baku',
            NULL,
            '445.76 Kata Keterangan dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"445.76 Kata Keterangan dalam Bahasa Prancis Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '447.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '447.01',
            'Bahasa Prancis Kuno sampai Tahun 1400',
            NULL,
            '447.01 Bahasa Prancis Kuno sampai Tahun 1400',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '447' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"447.01 Bahasa Prancis Kuno sampai Tahun 1400"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '447.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '447.02',
            'Bahasa Prancis Abad Pertengahan',
            NULL,
            '447.02 Bahasa Prancis Abad Pertengahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '447' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":3,"raw_title":"447.02 Bahasa Prancis Abad Pertengahan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '447.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '447.9',
            'Dialek Bahasa Prancis Berdasarkan Letak Geografis',
            NULL,
            '447.9 Dialek Bahasa Prancis Berdasarkan Letak Geografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '447' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"447.9 Dialek Bahasa Prancis Berdasarkan Letak Geografis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '447.94 - 447.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '447.94 - 447.99',
            'Dialek Bahasa Prancis dari Lokasi Tertentu',
            NULL,
            '447.94 - 447.99 Dialek Bahasa Prancis dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '447' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Tambahkan pada nomor dasar 447.9 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Prancis dialek Quebec 447.9714."},{"type":"note","text":"Pemakaian Bahasa Prancis Baku"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"447.94 - 447.99 Dialek Bahasa Prancis dari Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 447.9 notasi 4 - 9 dari Tabel 2 .
Contoh: bahasa Prancis dialek Quebec 447.9714.
Pemakaian Bahasa Prancis Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '448.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '448.02',
            'Penerjemahan ke dalam Bahasa Prancis Baku',
            NULL,
            '448.02 Penerjemahan ke dalam Bahasa Prancis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '448' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Penafsiran ke dalam bahasa Prancis baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"448.02 Penerjemahan ke dalam Bahasa Prancis Baku"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Prancis baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '448.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '448.4',
            'Kemampuan Membaca dalam Bahasa Prancis',
            NULL,
            '448.4 Kemampuan Membaca dalam Bahasa Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '448' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Bahasa-bahasa Prancis Lainnya"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"448.4 Kemampuan Membaca dalam Bahasa Prancis"}]'::jsonb,
            4,
            'Bahasa-bahasa Prancis Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '449.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '449.9',
            'Bahasa Katalan *',
            NULL,
            '449.9 Bahasa Katalan *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '449' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Katalan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: kamus bahasa Katalan 449.93."},{"type":"note","text":"*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":4,"raw_title":"449.9 Bahasa Katalan *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Katalan masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: kamus bahasa Katalan 449.93.
*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.14',
            'Semiotik dalam Bahasa Italia, Kosakata dalam Bahasa Italia',
            NULL,
            '450.14 Semiotik dalam Bahasa Italia, Kosakata dalam Bahasa Italia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.14 Semiotik dalam Bahasa Italia, Kosakata dalam Bahasa Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.72',
            'Riset Penelitian Bahasa Italia',
            NULL,
            '450.72 Riset Penelitian Bahasa Italia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Sistem Penulisan Bahasa Italia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.72 Riset Penelitian Bahasa Italia"}]'::jsonb,
            1,
            'Sistem Penulisan Bahasa Italia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '451.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '451.5',
            'Fonologi dan Fonetik dalam Bahasa Italia Baku, Pelafalan dan Lafal dalam Bahasa Italia Baku',
            NULL,
            '451.5 Fonologi dan Fonetik dalam Bahasa Italia Baku, Pelafalan dan Lafal dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '451' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"451.5 Fonologi dan Fonetik dalam Bahasa Italia Baku, Pelafalan dan Lafal dalam Bahasa Italia Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '453.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '453.1',
            'Kamus Khusus dalam Bahasa Italia Baku',
            NULL,
            '453.1 Kamus Khusus dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '453' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"453.1 Kamus Khusus dalam Bahasa Italia Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '453.2 - 453.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '453.2 - 453.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Italia',
            NULL,
            '453.2 - 453.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Italia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '453' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Tambahkan pada nomor dasar 453 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Italia - Jerman 453.31, kamus bahasa Italia - Inggris 453.21."},{"type":"example","text":"Contoh: kamus bahasa Italia - Indonesia 453.99221 atau nomor opsional 453.1."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"453.2 - 453.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Italia"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 453 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Italia - Jerman 453.31, kamus bahasa Italia - Inggris 453.21.
Contoh: kamus bahasa Italia - Indonesia 453.99221 atau nomor opsional 453.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '453.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '453.028',
            'Leksikografi dalam Bahasa Italia Baku',
            NULL,
            '453.028 Leksikografi dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '453' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"453.028 Leksikografi dalam Bahasa Italia Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '455.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '455.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Italia Baku',
            NULL,
            '455.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '455' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"455.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Italia Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '455.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '455.6',
            'Kata Kerja dalam Bahasa Italia Baku',
            NULL,
            '455.6 Kata Kerja dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '455' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"455.6 Kata Kerja dalam Bahasa Italia Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '455.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '455.9',
            'Morfologi dalam Bahasa Italia Baku',
            NULL,
            '455.9 Morfologi dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '455' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"455.9 Morfologi dalam Bahasa Italia Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '455.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '455.76',
            'Kata Keterangan dalam Bahasa Italia Baku',
            NULL,
            '455.76 Kata Keterangan dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '455' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"455.76 Kata Keterangan dalam Bahasa Italia Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '457.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '457.01',
            'Bahasa Italia Kuno sampai Tahun 1300',
            NULL,
            '457.01 Bahasa Italia Kuno sampai Tahun 1300',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '457' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"457.01 Bahasa Italia Kuno sampai Tahun 1300"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '457.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '457.02',
            'Bahasa Italia Abad Pertengahan',
            NULL,
            '457.02 Bahasa Italia Abad Pertengahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '457' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"457.02 Bahasa Italia Abad Pertengahan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '457.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '457.9',
            'Dialek Bahasa Italia Berdasarkan Letak Geografis',
            NULL,
            '457.9 Dialek Bahasa Italia Berdasarkan Letak Geografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '457' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"457.9 Dialek Bahasa Italia Berdasarkan Letak Geografis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '458.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '458.02',
            'Penerjemahan ke dalam Bahasa Italia Baku',
            NULL,
            '458.02 Penerjemahan ke dalam Bahasa Italia Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '458' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Penafsiran ke dalam bahasa Italia baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"458.02 Penerjemahan ke dalam Bahasa Italia Baku"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Italia baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '458.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '458.4',
            'Kemampuan Membaca dalam Bahasa Italia',
            NULL,
            '458.4 Kemampuan Membaca dalam Bahasa Italia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '458' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Bahasa-bahasa Italia Lainnya"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"458.4 Kemampuan Membaca dalam Bahasa Italia"}]'::jsonb,
            4,
            'Bahasa-bahasa Italia Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459.9',
            'Bahasa Rhaetia *',
            NULL,
            '459.9 Bahasa Rhaetia *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '459' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Rhaetia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: kamus bahasa Rhaetia 459.93."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"459.9 Bahasa Rhaetia *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Rhaetia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: kamus bahasa Rhaetia 459.93.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.143',
            'Semantik dalam Bahasa Jerman',
            NULL,
            '430.143 Semantik dalam Bahasa Jerman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.143 Semantik dalam Bahasa Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '430.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '430.145',
            'Pragmatik dalam Bahasa Jerman',
            NULL,
            '430.145 Pragmatik dalam Bahasa Jerman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '430.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":1,"raw_title":"430.145 Pragmatik dalam Bahasa Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '431.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '431.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Jerman Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa dalam',
            NULL,
            '431.52 Ortografi dan Sistem Ejaan dalam Bahasa Jerman Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa dalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '431.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Bahasa Jerman Baku"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Jerman baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"431.52 Ortografi dan Sistem Ejaan dalam Bahasa Jerman Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa dalam"}]'::jsonb,
            2,
            'Bahasa Jerman Baku
Ejaan, lafal, ucapan dalam bahasa Jerman baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '433.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '433.17',
            'Kamus Bergambar dalam Bahasa Jerman Baku',
            NULL,
            '433.17 Kamus Bergambar dalam Bahasa Jerman Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '433.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":2,"raw_title":"433.17 Kamus Bergambar dalam Bahasa Jerman Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '439.699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '439.699',
            'Bahasa Faroe *',
            NULL,
            '439.699 Bahasa Faroe *',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '439.69' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Jerman dan Bahasa-bahasa yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Faroe masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 430-439.pdf","page":6,"raw_title":"439.699 Bahasa Faroe *"}]'::jsonb,
            6,
            'Karya komprehensif tentang bahasa dan sastra Faroe masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.143',
            'Semantik dalam Bahasa Prancis',
            NULL,
            '440.143 Semantik dalam Bahasa Prancis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.143 Semantik dalam Bahasa Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '440.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '440.145',
            'Pragmatik dalam Bahasa Prancis',
            NULL,
            '440.145 Pragmatik dalam Bahasa Prancis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '440.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":1,"raw_title":"440.145 Pragmatik dalam Bahasa Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '441.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '441.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Prancis Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Prancis',
            NULL,
            '441.52 Ortografi dan Sistem Ejaan dalam Bahasa Prancis Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Prancis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '441.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"},{"type":"note","text":"Baku"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Prancis baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"441.52 Ortografi dan Sistem Ejaan dalam Bahasa Prancis Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Prancis"}]'::jsonb,
            2,
            'Baku
Ejaan, lafal, ucapan dalam bahasa Prancis baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '443.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '443.17',
            'Kamus Bergambar dalam Bahasa Prancis Baku',
            NULL,
            '443.17 Kamus Bergambar dalam Bahasa Prancis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '443.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Prancis dan Bahasa-bahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 440-449.pdf","page":2,"raw_title":"443.17 Kamus Bergambar dalam Bahasa Prancis Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.143',
            'Semantik dalam Bahasa Italia',
            NULL,
            '450.143 Semantik dalam Bahasa Italia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.143 Semantik dalam Bahasa Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '450.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '450.145',
            'Pragmatik dalam Bahasa Italia',
            NULL,
            '450.145 Pragmatik dalam Bahasa Italia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '450.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":1,"raw_title":"450.145 Pragmatik dalam Bahasa Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '451.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '451.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Italia Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Italia Baku',
            NULL,
            '451.52 Ortografi dan Sistem Ejaan dalam Bahasa Italia Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Italia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '451.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Italia baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"451.52 Ortografi dan Sistem Ejaan dalam Bahasa Italia Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Italia Baku"}]'::jsonb,
            2,
            'Ejaan, lafal, ucapan dalam bahasa Italia baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '453.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '453.17',
            'Kamus Bergambar dalam Bahasa Italia Baku',
            NULL,
            '453.17 Kamus Bergambar dalam Bahasa Italia Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '453.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":2,"raw_title":"453.17 Kamus Bergambar dalam Bahasa Italia Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '457.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '457.99',
            'Dialek Bahasa Italia dari Lokasi Tertentu',
            NULL,
            '457.99 Dialek Bahasa Italia dari Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '457.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Tambahkan pada nomor dasar 457.99 dengan mengikuti angka 9 notasi 91 - 98 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Italia dialek Australia 457.994 (bukan 457.9994)."},{"type":"note","text":"Pemakaian Bahasa Italia Baku"}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":3,"raw_title":"457.99 Dialek Bahasa Italia dari Lokasi Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 457.99 dengan mengikuti angka 9 notasi 91 - 98 dari Tabel 2 .
Contoh: bahasa Italia dialek Australia 457.994 (bukan 457.9994).
Pemakaian Bahasa Italia Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459.92',
            'Bahasa Friulia *',
            NULL,
            '459.92 Bahasa Friulia *',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '459.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Friulia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"459.92 Bahasa Friulia *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Friulia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459.94',
            'Bahasa Ladin *',
            NULL,
            '459.94 Bahasa Ladin *',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '459.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Ladin masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":4,"raw_title":"459.94 Bahasa Ladin *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Ladin masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459.96',
            'Bahasa Romansch *',
            NULL,
            '459.96 Bahasa Romansch *',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '459.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Romansch masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":5,"raw_title":"459.96 Bahasa Romansch *"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Romansch masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459.982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459.982',
            'Bahasa Sardinia *',
            NULL,
            '459.982 Bahasa Sardinia *',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '459.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sardinia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: etimologi bahasa Sardinia 459.98252."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":5,"raw_title":"459.982 Bahasa Sardinia *"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Sardinia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: etimologi bahasa Sardinia 459.98252.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '459.984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '459.984',
            'Bahasa Korsika *',
            NULL,
            '459.984 Bahasa Korsika *',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '459.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa-bahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Korsika masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: fonologi bahasa Korsika 459.98415."},{"type":"note","text":"*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 450-459.pdf","page":5,"raw_title":"459.984 Bahasa Korsika *"}]'::jsonb,
            5,
            'Karya komprehensif tentang bahasa dan sastra Korsika masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: fonologi bahasa Korsika 459.98415.
*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 430–459 (Bahasa Jerman, Roman, Prancis, Italia) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
