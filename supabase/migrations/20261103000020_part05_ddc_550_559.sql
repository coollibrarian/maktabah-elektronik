-- ====================================================================
-- Maktabah Elektronik — DDC 550–559 (Ilmu Bumi / Geosains) (Bagian 05 dari 09)
-- Total Entri: 169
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '550'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '550',
            'Ilmu Bumi, Ilmu tentang Bumi',
            NULL,
            '550 Ilmu Bumi, Ilmu tentang Bumi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Geofisika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"550 Ilmu Bumi, Ilmu tentang Bumi"}]'::jsonb,
            1,
            'Geofisika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551',
            'Geologi',
            NULL,
            '551 Geologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551 Geologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552',
            'Petrologi, Petrografi, Litologi',
            NULL,
            '552 Petrologi, Petrografi, Litologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Petrologi: ilmu tentang komposisi, struktur dan asal-usul batu-batuan."},{"type":"note","text":"Petrografi: ilmu yang mempelajari klasifikasi sistematis batu-batuan."},{"type":"note","text":"Litologi: ilmu tentang batu-batuan."},{"type":"note","text":"Karya komprehensif tentang batu, bebatuan, dan batu-batuan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"552 Petrologi, Petrografi, Litologi"}]'::jsonb,
            14,
            'Petrologi: ilmu tentang komposisi, struktur dan asal-usul batu-batuan.
Petrografi: ilmu yang mempelajari klasifikasi sistematis batu-batuan.
Litologi: ilmu tentang batu-batuan.
Karya komprehensif tentang batu, bebatuan, dan batu-batuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553',
            'Geologi Ekonomis',
            NULL,
            '553 Geologi Ekonomis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"553 Geologi Ekonomis"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '554'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '554',
            'Ilmu Bumi di Eropa, Geologi di Eropa',
            NULL,
            '554 Ilmu Bumi di Eropa, Geologi di Eropa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"554 Ilmu Bumi di Eropa, Geologi di Eropa"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '554 - 559'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '554 - 559',
            'Ilmu Bumi di Lokasi Tertentu, Geologi di Lokasi Tertentu',
            NULL,
            '554 - 559 Ilmu Bumi di Lokasi Tertentu, Geologi di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 55 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: geologi di Jepang 555.2 (bukan 555.52); geologi di bulan 559.91 (bukan 555.991)."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"554 - 559 Ilmu Bumi di Lokasi Tertentu, Geologi di Lokasi Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 55 notasi 4 - 9 dari Tabel 2 .
Contoh: geologi di Jepang 555.2 (bukan 555.52); geologi di bulan 559.91 (bukan 555.991).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '555'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '555',
            'Ilmu Bumi di Asia, Geologi di Asia',
            NULL,
            '555 Ilmu Bumi di Asia, Geologi di Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"555 Ilmu Bumi di Asia, Geologi di Asia"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '556'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '556',
            'Ilmu Bumi di Afrika, Geologi di Afrika',
            NULL,
            '556 Ilmu Bumi di Afrika, Geologi di Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":19,"raw_title":"556 Ilmu Bumi di Afrika, Geologi di Afrika"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '557'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '557',
            'Ilmu Bumi di Amerika Utara, Geologi di Amerika Utara',
            NULL,
            '557 Ilmu Bumi di Amerika Utara, Geologi di Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":19,"raw_title":"557 Ilmu Bumi di Amerika Utara, Geologi di Amerika Utara"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '558'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '558',
            'Ilmu Bumi di Amerika Selatan, Geologi di Amerika Selatan',
            NULL,
            '558 Ilmu Bumi di Amerika Selatan, Geologi di Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":19,"raw_title":"558 Ilmu Bumi di Amerika Selatan, Geologi di Amerika Selatan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '559'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '559',
            'Ilmu Bumi dan Geologi di Australasia, Ilmu Bumi dan Geologi di Kepulauan Pasifik, Ilmu Bumi dan Geologi di Kepulauan',
            NULL,
            '559 Ilmu Bumi dan Geologi di Australasia, Ilmu Bumi dan Geologi di Kepulauan Pasifik, Ilmu Bumi dan Geologi di Kepulauan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '550' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Atlantik, Ilmu Bumi dan Geologi di Kepulauan Arktik, Ilmu Bumi dan Geologi di Kepulauan Antarktika"},{"type":"note","text":"Ilmu bumi di daerah kutub, geologi di daerah kutub masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":19,"raw_title":"559 Ilmu Bumi dan Geologi di Australasia, Ilmu Bumi dan Geologi di Kepulauan Pasifik, Ilmu Bumi dan Geologi di Kepulauan"}]'::jsonb,
            19,
            'Atlantik, Ilmu Bumi dan Geologi di Kepulauan Arktik, Ilmu Bumi dan Geologi di Kepulauan Antarktika
Ilmu bumi di daerah kutub, geologi di daerah kutub masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.01',
            'Filsafat dan Teori Geologi',
            NULL,
            '551.01 Filsafat dan Teori Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Filsafat dan teori ilmu bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551.01 Filsafat dan Teori Geologi"}]'::jsonb,
            1,
            'Filsafat dan teori ilmu bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.1',
            'Struktur Bumi dan Sifat-sifat Bumi',
            NULL,
            '551.1 Struktur Bumi dan Sifat-sifat Bumi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.1 Struktur Bumi dan Sifat-sifat Bumi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.01 - 551.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.01 - 551.09',
            'Subdivisi Standar dari Geologi',
            NULL,
            '551.01 - 551.09 Subdivisi Standar dari Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551.01 - 551.09 Subdivisi Standar dari Geologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.03',
            'Kamus Geologi, Ensiklopedia Geologi, Konkordans Geologi',
            NULL,
            '551.03 Kamus Geologi, Ensiklopedia Geologi, Konkordans Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Kamus ilmu bumi, ensiklopedia ilmu bumi, konkordans ilmu bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551.03 Kamus Geologi, Ensiklopedia Geologi, Konkordans Geologi"}]'::jsonb,
            1,
            'Kamus ilmu bumi, ensiklopedia ilmu bumi, konkordans ilmu bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.3',
            'Proses di Permukaan Bumi dan Eksogenus dan Bahan-bahannya',
            NULL,
            '551.3 Proses di Permukaan Bumi dan Eksogenus dan Bahan-bahannya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Formasi tanah, perubahan tanah karena angin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.3 Proses di Permukaan Bumi dan Eksogenus dan Bahan-bahannya"}]'::jsonb,
            3,
            'Formasi tanah, perubahan tanah karena angin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4',
            'Geomorfologi dan Hidrosfer',
            NULL,
            '551.4 Geomorfologi dan Hidrosfer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.4 Geomorfologi dan Hidrosfer"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.05',
            'Terbitan Berseri Geologi, Terbitan Berkala Geologi',
            NULL,
            '551.05 Terbitan Berseri Geologi, Terbitan Berkala Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Majalah geologi, jurnal geologi, buletin geologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah ilmu bumi, jurnal ilmu bumi, buletin ilmu bumi."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551.05 Terbitan Berseri Geologi, Terbitan Berkala Geologi"}]'::jsonb,
            1,
            'Majalah geologi, jurnal geologi, buletin geologi masuk ke kelas ini.
Begitu juga majalah ilmu bumi, jurnal ilmu bumi, buletin ilmu bumi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5',
            'Meteorologi',
            NULL,
            '551.5 Meteorologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.5 Meteorologi"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.06',
            'Organisasi dan Manajemen Geologi',
            NULL,
            '551.06 Organisasi dan Manajemen Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 551.60 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: karya komprehensif tentang Badan Meteorologi Klimatologi dan Geofisika/BMKG 551.60598."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.06 Organisasi dan Manajemen Geologi"}]'::jsonb,
            2,
            'Berdasarkan instruksi Tabel 1 DDC Edisi 23 halaman 188: tambahkan pada nomor dasar 551.60 notasi 3 - 9 dari Tabel 2 .
Contoh: karya komprehensif tentang Badan Meteorologi Klimatologi dan Geofisika/BMKG 551.60598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.6',
            'Klimatologi, Iklim dan Cuaca',
            NULL,
            '551.6 Klimatologi, Iklim dan Cuaca',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Radar dan satelit cuaca, mikroklimatologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.6 Klimatologi, Iklim dan Cuaca"}]'::jsonb,
            12,
            'Radar dan satelit cuaca, mikroklimatologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.07',
            'Pendidikan Geologi, Pelatihan Geologi',
            NULL,
            '551.07 Pendidikan Geologi, Pelatihan Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Pendidikan ilmu bumi, pelatihan ilmu bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.07 Pendidikan Geologi, Pelatihan Geologi"}]'::jsonb,
            2,
            'Pendidikan ilmu bumi, pelatihan ilmu bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.7',
            'Geologi Historis',
            NULL,
            '551.7 Geologi Historis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Paleogeografi, stratigrafi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.7 Geologi Historis"}]'::jsonb,
            13,
            'Paleogeografi, stratigrafi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.8',
            'Geologi Struktural',
            NULL,
            '551.8 Geologi Struktural',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Deformasi, diastrofisme, epeirogeni, tektonik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.8 Geologi Struktural"}]'::jsonb,
            14,
            'Deformasi, diastrofisme, epeirogeni, tektonik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.09',
            'Sejarah Geologi, Sejarah Ilmu Bumi, Lokasi Geografis Tertentu Geologi, Lokasi Geografis Tertentu Ilmu Bumi',
            NULL,
            '551.09 Sejarah Geologi, Sejarah Ilmu Bumi, Lokasi Geografis Tertentu Geologi, Lokasi Geografis Tertentu Ilmu Bumi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: geologi di Indonesia 551.09598, sejarah ilmu bumi di Indonesia 551.09598."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.09 Sejarah Geologi, Sejarah Ilmu Bumi, Lokasi Geografis Tertentu Geologi, Lokasi Geografis Tertentu Ilmu Bumi"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: geologi di Indonesia 551.09598, sejarah ilmu bumi di Indonesia 551.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.9',
            'Geokimia',
            NULL,
            '551.9 Geokimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.9 Geokimia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.21',
            'Gunung Berapi',
            NULL,
            '551.21 Gunung Berapi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang kawah dan kepundan masuk ke kelas ini."},{"type":"note","text":"Begitu juga erupsi, gunung meletus, volkanologi."},{"type":"exclusion_note","text":"Jangan digunakan untuk gunung; kelaskan di 551.432."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.21 Gunung Berapi"}]'::jsonb,
            3,
            'Karya komprehensif tentang kawah dan kepundan masuk ke kelas ini.
Begitu juga erupsi, gunung meletus, volkanologi.
Jangan digunakan untuk gunung; kelaskan di 551.432.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.22',
            'Gempa Bumi, Seismologi',
            NULL,
            '551.22 Gempa Bumi, Seismologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Seismologi: ilmu yang mempelajari tentang gempa bumi."},{"type":"note","text":"Karya komprehensif tentang gempa bumi dan bencana alam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.22 Gempa Bumi, Seismologi"}]'::jsonb,
            3,
            'Seismologi: ilmu yang mempelajari tentang gempa bumi.
Karya komprehensif tentang gempa bumi dan bencana alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.23',
            'Sumber Air Panas dan Gas Bumi',
            NULL,
            '551.23 Sumber Air Panas dan Gas Bumi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang air; kelaskan di 553.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang gas alam; kelaskan di 553.285."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.23 Sumber Air Panas dan Gas Bumi"}]'::jsonb,
            3,
            'Jangan digunakan untuk karya interdisipliner tentang air; kelaskan di 553.7.
Jangan digunakan untuk karya komprehensif tentang gas alam; kelaskan di 553.285.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.025',
            'Direktori Geologi, Direktori Ilmu Bumi',
            NULL,
            '551.025 Direktori Geologi, Direktori Ilmu Bumi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551.025 Direktori Geologi, Direktori Ilmu Bumi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.0285',
            'Pengolahan dan Analisa Data Geologi',
            NULL,
            '551.0285 Pengolahan dan Analisa Data Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Proses komputerisasi geologi, komputerisasi ilmu bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":1,"raw_title":"551.0285 Pengolahan dan Analisa Data Geologi"}]'::jsonb,
            1,
            'Proses komputerisasi geologi, komputerisasi ilmu bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.651 - 551.659'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.651 - 551.659',
            'Perkiraan Cuaca di Lokasi Tertentu, Laporan Cuaca di Lokasi Tertentu',
            NULL,
            '551.651 - 551.659 Perkiraan Cuaca di Lokasi Tertentu, Laporan Cuaca di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 551.65 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perkiraan cuaca di Afrika Selatan 551.6568."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.651 - 551.659 Perkiraan Cuaca di Lokasi Tertentu, Laporan Cuaca di Lokasi Tertentu"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 551.65 notasi 1 - 9 dari Tabel 2 .
Contoh: perkiraan cuaca di Afrika Selatan 551.6568.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5791 - 551.5799'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5791 - 551.5799',
            'Survei Salju di Lokasi Tertentu',
            NULL,
            '551.5791 - 551.5799 Survei Salju di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 551.579 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: survei salju di New York 551.579747."},{"type":"note","text":"Klimatologi, Iklim dan Cuaca"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.5791 - 551.5799 Survei Salju di Lokasi Tertentu"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 551.579 notasi 1 - 9 dari Tabel 2 .
Contoh: survei salju di New York 551.579747.
Klimatologi, Iklim dan Cuaca'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.1',
            'Batuan Api',
            NULL,
            '552.1 Batuan Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"552.1 Batuan Api"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.2',
            'Batuan Vulkanik',
            NULL,
            '552.2 Batuan Vulkanik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Batuan dari gunung berapi masuk ke kelas ini."},{"type":"note","text":"Begitu juga aphanites, lava, obsidian, andesit, debu vulkanik, basalt, lahar dingin."},{"type":"exclusion_note","text":"Jangan digunakan untuk gunung berapi; kelaskan di 551.21."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"552.2 Batuan Vulkanik"}]'::jsonb,
            15,
            'Batuan dari gunung berapi masuk ke kelas ini.
Begitu juga aphanites, lava, obsidian, andesit, debu vulkanik, basalt, lahar dingin.
Jangan digunakan untuk gunung berapi; kelaskan di 551.21.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.3',
            'Batuan Plutonik',
            NULL,
            '552.3 Batuan Plutonik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Diorit, delorit, gabbros, granit, norit, peridotit, porfiris, syenit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"552.3 Batuan Plutonik"}]'::jsonb,
            15,
            'Diorit, delorit, gabbros, granit, norit, peridotit, porfiris, syenit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.4',
            'Batuan Metamorfik',
            NULL,
            '552.4 Batuan Metamorfik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Serpentinit, gneis, pualam, kuarsa, slat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"552.4 Batuan Metamorfik"}]'::jsonb,
            15,
            'Serpentinit, gneis, pualam, kuarsa, slat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.5',
            'Batuan Sedimen',
            NULL,
            '552.5 Batuan Sedimen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Batu pasir, tufa, pasir, lumpur, tanah masuk ke kelas ini."},{"type":"note","text":"Begitu juga batuan karbonat, batu kapur, dolomit, oolit."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"552.5 Batuan Sedimen"}]'::jsonb,
            15,
            'Batu pasir, tufa, pasir, lumpur, tanah masuk ke kelas ini.
Begitu juga batuan karbonat, batu kapur, dolomit, oolit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.8',
            'Petrologi Mikroskopik',
            NULL,
            '552.8 Petrologi Mikroskopik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Geologi Ekonomis"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"552.8 Petrologi Mikroskopik"}]'::jsonb,
            15,
            'Geologi Ekonomis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.09',
            'Distribusi Batu-batuan di Lokasi Tertentu',
            NULL,
            '552.09 Distribusi Batu-batuan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 552.09 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: batu-batuan di Gurun Sahara 552.0966."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"552.09 Distribusi Batu-batuan di Lokasi Tertentu"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 552.09 notasi 1 - 9 dari Tabel 2 .
Contoh: batu-batuan di Gurun Sahara 552.0966.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.1',
            'Formasi dan Struktrur Endapan',
            NULL,
            '553.1 Formasi dan Struktrur Endapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"553.1 Formasi dan Struktrur Endapan"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.2',
            'Material Karbon',
            NULL,
            '553.2 Material Karbon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang bahan bakar fosil dan bahan bakar tak terbarukan masuk ke kelas ini."},{"type":"note","text":"Bahan bakar yang tidak dapat diperbaharui masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":15,"raw_title":"553.2 Material Karbon"}]'::jsonb,
            15,
            'Karya komprehensif tentang bahan bakar fosil dan bahan bakar tak terbarukan masuk ke kelas ini.
Bahan bakar yang tidak dapat diperbaharui masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.3',
            'Besi',
            NULL,
            '553.3 Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang besi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.3 Besi"}]'::jsonb,
            16,
            'Karya komprehensif tentang besi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.4',
            'Metal dan Semimetal, Logam dan Semilogam',
            NULL,
            '553.4 Metal dan Semimetal, Logam dan Semilogam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Emas, perak, platinum, tembaga, timah, seng, kadmium, merkuri, aluminium, nikel, kobalt, krom masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.4 Metal dan Semimetal, Logam dan Semilogam"}]'::jsonb,
            16,
            'Emas, perak, platinum, tembaga, timah, seng, kadmium, merkuri, aluminium, nikel, kobalt, krom masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.5',
            'Struktur dan Pahatan Batu',
            NULL,
            '553.5 Struktur dan Pahatan Batu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Pualam, granit, batu pasir, batu tulis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.5 Struktur dan Pahatan Batu"}]'::jsonb,
            17,
            'Pualam, granit, batu pasir, batu tulis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.6',
            'Material Geologi Ekonomis Lainnya',
            NULL,
            '553.6 Material Geologi Ekonomis Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.6 Material Geologi Ekonomis Lainnya"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.7',
            'Air',
            NULL,
            '553.7 Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya interdisipliner tentang air masuk ke kelas ini."},{"type":"note","text":"Begitu juga air es."},{"type":"exclusion_note","text":"Jangan digunakan untuk es; kelaskan di 551.31."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.7 Air"}]'::jsonb,
            17,
            'Karya interdisipliner tentang air masuk ke kelas ini.
Begitu juga air es.
Jangan digunakan untuk es; kelaskan di 551.31.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.8',
            'Batu Permata',
            NULL,
            '553.8 Batu Permata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Intan, rubi, safir, zamrud, opal, jade, amber masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.8 Batu Permata"}]'::jsonb,
            17,
            'Intan, rubi, safir, zamrud, opal, jade, amber masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.9',
            'Gas Anorganik',
            NULL,
            '553.9 Gas Anorganik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"553.9 Gas Anorganik"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '555.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '555.98',
            'Ilmu Bumi di Indonesia, Geologi di Indonesia',
            NULL,
            '555.98 Ilmu Bumi di Indonesia, Geologi di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '555' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Bukan 555.598."},{"type":"note","text":"Tambahkan pada nomor dasar 55 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: ilmu bumi di Tana Toraja 555.984731, geologi di Kota Denpasar 555.986221."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"555.98 Ilmu Bumi di Indonesia, Geologi di Indonesia"}]'::jsonb,
            18,
            'Bukan 555.598.
Tambahkan pada nomor dasar 55 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: ilmu bumi di Tana Toraja 555.984731, geologi di Kota Denpasar 555.986221.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '555.220287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '555.220287',
            'Seismograf',
            NULL,
            '555.220287 Seismograf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '555' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Seismograf: alat pengukur gempa bumi."},{"type":"note","text":"Begitu juga skala ritcher."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"555.220287 Seismograf"}]'::jsonb,
            3,
            'Seismograf: alat pengukur gempa bumi.
Begitu juga skala ritcher.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '559.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '559.9',
            'Ilmu Bumi di Geology di Dunia Extraterrestrial, Geologi di Dunia Extraterrestrial',
            NULL,
            '559.9 Ilmu Bumi di Geology di Dunia Extraterrestrial, Geologi di Dunia Extraterrestrial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '559' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":19,"raw_title":"559.9 Ilmu Bumi di Geology di Dunia Extraterrestrial, Geologi di Dunia Extraterrestrial"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.11',
            'Interior Bumi, Bagian Dalam Bumi',
            NULL,
            '551.11 Interior Bumi, Bagian Dalam Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Inti bumi, kulit bumi, mantel bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.11 Interior Bumi, Bagian Dalam Bumi"}]'::jsonb,
            2,
            'Inti bumi, kulit bumi, mantel bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.13',
            'Kerak Bumi',
            NULL,
            '551.13 Kerak Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Magma, lempeng tektonik, pergerakan benua masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.13 Kerak Bumi"}]'::jsonb,
            2,
            'Magma, lempeng tektonik, pergerakan benua masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.31',
            'Glasiologi',
            NULL,
            '551.31 Glasiologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Glasiologi: ilmu yang mempelajari sifat-sifat, formasi, pergerakan dari es."},{"type":"note","text":"Karya interdisipliner tentang es masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk salju; kelaskan di 551.5784."},{"type":"exclusion_note","text":"Jangan digunakan untuk air es; kelaskan di 553.7."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.31 Glasiologi"}]'::jsonb,
            4,
            'Glasiologi: ilmu yang mempelajari sifat-sifat, formasi, pergerakan dari es.
Karya interdisipliner tentang es masuk ke kelas ini.
Jangan digunakan untuk salju; kelaskan di 551.5784.
Jangan digunakan untuk air es; kelaskan di 553.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.36',
            'Karya Geologi tentang Air Laut',
            NULL,
            '551.36 Karya Geologi tentang Air Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.36 Karya Geologi tentang Air Laut"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.37',
            'Karya Geologi tentang Angin',
            NULL,
            '551.37 Karya Geologi tentang Angin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.37 Karya Geologi tentang Angin"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.38',
            'Karya Geologi tentang Beku',
            NULL,
            '551.38 Karya Geologi tentang Beku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.38 Karya Geologi tentang Beku"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.39',
            'Perubahan Temperatur, Perubahan Suhu',
            NULL,
            '551.39 Perubahan Temperatur, Perubahan Suhu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.39 Perubahan Temperatur, Perubahan Suhu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.41',
            'Geomorfologi, Benua-benua',
            NULL,
            '551.41 Geomorfologi, Benua-benua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Geomorfologi: ilmu tentang perubahan topografi lapisan tanah karena erosi dan proses endapan lumpur."},{"type":"note","text":"Karya komprehensif tentang rautbumi masuk ke kelas ini."},{"type":"note","text":"Begitu juga geomorfologi gurun pasir, geomorfologi padang pasir."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.41 Geomorfologi, Benua-benua"}]'::jsonb,
            4,
            'Geomorfologi: ilmu tentang perubahan topografi lapisan tanah karena erosi dan proses endapan lumpur.
Karya komprehensif tentang rautbumi masuk ke kelas ini.
Begitu juga geomorfologi gurun pasir, geomorfologi padang pasir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.42',
            'Kepulauan, Pulau dan Batu Karang',
            NULL,
            '551.42 Kepulauan, Pulau dan Batu Karang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Kepulauan, pulau, dan karang atau kepulauan dan pulau saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karang saja ; kelaskan di 551.424."},{"type":"exclusion_note","text":"Jangan digunakan untuk batu dan batu-batuan; kelaskan di 552."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.42 Kepulauan, Pulau dan Batu Karang"}]'::jsonb,
            5,
            'Kepulauan, pulau, dan karang atau kepulauan dan pulau saja masuk ke kelas ini.
Jangan digunakan untuk karang saja ; kelaskan di 551.424.
Jangan digunakan untuk batu dan batu-batuan; kelaskan di 552.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.43',
            'Dataran Tinggi',
            NULL,
            '551.43 Dataran Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.43 Dataran Tinggi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.44',
            'Lembah',
            NULL,
            '551.44 Lembah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Kanyon masuk ke kelas ini."},{"type":"note","text":"Begitu juga ngarai, jurang."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.44 Lembah"}]'::jsonb,
            5,
            'Kanyon masuk ke kelas ini.
Begitu juga ngarai, jurang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.45',
            'Dataran Rendah dan Daerah Pantai',
            NULL,
            '551.45 Dataran Rendah dan Daerah Pantai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Padang rumput, sabana, stepa, tundra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.45 Dataran Rendah dan Daerah Pantai"}]'::jsonb,
            6,
            'Padang rumput, sabana, stepa, tundra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.46',
            'Hidrosfer, Oseanografi',
            NULL,
            '551.46 Hidrosfer, Oseanografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Oseanografi: ilmu tentang lautan dan samudra."},{"type":"note","text":"Karya interdisipliner tentang laut, air laut, lautan, samudra, dan ilmu kelautan masuk ke kelas ini."},{"type":"note","text":"Begitu juga hidrografi, oseanografi fisik."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang air; kelaskan di 553.7."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.46 Hidrosfer, Oseanografi"}]'::jsonb,
            6,
            'Oseanografi: ilmu tentang lautan dan samudra.
Karya interdisipliner tentang laut, air laut, lautan, samudra, dan ilmu kelautan masuk ke kelas ini.
Begitu juga hidrografi, oseanografi fisik.
Jangan digunakan untuk karya interdisipliner tentang air; kelaskan di 553.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.47',
            'Oseanografi Dinamis',
            NULL,
            '551.47 Oseanografi Dinamis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Arus laut, gelombang laut, gelombang besar, gempa dasar laut, gelombang pasang, pasang naik, pasang surut, palung laut masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Hidrologi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.47 Oseanografi Dinamis"}]'::jsonb,
            8,
            'Arus laut, gelombang laut, gelombang besar, gempa dasar laut, gelombang pasang, pasang naik, pasang surut, palung laut masuk ke
kelas ini.
Hidrologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.48',
            'Hidrologi',
            NULL,
            '551.48 Hidrologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Hidrologi: ilmu tentang tata air."},{"type":"note","text":"Begitu juga limnologi."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang air; kelaskan di 553.7."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.48 Hidrologi"}]'::jsonb,
            8,
            'Hidrologi: ilmu tentang tata air.
Begitu juga limnologi.
Jangan digunakan untuk karya interdisipliner tentang air; kelaskan di 553.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.49',
            'Air Tanah, Air Permukaan',
            NULL,
            '551.49 Air Tanah, Air Permukaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Mata air, sumber air, sumur, oase masuk ke kelas ini."},{"type":"note","text":"Meteorologi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.49 Air Tanah, Air Permukaan"}]'::jsonb,
            9,
            'Mata air, sumber air, sumur, oase masuk ke kelas ini.
Meteorologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.51',
            'Atmosfer',
            NULL,
            '551.51 Atmosfer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang atmosfer masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang udara."},{"type":"note","text":"Begitu juga lapisan atmosfer (troposfer, magnetosfer, mesosfer, stratosfer, ionosfer)."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.51 Atmosfer"}]'::jsonb,
            9,
            'Karya komprehensif tentang atmosfer masuk ke kelas ini.
Begitu juga karya komprehensif tentang udara.
Begitu juga lapisan atmosfer (troposfer, magnetosfer, mesosfer, stratosfer, ionosfer).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.54',
            'Tekanan Atmosfer',
            NULL,
            '551.54 Tekanan Atmosfer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Gangguan atmosfer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.54 Tekanan Atmosfer"}]'::jsonb,
            9,
            'Gangguan atmosfer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.55',
            'Badai',
            NULL,
            '551.55 Badai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.55 Badai"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.57',
            'Hidrometeorologi',
            NULL,
            '551.57 Hidrometeorologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Kelembapan, kondensasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.57 Hidrometeorologi"}]'::jsonb,
            10,
            'Kelembapan, kondensasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.62',
            'Tipe-tipe Umum Iklim',
            NULL,
            '551.62 Tipe-tipe Umum Iklim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.62 Tipe-tipe Umum Iklim"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.63',
            'Perkiraan Cuaca, Laporan Cuaca',
            NULL,
            '551.63 Perkiraan Cuaca, Laporan Cuaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.63 Perkiraan Cuaca, Laporan Cuaca"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.68',
            'Pengawasan Cuaca',
            NULL,
            '551.68 Pengawasan Cuaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.68 Pengawasan Cuaca"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.69',
            'Iklim di Lokasi Tertentu',
            NULL,
            '551.69 Iklim di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Paleoklimatologi di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 551.69 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: iklim di Australia 551.6994."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.69 Iklim di Lokasi Tertentu"}]'::jsonb,
            12,
            'Paleoklimatologi di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 551.69 notasi 1 - 9 dari Tabel 2 .
Contoh: iklim di Australia 551.6994.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.71',
            'Zaman Prekambrian',
            NULL,
            '551.71 Zaman Prekambrian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Kriptozoikum, era Arkean, era Protazoikum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.71 Zaman Prekambrian"}]'::jsonb,
            13,
            'Kriptozoikum, era Arkean, era Protazoikum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.072',
            'Riset Penelitian Ilmu Bumi, Riset Penelitian Geologi',
            NULL,
            '551.072 Riset Penelitian Ilmu Bumi, Riset Penelitian Geologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Eksperimen geologi, percobaan geologi, percobaan ilmu bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.072 Riset Penelitian Ilmu Bumi, Riset Penelitian Geologi"}]'::jsonb,
            2,
            'Eksperimen geologi, percobaan geologi, percobaan ilmu bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.72',
            'Zaman Paleozoikum',
            NULL,
            '551.72 Zaman Paleozoikum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Periode Cambrian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.72 Zaman Paleozoikum"}]'::jsonb,
            13,
            'Periode Cambrian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.73',
            'Periode Ordovician dan Silurian',
            NULL,
            '551.73 Periode Ordovician dan Silurian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.73 Periode Ordovician dan Silurian"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.74',
            'Periode Devonian',
            NULL,
            '551.74 Periode Devonian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.74 Periode Devonian"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.75',
            'Periode Karboniferus dan Permian',
            NULL,
            '551.75 Periode Karboniferus dan Permian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.75 Periode Karboniferus dan Permian"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.76',
            'Zaman Mesozuikum',
            NULL,
            '551.76 Zaman Mesozuikum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Periode Trias, periode Jura masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.76 Zaman Mesozuikum"}]'::jsonb,
            13,
            'Periode Trias, periode Jura masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.77',
            'Periode Kretaseus',
            NULL,
            '551.77 Periode Kretaseus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.77 Periode Kretaseus"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.78',
            'Zaman Senazoikum, Periode Tersier',
            NULL,
            '551.78 Zaman Senazoikum, Periode Tersier',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Periode Paleosen, Eosen, Oligosen, Neosen, Miosen, Pliosen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":13,"raw_title":"551.78 Zaman Senazoikum, Periode Tersier"}]'::jsonb,
            13,
            'Periode Paleosen, Eosen, Oligosen, Neosen, Miosen, Pliosen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.79',
            'Periode Kuarter',
            NULL,
            '551.79 Periode Kuarter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.79 Periode Kuarter"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.81',
            'Stratifikasi Geologi',
            NULL,
            '551.81 Stratifikasi Geologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.81 Stratifikasi Geologi"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.82',
            'Orogeni',
            NULL,
            '551.82 Orogeni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.82 Orogeni"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.092',
            'Geologis, Ahli Ilmu Bumi, Ahli Geologi',
            NULL,
            '551.092 Geologis, Ahli Ilmu Bumi, Ahli Geologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Nomor opsional: 925.5 biografi geologis, biografi ahli ilmu bumi."},{"type":"note","text":"Geologi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":2,"raw_title":"551.092 Geologis, Ahli Ilmu Bumi, Ahli Geologi"}]'::jsonb,
            2,
            'Nomor opsional: 925.5 biografi geologis, biografi ahli ilmu bumi.
Geologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.302',
            'Erosi',
            NULL,
            '551.302 Erosi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tanah longsor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.302 Erosi"}]'::jsonb,
            3,
            'Tanah longsor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.303',
            'Sedimentasi',
            NULL,
            '551.303 Sedimentasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.303 Sedimentasi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.305',
            'Formasi Tanah, Lapisan Tanah',
            NULL,
            '551.305 Formasi Tanah, Lapisan Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":3,"raw_title":"551.305 Formasi Tanah, Lapisan Tanah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.312',
            'Gletser',
            NULL,
            '551.312 Gletser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Lapisan es masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.312 Gletser"}]'::jsonb,
            4,
            'Lapisan es masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.342',
            'Gunung Es',
            NULL,
            '551.342 Gunung Es',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.342 Gunung Es"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.344',
            'Laut Es, Laut yang Membeku',
            NULL,
            '551.344 Laut Es, Laut yang Membeku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.344 Laut Es, Laut yang Membeku"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.397'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.397',
            'Meteorit',
            NULL,
            '551.397 Meteorit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Meteor jatuh, bintang jatuh masuk ke kelas ini."},{"type":"note","text":"Begitu juga kawah meteorit."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":4,"raw_title":"551.397 Meteorit"}]'::jsonb,
            4,
            'Meteor jatuh, bintang jatuh masuk ke kelas ini.
Begitu juga kawah meteorit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.424',
            'Batu Karang',
            NULL,
            '551.424 Batu Karang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Terumbu karang masuk ke kelas ini."},{"type":"note","text":"Begitu juga atol."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.424 Batu Karang"}]'::jsonb,
            5,
            'Terumbu karang masuk ke kelas ini.
Begitu juga atol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.432',
            'Gunung, Pegunungan',
            NULL,
            '551.432 Gunung, Pegunungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.432 Gunung, Pegunungan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.434',
            'Plateau',
            NULL,
            '551.434 Plateau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.434 Plateau"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.436',
            'Bukit, Perbukitan',
            NULL,
            '551.436 Bukit, Perbukitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Lereng masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.436 Bukit, Perbukitan"}]'::jsonb,
            5,
            'Lereng masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.447'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.447',
            'Gua',
            NULL,
            '551.447 Gua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Luweng masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":5,"raw_title":"551.447 Gua"}]'::jsonb,
            5,
            'Luweng masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.456'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.456',
            'Delta',
            NULL,
            '551.456 Delta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.456 Delta"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.458'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.458',
            'Garis Pantai',
            NULL,
            '551.458 Garis Pantai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Hidrosfer, Oseanografi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.458 Garis Pantai"}]'::jsonb,
            6,
            'Hidrosfer, Oseanografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.462',
            'Sirkulasi Laut, Arus Laut',
            NULL,
            '551.462 Sirkulasi Laut, Arus Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Oseanografi dinamis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.462 Sirkulasi Laut, Arus Laut"}]'::jsonb,
            8,
            'Oseanografi dinamis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.482',
            'Danau',
            NULL,
            '551.482 Danau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang danau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.482 Danau"}]'::jsonb,
            8,
            'Karya komprehensif tentang danau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.483',
            'Sungai, Aliran Air',
            NULL,
            '551.483 Sungai, Aliran Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang sungai masuk ke kelas ini."},{"type":"note","text":"Begitu juga kolam, kali."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.483 Sungai, Aliran Air"}]'::jsonb,
            8,
            'Karya komprehensif tentang sungai masuk ke kelas ini.
Begitu juga kolam, kali.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.484',
            'Air Terjun',
            NULL,
            '551.484 Air Terjun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.484 Air Terjun"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.518'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.518',
            'Angin',
            NULL,
            '551.518 Angin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang angin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.518 Angin"}]'::jsonb,
            9,
            'Karya komprehensif tentang angin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.525'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.525',
            'Temperatur Udara, Suhu Udara',
            NULL,
            '551.525 Temperatur Udara, Suhu Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.525 Temperatur Udara, Suhu Udara"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.552',
            'Angin Ribut',
            NULL,
            '551.552 Angin Ribut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Angin topan, angin puting beliung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.552 Angin Ribut"}]'::jsonb,
            10,
            'Angin topan, angin puting beliung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.553'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.553',
            'Tornado',
            NULL,
            '551.553 Tornado',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Twister masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.553 Tornado"}]'::jsonb,
            10,
            'Twister masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.554'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.554',
            'Petir',
            NULL,
            '551.554 Petir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Guruh, guntur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.554 Petir"}]'::jsonb,
            10,
            'Guruh, guntur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.555'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.555',
            'Badai Salju',
            NULL,
            '551.555 Badai Salju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"exclusion_note","text":"Jangan digunakan untuk salju; kelaskan di 551.5784."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.555 Badai Salju"}]'::jsonb,
            10,
            'Jangan digunakan untuk salju; kelaskan di 551.5784.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.565'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.565',
            'Fenomena Optikal Atmosfer, Fenomena Optik Atmosfer, Langit',
            NULL,
            '551.565 Fenomena Optikal Atmosfer, Fenomena Optik Atmosfer, Langit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Fatamorgana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.565 Fenomena Optikal Atmosfer, Fenomena Optik Atmosfer, Langit"}]'::jsonb,
            10,
            'Fatamorgana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.567'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.567',
            'Pelangi, Bianglala',
            NULL,
            '551.567 Pelangi, Bianglala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.567 Pelangi, Bianglala"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.575'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.575',
            'Kabut dan Halimun',
            NULL,
            '551.575 Kabut dan Halimun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.575 Kabut dan Halimun"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.576'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.576',
            'Awan',
            NULL,
            '551.576 Awan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Jenis-jenis awan (kumulus nimbus, sirrus, stratus, dan lain-lain) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.576 Awan"}]'::jsonb,
            11,
            'Jenis-jenis awan (kumulus nimbus, sirrus, stratus, dan lain-lain) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.577'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.577',
            'Hujan',
            NULL,
            '551.577 Hujan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Curah hujan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.577 Hujan"}]'::jsonb,
            11,
            'Curah hujan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.579'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.579',
            'Survei Salju',
            NULL,
            '551.579 Survei Salju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.579 Survei Salju"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.792',
            'Periode Pleistosen, Zaman Es',
            NULL,
            '551.792 Periode Pleistosen, Zaman Es',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.792 Periode Pleistosen, Zaman Es"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.793',
            'Periode Helosen',
            NULL,
            '551.793 Periode Helosen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Periode Postglasial, periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"551.793 Periode Helosen"}]'::jsonb,
            14,
            'Periode Postglasial, periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4613',
            'Samudra Atlantik',
            NULL,
            '551.4613 Samudra Atlantik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.4613 Samudra Atlantik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4614',
            'Samudra Pasifik',
            NULL,
            '551.4614 Samudra Pasifik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Lautan Teduh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.4614 Samudra Pasifik"}]'::jsonb,
            7,
            'Lautan Teduh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4615'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4615',
            'Samudra HIndia, Lautan Hindia',
            NULL,
            '551.4615 Samudra HIndia, Lautan Hindia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Lautan Indonesia, Samudra Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.4615 Samudra HIndia, Lautan Hindia"}]'::jsonb,
            7,
            'Lautan Indonesia, Samudra Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4617'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4617',
            'Perairan Antarktik, Perairan Antarktika',
            NULL,
            '551.4617 Perairan Antarktik, Perairan Antarktika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Laut Kutub Selatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.4617 Perairan Antarktik, Perairan Antarktika"}]'::jsonb,
            7,
            'Laut Kutub Selatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4618'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4618',
            'Lagoon, Laguna',
            NULL,
            '551.4618 Lagoon, Laguna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Muara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.4618 Lagoon, Laguna"}]'::jsonb,
            6,
            'Muara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4637'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4637',
            'Tsunami',
            NULL,
            '551.4637 Tsunami',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.4637 Tsunami"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.4664'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.4664',
            'Salinitas Laut',
            NULL,
            '551.4664 Salinitas Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Kandungan kadar garam air laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":8,"raw_title":"551.4664 Salinitas Laut"}]'::jsonb,
            8,
            'Kandungan kadar garam air laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5113',
            'Debu',
            NULL,
            '551.5113 Debu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.5113 Debu"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5142',
            'Lapisan Ozon',
            NULL,
            '551.5142 Lapisan Ozon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.5142 Lapisan Ozon"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5184'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5184',
            'Angin Muson',
            NULL,
            '551.5184 Angin Muson',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.518' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Angin lokal masuk ke kelas ini."},{"type":"example","text":"Contoh: chinooks, angin-angin lokal di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":9,"raw_title":"551.5184 Angin Muson"}]'::jsonb,
            9,
            'Angin lokal masuk ke kelas ini.
Contoh: chinooks, angin-angin lokal di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5632',
            'Kilat',
            NULL,
            '551.5632 Kilat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Api Santo Elmo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.5632 Kilat"}]'::jsonb,
            10,
            'Api Santo Elmo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5744'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5744',
            'Embun',
            NULL,
            '551.5744 Embun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":10,"raw_title":"551.5744 Embun"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5772',
            'Hujan dan Curah Hujan di Lokasi Tertentu',
            NULL,
            '551.5772 Hujan dan Curah Hujan di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 551.5772 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: curah hujan di Nigeria 551.5772669."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.5772 Hujan dan Curah Hujan di Lokasi Tertentu"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 551.5772 notasi 1 - 9 dari Tabel 2 .
Contoh: curah hujan di Nigeria 551.5772669.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5784'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5784',
            'Salju',
            NULL,
            '551.5784 Salju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Lapisan salju, icicles masuk ke kelas ini."},{"type":"note","text":"Icicles: untaian tetesan air yang membeku karena suhu yang sangat dingin."},{"type":"exclusion_note","text":"Jangan kelaskan untuk badai salju; kelaskan di 551.54."},{"type":"exclusion_note","text":"Jangan digunakan untuk es; kelaskan di 553.7."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.5784 Salju"}]'::jsonb,
            11,
            'Lapisan salju, icicles masuk ke kelas ini.
Icicles: untaian tetesan air yang membeku karena suhu yang sangat dingin.
Jangan kelaskan untuk badai salju; kelaskan di 551.54.
Jangan digunakan untuk es; kelaskan di 553.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.6092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.6092',
            'Ahli Klimatologi',
            NULL,
            '551.6092 Ahli Klimatologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.6092 Ahli Klimatologi"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.46132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.46132',
            'Samudra Arktik',
            NULL,
            '551.46132 Samudra Arktik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Laut Kutub Utara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.46132 Samudra Arktik"}]'::jsonb,
            6,
            'Laut Kutub Utara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.46138'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.46138',
            'Laut Tengah',
            NULL,
            '551.46138 Laut Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.46138 Laut Tengah"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.65598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.65598',
            'Perkiraan Cuaca di Indonesia, Laporan Cuaca di Indonesia',
            NULL,
            '551.65598 Perkiraan Cuaca di Indonesia, Laporan Cuaca di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 551.65 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perkiraan cuaca di Kota Medan 551.655981211, laporan cuaca di Kota Palangka Raya 551.655983441."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.65598 Perkiraan Cuaca di Indonesia, Laporan Cuaca di Indonesia"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 551.65 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perkiraan cuaca di Kota Medan 551.655981211, laporan cuaca di Kota Palangka Raya 551.655983441.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.69598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.69598',
            'Iklim di Indonesia',
            NULL,
            '551.69598 Iklim di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.69' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 551.69 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: iklim di Pontianak dan sekitarnya 551.69598323."},{"type":"note","text":"Geologi Historis"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":12,"raw_title":"551.69598 Iklim di Indonesia"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 551.69 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: iklim di Pontianak dan sekitarnya 551.69598323.
Geologi Historis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461334',
            'Laut Baltik',
            NULL,
            '551.461334 Laut Baltik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.461334 Laut Baltik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461364',
            'Teluk Meksiko',
            NULL,
            '551.461364 Teluk Meksiko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":6,"raw_title":"551.461364 Teluk Meksiko"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461365',
            'Laut Karibia',
            NULL,
            '551.461365 Laut Karibia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461365 Laut Karibia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461385',
            'Laut Adriatik',
            NULL,
            '551.461385 Laut Adriatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461385 Laut Adriatik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461389'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461389',
            'Laut Hitam',
            NULL,
            '551.461389 Laut Hitam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.46138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461389 Laut Hitam"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461472',
            'Laut Cina Selatan',
            NULL,
            '551.461472 Laut Cina Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461472 Laut Cina Selatan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461473',
            'Laut-laut di Kepulauan Nusantara',
            NULL,
            '551.461473 Laut-laut di Kepulauan Nusantara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Laut Jawa, Laut Banda, Laut Sulawesi, Laut Maluku, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461473 Laut-laut di Kepulauan Nusantara"}]'::jsonb,
            7,
            'Laut Jawa, Laut Banda, Laut Sulawesi, Laut Maluku, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461475',
            'Laut Arafura, Laut Aru',
            NULL,
            '551.461475 Laut Arafura, Laut Aru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461475 Laut Arafura, Laut Aru"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461533'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461533',
            'Laut Merah',
            NULL,
            '551.461533 Laut Merah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4615' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461533 Laut Merah"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461535'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461535',
            'Teluk Persia',
            NULL,
            '551.461535 Teluk Persia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4615' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461535 Teluk Persia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.461565'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.461565',
            'Laut Andaman',
            NULL,
            '551.461565 Laut Andaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.4615' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":7,"raw_title":"551.461565 Laut Andaman"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '551.5772598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '551.5772598',
            'Hujan dan Curah Hujan di Indonesia',
            NULL,
            '551.5772598 Hujan dan Curah Hujan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '551.5772' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 551.5772 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: curah hujan di Kabupaten Bogor dan sekitarnya 551.5772598241."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":11,"raw_title":"551.5772598 Hujan dan Curah Hujan di Indonesia"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 551.5772 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: curah hujan di Kabupaten Bogor dan sekitarnya 551.5772598241.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '552.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '552.09598',
            'Batu-batuan di Indonesia',
            NULL,
            '552.09598 Batu-batuan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '552.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Tambahkan pada nomor dasar 552.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: batu-batuan di Martapura Kabupaten Banjar Kalimantan Selatan 552.095983614."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":14,"raw_title":"552.09598 Batu-batuan di Indonesia"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 552.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: batu-batuan di Martapura Kabupaten Banjar Kalimantan Selatan 552.095983614.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.24',
            'Batubara',
            NULL,
            '553.24 Batubara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang batubara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.24 Batubara"}]'::jsonb,
            16,
            'Karya komprehensif tentang batubara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.26',
            'Grafit',
            NULL,
            '553.26 Grafit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang grafit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.26 Grafit"}]'::jsonb,
            16,
            'Karya komprehensif tentang grafit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.27',
            'Aspal',
            NULL,
            '553.27 Aspal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang aspal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.27 Aspal"}]'::jsonb,
            16,
            'Karya komprehensif tentang aspal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.28',
            'Minyak Bumi',
            NULL,
            '553.28 Minyak Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang minyak bumi masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang petroleum geologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga minyak mentah."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.28 Minyak Bumi"}]'::jsonb,
            16,
            'Karya komprehensif tentang minyak bumi masuk ke kelas ini.
Karya komprehensif tentang petroleum geologi masuk ke kelas ini.
Begitu juga minyak mentah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.29',
            'Fosil Resin',
            NULL,
            '553.29 Fosil Resin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.29 Fosil Resin"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.61',
            'Tanah Liat',
            NULL,
            '553.61 Tanah Liat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang tanah liat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.61 Tanah Liat"}]'::jsonb,
            17,
            'Karya komprehensif tentang tanah liat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.62',
            'Pasir dan Kerikil',
            NULL,
            '553.62 Pasir dan Kerikil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang pasir masuk ke kelas ini."},{"type":"note","text":"Begitu juga pasir kuarsa."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.62 Pasir dan Kerikil"}]'::jsonb,
            17,
            'Karya komprehensif tentang pasir masuk ke kelas ini.
Begitu juga pasir kuarsa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.63',
            'Garam',
            NULL,
            '553.63 Garam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Borat, gipsum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.63 Garam"}]'::jsonb,
            17,
            'Borat, gipsum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.64',
            'Nitrat dan Fosfat',
            NULL,
            '553.64 Nitrat dan Fosfat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.64 Nitrat dan Fosfat"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.92',
            'Hidrogen',
            NULL,
            '553.92 Hidrogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang hidrogen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"553.92 Hidrogen"}]'::jsonb,
            18,
            'Karya komprehensif tentang hidrogen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.93',
            'Nitrogen',
            NULL,
            '553.93 Nitrogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang nitrogen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"553.93 Nitrogen"}]'::jsonb,
            18,
            'Karya komprehensif tentang nitrogen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.94',
            'Oksigen',
            NULL,
            '553.94 Oksigen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang oksigen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"553.94 Oksigen"}]'::jsonb,
            18,
            'Karya komprehensif tentang oksigen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.95',
            'Klorin dan Fluorin',
            NULL,
            '553.95 Klorin dan Fluorin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"553.95 Klorin dan Fluorin"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.97',
            'Gas Berharga',
            NULL,
            '553.97 Gas Berharga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Radon, helium masuk ke kelas ini."},{"type":"note","text":"Ilmu Bumi di Lokasi Tertentu"}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":18,"raw_title":"553.97 Gas Berharga"}]'::jsonb,
            18,
            'Radon, helium masuk ke kelas ini.
Ilmu Bumi di Lokasi Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.285',
            'Gas Alam',
            NULL,
            '553.285 Gas Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.28' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang gas alam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":16,"raw_title":"553.285 Gas Alam"}]'::jsonb,
            16,
            'Karya komprehensif tentang gas alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '553.668'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '553.668',
            'Belerang',
            NULL,
            '553.668 Belerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '553.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Bumi"},{"type":"note","text":"Karya komprehensif tentang belerang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 550-559.pdf","page":17,"raw_title":"553.668 Belerang"}]'::jsonb,
            17,
            'Karya komprehensif tentang belerang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 550–559 (Ilmu Bumi / Geosains) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
