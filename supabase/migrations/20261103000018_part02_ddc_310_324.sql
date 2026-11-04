-- ====================================================================
-- Maktabah Elektronik — DDC 310–319 (Statistik Umum) & 320–324 (Politik & Partai) (Bagian 02 dari 16)
-- Total Entri: 157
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '310'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '310',
            'Koleksi Statistik Umum',
            NULL,
            '310 Koleksi Statistik Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"},{"type":"note","text":"Statistik dengan subjek tertentu ditambah notasi -021 dari Tabel 1 masuk ke kelas ini."},{"type":"example","text":"Contoh: statistik komputer 004.021, statistik ekonomi 330.021, statistik pelanggaran kejahatan 364.1021, statistik pendidikan 370.21,"},{"type":"note","text":"statistik bisnis 650.021, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":1,"raw_title":"310 Koleksi Statistik Umum"}]'::jsonb,
            1,
            'Statistik dengan subjek tertentu ditambah notasi -021 dari Tabel 1 masuk ke kelas ini.
Contoh: statistik komputer 004.021, statistik ekonomi 330.021, statistik pelanggaran kejahatan 364.1021, statistik pendidikan 370.21,
statistik bisnis 650.021, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320',
            'Ilmu Politik dan Ilmu Pemerintahan',
            NULL,
            '320 Ilmu Politik dan Ilmu Pemerintahan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ilmu kenegaraan, ilmu perpolitikan, ilmu tata negara masuk ke kelas ini."},{"type":"note","text":"Begitu juga kybernologi."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320 Ilmu Politik dan Ilmu Pemerintahan"}]'::jsonb,
            1,
            'Ilmu kenegaraan, ilmu perpolitikan, ilmu tata negara masuk ke kelas ini.
Begitu juga kybernologi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '311',
            'Tidak digunakan',
            NULL,
            '311 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":1,"raw_title":"311 Tidak digunakan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '312',
            'Tidak digunakan',
            NULL,
            '312 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":1,"raw_title":"312 Tidak digunakan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '313',
            'Tidak digunakan',
            NULL,
            '313 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"},{"type":"note","text":"Statistik Umum di Lokasi Tertentu"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":1,"raw_title":"313 Tidak digunakan"}]'::jsonb,
            1,
            'Statistik Umum di Lokasi Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '314',
            'Koleksi Statistik Umum di Eropa',
            NULL,
            '314 Koleksi Statistik Umum di Eropa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":1,"raw_title":"314 Koleksi Statistik Umum di Eropa"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '314 - 319'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '314 - 319',
            'Statistik Umum di Lokasi Tertentu',
            NULL,
            '314 - 319 Statistik Umum di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 31 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: statistik umum di Inggris 314.2, statistik umum di Prancis 314.4, statistik umum di Belanda 314.92, statistik umum di Amerika"},{"type":"note","text":"Serikat 317.3, statistik umum di Suriname 318.83, statistik umum di Australia 319.4."}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":1,"raw_title":"314 - 319 Statistik Umum di Lokasi Tertentu"}]'::jsonb,
            1,
            'Tambahkan pada nomor dasar 31 notasi 4 - 9 dari Tabel 2 .
Contoh: statistik umum di Inggris 314.2, statistik umum di Prancis 314.4, statistik umum di Belanda 314.92, statistik umum di Amerika
Serikat 317.3, statistik umum di Suriname 318.83, statistik umum di Australia 319.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '315',
            'Koleksi Statistik Umum di Asia',
            NULL,
            '315 Koleksi Statistik Umum di Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"315 Koleksi Statistik Umum di Asia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '316',
            'Koleksi Statistik Umum di Afrika',
            NULL,
            '316 Koleksi Statistik Umum di Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"316 Koleksi Statistik Umum di Afrika"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '317'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '317',
            'Koleksi Statistik Umum di Amerika Utara',
            NULL,
            '317 Koleksi Statistik Umum di Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"317 Koleksi Statistik Umum di Amerika Utara"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '318'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '318',
            'Koleksi Statistik Umum di Amerika Selatan',
            NULL,
            '318 Koleksi Statistik Umum di Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"318 Koleksi Statistik Umum di Amerika Selatan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '319'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '319',
            'Koleksi Statistik Umum di Area Lainnya',
            NULL,
            '319 Koleksi Statistik Umum di Area Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '310' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"319 Koleksi Statistik Umum di Area Lainnya"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.01',
            'Filsafat dan Teori Ilmu Politik, Filsafat dan Teori Ilmu Pemerintahan',
            NULL,
            '320.01 Filsafat dan Teori Ilmu Politik, Filsafat dan Teori Ilmu Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.01 Filsafat dan Teori Ilmu Politik, Filsafat dan Teori Ilmu Pemerintahan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.1',
            'Negara',
            NULL,
            '320.1 Negara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.1 Negara"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.01 - 320.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.01 - 320.09',
            'Subdivisi Standar dari Ilmu Politik dan Ilmu Pemerintahan',
            NULL,
            '320.01 - 320.09 Subdivisi Standar dari Ilmu Politik dan Ilmu Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.01 - 320.09 Subdivisi Standar dari Ilmu Politik dan Ilmu Pemerintahan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.03',
            'Kamus Ilmu Politik, Ensiklopedia Ilmu Politik, Konkordans Ilmu Politik',
            NULL,
            '320.03 Kamus Ilmu Politik, Ensiklopedia Ilmu Politik, Konkordans Ilmu Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kamus ilmu pemerintahan, ensiklopedia ilmu pemerintahan, konkordans ilmu pemerintahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.03 Kamus Ilmu Politik, Ensiklopedia Ilmu Politik, Konkordans Ilmu Politik"}]'::jsonb,
            1,
            'Kamus ilmu pemerintahan, ensiklopedia ilmu pemerintahan, konkordans ilmu pemerintahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.3',
            'Perbandingan Pemerintahan',
            NULL,
            '320.3 Perbandingan Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.3 Perbandingan Pemerintahan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.4',
            'Struktur dan Fungsi Pemerintahan',
            NULL,
            '320.4 Struktur dan Fungsi Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ilmu kewarganegaraan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.4 Struktur dan Fungsi Pemerintahan"}]'::jsonb,
            3,
            'Ilmu kewarganegaraan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.05',
            'Terbitan Berseri Ilmu Politik, Terbitan Berkala Ilmu Politik',
            NULL,
            '320.05 Terbitan Berseri Ilmu Politik, Terbitan Berkala Ilmu Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Majalah politik, jurnal politik, buletin ilmu politik, majalah ilmu pemerintahan, jurnal ilmu pemerintahan, buletin ilmu pemerintahan masuk"},{"type":"note","text":"ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.05 Terbitan Berseri Ilmu Politik, Terbitan Berkala Ilmu Politik"}]'::jsonb,
            1,
            'Majalah politik, jurnal politik, buletin ilmu politik, majalah ilmu pemerintahan, jurnal ilmu pemerintahan, buletin ilmu pemerintahan masuk
ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.5',
            'Ideologi Politik',
            NULL,
            '320.5 Ideologi Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"exclusion_note","text":"Jangan digunakan untuk ideologi partai politik; kelaskan di 324.23."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.5 Ideologi Politik"}]'::jsonb,
            3,
            'Jangan digunakan untuk ideologi partai politik; kelaskan di 324.23.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.06',
            'Organisasi dan Manajemen Politik, Organisasi dan Manajemen Pemerintahan',
            NULL,
            '320.06 Organisasi dan Manajemen Politik, Organisasi dan Manajemen Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"exclusion_note","text":"Jangan digunakan untuk organisasi partai politik; kelaskan di 324.2."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.06 Organisasi dan Manajemen Politik, Organisasi dan Manajemen Pemerintahan"}]'::jsonb,
            2,
            'Jangan digunakan untuk organisasi partai politik; kelaskan di 324.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.6',
            'Keputusan Politik, Kebijakan Publik',
            NULL,
            '320.6 Keputusan Politik, Kebijakan Publik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.6 Keputusan Politik, Kebijakan Publik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.07',
            'Pendidikan Ilmu Politik, Pendidikan Ilmu Pemerintahan, Pelatihan Ilmu Politik, Pelatihan Ilmu Pemerintahan',
            NULL,
            '320.07 Pendidikan Ilmu Politik, Pendidikan Ilmu Pemerintahan, Pelatihan Ilmu Politik, Pelatihan Ilmu Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pendidikan politik, pelatihan politik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.07 Pendidikan Ilmu Politik, Pendidikan Ilmu Pemerintahan, Pelatihan Ilmu Politik, Pelatihan Ilmu Pemerintahan"}]'::jsonb,
            2,
            'Pendidikan politik, pelatihan politik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.8',
            'Pemerintahan Lokal',
            NULL,
            '320.8 Pemerintahan Lokal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hubungan antara pemerintah lokal dengan pemerintah provinsi atau pemerintah pusat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.8 Pemerintahan Lokal"}]'::jsonb,
            6,
            'Hubungan antara pemerintah lokal dengan pemerintah provinsi atau pemerintah pusat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.09',
            'Sejarah Ilmu Politik, Sejarah Ilmu Pemerintahan, Lokasi Geografis Tertentu Ilmu Politik, Lokasi Geografis Tertentu Ilmu',
            NULL,
            '320.09 Sejarah Ilmu Politik, Sejarah Ilmu Pemerintahan, Lokasi Geografis Tertentu Ilmu Politik, Lokasi Geografis Tertentu Ilmu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pemerintahan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ilmu politik dan ilmu pemerintahan di Indonesia 320.09598, sejarah ilmu politik dan ilmu pemerintahan di indonesia 320.09598."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.09 Sejarah Ilmu Politik, Sejarah Ilmu Pemerintahan, Lokasi Geografis Tertentu Ilmu Politik, Lokasi Geografis Tertentu Ilmu"}]'::jsonb,
            2,
            'Pemerintahan
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ilmu politik dan ilmu pemerintahan di Indonesia 320.09598, sejarah ilmu politik dan ilmu pemerintahan di indonesia 320.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.9',
            'Situasi dan Kondisi Politik',
            NULL,
            '320.9 Situasi dan Kondisi Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"320.9 Situasi dan Kondisi Politik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.021',
            'Statistik Ilmu Politik, Statistik Ilmu Pemerintahan',
            NULL,
            '320.021 Statistik Ilmu Politik, Statistik Ilmu Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.021 Statistik Ilmu Politik, Statistik Ilmu Pemerintahan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.025',
            'Direktori Ilmu Politik, Direktori Ilmu Pemerintahan',
            NULL,
            '320.025 Direktori Ilmu Politik, Direktori Ilmu Pemerintahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.025 Direktori Ilmu Politik, Direktori Ilmu Pemerintahan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.41 - 320.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.41 - 320.49',
            'Struktur Pemerintahan di Negara Tertentu',
            NULL,
            '320.41 - 320.49 Struktur Pemerintahan di Negara Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 320.4 notasi 1 - 9 Tabel 2 ."},{"type":"example","text":"Contoh: struktur pemerintahan di Kuba 320.47291."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.41 - 320.49 Struktur Pemerintahan di Negara Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 320.4 notasi 1 - 9 Tabel 2 .
Contoh: struktur pemerintahan di Kuba 320.47291.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.91 - 320.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.91 - 320.99',
            'Situasi dan Kondisi Politik di Lokasi Tertentu',
            NULL,
            '320.91 - 320.99 Situasi dan Kondisi Politik di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 320.9 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: situasi dan kondisi politik di Iraq 320.9567, situasi dan kondisi politik di Mesir 320.962."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"320.91 - 320.99 Situasi dan Kondisi Politik di Lokasi Tertentu"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 320.9 notasi 01 - 9 dari Tabel 2 .
Contoh: situasi dan kondisi politik di Iraq 320.9567, situasi dan kondisi politik di Mesir 320.962.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.901 - 320.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.901 - 320.905',
            'Sejarah Situasi dan Kondisi Politik',
            NULL,
            '320.901 - 320.905 Sejarah Situasi dan Kondisi Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 320.9 notasi 01 - 9 dari Tabel 1 ."},{"type":"example","text":"Contoh: kondisi politik pada abad ke-20 320.904 (bukan 320.90904)."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"320.901 - 320.905 Sejarah Situasi dan Kondisi Politik"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 320.9 notasi 01 - 9 dari Tabel 1 .
Contoh: kondisi politik pada abad ke-20 320.904 (bukan 320.90904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.54093 - 320.54099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.54093 - 320.54099',
            'Nasionalisme di Lokasi Tertentu',
            NULL,
            '320.54093 - 320.54099 Nasionalisme di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 320.5409 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: nasionalisme Swedia 320.5409485, nasionalisme Malaysia 320.54095951."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.54093 - 320.54099 Nasionalisme di Lokasi Tertentu"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 320.5409 notasi 3 - 9 dari Tabel 2 .
Contoh: nasionalisme Swedia 320.5409485, nasionalisme Malaysia 320.54095951.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321',
            'Sistem Pemerintahan dan Sistem Negara',
            NULL,
            '321 Sistem Pemerintahan dan Sistem Negara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Jenis negara, bentuk negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"321 Sistem Pemerintahan dan Sistem Negara"}]'::jsonb,
            7,
            'Jenis negara, bentuk negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '322',
            'Hubungan Negara dengan Kelompok Sosial yang Terorganisir',
            NULL,
            '322 Hubungan Negara dengan Kelompok Sosial yang Terorganisir',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hubungan negara dengan lembaga keagamaan, hubungan negara dengan gerakan perburuhan, hubungan negara dengan institusi"},{"type":"note","text":"bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"322 Hubungan Negara dengan Kelompok Sosial yang Terorganisir"}]'::jsonb,
            10,
            'Hubungan negara dengan lembaga keagamaan, hubungan negara dengan gerakan perburuhan, hubungan negara dengan institusi
bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323',
            'Hak-hak Warga Sipil, Hak-hak Warga Negara, Hak-hak Politik',
            NULL,
            '323 Hak-hak Warga Sipil, Hak-hak Warga Negara, Hak-hak Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hak asasi manusia/HAM, hak politik, kebebasan berpolitik, kebebasan individu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"323 Hak-hak Warga Sipil, Hak-hak Warga Negara, Hak-hak Politik"}]'::jsonb,
            10,
            'Hak asasi manusia/HAM, hak politik, kebebasan berpolitik, kebebasan individu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324',
            'Proses Politik, Pemilihan',
            NULL,
            '324 Proses Politik, Pemilihan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Karya komprehensif tentang pemilihan umum/pemilu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang kampanye pemilu; kelaskan di 324.9."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"324 Proses Politik, Pemilihan"}]'::jsonb,
            14,
            'Karya komprehensif tentang pemilihan umum/pemilu masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang kampanye pemilu; kelaskan di 324.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '315.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '315.9',
            'Koleksi Statistik Umum di Asia Tenggara',
            NULL,
            '315.9 Koleksi Statistik Umum di Asia Tenggara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '315' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"315.9 Koleksi Statistik Umum di Asia Tenggara"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.11',
            'Teori-teori Dasar Negara',
            NULL,
            '320.11 Teori-teori Dasar Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kontrak sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.11 Teori-teori Dasar Negara"}]'::jsonb,
            2,
            'Kontrak sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.12',
            'Teritorial, Geopolitik',
            NULL,
            '320.12 Teritorial, Geopolitik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Karya komprehensif tentang geopolitik masuk ke kelas ini."},{"type":"note","text":"Begitu juga politik perbatasan negara, politik teritorial."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.12 Teritorial, Geopolitik"}]'::jsonb,
            2,
            'Karya komprehensif tentang geopolitik masuk ke kelas ini.
Begitu juga politik perbatasan negara, politik teritorial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.014',
            'Komunikasi Politik, Propaganda Politik',
            NULL,
            '320.014 Komunikasi Politik, Propaganda Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Komunikasi pemerintahan, propaganda pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":1,"raw_title":"320.014 Komunikasi Politik, Propaganda Politik"}]'::jsonb,
            1,
            'Komunikasi pemerintahan, propaganda pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.15',
            'Kedaulatan',
            NULL,
            '320.15 Kedaulatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.15 Kedaulatan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.51',
            'Liberalisme',
            NULL,
            '320.51 Liberalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi liberal, paham liberal, politik liberal masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk liberalisme kapitalisme sebagai sistem ekonomi; kelaskan di 330.112."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.51 Liberalisme"}]'::jsonb,
            3,
            'Ideologi liberal, paham liberal, politik liberal masuk ke kelas ini.
Jangan digunakan untuk liberalisme kapitalisme sebagai sistem ekonomi; kelaskan di 330.112.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.52',
            'Konservatisme',
            NULL,
            '320.52 Konservatisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi konservatif, paham konservatif, politik konservatif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.52 Konservatisme"}]'::jsonb,
            4,
            'Ideologi konservatif, paham konservatif, politik konservatif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.53',
            'Kolektivisme dan Fasisme',
            NULL,
            '320.53 Kolektivisme dan Fasisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi kolektivisme dan fasisme atau ideologi kolektivisme saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga gerakan kiri baru, radikalisme, totalitarianisme, authoritarianisme."},{"type":"exclusion_note","text":"Jangan digunakan untuk ideologi fasisme saja; kelaskan di 320.533."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.53 Kolektivisme dan Fasisme"}]'::jsonb,
            4,
            'Ideologi kolektivisme dan fasisme atau ideologi kolektivisme saja masuk ke kelas ini.
Begitu juga gerakan kiri baru, radikalisme, totalitarianisme, authoritarianisme.
Jangan digunakan untuk ideologi fasisme saja; kelaskan di 320.533.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.54',
            'Nasionalisme',
            NULL,
            '320.54 Nasionalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi nasionalis, paham nasionalis, politik nasionalis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.54 Nasionalisme"}]'::jsonb,
            5,
            'Ideologi nasionalis, paham nasionalis, politik nasionalis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.55',
            'Ideologi Berbasis Agama',
            NULL,
            '320.55 Ideologi Berbasis Agama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.55 Ideologi Berbasis Agama"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.57',
            'Anarkisme',
            NULL,
            '320.57 Anarkisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi anarkis, paham anarkis, politik anarkis masuk ke kelas ini."},{"type":"note","text":"Begitu juga ideologi Machiavelli, paham Machiavelli, politik Machiavelli."},{"type":"exclusion_note","text":"Jangan digunakan untuk anarkisme sebagai sistem ekonomi; kelaskan di 335.8."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.57 Anarkisme"}]'::jsonb,
            6,
            'Ideologi anarkis, paham anarkis, politik anarkis masuk ke kelas ini.
Begitu juga ideologi Machiavelli, paham Machiavelli, politik Machiavelli.
Jangan digunakan untuk anarkisme sebagai sistem ekonomi; kelaskan di 335.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.58',
            'Ideologi Politik Berbasis Lingkungan',
            NULL,
            '320.58 Ideologi Politik Berbasis Lingkungan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ekologisme, environmentalisme, politik hijau masuk ke kelas ini."},{"type":"note","text":"Keputusan Politik, Kebijakan Publik"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.58 Ideologi Politik Berbasis Lingkungan"}]'::jsonb,
            6,
            'Ekologisme, environmentalisme, politik hijau masuk ke kelas ini.
Keputusan Politik, Kebijakan Publik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.072',
            'Riset Penelitian Ilmu Politik, Eksperimen Ilmu Politik',
            NULL,
            '320.072 Riset Penelitian Ilmu Politik, Eksperimen Ilmu Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Riset penelitian ilmu pemerintahan, eksperimen ilmu pemerintahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.072 Riset Penelitian Ilmu Politik, Eksperimen Ilmu Politik"}]'::jsonb,
            2,
            'Riset penelitian ilmu pemerintahan, eksperimen ilmu pemerintahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.83',
            'Pemerintahan Tingkat Menengah',
            NULL,
            '320.83 Pemerintahan Tingkat Menengah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"320.83 Pemerintahan Tingkat Menengah"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.092',
            'Politikus, Ahli Politik',
            NULL,
            '320.092 Politikus, Ahli Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Nomor opsional: 923.2 biografi politikus, biografi ahli politik."},{"type":"note","text":"Negara"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":2,"raw_title":"320.092 Politikus, Ahli Politik"}]'::jsonb,
            2,
            'Nomor opsional: 923.2 biografi politikus, biografi ahli politik.
Negara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.404',
            'Pemisahan Kekuasaan',
            NULL,
            '320.404 Pemisahan Kekuasaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.404 Pemisahan Kekuasaan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.561'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.561',
            'Multikulturalisme',
            NULL,
            '320.561 Multikulturalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi multikultural, paham multikultural, politik multikultural masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.561 Multikulturalisme"}]'::jsonb,
            6,
            'Ideologi multikultural, paham multikultural, politik multikultural masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.569'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.569',
            'Rasisme',
            NULL,
            '320.569 Rasisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi rasis, paham rasis, politik rasis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.569 Rasisme"}]'::jsonb,
            6,
            'Ideologi rasis, paham rasis, politik rasis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.859'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.859',
            'Aneksasi',
            NULL,
            '320.859 Aneksasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"320.859 Aneksasi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.4598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.4598',
            'Struktur Pemerintahan di Indonesia',
            NULL,
            '320.4598 Struktur Pemerintahan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Struktur pemerintahan Indonesia, ilmu kewarganegaraan di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga wawasan nusantara, wawasan kebangsaan Indonesia."},{"type":"note","text":"Ideologi Politik"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":3,"raw_title":"320.4598 Struktur Pemerintahan di Indonesia"}]'::jsonb,
            3,
            'Struktur pemerintahan Indonesia, ilmu kewarganegaraan di Indonesia masuk ke kelas ini.
Begitu juga wawasan nusantara, wawasan kebangsaan Indonesia.
Ideologi Politik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.5662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.5662',
            'Populisme',
            NULL,
            '320.5662 Populisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi populis, paham populis, politik populis masuk ke kelas ini."},{"type":"note","text":"Begitu juga politik pencitraan."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.5662 Populisme"}]'::jsonb,
            6,
            'Ideologi populis, paham populis, politik populis masuk ke kelas ini.
Begitu juga politik pencitraan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.9598',
            'Situasi dan Kondisi Politik di Indonesia',
            NULL,
            '320.9598 Situasi dan Kondisi Politik di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Keadaan politik di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 320.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: situasi dan kondisi politik di Provinsi Papua 320.959881."},{"type":"note","text":"Sistem Pemerintahan dan Sistem Negara"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"320.9598 Situasi dan Kondisi Politik di Indonesia"}]'::jsonb,
            7,
            'Keadaan politik di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 320.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: situasi dan kondisi politik di Provinsi Papua 320.959881.
Sistem Pemerintahan dan Sistem Negara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.560968'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.560968',
            'Apartheid',
            NULL,
            '320.560968 Apartheid',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi apartheid, paham apartheid, politik apartheid masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":6,"raw_title":"320.560968 Apartheid"}]'::jsonb,
            6,
            'Ideologi apartheid, paham apartheid, politik apartheid masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.001',
            'Filsafat dan Teori Sistem Pemerintahan dan Sistem Negara',
            NULL,
            '321.001 Filsafat dan Teori Sistem Pemerintahan dan Sistem Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.001 Filsafat dan Teori Sistem Pemerintahan dan Sistem Negara"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.01',
            'Negara Serikat',
            NULL,
            '321.01 Negara Serikat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.01 Negara Serikat"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.1',
            'Pemerintahan Berbasis Kekuasaan Keluarga',
            NULL,
            '321.1 Pemerintahan Berbasis Kekuasaan Keluarga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pemerintahan zaman prasejarah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.1 Pemerintahan Berbasis Kekuasaan Keluarga"}]'::jsonb,
            9,
            'Pemerintahan zaman prasejarah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.001 - 321.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.001 - 321.009',
            'Subdivisi Standar dari Sistem Pemerintahan dan Sistem Negara',
            NULL,
            '321.001 - 321.009 Subdivisi Standar dari Sistem Pemerintahan dan Sistem Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":7,"raw_title":"321.001 - 321.009 Subdivisi Standar dari Sistem Pemerintahan dan Sistem Negara"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.02',
            'Federasi',
            NULL,
            '321.02 Federasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Konfederasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.02 Federasi"}]'::jsonb,
            8,
            'Konfederasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.003',
            'Kamus Sistem Pemerintahan dan Sistem Negara, Ensiklopedia Sistem Pemerintahan dan Sistem Negara, Konkordans',
            NULL,
            '321.003 Kamus Sistem Pemerintahan dan Sistem Negara, Ensiklopedia Sistem Pemerintahan dan Sistem Negara, Konkordans',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Sistem Pemerintahan dan Sistem Negara"},{"type":"note","text":"Kamus sistem pemerintahan dan sistem negara, ensiklopedia sistem pemerintahan dan sistem negara, konkordans sistem"},{"type":"note","text":"pemerintahan dan sistem negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.003 Kamus Sistem Pemerintahan dan Sistem Negara, Ensiklopedia Sistem Pemerintahan dan Sistem Negara, Konkordans"}]'::jsonb,
            8,
            'Sistem Pemerintahan dan Sistem Negara
Kamus sistem pemerintahan dan sistem negara, ensiklopedia sistem pemerintahan dan sistem negara, konkordans sistem
pemerintahan dan sistem negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.03',
            'Kerajaan, Kekaisaran, Kesultanan',
            NULL,
            '321.03 Kerajaan, Kekaisaran, Kesultanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.03 Kerajaan, Kekaisaran, Kesultanan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.005',
            'Terbitan Berseri Sistem Pemerintahan dan Sistem Negara, Terbitan Berkala Sistem Pemerintahan dan Sistem Negara',
            NULL,
            '321.005 Terbitan Berseri Sistem Pemerintahan dan Sistem Negara, Terbitan Berkala Sistem Pemerintahan dan Sistem Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Majalah sistem pemerintahan dan sistem negara, jurnal sistem pemerintahan dan sistem negara, buletin sistem pemerintahan dan"},{"type":"note","text":"sistem negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.005 Terbitan Berseri Sistem Pemerintahan dan Sistem Negara, Terbitan Berkala Sistem Pemerintahan dan Sistem Negara"}]'::jsonb,
            8,
            'Majalah sistem pemerintahan dan sistem negara, jurnal sistem pemerintahan dan sistem negara, buletin sistem pemerintahan dan
sistem negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.05',
            'Negara Kesatuan',
            NULL,
            '321.05 Negara Kesatuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.05 Negara Kesatuan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.5',
            'Aristokrasi, Oligarki, Plutokrasi, Theokrasi, Teokrasi',
            NULL,
            '321.5 Aristokrasi, Oligarki, Plutokrasi, Theokrasi, Teokrasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.5 Aristokrasi, Oligarki, Plutokrasi, Theokrasi, Teokrasi"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.6',
            'Pemerintahan Monarki Absolut',
            NULL,
            '321.6 Pemerintahan Monarki Absolut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Autokrasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.6 Pemerintahan Monarki Absolut"}]'::jsonb,
            9,
            'Autokrasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.07',
            'Negara Ideal, Utopia',
            NULL,
            '321.07 Negara Ideal, Utopia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Negara madani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.07 Negara Ideal, Utopia"}]'::jsonb,
            8,
            'Negara madani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.08',
            'Negara Koloni, Negara Mandat, Negara Protektorat',
            NULL,
            '321.08 Negara Koloni, Negara Mandat, Negara Protektorat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.08 Negara Koloni, Negara Mandat, Negara Protektorat"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.8',
            'Pemerintahan Demokrasi',
            NULL,
            '321.8 Pemerintahan Demokrasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.8 Pemerintahan Demokrasi"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.009',
            'Sejarah Sistem Pemerintahan dan Sistem Negara, Lokasi Geografis Tertentu Sistem Pemerintahan dan Sistem Negara',
            NULL,
            '321.009 Sejarah Sistem Pemerintahan dan Sistem Negara, Lokasi Geografis Tertentu Sistem Pemerintahan dan Sistem Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ilmu sistem pemerintahan dan sistem negara di Indonesia 321.009598, sejarah sistem pemerintahan dan sistem negara di"},{"type":"note","text":"indonesia 321.009598."},{"type":"note","text":"Sistem Pemerintahan dan Sistem Negara dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":8,"raw_title":"321.009 Sejarah Sistem Pemerintahan dan Sistem Negara, Lokasi Geografis Tertentu Sistem Pemerintahan dan Sistem Negara"}]'::jsonb,
            8,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ilmu sistem pemerintahan dan sistem negara di Indonesia 321.009598, sejarah sistem pemerintahan dan sistem negara di
indonesia 321.009598.
Sistem Pemerintahan dan Sistem Negara dan Ilmu yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.09',
            'Perubahan Sistem Pemerintahan',
            NULL,
            '321.09 Perubahan Sistem Pemerintahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kup, kudeta masuk ke kelas ini."},{"type":"note","text":"Begitu juga glasnots, perestroika."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.09 Perubahan Sistem Pemerintahan"}]'::jsonb,
            9,
            'Kup, kudeta masuk ke kelas ini.
Begitu juga glasnots, perestroika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.9',
            'Pemerintahan Otoriter, Pemerintahan Diktator',
            NULL,
            '321.9 Pemerintahan Otoriter, Pemerintahan Diktator',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Despotisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"321.9 Pemerintahan Otoriter, Pemerintahan Diktator"}]'::jsonb,
            10,
            'Despotisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.32',
            'Pemerintahan Feodalisme',
            NULL,
            '321.32 Pemerintahan Feodalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.32 Pemerintahan Feodalisme"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '322.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '322.2',
            'Pemogokan Umum, Pemogokan Massal',
            NULL,
            '322.2 Pemogokan Umum, Pemogokan Massal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"322.2 Pemogokan Umum, Pemogokan Massal"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '322.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '322.44',
            'Gerakan Reformasi',
            NULL,
            '322.44 Gerakan Reformasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hak-hak Warga Negara dan Hak-hak Politik"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"322.44 Gerakan Reformasi"}]'::jsonb,
            10,
            'Hak-hak Warga Negara dan Hak-hak Politik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.01',
            'Filsafat dan Teori Hak-hak Politik',
            NULL,
            '323.01 Filsafat dan Teori Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"323.01 Filsafat dan Teori Hak-hak Politik"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.1',
            'Hak Sipil dan Hak Politik Kelompok Nondominan',
            NULL,
            '323.1 Hak Sipil dan Hak Politik Kelompok Nondominan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.1 Hak Sipil dan Hak Politik Kelompok Nondominan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.01 - 323.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.01 - 323.09',
            'Subdivisi Standar dari Ilmu Politik dan Ilmu Pemerintahan',
            NULL,
            '323.01 - 323.09 Subdivisi Standar dari Ilmu Politik dan Ilmu Pemerintahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"323.01 - 323.09 Subdivisi Standar dari Ilmu Politik dan Ilmu Pemerintahan"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.03',
            'Kamus Hak-hak Politik, Ensiklopedia Hak-hak Politik, Konkordans Hak-hak Politik',
            NULL,
            '323.03 Kamus Hak-hak Politik, Ensiklopedia Hak-hak Politik, Konkordans Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kamus hak-hak politik, ensiklopedia hak-hak politik, konkordans hak-hak politik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.03 Kamus Hak-hak Politik, Ensiklopedia Hak-hak Politik, Konkordans Hak-hak Politik"}]'::jsonb,
            11,
            'Kamus hak-hak politik, ensiklopedia hak-hak politik, konkordans hak-hak politik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.3',
            'Hak Sipil dan Hak Politik Kelompok Sosial Lainnya',
            NULL,
            '323.3 Hak Sipil dan Hak Politik Kelompok Sosial Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.3 Hak Sipil dan Hak Politik Kelompok Sosial Lainnya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.4',
            'Hak-hak Sipil Khusus',
            NULL,
            '323.4 Hak-hak Sipil Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.4 Hak-hak Sipil Khusus"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.05',
            'Terbitan Berseri Hak-hak Politik, Terbitan Berkala Hak-hak Politik',
            NULL,
            '323.05 Terbitan Berseri Hak-hak Politik, Terbitan Berkala Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Majalah hak-hak politik, jurnal hak-hak politik, buletin hak-hak politik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.05 Terbitan Berseri Hak-hak Politik, Terbitan Berkala Hak-hak Politik"}]'::jsonb,
            11,
            'Majalah hak-hak politik, jurnal hak-hak politik, buletin hak-hak politik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.5',
            'Hak-hak Politik',
            NULL,
            '323.5 Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Karya komprehensif tentang hak politik dan hak berpolitik masuk ke kelas ini."},{"type":"note","text":"Begitu juga aspirasi politik."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"323.5 Hak-hak Politik"}]'::jsonb,
            14,
            'Karya komprehensif tentang hak politik dan hak berpolitik masuk ke kelas ini.
Begitu juga aspirasi politik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.06',
            'Organisasi dan Manajemen Hak-hak Politik, Organisasi dan Manajemen Hak-hak Politik',
            NULL,
            '323.06 Organisasi dan Manajemen Hak-hak Politik, Organisasi dan Manajemen Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.06 Organisasi dan Manajemen Hak-hak Politik, Organisasi dan Manajemen Hak-hak Politik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.6',
            'Kewarganegaraan',
            NULL,
            '323.6 Kewarganegaraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Warga negara masuk ke kelas ini."},{"type":"note","text":"Begitu juga status kewarganegaraan."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu kewarganegaraan; kelaskan di 320.4."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"323.6 Kewarganegaraan"}]'::jsonb,
            14,
            'Warga negara masuk ke kelas ini.
Begitu juga status kewarganegaraan.
Jangan digunakan untuk ilmu kewarganegaraan; kelaskan di 320.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.07',
            'Pendidikan Hak-hak Politik, Pelatihan Hak-hak Politik',
            NULL,
            '323.07 Pendidikan Hak-hak Politik, Pelatihan Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.07 Pendidikan Hak-hak Politik, Pelatihan Hak-hak Politik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.09',
            'Sejarah Hak-hak Politik',
            NULL,
            '323.09 Sejarah Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: hak-hak politik di Indonesia 323.09598, sejarah hak-hak politik di indonesia 323.09598."},{"type":"note","text":"Hak Sipil dan Hak Politik Kelompok Nondominan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.09 Sejarah Hak-hak Politik"},{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.09 Sejarah Hak-hak Politik, Lokasi Geografis Tertentu Hak-hak Politik"}]'::jsonb,
            11,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: hak-hak politik di Indonesia 323.09598, sejarah hak-hak politik di indonesia 323.09598.
Hak Sipil dan Hak Politik Kelompok Nondominan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.13 - 323.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.13 - 323.19',
            'Hak Sipil dan Hak Politik di Lokasi Tertentu',
            NULL,
            '323.13 - 323.19 Hak Sipil dan Hak Politik di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 323.1 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hak sipil minoritas di Provinsi Xianjiang Uygur Cina Tiongkok 323.1516, hak sipil di Australia 323.194."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.13 - 323.19 Hak Sipil dan Hak Politik di Lokasi Tertentu"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 323.1 notasi 3 - 9 dari Tabel 2 .
Contoh: hak sipil minoritas di Provinsi Xianjiang Uygur Cina Tiongkok 323.1516, hak sipil di Australia 323.194.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.025',
            'Direktori Hak-hak Politik',
            NULL,
            '323.025 Direktori Hak-hak Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.025 Direktori Hak-hak Politik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.042',
            'Partisipasi Warga Negara dalam Politik',
            NULL,
            '323.042 Partisipasi Warga Negara dalam Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Partisipasi warga negara dalam demokrasi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang hak politik; kelaskan di 323.5."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.042 Partisipasi Warga Negara dalam Politik"}]'::jsonb,
            11,
            'Partisipasi warga negara dalam demokrasi masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang hak politik; kelaskan di 323.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.044',
            'Penolakan, Represi, Pemaksaan dalam Politik',
            NULL,
            '323.044 Penolakan, Represi, Pemaksaan dalam Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Golput/golongan putih masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.044 Penolakan, Represi, Pemaksaan dalam Politik"}]'::jsonb,
            11,
            'Golput/golongan putih masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.111 - 323.119'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.111 - 323.119',
            'Hak Sipil dan Hak Politik Etnis Tertentu',
            NULL,
            '323.111 - 323.119 Hak Sipil dan Hak Politik Etnis Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 323.11 notasi 1 - 9 dari Tabel 5 ."},{"type":"example","text":"Contoh: hak sipil etnis Yahudi 323.11924, hak sipil etnis Tionghoa 323.11951, hak etnis Madura 323.11992234."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.111 - 323.119 Hak Sipil dan Hak Politik Etnis Tertentu"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 323.11 notasi 1 - 9 dari Tabel 5 .
Contoh: hak sipil etnis Yahudi 323.11924, hak sipil etnis Tionghoa 323.11951, hak etnis Madura 323.11992234.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.1',
            'Organisasi Internasional, Kegiatan Internasional',
            NULL,
            '324.1 Organisasi Internasional, Kegiatan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"324.1 Organisasi Internasional, Kegiatan Internasional"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.2',
            'Partai Politik, Parpol',
            NULL,
            '324.2 Partai Politik, Parpol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.2 Partai Politik, Parpol"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.3',
            'Alat Bantu Organisasi Partai Politik',
            NULL,
            '324.3 Alat Bantu Organisasi Partai Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.3 Alat Bantu Organisasi Partai Politik"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.5',
            'Kampanye Nominasi',
            NULL,
            '324.5 Kampanye Nominasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pencalonan nominasi berdasarkan konvensi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kampanye pemilihan umum; kelaskan di 324.9."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.5 Kampanye Nominasi"}]'::jsonb,
            15,
            'Pencalonan nominasi berdasarkan konvensi masuk ke kelas ini.
Jangan digunakan untuk kampanye pemilihan umum; kelaskan di 324.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.6',
            'Sistem Pemilihan Umum, Sistem Pemilu',
            NULL,
            '324.6 Sistem Pemilihan Umum, Sistem Pemilu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.6 Sistem Pemilihan Umum, Sistem Pemilu"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.7',
            'Praktik Politik, Politik Praktis',
            NULL,
            '324.7 Praktik Politik, Politik Praktis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.7 Praktik Politik, Politik Praktis"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.9',
            'Karya Komprehensif tentang Kampanye Pemilihan Umum',
            NULL,
            '324.9 Karya Komprehensif tentang Kampanye Pemilihan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kampanye hitam, alat peraga kampanye, kajian perilaku pemilih masuk ke kelas ini."},{"type":"note","text":"Begitu juga hasil penghitungan suara, hasil pemilu, hitung cepat pemilu."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.9 Karya Komprehensif tentang Kampanye Pemilihan Umum"}]'::jsonb,
            16,
            'Kampanye hitam, alat peraga kampanye, kajian perilaku pemilih masuk ke kelas ini.
Begitu juga hasil penghitungan suara, hasil pemilu, hitung cepat pemilu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.24 - 324.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.24 - 324.29',
            'Partai Politik di Negara dan Lokasi Tertentu',
            NULL,
            '324.24 - 324.29 Partai Politik di Negara dan Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 324.2 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: partai politik di Prancis 324.244."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.24 - 324.29 Partai Politik di Negara dan Lokasi Tertentu"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 324.2 notasi 4 - 9 dari Tabel 2 .
Contoh: partai politik di Prancis 324.244.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.91 - 324.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.91 - 324.99',
            'Pemilihan Umum di Lokasi Tertentu, Kampanye Pemilihan Umum di Lokasi Tertentu',
            NULL,
            '324.91 - 324.99 Pemilihan Umum di Lokasi Tertentu, Kampanye Pemilihan Umum di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 324.9 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pemilu di Britania Raya 324.941, kampanye pemilu di Britania Raya 324.941."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"324.91 - 324.99 Pemilihan Umum di Lokasi Tertentu, Kampanye Pemilihan Umum di Lokasi Tertentu"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 324.9 notasi 1 - 9 dari Tabel 2 .
Contoh: pemilu di Britania Raya 324.941, kampanye pemilu di Britania Raya 324.941.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.901 - 324.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.901 - 324.905',
            'Periode Sejarah Pemilihan Umum di Lokasi Tertentu, Periode Sejarah Kampanye Pemilihan Umum di Lokasi',
            NULL,
            '324.901 - 324.905 Periode Sejarah Pemilihan Umum di Lokasi Tertentu, Periode Sejarah Kampanye Pemilihan Umum di Lokasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tertentu"},{"type":"note","text":"Tambahkan pada nomor dasar 324.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: pemilu di abad 19 324.9034, kampanye pemilu di abad 19 324.9034."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"324.901 - 324.905 Periode Sejarah Pemilihan Umum di Lokasi Tertentu, Periode Sejarah Kampanye Pemilihan Umum di Lokasi"}]'::jsonb,
            17,
            'Tertentu
Tambahkan pada nomor dasar 324.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: pemilu di abad 19 324.9034, kampanye pemilu di abad 19 324.9034.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '315.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '315.98',
            'Koleksi Statistik Umum di Indonesia',
            NULL,
            '315.98 Koleksi Statistik Umum di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '315.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Koleksi Statistik Umum"},{"type":"note","text":"Karya-karya komprehensif tentang Badan Pusat Statistik/BPS di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 31 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: statistik umum di Surabaya 315.982861, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 310-319.pdf","page":2,"raw_title":"315.98 Koleksi Statistik Umum di Indonesia"}]'::jsonb,
            2,
            'Karya-karya komprehensif tentang Badan Pusat Statistik/BPS di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 31 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: statistik umum di Surabaya 315.982861, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.531',
            'Sosialisme',
            NULL,
            '320.531 Sosialisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi sosialis, paham sosialis, politik sosialis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem ekonomi sosialis; kelaskan di 335."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.531 Sosialisme"}]'::jsonb,
            4,
            'Ideologi sosialis, paham sosialis, politik sosialis masuk ke kelas ini.
Jangan digunakan untuk sistem ekonomi sosialis; kelaskan di 335.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.532',
            'Komunisme',
            NULL,
            '320.532 Komunisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi komunis, paham komunis, politik komunis masuk ke kelas ini."},{"type":"note","text":"Begitu juga Maoisme, ideologi Mao."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem ekonomi komunis; kelaskan di 335.43."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.532 Komunisme"}]'::jsonb,
            4,
            'Ideologi komunis, paham komunis, politik komunis masuk ke kelas ini.
Begitu juga Maoisme, ideologi Mao.
Jangan digunakan untuk sistem ekonomi komunis; kelaskan di 335.43.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.533'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.533',
            'Fasisme, Nazisme',
            NULL,
            '320.533 Fasisme, Nazisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi fasis, paham fasis, politik fasis masuk ke kelas ini."},{"type":"note","text":"Ideologi Nazi, paham Nazi, politik Nazi masuk ke kelas ini."},{"type":"note","text":"Begitu juga neo-Nazi."},{"type":"exclusion_note","text":"Jangan digunakan fasisme dan nazisme sebagai sistem ekonomi; kelaskan di 335.6."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.533 Fasisme, Nazisme"}]'::jsonb,
            4,
            'Ideologi fasis, paham fasis, politik fasis masuk ke kelas ini.
Ideologi Nazi, paham Nazi, politik Nazi masuk ke kelas ini.
Begitu juga neo-Nazi.
Jangan digunakan fasisme dan nazisme sebagai sistem ekonomi; kelaskan di 335.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.546'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.546',
            'Nasionalisme Kulit Hitam',
            NULL,
            '320.546 Nasionalisme Kulit Hitam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.546 Nasionalisme Kulit Hitam"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.557'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.557',
            'Ideologi Islam, Funamentalisme Islam',
            NULL,
            '320.557 Ideologi Islam, Funamentalisme Islam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Islamisme masuk ke kelas ini."},{"type":"note","text":"Ideologi Islam fundamentalis, paham Islam fundamentalis, politik Islam fundamentalis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.557 Ideologi Islam, Funamentalisme Islam"}]'::jsonb,
            5,
            'Islamisme masuk ke kelas ini.
Ideologi Islam fundamentalis, paham Islam fundamentalis, politik Islam fundamentalis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.5315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.5315',
            'Marxisme, Marksisme',
            NULL,
            '320.5315 Marxisme, Marksisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem ekonomi Marxis; kelaskan di 335.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk Marxisme-Leninisme; kelaskan di 320.5322."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.5315 Marxisme, Marksisme"}]'::jsonb,
            4,
            'Jangan digunakan untuk sistem ekonomi Marxis; kelaskan di 335.4.
Jangan digunakan untuk Marxisme-Leninisme; kelaskan di 320.5322.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.5322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.5322',
            'Marxisme-Leninisme, Marksisme-Leninisme',
            NULL,
            '320.5322 Marxisme-Leninisme, Marksisme-Leninisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"exclusion_note","text":"Jangan digunakan untuk Marxisme; kelaskan di 320.5315."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":4,"raw_title":"320.5322 Marxisme-Leninisme, Marksisme-Leninisme"}]'::jsonb,
            4,
            'Jangan digunakan untuk Marxisme; kelaskan di 320.5315.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.54096'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.54096',
            'Pan-Afrikanisme',
            NULL,
            '320.54096 Pan-Afrikanisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.54096 Pan-Afrikanisme"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.5409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.5409598',
            'Nasionalisme di Indonesia, Nasionalisme Indonesia',
            NULL,
            '320.5409598 Nasionalisme di Indonesia, Nasionalisme Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Sistem ideologi di Indonesia, sistem politik di Indonesia masuk ke kelas ini."},{"type":"note","text":"Ideologi Pancasila, paham Pancasila, politik Pancasila masuk ke kelas ini."},{"type":"note","text":"Begitu juga empat pilar kehidupan berbangsa dan bernegara Indonesia."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Pancasila; kelaskan di 181.16."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.5409598 Nasionalisme di Indonesia, Nasionalisme Indonesia"}]'::jsonb,
            5,
            'Sistem ideologi di Indonesia, sistem politik di Indonesia masuk ke kelas ini.
Ideologi Pancasila, paham Pancasila, politik Pancasila masuk ke kelas ini.
Begitu juga empat pilar kehidupan berbangsa dan bernegara Indonesia.
Jangan digunakan untuk filsafat Pancasila; kelaskan di 181.16.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '320.54095694'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '320.54095694',
            'Zionisme',
            NULL,
            '320.54095694 Zionisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '320.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Ideologi Zionis, paham Zionis, politik Zionis masuk ke kelas ini."},{"type":"note","text":"Gerakan Zionis Israel, lobi Yahudi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":5,"raw_title":"320.54095694 Zionisme"}]'::jsonb,
            5,
            'Ideologi Zionis, paham Zionis, politik Zionis masuk ke kelas ini.
Gerakan Zionis Israel, lobi Yahudi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.86',
            'Pemerintahan Republik',
            NULL,
            '321.86 Pemerintahan Republik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.86 Pemerintahan Republik"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.87',
            'Pemerintahan Monarki Konstitusional',
            NULL,
            '321.87 Pemerintahan Monarki Konstitusional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"321.87 Pemerintahan Monarki Konstitusional"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.92',
            'Pemerintahan Diktator Proletarian',
            NULL,
            '321.92 Pemerintahan Diktator Proletarian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"321.92 Pemerintahan Diktator Proletarian"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.094'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.094',
            'Revolusi Pemerintahan',
            NULL,
            '321.094 Revolusi Pemerintahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.094 Revolusi Pemerintahan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.94',
            'Pemerintahan Korporat',
            NULL,
            '321.94 Pemerintahan Korporat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hubungan Negara dengan Kelompok Sosial yang Terorganisir"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":10,"raw_title":"321.94 Pemerintahan Korporat"}]'::jsonb,
            10,
            'Hubungan Negara dengan Kelompok Sosial yang Terorganisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.8042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.8042',
            'Pemerintahan Presidensial',
            NULL,
            '321.8042 Pemerintahan Presidensial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.8042 Pemerintahan Presidensial"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '321.8043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '321.8043',
            'Pemerintahan Kabinet',
            NULL,
            '321.8043 Pemerintahan Kabinet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '321.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":9,"raw_title":"321.8043 Pemerintahan Kabinet"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.34',
            'Hak Sipil dan Hak Politik Perempuan, Hak Sipil dan Hak Politik Wanita',
            NULL,
            '323.34 Hak Sipil dan Hak Politik Perempuan, Hak Sipil dan Hak Politik Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.34 Hak Sipil dan Hak Politik Perempuan, Hak Sipil dan Hak Politik Wanita"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.42',
            'Hak Persamaan dalam Hukum',
            NULL,
            '323.42 Hak Persamaan dalam Hukum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.42 Hak Persamaan dalam Hukum"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.43',
            'Hak Hidup',
            NULL,
            '323.43 Hak Hidup',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hak dalam hal rasa aman, hak untuk mendapatkan kehidupan yang layak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.43 Hak Hidup"}]'::jsonb,
            13,
            'Hak dalam hal rasa aman, hak untuk mendapatkan kehidupan yang layak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.44',
            'Hak Kebebasan Berkehendak',
            NULL,
            '323.44 Hak Kebebasan Berkehendak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kebebasan intelektual, kebebasan berekspresi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.44 Hak Kebebasan Berkehendak"}]'::jsonb,
            13,
            'Kebebasan intelektual, kebebasan berekspresi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.46',
            'Hak Memiliki Harta Benda',
            NULL,
            '323.46 Hak Memiliki Harta Benda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.46 Hak Memiliki Harta Benda"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.47',
            'Hak Kebebasan Berkumpul dan Berserikat',
            NULL,
            '323.47 Hak Kebebasan Berkumpul dan Berserikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.47 Hak Kebebasan Berkumpul dan Berserikat"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.48',
            'Hak Petisi',
            NULL,
            '323.48 Hak Petisi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Karya komprehensif tentang hak petisi dan berkumpul masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.48 Hak Petisi"}]'::jsonb,
            13,
            'Karya komprehensif tentang hak petisi dan berkumpul masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.67',
            'Visa, Paspor',
            NULL,
            '323.67 Visa, Paspor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pengurusan visa dan paspor masuk ke kelas ini."},{"type":"note","text":"Proses Politik"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"323.67 Visa, Paspor"}]'::jsonb,
            14,
            'Pengurusan visa dan paspor masuk ke kelas ini.
Proses Politik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.072',
            'Riset Penelitian Hak-hak Politik',
            NULL,
            '323.072 Riset Penelitian Hak-hak Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Riset penelitian hak-hak politik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":11,"raw_title":"323.072 Riset Penelitian Hak-hak Politik"}]'::jsonb,
            11,
            'Riset penelitian hak-hak politik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.352',
            'Hak Sipil dan Hak Politik Anak-anak',
            NULL,
            '323.352 Hak Sipil dan Hak Politik Anak-anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.352 Hak Sipil dan Hak Politik Anak-anak"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.442',
            'Hak Kebebasan Beragama',
            NULL,
            '323.442 Hak Kebebasan Beragama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.442 Hak Kebebasan Beragama"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.443',
            'Kebebasan Berbicara',
            NULL,
            '323.443 Kebebasan Berbicara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kebebasan untuk menyampaikan pendapat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.443 Kebebasan Berbicara"}]'::jsonb,
            13,
            'Kebebasan untuk menyampaikan pendapat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.445',
            'Hak Kebebasan Pers',
            NULL,
            '323.445 Hak Kebebasan Pers',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Kebebasan informasi, kebebasan publikasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.445 Hak Kebebasan Pers"}]'::jsonb,
            13,
            'Kebebasan informasi, kebebasan publikasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.448'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.448',
            'Hak Privasi, Hak Pribadi',
            NULL,
            '323.448 Hak Privasi, Hak Pribadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.448 Hak Privasi, Hak Pribadi"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.623',
            'Naturalisasi',
            NULL,
            '323.623 Naturalisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Naturalisasi: pewarganegaraan, pindah kewarganegaraan."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"323.623 Naturalisasi"}]'::jsonb,
            14,
            'Naturalisasi: pewarganegaraan, pindah kewarganegaraan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.631',
            'Suaka Politik',
            NULL,
            '323.631 Suaka Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Orang asing, ekspatriat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":14,"raw_title":"323.631 Suaka Politik"}]'::jsonb,
            14,
            'Orang asing, ekspatriat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.1598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.1598',
            'Hak Sipil dan Hak Politik di Indonesia',
            NULL,
            '323.1598 Hak Sipil dan Hak Politik di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 323.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: hak sipil dan hak politik di Belu 323.15986873."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.1598 Hak Sipil dan Hak Politik di Indonesia"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 323.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: hak sipil dan hak politik di Belu 323.15986873.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.4482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.4482',
            'Hak Surveilans',
            NULL,
            '323.4482 Hak Surveilans',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.448' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":13,"raw_title":"323.4482 Hak Surveilans"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '323.119922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '323.119922',
            'Hak Sipil dan Hak Politik Etnis Indonesia',
            NULL,
            '323.119922 Hak Sipil dan Hak Politik Etnis Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '323.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Nomor opsional: 323.111 hak sipil dan hak politik etnis Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis tertentu termasuk etnis"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk etnis Indonesia maka gunakan notasi -2 untuk etnis Amerika Utara."},{"type":"note","text":"Lebih direkomendasikan menggunakan 323.119922 untuk hak sipil dan hak politik etnis Indonesia."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":12,"raw_title":"323.119922 Hak Sipil dan Hak Politik Etnis Indonesia"}]'::jsonb,
            12,
            'Nomor opsional: 323.111 hak sipil dan hak politik etnis Indonesia.
Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis tertentu termasuk etnis
Indonesia dan apabila notasi -1 digunakan untuk etnis Indonesia maka gunakan notasi -2 untuk etnis Amerika Utara.
Lebih direkomendasikan menggunakan 323.119922 untuk hak sipil dan hak politik etnis Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.21',
            'Keuangan Partai Politik',
            NULL,
            '324.21 Keuangan Partai Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.21 Keuangan Partai Politik"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.22',
            'Kepemimpinan Partai Politik',
            NULL,
            '324.22 Kepemimpinan Partai Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Berpolitik sebagai profesi, berpartai sebagai pekerjaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pemilihan ketua partai politik, seleksi pemimpin partai politik."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.22 Kepemimpinan Partai Politik"}]'::jsonb,
            15,
            'Berpolitik sebagai profesi, berpartai sebagai pekerjaan masuk ke kelas ini.
Begitu juga pemilihan ketua partai politik, seleksi pemimpin partai politik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.23',
            'Program Partai Politik, Ideologi Partai Politik',
            NULL,
            '324.23 Program Partai Politik, Ideologi Partai Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.23 Program Partai Politik, Ideologi Partai Politik"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.62',
            'Hak Suara dan Hak Pilih Dalam Politik',
            NULL,
            '324.62 Hak Suara dan Hak Pilih Dalam Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Hak voting masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.62 Hak Suara dan Hak Pilih Dalam Politik"}]'::jsonb,
            16,
            'Hak voting masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.63',
            'Sistem Elektoral',
            NULL,
            '324.63 Sistem Elektoral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pemilu langsung, pemilu tidak langsung masuk ke kelas ini."},{"type":"note","text":"Begitu juga ambang batas parlemen."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.63 Sistem Elektoral"}]'::jsonb,
            16,
            'Pemilu langsung, pemilu tidak langsung masuk ke kelas ini.
Begitu juga ambang batas parlemen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.64',
            'Registrasi Pemilih, Pendaftaran Pemilih',
            NULL,
            '324.64 Registrasi Pemilih, Pendaftaran Pemilih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.64 Registrasi Pemilih, Pendaftaran Pemilih"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.65',
            'Prosedur Voting, Tata Cara Voting',
            NULL,
            '324.65 Prosedur Voting, Tata Cara Voting',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pemungutan suara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.65 Prosedur Voting, Tata Cara Voting"}]'::jsonb,
            16,
            'Pemungutan suara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.66',
            'Kecurangan Dalam Pemilihan Umum, Kecurangan Dalam Pemilu',
            NULL,
            '324.66 Kecurangan Dalam Pemilihan Umum, Kecurangan Dalam Pemilu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.66 Kecurangan Dalam Pemilihan Umum, Kecurangan Dalam Pemilu"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.68',
            'Recall',
            NULL,
            '324.68 Recall',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.68 Recall"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.72',
            'Strategi Politik',
            NULL,
            '324.72 Strategi Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.72 Strategi Politik"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.78',
            'Biaya Kampanye',
            NULL,
            '324.78 Biaya Kampanye',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":16,"raw_title":"324.78 Biaya Kampanye"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.2182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.2182',
            'Partai Politik Agama',
            NULL,
            '324.2182 Partai Politik Agama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Partai politik berbasis agama tertentu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.2182 Partai Politik Agama"}]'::jsonb,
            15,
            'Partai politik berbasis agama tertentu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.2598',
            'Partai Politik di Indonesia, Parpol di Indonesia',
            NULL,
            '324.2598 Partai Politik di Indonesia, Parpol di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Tambahkan pada nomor dasar 324.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: partai politik di Nanggroe Aceh Darussalam 324.259811, partai politik di kota Depok 324.25982413."}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":15,"raw_title":"324.2598 Partai Politik di Indonesia, Parpol di Indonesia"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 324.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: partai politik di Nanggroe Aceh Darussalam 324.259811, partai politik di kota Depok 324.25982413.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '324.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '324.9598',
            'Pemilihan Umum di Indonesia, Kampanye Pemilihan Umum di Indonesia',
            NULL,
            '324.9598 Pemilihan Umum di Indonesia, Kampanye Pemilihan Umum di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '324.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Politik dan Pemerintahan"},{"type":"note","text":"Pemilu di Indonesia, kampanye pemilu di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga pemilihan presiden/pilpres di Indonesia, pemilihan legislatif/pileg di Indonesia, pemilihan kepala daerah/pilkada di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 324.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pemilu di Kecamatan Padang Selatan kota Padang 324.9598137, kampanye pemilu di Kecamatan Padang Selatan kota"},{"type":"note","text":"Padang 324.9598137, pilkada di kota Depok 324.95982413, kampanye pilkada di kota Depok 324.95982413."},{"type":"note","text":"Migrasi Internasional dan Kolonisasi"}]'::jsonb,
            '[{"file":"Kelas 320-329.pdf","page":17,"raw_title":"324.9598 Pemilihan Umum di Indonesia, Kampanye Pemilihan Umum di Indonesia"}]'::jsonb,
            17,
            'Pemilu di Indonesia, kampanye pemilu di Indonesia masuk ke kelas ini.
Begitu juga pemilihan presiden/pilpres di Indonesia, pemilihan legislatif/pileg di Indonesia, pemilihan kepala daerah/pilkada di Indonesia.
Tambahkan pada nomor dasar 324.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pemilu di Kecamatan Padang Selatan kota Padang 324.9598137, kampanye pemilu di Kecamatan Padang Selatan kota
Padang 324.9598137, pilkada di kota Depok 324.95982413, kampanye pilkada di kota Depok 324.95982413.
Migrasi Internasional dan Kolonisasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 310–319 (Statistik Umum) & 320–324 (Politik & Partai) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
