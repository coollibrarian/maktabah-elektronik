-- ====================================================================
-- Maktabah Elektronik — DDC 330–332 (Teori Ekonomi, Tenaga Kerja & Keuangan) (Bagian 04 dari 16)
-- Total Entri: 191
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330',
            'Ilmu Ekonomi, Ilmu Perekonomian',
            NULL,
            '330 Ilmu Ekonomi, Ilmu Perekonomian',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang ekonomi dan manajemen masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang hak ekonomi."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330 Ilmu Ekonomi, Ilmu Perekonomian"}]'::jsonb,
            1,
            'Karya komprehensif tentang ekonomi dan manajemen masuk ke kelas ini.
Begitu juga karya interdisipliner tentang hak ekonomi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.01',
            'Filsafat dan Teori Ekonomi',
            NULL,
            '330.01 Filsafat dan Teori Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.01 Filsafat dan Teori Ekonomi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.01 - 330.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.01 - 330.09',
            'Subdivisi Standar dari Ilmu Ekonomi',
            NULL,
            '330.01 - 330.09 Subdivisi Standar dari Ilmu Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.01 - 330.09 Subdivisi Standar dari Ilmu Ekonomi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.03',
            'Kamus Ilmu Ekonomi, Ensiklopedia Ilmu Ekonomi, Konkordans Ilmu Ekonomi',
            NULL,
            '330.03 Kamus Ilmu Ekonomi, Ensiklopedia Ilmu Ekonomi, Konkordans Ilmu Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.03 Kamus Ilmu Ekonomi, Ensiklopedia Ilmu Ekonomi, Konkordans Ilmu Ekonomi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.05',
            'Terbitan Berseri Ilmu Ekonomi, Terbitan Berkala Ilmu Ekonomi',
            NULL,
            '330.05 Terbitan Berseri Ilmu Ekonomi, Terbitan Berkala Ilmu Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Majalah ekonomi, jurnal ekonomi, buletin ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.05 Terbitan Berseri Ilmu Ekonomi, Terbitan Berkala Ilmu Ekonomi"}]'::jsonb,
            2,
            'Majalah ekonomi, jurnal ekonomi, buletin ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.07',
            'Pendidikan Ilmu Ekonomi, Pelatihan Ilmu Ekonomi',
            NULL,
            '330.07 Pendidikan Ilmu Ekonomi, Pelatihan Ilmu Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pendidikan ekonomi, pelatihan ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.07 Pendidikan Ilmu Ekonomi, Pelatihan Ilmu Ekonomi"}]'::jsonb,
            2,
            'Pendidikan ekonomi, pelatihan ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.09',
            'Sejarah Ilmu Ekonomi, Sejarah Ekonomi',
            NULL,
            '330.09 Sejarah Ilmu Ekonomi, Sejarah Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah, situasi, dan kondisi ekonomi lokasi tertentu; kelaskan di 330.9."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.09 Sejarah Ilmu Ekonomi, Sejarah Ekonomi"}]'::jsonb,
            2,
            'Jangan digunakan untuk sejarah, situasi, dan kondisi ekonomi lokasi tertentu; kelaskan di 330.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.9',
            'Situasi dan Kondisi Ekonomi',
            NULL,
            '330.9 Situasi dan Kondisi Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Krisis ekonomi, resesi ekonomi dunia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk krisis ekonomi di Indonesia; kelaskan di 330.9598."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.9 Situasi dan Kondisi Ekonomi"}]'::jsonb,
            4,
            'Krisis ekonomi, resesi ekonomi dunia masuk ke kelas ini.
Jangan digunakan untuk krisis ekonomi di Indonesia; kelaskan di 330.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.12',
            'Sistem Ekonomi, Paham Ekonomi, dan Teori Ekonomi',
            NULL,
            '330.12 Sistem Ekonomi, Paham Ekonomi, dan Teori Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Globalisasi ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.12 Sistem Ekonomi, Paham Ekonomi, dan Teori Ekonomi"}]'::jsonb,
            2,
            'Globalisasi ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.15',
            'Paham Pemikiran Ekonomi',
            NULL,
            '330.15 Paham Pemikiran Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.15 Paham Pemikiran Ekonomi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.16',
            'Paham Ekonomi Kemakmuran',
            NULL,
            '330.16 Paham Ekonomi Kemakmuran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.16 Paham Ekonomi Kemakmuran"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.17',
            'Teori Kepemilikan Harta Benda',
            NULL,
            '330.17 Teori Kepemilikan Harta Benda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.17 Teori Kepemilikan Harta Benda"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.021',
            'Statistik Ekonomi',
            NULL,
            '330.021 Statistik Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.021 Statistik Ekonomi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.025',
            'Direktori Ekonomi',
            NULL,
            '330.025 Direktori Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.025 Direktori Ekonomi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.93 - 330.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.93 - 330.99',
            'Situasi dan Kondisi di Lokasi Tertentu',
            NULL,
            '330.93 - 330.99 Situasi dan Kondisi di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 330.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: situasi dan kondisi ekonomi di Prancis 330.944."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.93 - 330.99 Situasi dan Kondisi di Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 330.9 notasi 3 - 9 dari Tabel 2 .
Contoh: situasi dan kondisi ekonomi di Prancis 330.944.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.0285',
            'Pengolahan dan Analisis Data Ekonomi',
            NULL,
            '330.0285 Pengolahan dan Analisis Data Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Proses komputerisasi ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.0285 Pengolahan dan Analisis Data Ekonomi"}]'::jsonb,
            1,
            'Proses komputerisasi ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.901 - 330.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.901 - 330.905',
            'Periode Sejarah dalam Ilmu Ekonomi',
            NULL,
            '330.901 - 330.905 Periode Sejarah dalam Ilmu Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 330.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: situasi ekonomi di tahun 1960 - 1969 330.9046 (bukan 330.09046)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.901 - 330.905 Periode Sejarah dalam Ilmu Ekonomi"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 330.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: situasi ekonomi di tahun 1960 - 1969 330.9046 (bukan 330.09046).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331',
            'Ekonomi Perburuhan, Ekonomi Tenaga Kerja',
            NULL,
            '331 Ekonomi Perburuhan, Ekonomi Tenaga Kerja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang perburuhan, pekerja, dan ketenagakerjaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang kerja dan pekerjaan."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331 Ekonomi Perburuhan, Ekonomi Tenaga Kerja"}]'::jsonb,
            5,
            'Karya interdisipliner tentang perburuhan, pekerja, dan ketenagakerjaan masuk ke kelas ini.
Begitu juga karya interdisipliner tentang kerja dan pekerjaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332',
            'Ekonomi Keuangan dan Finansial, Ekonomi Biaya, Ekonomi Pembiayaan',
            NULL,
            '332 Ekonomi Keuangan dan Finansial, Ekonomi Biaya, Ekonomi Pembiayaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ekonomi finansial masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk keuangan negara; kelaskan di 336."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"332 Ekonomi Keuangan dan Finansial, Ekonomi Biaya, Ekonomi Pembiayaan"}]'::jsonb,
            13,
            'Ekonomi finansial masuk ke kelas ini.
Jangan digunakan untuk keuangan negara; kelaskan di 336.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.072',
            'Riset Penelitian Ilmu Ekonomi',
            NULL,
            '330.072 Riset Penelitian Ilmu Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Eksperimen ilmu ekonomi, eksperimen ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.072 Riset Penelitian Ilmu Ekonomi"}]'::jsonb,
            2,
            'Eksperimen ilmu ekonomi, eksperimen ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.91',
            'Situasi dan Kondisi di Area dan Tempat Secara Umum',
            NULL,
            '330.91 Situasi dan Kondisi di Area dan Tempat Secara Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 330.91 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: situasi ekonomi di negara berkembang 330.91724 (bukan 330.911724)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.91 Situasi dan Kondisi di Area dan Tempat Secara Umum"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 330.91 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: situasi ekonomi di negara berkembang 330.91724 (bukan 330.911724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.092',
            'Ekonom, Ahli Ekonomi',
            NULL,
            '330.092 Ekonom, Ahli Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Nomor opsional: 923.3 biografi ekonom, biografi ahli ekonomi."},{"type":"note","text":"Sistem Ekonomi, Paham Ekonomi dan Teori Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.092 Ekonom, Ahli Ekonomi"}]'::jsonb,
            2,
            'Nomor opsional: 923.3 biografi ekonom, biografi ahli ekonomi.
Sistem Ekonomi, Paham Ekonomi dan Teori Ekonomi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.95',
            'Situasi dan Kondisi Ekonomi di Asia',
            NULL,
            '330.95 Situasi dan Kondisi Ekonomi di Asia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Krisis ekonomi di Asia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.95 Situasi dan Kondisi Ekonomi di Asia"}]'::jsonb,
            4,
            'Krisis ekonomi di Asia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.0112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.0112',
            'Ramalan Ekonomi, Perkiraan Ekonomi',
            NULL,
            '330.0112 Ramalan Ekonomi, Perkiraan Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.0112 Ramalan Ekonomi, Perkiraan Ekonomi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.122',
            'Sistem Ekonomi Kapitalis, Sistem Ekonomi Liberal',
            NULL,
            '330.122 Sistem Ekonomi Kapitalis, Sistem Ekonomi Liberal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sistem ekonomi pasar bebas masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk liberalisme sebagai sistem politik; kelaskan di 320.51."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.122 Sistem Ekonomi Kapitalis, Sistem Ekonomi Liberal"}]'::jsonb,
            2,
            'Sistem ekonomi pasar bebas masuk ke kelas ini.
Jangan digunakan untuk liberalisme sebagai sistem politik; kelaskan di 320.51.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.124',
            'Sistem Ekonomi Terpusat',
            NULL,
            '330.124 Sistem Ekonomi Terpusat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.124 Sistem Ekonomi Terpusat"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.126',
            'Sistem Ekonomi Campuran',
            NULL,
            '330.126 Sistem Ekonomi Campuran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sistem ekonomi perpaduan antara liberal dan terpusat masuk ke kelas ini."},{"type":"note","text":"Begitu juga sistem ekonomi Pancasila."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":2,"raw_title":"330.126 Sistem Ekonomi Campuran"}]'::jsonb,
            2,
            'Sistem ekonomi perpaduan antara liberal dan terpusat masuk ke kelas ini.
Begitu juga sistem ekonomi Pancasila.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.0151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.0151',
            'Ekonomi Matematika, Matematika Ekonomi',
            NULL,
            '330.0151 Ekonomi Matematika, Matematika Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.0151 Ekonomi Matematika, Matematika Ekonomi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.151',
            'Paham Ekonomi Pra-Klasik',
            NULL,
            '330.151 Paham Ekonomi Pra-Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sistem ekonomi kuno, sistem ekonomi zaman purba, sistem ekonomi abad pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.151 Paham Ekonomi Pra-Klasik"}]'::jsonb,
            3,
            'Sistem ekonomi kuno, sistem ekonomi zaman purba, sistem ekonomi abad pertengahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.152',
            'Fisiokrasi, Paham Quesnay',
            NULL,
            '330.152 Fisiokrasi, Paham Quesnay',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.152 Fisiokrasi, Paham Quesnay"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.153',
            'Paham Ekonomi Klasik',
            NULL,
            '330.153 Paham Ekonomi Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Teori ekonomi Adam Smith, teori ekonomi Thomas Robert Malthus, teori ekonomi Ricardo, teori ekonomi Mill, teori ekonomi Say, teori"},{"type":"note","text":"ekonomi Laissez-Faire masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.153 Paham Ekonomi Klasik"}]'::jsonb,
            3,
            'Teori ekonomi Adam Smith, teori ekonomi Thomas Robert Malthus, teori ekonomi Ricardo, teori ekonomi Mill, teori ekonomi Say, teori
ekonomi Laissez-Faire masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.154',
            'Periode Historis dan Matematikal Ekonomi',
            NULL,
            '330.154 Periode Historis dan Matematikal Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Paham Roscher, Knies, Hildebrand, Schmoller, Bucher, Knapp masuk ke kelas ini."},{"type":"note","text":"Begitu juga paham Cournot, Dupoit, Pareto."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.154 Periode Historis dan Matematikal Ekonomi"}]'::jsonb,
            3,
            'Paham Roscher, Knies, Hildebrand, Schmoller, Bucher, Knapp masuk ke kelas ini.
Begitu juga paham Cournot, Dupoit, Pareto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.155',
            'Paham Ekonomi Lainnya',
            NULL,
            '330.155 Paham Ekonomi Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Paham Henry George, paham pajak tunggal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.155 Paham Ekonomi Lainnya"}]'::jsonb,
            3,
            'Paham Henry George, paham pajak tunggal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.156'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.156',
            'Paham Ekonomi Keynesian',
            NULL,
            '330.156 Paham Ekonomi Keynesian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Paham ekonomi Post-Keynesian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.156 Paham Ekonomi Keynesian"}]'::jsonb,
            3,
            'Paham ekonomi Post-Keynesian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.157'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.157',
            'Paham Ekonomi Marginal Utilitas, Paham Neoklasik',
            NULL,
            '330.157 Paham Ekonomi Marginal Utilitas, Paham Neoklasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Paham Jevons, Menger, Walras, Weiser, Bohm-Bawerk, Von Mises, teori utilitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.157 Paham Ekonomi Marginal Utilitas, Paham Neoklasik"}]'::jsonb,
            4,
            'Paham Jevons, Menger, Walras, Weiser, Bohm-Bawerk, Von Mises, teori utilitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.9034'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.9034',
            'Revolusi Industri',
            NULL,
            '330.9034 Revolusi Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":4,"raw_title":"330.9034 Revolusi Industri"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.01',
            'Filsafat dan Teori Ekonomi Perburuhan, Filsafat dan Teori Ketenagakerjaan',
            NULL,
            '331.01 Filsafat dan Teori Ekonomi Perburuhan, Filsafat dan Teori Ketenagakerjaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.01 Filsafat dan Teori Ekonomi Perburuhan, Filsafat dan Teori Ketenagakerjaan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.1',
            'Angkatan Kerja dan Lapangan Pekerjaan',
            NULL,
            '331.1 Angkatan Kerja dan Lapangan Pekerjaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang angkatan kerja dan pengangguran masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pengangguran saja; kelaskan di 331.137."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.1 Angkatan Kerja dan Lapangan Pekerjaan"}]'::jsonb,
            6,
            'Karya komprehensif tentang angkatan kerja dan pengangguran masuk ke kelas ini.
Jangan digunakan untuk pengangguran saja; kelaskan di 331.137.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.01 - 331.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.01 - 331.09',
            'Subdivisi Standar dari Ekonomi Perburuhan',
            NULL,
            '331.01 - 331.09 Subdivisi Standar dari Ekonomi Perburuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.01 - 331.09 Subdivisi Standar dari Ekonomi Perburuhan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.2',
            'Kondisi Buruh, Kondisi Pekerja, Kondisi Pegawai, Kondisi Karyawan',
            NULL,
            '331.2 Kondisi Buruh, Kondisi Pekerja, Kondisi Pegawai, Kondisi Karyawan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang tawar-menawar kolektif untuk menentukan kondisi pekerjaan dan menghasilkan kondisi kerja masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.2 Kondisi Buruh, Kondisi Pekerja, Kondisi Pegawai, Kondisi Karyawan"}]'::jsonb,
            8,
            'Karya komprehensif tentang tawar-menawar kolektif untuk menentukan kondisi pekerjaan dan menghasilkan kondisi kerja masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.03',
            'Kamus Ekonomi Perburuhan, Ensiklopedia Ekonomi Perburuhan, Konkordans Ekonomi Perburuhan',
            NULL,
            '331.03 Kamus Ekonomi Perburuhan, Ensiklopedia Ekonomi Perburuhan, Konkordans Ekonomi Perburuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kamus ketenagakerjaan, ensiklopedia ketenagakerjaan, konkordans ketenagakerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.03 Kamus Ekonomi Perburuhan, Ensiklopedia Ekonomi Perburuhan, Konkordans Ekonomi Perburuhan"}]'::jsonb,
            5,
            'Kamus ketenagakerjaan, ensiklopedia ketenagakerjaan, konkordans ketenagakerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.3',
            'Pekerja Menurut Umur',
            NULL,
            '331.3 Pekerja Menurut Umur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.3 Pekerja Menurut Umur"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.4',
            'Pekerja Wanita',
            NULL,
            '331.4 Pekerja Wanita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Buruh wanita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.4 Pekerja Wanita"}]'::jsonb,
            10,
            'Buruh wanita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.05',
            'Terbitan Berseri Ekonomi Perburuhan, Terbitan Berkala Ekonomi Perburuhan',
            NULL,
            '331.05 Terbitan Berseri Ekonomi Perburuhan, Terbitan Berkala Ekonomi Perburuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Majalah ekonomi perburuhan, jurnal ekonomi perburuhan, buletin ekonomi perburuhan, majalah ketenagakerjaan, jurnal"},{"type":"note","text":"ketenagakerjaan, buletin ketenagakerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.05 Terbitan Berseri Ekonomi Perburuhan, Terbitan Berkala Ekonomi Perburuhan"}]'::jsonb,
            6,
            'Majalah ekonomi perburuhan, jurnal ekonomi perburuhan, buletin ekonomi perburuhan, majalah ketenagakerjaan, jurnal
ketenagakerjaan, buletin ketenagakerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.5',
            'Pekerja dengan Kategori Tertentu',
            NULL,
            '331.5 Pekerja dengan Kategori Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pekerja narapidana, pekerja veteran, pekerja disabilitas/pekerja difabel/pekerja penyandang cacat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.5 Pekerja dengan Kategori Tertentu"}]'::jsonb,
            10,
            'Pekerja narapidana, pekerja veteran, pekerja disabilitas/pekerja difabel/pekerja penyandang cacat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.6',
            'Pekerja Menurut Etnis dan Suku Bangsa',
            NULL,
            '331.6 Pekerja Menurut Etnis dan Suku Bangsa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.6 Pekerja Menurut Etnis dan Suku Bangsa"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.07',
            'Pendidikan Ekonomi Perburuhan, Pelatihan Ekonomi Perburuhan',
            NULL,
            '331.07 Pendidikan Ekonomi Perburuhan, Pelatihan Ekonomi Perburuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pendidikan ketenagakerjaan, pelatihan ketenagakerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.07 Pendidikan Ekonomi Perburuhan, Pelatihan Ekonomi Perburuhan"}]'::jsonb,
            6,
            'Pendidikan ketenagakerjaan, pelatihan ketenagakerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.7',
            'Pekerja Menurut Industri dan Profesi',
            NULL,
            '331.7 Pekerja Menurut Industri dan Profesi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.7 Pekerja Menurut Industri dan Profesi"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.8',
            'Organisasi Buruh dan Manajemen Buruh',
            NULL,
            '331.8 Organisasi Buruh dan Manajemen Buruh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang gerakan buruh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.8 Organisasi Buruh dan Manajemen Buruh"}]'::jsonb,
            12,
            'Karya interdisipliner tentang gerakan buruh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.09',
            'Sejarah Ekonomi Perburuhan, Sejarah Ketenagakerjaan, Lokasi Geografis Tertentu Ekonomi Perburuhan, Lokasi',
            NULL,
            '331.09 Sejarah Ekonomi Perburuhan, Sejarah Ketenagakerjaan, Lokasi Geografis Tertentu Ekonomi Perburuhan, Lokasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Geografis Tertentu Ketenagakerjaan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ekonomi perburuhan di Indonesia 331.09598, sejarah ketenagakerjaan di indonesia 331.09598."},{"type":"note","text":"Angkatan Kerja dan Lapangan Pekerjaan"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.09 Sejarah Ekonomi Perburuhan, Sejarah Ketenagakerjaan, Lokasi Geografis Tertentu Ekonomi Perburuhan, Lokasi"}]'::jsonb,
            6,
            'Geografis Tertentu Ketenagakerjaan
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ekonomi perburuhan di Indonesia 331.09598, sejarah ketenagakerjaan di indonesia 331.09598.
Angkatan Kerja dan Lapangan Pekerjaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.025',
            'Direktori Ekonomi Perburuhan, Direktori Ketenagakerjaan',
            NULL,
            '331.025 Direktori Ekonomi Perburuhan, Direktori Ketenagakerjaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.025 Direktori Ekonomi Perburuhan, Direktori Ketenagakerjaan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.623 - 331.629'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.623 - 331.629',
            'Tenaga Kerja Asing dari Lokasi Tertentu',
            NULL,
            '331.623 - 331.629 Tenaga Kerja Asing dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.62 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: tenaga kerja asing dari Cina 331.6251."},{"type":"note","text":"Tambahkan angka \"0\" notasi 1 - 9 dari Tabel 2 untuk lokasi tujuan."},{"type":"example","text":"Contoh: tenaga kerja dari Cina di Kalifornia 331.62510794, tenaga kerja dari Indonesia ke Malaysia 331.6259805951."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.623 - 331.629 Tenaga Kerja Asing dari Lokasi Tertentu"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 331.62 notasi 3 - 9 dari Tabel 2 .
Contoh: tenaga kerja asing dari Cina 331.6251.
Tambahkan angka "0" notasi 1 - 9 dari Tabel 2 untuk lokasi tujuan.
Contoh: tenaga kerja dari Cina di Kalifornia 331.62510794, tenaga kerja dari Indonesia ke Malaysia 331.6259805951.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.13782 - 331.13789'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.13782 - 331.13789',
            'Pengangguran di Bidang Industri atau Pekerjaan Tertentu',
            NULL,
            '331.13782 - 331.13789 Pengangguran di Bidang Industri atau Pekerjaan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.1378 dengan mengikuti angka 6 dalam 620 - 690."},{"type":"example","text":"Contoh: pengangguran di bidang industri otomotif 331.1378292 (bukan 331.13786292), pengangguran di bidang manufaktur 331.13787"},{"type":"note","text":"(bukan 331.137870)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.13782 - 331.13789 Pengangguran di Bidang Industri atau Pekerjaan Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 331.1378 dengan mengikuti angka 6 dalam 620 - 690.
Contoh: pengangguran di bidang industri otomotif 331.1378292 (bukan 331.13786292), pengangguran di bidang manufaktur 331.13787
(bukan 331.137870).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.13791 - 331.13799'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.13791 - 331.13799',
            'Pengangguran di Lokasi Tertentu',
            NULL,
            '331.13791 - 331.13799 Pengangguran di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.1379 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pengangguran di Amerika Serikat 331.137973."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.13791 - 331.13799 Pengangguran di Lokasi Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 331.1379 notasi 1 - 9 dari Tabel 2 .
Contoh: pengangguran di Amerika Serikat 331.137973.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.89291 - 331.89299'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.89291 - 331.89299',
            'Pemogokan Buruh di Lokasi Tertentu',
            NULL,
            '331.89291 - 331.89299 Pemogokan Buruh di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.8929 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pemogokan di Britania Raya 331.892941."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"331.89291 - 331.89299 Pemogokan Buruh di Lokasi Tertentu"}]'::jsonb,
            13,
            'Tambahkan pada nomor dasar 331.8929 notasi 1 - 9 dari Tabel 2 .
Contoh: pemogokan di Britania Raya 331.892941.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.137901 - 331.137905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.137901 - 331.137905',
            'Periode Sejarah Tertentu tentang Pengangguran',
            NULL,
            '331.137901 - 331.137905 Periode Sejarah Tertentu tentang Pengangguran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.13790 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: pengangguran pada abad 20 331.137904 (bukan 331.137900904)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.137901 - 331.137905 Periode Sejarah Tertentu tentang Pengangguran"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 331.13790 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: pengangguran pada abad 20 331.137904 (bukan 331.137900904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.892901 - 331.892905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.892901 - 331.892905',
            'Periode Sejarah Tertentu tentang Pemogokan Buruh',
            NULL,
            '331.892901 - 331.892905 Periode Sejarah Tertentu tentang Pemogokan Buruh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.89290 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: pemogokan buruh pada Abad 20 331.892904 (bukan 331.892900904)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"331.892901 - 331.892905 Periode Sejarah Tertentu tentang Pemogokan Buruh"}]'::jsonb,
            13,
            'Tambahkan pada nomor dasar 331.89290 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: pemogokan buruh pada Abad 20 331.892904 (bukan 331.892900904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.01',
            'Filsafat dan Teori Ekonomi Keuangan dan Finansial',
            NULL,
            '332.01 Filsafat dan Teori Ekonomi Keuangan dan Finansial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"332.01 Filsafat dan Teori Ekonomi Keuangan dan Finansial"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.1',
            'Bank, Perbankan',
            NULL,
            '332.1 Bank, Perbankan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang bank, lembaga keuangan dan fungsi perbankan masuk ke kelas ini."},{"type":"note","text":"Begitu juga buku tabungan, rekening bank, kegagalan bank."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.1 Bank, Perbankan"}]'::jsonb,
            14,
            'Karya komprehensif tentang bank, lembaga keuangan dan fungsi perbankan masuk ke kelas ini.
Begitu juga buku tabungan, rekening bank, kegagalan bank.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.01 - 332.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.01 - 332.09',
            'Subdivisi Standar dari Ekonomi Keuangan',
            NULL,
            '332.01 - 332.09 Subdivisi Standar dari Ekonomi Keuangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"332.01 - 332.09 Subdivisi Standar dari Ekonomi Keuangan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.03',
            'Kamus Ekonomi Keuangan dan Finansial, Ensiklopedia Ekonomi Keuangan dan Finansial, Konkordans Ekonomi',
            NULL,
            '332.03 Kamus Ekonomi Keuangan dan Finansial, Ensiklopedia Ekonomi Keuangan dan Finansial, Konkordans Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Keuangan dan Finansial"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.03 Kamus Ekonomi Keuangan dan Finansial, Ensiklopedia Ekonomi Keuangan dan Finansial, Konkordans Ekonomi"}]'::jsonb,
            14,
            'Keuangan dan Finansial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.3',
            'Lembaga Perkreditan',
            NULL,
            '332.3 Lembaga Perkreditan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Lembaga simpan pinjam masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk perkreditan; kelaskan di 332.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen perkreditan; kelaskan di 658.88."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.3 Lembaga Perkreditan"}]'::jsonb,
            16,
            'Lembaga simpan pinjam masuk ke kelas ini.
Jangan digunakan untuk perkreditan; kelaskan di 332.7.
Jangan digunakan untuk manajemen perkreditan; kelaskan di 658.88.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.4',
            'Uang',
            NULL,
            '332.4 Uang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang uang masuk ke kelas ini."},{"type":"note","text":"Begitu juga uang sebagai alat tukar."},{"type":"exclusion_note","text":"Jangan digunakan untuk uang palsu; kelaskan di 332.9."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.4 Uang"}]'::jsonb,
            16,
            'Karya komprehensif tentang uang masuk ke kelas ini.
Begitu juga uang sebagai alat tukar.
Jangan digunakan untuk uang palsu; kelaskan di 332.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.05',
            'Terbitan Berseri Ekonomi Keuangan dan Finansial, Terbitan Berkala Ekonomi Keuangan dan Finansial',
            NULL,
            '332.05 Terbitan Berseri Ekonomi Keuangan dan Finansial, Terbitan Berkala Ekonomi Keuangan dan Finansial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Majalah ekonomi keuangan dan finansial, jurnal ekonomi keuangan dan finansial, buletin ekonomi keuangan dan finansial masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.05 Terbitan Berseri Ekonomi Keuangan dan Finansial, Terbitan Berkala Ekonomi Keuangan dan Finansial"}]'::jsonb,
            14,
            'Majalah ekonomi keuangan dan finansial, jurnal ekonomi keuangan dan finansial, buletin ekonomi keuangan dan finansial masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.5',
            'Barter',
            NULL,
            '332.5 Barter',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.5 Barter"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6',
            'Investasi',
            NULL,
            '332.6 Investasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Investasi domestik, investasi individu, investasi swasta, analisis dan manajemen portofolio, penanaman modal, investor masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.6 Investasi"}]'::jsonb,
            17,
            'Investasi domestik, investasi individu, investasi swasta, analisis dan manajemen portofolio, penanaman modal, investor masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.07',
            'Pendidikan Ekonomi Keuangan dan Finansial, Pelatihan Ekonomi Keuangan dan Finansial',
            NULL,
            '332.07 Pendidikan Ekonomi Keuangan dan Finansial, Pelatihan Ekonomi Keuangan dan Finansial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.07 Pendidikan Ekonomi Keuangan dan Finansial, Pelatihan Ekonomi Keuangan dan Finansial"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.7',
            'Kredit, Perkreditan',
            NULL,
            '332.7 Kredit, Perkreditan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pinjaman, hutang-piutang masuk ke kelas ini."},{"type":"note","text":"Begitu juga pinjaman online/pinjol."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.7 Kredit, Perkreditan"}]'::jsonb,
            19,
            'Pinjaman, hutang-piutang masuk ke kelas ini.
Begitu juga pinjaman online/pinjol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.8',
            'Bunga Bank dan Diskon',
            NULL,
            '332.8 Bunga Bank dan Diskon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Suku bunga bank masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.8 Bunga Bank dan Diskon"}]'::jsonb,
            20,
            'Suku bunga bank masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.09',
            'Sejarah Ekonomi Keuangan dan Finansial, Lokasi Geografis Tertentu Ekonomi Keuangan dan Finansial',
            NULL,
            '332.09 Sejarah Ekonomi Keuangan dan Finansial, Lokasi Geografis Tertentu Ekonomi Keuangan dan Finansial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ekonomi keuangan dan finansial di Indonesia 332.09598, sejarah ekonomi keuangan dan finansial di indonesia 332.09598."},{"type":"note","text":"Bank, Perbankan"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.09 Sejarah Ekonomi Keuangan dan Finansial, Lokasi Geografis Tertentu Ekonomi Keuangan dan Finansial"}]'::jsonb,
            14,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ekonomi keuangan dan finansial di Indonesia 332.09598, sejarah ekonomi keuangan dan finansial di indonesia 332.09598.
Bank, Perbankan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.9',
            'Pemalsuan Uang',
            NULL,
            '332.9 Pemalsuan Uang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Uang palsu masuk ke kelas ini."},{"type":"note","text":"Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.9 Pemalsuan Uang"}]'::jsonb,
            20,
            'Uang palsu masuk ke kelas ini.
Ekonomi Pertanahan dan Ekonomi Energi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.21',
            'Bank Tabungan',
            NULL,
            '332.21 Bank Tabungan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.21 Bank Tabungan"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.024',
            'Keuangan Pribadi',
            NULL,
            '332.024 Keuangan Pribadi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"332.024 Keuangan Pribadi"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.025',
            'Direktori Ekonomi Keuangan dan Finansial',
            NULL,
            '332.025 Direktori Ekonomi Keuangan dan Finansial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"332.025 Direktori Ekonomi Keuangan dan Finansial"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.041',
            'Modal, Permodalan',
            NULL,
            '332.041 Modal, Permodalan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk penanaman modal; kelaskan di 332.6."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.041 Modal, Permodalan"}]'::jsonb,
            14,
            'Jangan digunakan untuk penanaman modal; kelaskan di 332.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.042',
            'Keuangan Internasional',
            NULL,
            '332.042 Keuangan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.042 Keuangan Internasional"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.491 - 332.499'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.491 - 332.499',
            'Kebijakan Moneter di Negara Tertentu',
            NULL,
            '332.491 - 332.499 Kebijakan Moneter di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 332.49 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kebijakan moneter di India 332.4954."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.491 - 332.499 Kebijakan Moneter di Negara Tertentu"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 332.49 notasi 1 - 9 dari Tabel 2 .
Contoh: kebijakan moneter di India 332.4954.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6733 - 332.6739'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6733 - 332.6739',
            'Investasi dari Negara Tertentu',
            NULL,
            '332.6733 - 332.6739 Investasi dari Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 332.673 notasi 3 - 9 dari Tabel 2 untuk negara asal investasi."},{"type":"example","text":"Contoh: investasi asing asal Jepang 332.67352."},{"type":"note","text":"Tambahkan angka \"0\" notasi 1 - 9 dari Tabel 2 untuk negara tujuan investasi."},{"type":"example","text":"Contoh: investasi Jepang di Indonesia 332.673520598."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.6733 - 332.6739 Investasi dari Negara Tertentu"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 332.673 notasi 3 - 9 dari Tabel 2 untuk negara asal investasi.
Contoh: investasi asing asal Jepang 332.67352.
Tambahkan angka "0" notasi 1 - 9 dari Tabel 2 untuk negara tujuan investasi.
Contoh: investasi Jepang di Indonesia 332.673520598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.959'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.959',
            'Situasi dan Kondisi Ekonomi di Asia Tenggara',
            NULL,
            '330.959 Situasi dan Kondisi Ekonomi di Asia Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Krisis ekonomi di Asia Tenggara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"330.959 Situasi dan Kondisi Ekonomi di Asia Tenggara"}]'::jsonb,
            5,
            'Krisis ekonomi di Asia Tenggara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.1513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.1513',
            'Merkantilisme',
            NULL,
            '330.1513 Merkantilisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.1513 Merkantilisme"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.1553'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.1553',
            'Paham Monetarisme',
            NULL,
            '330.1553 Paham Monetarisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Paham ekonomi persediaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":3,"raw_title":"330.1553 Paham Monetarisme"}]'::jsonb,
            3,
            'Paham ekonomi persediaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.9598',
            'Situasi dan Kondisi Ekonomi di Indonesia',
            NULL,
            '330.9598 Situasi dan Kondisi Ekonomi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.959' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Krisis ekonomi di Indonesia, krisis moneter di Indonesia, resesi ekonomi di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah ekonomi di Indonesia, sejarah perekonomian Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 330.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: situasi dan kondisi ekonomi di Surabaya 330.95982861."},{"type":"note","text":"Ekonomi Perburuhan"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"330.9598 Situasi dan Kondisi Ekonomi di Indonesia"}]'::jsonb,
            5,
            'Krisis ekonomi di Indonesia, krisis moneter di Indonesia, resesi ekonomi di Indonesia masuk ke kelas ini.
Begitu juga sejarah ekonomi di Indonesia, sejarah perekonomian Indonesia.
Tambahkan pada nomor dasar 330.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: situasi dan kondisi ekonomi di Surabaya 330.95982861.
Ekonomi Perburuhan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '330.015195'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '330.015195',
            'Ekonometrik, Ekonometrika',
            NULL,
            '330.015195 Ekonometrik, Ekonometrika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330.0151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":1,"raw_title":"330.015195 Ekonometrik, Ekonometrika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.011',
            'Hak-Hak Pekerja',
            'Hak-Hak Buruh,',
            '331.011 Hak-Hak Buruh, /Hak-Hak Pekerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.011 Hak-Hak Buruh, /Hak-Hak Pekerja"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.11',
            'Buruh, Pekerja, Pegawai, Karyawan',
            NULL,
            '331.11 Buruh, Pekerja, Pegawai, Karyawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sumber daya tenaga kerja, persediaan tenaga kerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.11 Buruh, Pekerja, Pegawai, Karyawan"}]'::jsonb,
            6,
            'Sumber daya tenaga kerja, persediaan tenaga kerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.012',
            'Kepuasan Pekerja, Ketidakpuasan Pekerja',
            NULL,
            '331.012 Kepuasan Pekerja, Ketidakpuasan Pekerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.012 Kepuasan Pekerja, Ketidakpuasan Pekerja"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.12',
            'Pangsa Kerja, Pasar Tenaga Kerja',
            NULL,
            '331.12 Pangsa Kerja, Pasar Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.12 Pangsa Kerja, Pasar Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.21',
            'Kompensasi Kerja',
            NULL,
            '331.21 Kompensasi Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Upah, gaji, tunjangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.21 Kompensasi Kerja"}]'::jsonb,
            8,
            'Upah, gaji, tunjangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.23',
            'Upah Minimum',
            NULL,
            '331.23 Upah Minimum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Upah minimum regional/UMR masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.23 Upah Minimum"}]'::jsonb,
            9,
            'Upah minimum regional/UMR masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.25',
            'Kondisi Lain tentang Ketenagakerjaan',
            NULL,
            '331.25 Kondisi Lain tentang Ketenagakerjaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.25 Kondisi Lain tentang Ketenagakerjaan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.31',
            'Pekerja Anak-anak',
            NULL,
            '331.31 Pekerja Anak-anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pekerja anak-anak sampai usia 13 tahun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.31 Pekerja Anak-anak"}]'::jsonb,
            10,
            'Pekerja anak-anak sampai usia 13 tahun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.34',
            'Pekerja Remaja',
            NULL,
            '331.34 Pekerja Remaja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pekerja remaja sampai usia 25 tahun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.34 Pekerja Remaja"}]'::jsonb,
            10,
            'Pekerja remaja sampai usia 25 tahun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.43',
            'Pekerja Wanita yang Sudah Menikah',
            NULL,
            '331.43 Pekerja Wanita yang Sudah Menikah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.43 Pekerja Wanita yang Sudah Menikah"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.44',
            'Ibu Pekerja, Ibu Rumah Tangga yang Bekerja',
            NULL,
            '331.44 Ibu Pekerja, Ibu Rumah Tangga yang Bekerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.44 Ibu Pekerja, Ibu Rumah Tangga yang Bekerja"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.62',
            'Tenaga Kerja Asing, Pekerja Asing, Buruh Asing',
            NULL,
            '331.62 Tenaga Kerja Asing, Pekerja Asing, Buruh Asing',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.62 Tenaga Kerja Asing, Pekerja Asing, Buruh Asing"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.71',
            'Pekerjaan Profesional',
            NULL,
            '331.71 Pekerjaan Profesional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.71 Pekerjaan Profesional"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.072',
            'Riset Penelitian Ekonomi Perburuhan, Riset Penelitian Ketenagakerjaan',
            NULL,
            '331.072 Riset Penelitian Ekonomi Perburuhan, Riset Penelitian Ketenagakerjaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Eksperimen ekonomi perburuhan, eksperimen ketenagakerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.072 Riset Penelitian Ekonomi Perburuhan, Riset Penelitian Ketenagakerjaan"}]'::jsonb,
            6,
            'Eksperimen ekonomi perburuhan, eksperimen ketenagakerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.88',
            'Organisasi Buruh, Serikat Pekerja',
            NULL,
            '331.88 Organisasi Buruh, Serikat Pekerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Serikat karyawan, persatuan karyawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.88 Organisasi Buruh, Serikat Pekerja"}]'::jsonb,
            12,
            'Serikat karyawan, persatuan karyawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.89',
            'Manajemen Perundingan Buruh',
            NULL,
            '331.89 Manajemen Perundingan Buruh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.89 Manajemen Perundingan Buruh"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.0112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.0112',
            'Demokrasi Industri',
            NULL,
            '331.0112 Demokrasi Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":5,"raw_title":"331.0112 Demokrasi Industri"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.114',
            'Kualifikasi Tenaga Kerja',
            NULL,
            '331.114 Kualifikasi Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.114 Kualifikasi Tenaga Kerja"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.117',
            'Sistem Perburuhan',
            NULL,
            '331.117 Sistem Perburuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":6,"raw_title":"331.117 Sistem Perburuhan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.118',
            'Pruduktivitas Perburuhan, Produktivitas Buruh',
            NULL,
            '331.118 Pruduktivitas Perburuhan, Produktivitas Buruh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.118 Pruduktivitas Perburuhan, Produktivitas Buruh"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.123',
            'Permintaan Tenaga Kerja, Persyaratan Tenaga Kerja',
            NULL,
            '331.123 Permintaan Tenaga Kerja, Persyaratan Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.123 Permintaan Tenaga Kerja, Persyaratan Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.124',
            'Lowongan Kerja, Kesempatan Kerja',
            NULL,
            '331.124 Lowongan Kerja, Kesempatan Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Peluang kerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.124 Lowongan Kerja, Kesempatan Kerja"}]'::jsonb,
            7,
            'Peluang kerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.125',
            'Aktivitas Tenaga Kerja',
            NULL,
            '331.125 Aktivitas Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.125 Aktivitas Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.126',
            'Perputaran Tenaga Kerja',
            NULL,
            '331.126 Perputaran Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.126 Perputaran Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.127'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.127',
            'Mobilitas Tenaga Kerja',
            NULL,
            '331.127 Mobilitas Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.127 Mobilitas Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.128',
            'Penempatan Tenaga Kerja',
            NULL,
            '331.128 Penempatan Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.128 Penempatan Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.133',
            'Diskriminasi dalam Ketenagakerjaan, Diskriminasi dalam Berkerja',
            NULL,
            '331.133 Diskriminasi dalam Ketenagakerjaan, Diskriminasi dalam Berkerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.133 Diskriminasi dalam Ketenagakerjaan, Diskriminasi dalam Berkerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.136',
            'Kekurangan Tenaga Kerja',
            NULL,
            '331.136 Kekurangan Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.136 Kekurangan Tenaga Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.137'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.137',
            'Pengangguran, Ketunakaryaan',
            NULL,
            '331.137 Pengangguran, Ketunakaryaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kelebihan tenaga kerja, surplus tenaga kerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.137 Pengangguran, Ketunakaryaan"}]'::jsonb,
            7,
            'Kelebihan tenaga kerja, surplus tenaga kerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.252',
            'Pensiun',
            NULL,
            '331.252 Pensiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Usia tidak produktif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.252 Pensiun"}]'::jsonb,
            9,
            'Usia tidak produktif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.256',
            'Lingkungan Kerja, Lingkungan Pekerjaan',
            NULL,
            '331.256 Lingkungan Kerja, Lingkungan Pekerjaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kondisi fisik tempat kerja, kualitas lingkungan kerja, fasilitas kerja, tempat kerja masuk ke kelas ini."},{"type":"note","text":"Begitu juga tekanan kerja."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.256 Lingkungan Kerja, Lingkungan Pekerjaan"}]'::jsonb,
            9,
            'Kondisi fisik tempat kerja, kualitas lingkungan kerja, fasilitas kerja, tempat kerja masuk ke kelas ini.
Begitu juga tekanan kerja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.257'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.257',
            'Jam Kerja',
            NULL,
            '331.257 Jam Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pengurangan jam kerja, jadwal kerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.257 Jam Kerja"}]'::jsonb,
            9,
            'Pengurangan jam kerja, jadwal kerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.394'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.394',
            'Pekerja Dewasa',
            NULL,
            '331.394 Pekerja Dewasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.394 Pekerja Dewasa"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.398'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.398',
            'Pekerja Lanjut Usia',
            NULL,
            '331.398 Pekerja Lanjut Usia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.398 Pekerja Lanjut Usia"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.544'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.544',
            'Buruh Migran',
            NULL,
            '331.544 Buruh Migran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":10,"raw_title":"331.544 Buruh Migran"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.792',
            'Pekerja Kerah Putih',
            NULL,
            '331.792 Pekerja Kerah Putih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.792 Pekerja Kerah Putih"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.793',
            'Pekerja di Bidang Layanan',
            NULL,
            '331.793 Pekerja di Bidang Layanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.793 Pekerja di Bidang Layanan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.794'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.794',
            'Pekerja Industri',
            NULL,
            '331.794 Pekerja Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang pekerja industri masuk ke kelas ini."},{"type":"note","text":"Begitu juga buruh pabrik, karyawan perusahaan, karyawan pabrik."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.794 Pekerja Industri"}]'::jsonb,
            11,
            'Karya komprehensif tentang pekerja industri masuk ke kelas ini.
Begitu juga buruh pabrik, karyawan perusahaan, karyawan pabrik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.795'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.795',
            'Pekerja Pemerintah',
            NULL,
            '331.795 Pekerja Pemerintah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.795 Pekerja Pemerintah"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.798'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.798',
            'Pekerja Tanpa Keahlian Khusus',
            NULL,
            '331.798 Pekerja Tanpa Keahlian Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kuli, pesuruh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.798 Pekerja Tanpa Keahlian Khusus"}]'::jsonb,
            12,
            'Kuli, pesuruh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.891'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.891',
            'Kontrak Kerja Buruh dan Topik yang Berkaitan',
            NULL,
            '331.891 Kontrak Kerja Buruh dan Topik yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"331.891 Kontrak Kerja Buruh dan Topik yang Berkaitan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.892',
            'Pemogokan Buruh, Mogok Kerja',
            NULL,
            '331.892 Pemogokan Buruh, Mogok Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"331.892 Pemogokan Buruh, Mogok Kerja"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.2101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.2101',
            'Teori Kompensasi',
            NULL,
            '331.2101 Teori Kompensasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Teori penawaran, teori produktivitas marginal, teori pendapatan nasional, teori pendapatan per kapita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.2101 Teori Kompensasi"}]'::jsonb,
            8,
            'Teori penawaran, teori produktivitas marginal, teori pendapatan nasional, teori pendapatan per kapita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.2592'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.2592',
            'Pelatihan Kerja',
            NULL,
            '331.2592 Pelatihan Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang masa percobaan kerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.2592 Pelatihan Kerja"}]'::jsonb,
            9,
            'Karya interdisipliner tentang masa percobaan kerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.2596'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.2596',
            'Keamanan Pekerja, Keselamatan Kerja, Jaminan untuk Tenaga Kerja',
            NULL,
            '331.2596 Keamanan Pekerja, Keselamatan Kerja, Jaminan untuk Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Hak untuk promosi dan kenaikan jabatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.2596 Keamanan Pekerja, Keselamatan Kerja, Jaminan untuk Tenaga Kerja"}]'::jsonb,
            9,
            'Hak untuk promosi dan kenaikan jabatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.2598',
            'Regulasi dan Peraturan Kerja',
            NULL,
            '331.2598 Regulasi dan Peraturan Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Disiplin karyawan, disiplin bekerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.2598 Regulasi dan Peraturan Kerja"}]'::jsonb,
            9,
            'Disiplin karyawan, disiplin bekerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.6209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.6209',
            'Tenaga Kerja Asing di Wilayah Tertentu',
            NULL,
            '331.6209 Tenaga Kerja Asing di Wilayah Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"example","text":"Contoh: tenaga kerja asing di Kanada 331.620971."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.6209 Tenaga Kerja Asing di Wilayah Tertentu"}]'::jsonb,
            11,
            'Contoh: tenaga kerja asing di Kanada 331.620971.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.8732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.8732',
            'Keanggotaan Organisasi Buruh',
            NULL,
            '331.8732 Keanggotaan Organisasi Buruh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kebijakan dan peraturan keanggotaan organisasi buruh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.8732 Keanggotaan Organisasi Buruh"}]'::jsonb,
            12,
            'Kebijakan dan peraturan keanggotaan organisasi buruh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.8801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.8801',
            'Filsafat dan Teori tentang Organisasi Buruh',
            NULL,
            '331.8801 Filsafat dan Teori tentang Organisasi Buruh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Teori kontra monopoli masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.8801 Filsafat dan Teori tentang Organisasi Buruh"}]'::jsonb,
            12,
            'Teori kontra monopoli masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.12042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.12042',
            'Kebijakan Pemerintah tentang Pangsa Kerja',
            NULL,
            '331.12042 Kebijakan Pemerintah tentang Pangsa Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.12042 Kebijakan Pemerintah tentang Pangsa Kerja"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.25723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.25723',
            'Hari Kerja',
            NULL,
            '331.25723 Hari Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.257' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pembagian shift kerja, kerja paruh waktu, kerja lepas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.25723 Hari Kerja"}]'::jsonb,
            9,
            'Pembagian shift kerja, kerja paruh waktu, kerja lepas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.25922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.25922',
            'Kerja Magang',
            NULL,
            '331.25922 Kerja Magang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.2592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":9,"raw_title":"331.25922 Kerja Magang"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.62598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.62598',
            'Pekerja dari Indonesia',
            NULL,
            '331.62598 Pekerja dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tenaga kerja Indonesia/TKI, tenaga kerja wanita/TKW, buruh migran Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 331.62 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"note","text":"Tambahkan angka \"0\" notasi 1 - 9 dari Tabel 2 untuk lokasi tujuan."},{"type":"example","text":"Contoh: TKI Ponorogo di Taiwan 331.625982811051245."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.62598 Pekerja dari Indonesia"}]'::jsonb,
            11,
            'Tenaga kerja Indonesia/TKI, tenaga kerja wanita/TKW, buruh migran Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 331.62 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Tambahkan angka "0" notasi 1 - 9 dari Tabel 2 untuk lokasi tujuan.
Contoh: TKI Ponorogo di Taiwan 331.625982811051245.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.88091'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.88091',
            'Organisasi Buruh Internasional, Serikat Buruh Internasional',
            NULL,
            '331.88091 Organisasi Buruh Internasional, Serikat Buruh Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.88091 Organisasi Buruh Internasional, Serikat Buruh Internasional"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.120424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.120424',
            'Penciptaan Lapangan Pekerjaan, Membuat Lapangan Pekerjaan',
            NULL,
            '331.120424 Penciptaan Lapangan Pekerjaan, Membuat Lapangan Pekerjaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.12042' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":7,"raw_title":"331.120424 Penciptaan Lapangan Pekerjaan, Membuat Lapangan Pekerjaan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.1379598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.1379598',
            'Pengangguran di Indonesia',
            NULL,
            '331.1379598 Pengangguran di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.137' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.1379 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pengangguran di kota Malang 331.13795982822."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":8,"raw_title":"331.1379598 Pengangguran di Indonesia"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 331.1379 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pengangguran di kota Malang 331.13795982822.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.6209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.6209598',
            'Tenaga Kerja Asing di Indonesia',
            NULL,
            '331.6209598 Tenaga Kerja Asing di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.6209' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":11,"raw_title":"331.6209598 Tenaga Kerja Asing di Indonesia"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.8809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.8809598',
            'Organisasi Buruh, Serikat Pekerja di Indonesia',
            NULL,
            '331.8809598 Organisasi Buruh, Serikat Pekerja di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Serikat Buruh Indonesia/SBI masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 331.8809 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: serikat karyawan di Kabupaten Deli Serdang 331.88095981212, persatuan karyawan di Kota Kendari 331.88095984831."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":12,"raw_title":"331.8809598 Organisasi Buruh, Serikat Pekerja di Indonesia"}]'::jsonb,
            12,
            'Serikat Buruh Indonesia/SBI masuk ke kelas ini.
Tambahkan pada nomor dasar 331.8809 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: serikat karyawan di Kabupaten Deli Serdang 331.88095981212, persatuan karyawan di Kota Kendari 331.88095984831.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '331.8929598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '331.8929598',
            'Pemogokan Buruh di Indonesia',
            NULL,
            '331.8929598 Pemogokan Buruh di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '331.892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 331.8929 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pemogokan di Kabupaten Tangerang 331.89295982321."},{"type":"note","text":"Ekonomi Keuangan"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":13,"raw_title":"331.8929598 Pemogokan Buruh di Indonesia"}]'::jsonb,
            13,
            'Tambahkan pada nomor dasar 331.8929 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pemogokan di Kabupaten Tangerang 331.89295982321.
Ekonomi Keuangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.11',
            'Bank Sentral',
            NULL,
            '332.11 Bank Sentral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 332.1109 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Dewan Gubernur Sistem Cadangan Federal Amerika Serikat 332.110973."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.11 Bank Sentral"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 332.1109 notasi 4 - 9 dari Tabel 2 .
Contoh: Dewan Gubernur Sistem Cadangan Federal Amerika Serikat 332.110973.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.12',
            'Bank Komersial',
            NULL,
            '332.12 Bank Komersial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Bank pasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.12 Bank Komersial"}]'::jsonb,
            15,
            'Bank pasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.16',
            'Bank dengan Berbagai Fungsi',
            NULL,
            '332.16 Bank dengan Berbagai Fungsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Cabang bank, perusahaan induk bank, merger bank masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.16 Bank dengan Berbagai Fungsi"}]'::jsonb,
            15,
            'Cabang bank, perusahaan induk bank, merger bank masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.17',
            'Layanan Bank',
            NULL,
            '332.17 Layanan Bank',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kegiatan perbankan, layanan simpan pinjam bank masuk ke kelas ini."},{"type":"note","text":"Begitu juga deposito, pinjaman, dana talangan, dan lain-lain."},{"type":"note","text":"Begitu juga Anjungan Tunai Mandiri/ATM, perbankan internet."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.17 Layanan Bank"}]'::jsonb,
            15,
            'Kegiatan perbankan, layanan simpan pinjam bank masuk ke kelas ini.
Begitu juga deposito, pinjaman, dana talangan, dan lain-lain.
Begitu juga Anjungan Tunai Mandiri/ATM, perbankan internet.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.34',
            'Penggadaian, Lembaga Gadai',
            NULL,
            '332.34 Penggadaian, Lembaga Gadai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.34 Penggadaian, Lembaga Gadai"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.41',
            'Nilai Uang, Inflasi',
            NULL,
            '332.41 Nilai Uang, Inflasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kurs mata uang, deflasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.41 Nilai Uang, Inflasi"}]'::jsonb,
            16,
            'Kurs mata uang, deflasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.42',
            'Standar Moneter',
            NULL,
            '332.42 Standar Moneter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.42 Standar Moneter"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.45',
            'Pertukaran Asing, Sistem Moneter Internasional',
            NULL,
            '332.45 Pertukaran Asing, Sistem Moneter Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.45 Pertukaran Asing, Sistem Moneter Internasional"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.46',
            'Kebijakan Moneter',
            NULL,
            '332.46 Kebijakan Moneter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.46 Kebijakan Moneter"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.62',
            'Pialang Sekuritas',
            NULL,
            '332.62 Pialang Sekuritas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pialang investasi, penasehat investasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.62 Pialang Sekuritas"}]'::jsonb,
            17,
            'Pialang investasi, penasehat investasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.63',
            'Investasi dalam Bentuk Khusus',
            NULL,
            '332.63 Investasi dalam Bentuk Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.63 Investasi dalam Bentuk Khusus"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.65',
            'Pertukaran Sekuritas Internasional',
            NULL,
            '332.65 Pertukaran Sekuritas Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.65 Pertukaran Sekuritas Internasional"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.66',
            'Investasi Perbankan',
            NULL,
            '332.66 Investasi Perbankan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.66 Investasi Perbankan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.67',
            'Investasi Industri Tertentu',
            NULL,
            '332.67 Investasi Industri Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.67 Investasi Industri Tertentu"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.71',
            'Kredit Usaha Tani, Kredit Pertanian',
            NULL,
            '332.71 Kredit Usaha Tani, Kredit Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sistem ijon masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.71 Kredit Usaha Tani, Kredit Pertanian"}]'::jsonb,
            19,
            'Sistem ijon masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.072',
            'Riset Penelitian Ekonomi Keuangan dan Finansial',
            NULL,
            '332.072 Riset Penelitian Ekonomi Keuangan dan Finansial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Eksperimen ekonomi keuangan dan finansial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.072 Riset Penelitian Ekonomi Keuangan dan Finansial"}]'::jsonb,
            14,
            'Eksperimen ekonomi keuangan dan finansial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.72',
            'Kredit Perumahan, Kredit Rumah',
            NULL,
            '332.72 Kredit Perumahan, Kredit Rumah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kredit perumahan rakyat/KPR masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.72 Kredit Perumahan, Kredit Rumah"}]'::jsonb,
            20,
            'Kredit perumahan rakyat/KPR masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.74',
            'Kredit Lainnya',
            NULL,
            '332.74 Kredit Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kredit komersial, kredit konsumtif, kredit usaha kecil, kredit candak kulak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.74 Kredit Lainnya"}]'::jsonb,
            20,
            'Kredit komersial, kredit konsumtif, kredit usaha kecil, kredit candak kulak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.75',
            'Bangkrut, Kebangkrutan, Pailit',
            NULL,
            '332.75 Bangkrut, Kebangkrutan, Pailit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.75 Bangkrut, Kebangkrutan, Pailit"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.76',
            'Alat-alat Perkreditan',
            NULL,
            '332.76 Alat-alat Perkreditan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Cek, kartu debit, kartu pintar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.76 Alat-alat Perkreditan"}]'::jsonb,
            20,
            'Cek, kartu debit, kartu pintar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.123',
            'Bank Internasional',
            NULL,
            '332.123 Bank Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.123 Bank Internasional"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.152',
            'Dana Moneter Internasional',
            NULL,
            '332.152 Dana Moneter Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.152 Dana Moneter Internasional"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.153',
            'Lembaga Keuangan Internasional',
            NULL,
            '332.153 Lembaga Keuangan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.153 Lembaga Keuangan Internasional"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.401',
            'Filsafat dan Teori tentang Uang',
            NULL,
            '332.401 Filsafat dan Teori tentang Uang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Teori pendapatan dan saldo kas, teori perputaran dan kecepatan uang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.401 Filsafat dan Teori tentang Uang"}]'::jsonb,
            16,
            'Teori pendapatan dan saldo kas, teori perputaran dan kecepatan uang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.404',
            'Uang Kertas',
            NULL,
            '332.404 Uang Kertas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Nota bank masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.404 Uang Kertas"}]'::jsonb,
            16,
            'Nota bank masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.0424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.0424',
            'Pergerakan Modal',
            NULL,
            '332.0424 Pergerakan Modal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.042' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":14,"raw_title":"332.0424 Pergerakan Modal"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.452',
            'Pertukaran Internasional dengan Standar Emas',
            NULL,
            '332.452 Pertukaran Internasional dengan Standar Emas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.452 Pertukaran Internasional dengan Standar Emas"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.456'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.456',
            'Rata-Rata Pertukaran',
            NULL,
            '332.456 Rata-Rata Pertukaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Konversi mata uang masuk ke kelas ini."},{"type":"note","text":"Begitu juga valas/valuta asing."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.456 Rata-Rata Pertukaran"}]'::jsonb,
            17,
            'Konversi mata uang masuk ke kelas ini.
Begitu juga valas/valuta asing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.632',
            'Investasi Sekuritas',
            NULL,
            '332.632 Investasi Sekuritas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang spekulasi keuangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.632 Investasi Sekuritas"}]'::jsonb,
            17,
            'Karya komprehensif tentang spekulasi keuangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.643'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.643',
            'Pertukaran Sekuritas',
            NULL,
            '332.643 Pertukaran Sekuritas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pasar saham/pasar modal, bursa saham, bursa efek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.643 Pertukaran Sekuritas"}]'::jsonb,
            18,
            'Pasar saham/pasar modal, bursa saham, bursa efek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.644',
            'Pertukaran Komoditas',
            NULL,
            '332.644 Pertukaran Komoditas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.644 Pertukaran Komoditas"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.645',
            'Spekulasi',
            NULL,
            '332.645 Spekulasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang spekulasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.645 Spekulasi"}]'::jsonb,
            19,
            'Karya komprehensif tentang spekulasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.673',
            'Investasi Internasional',
            NULL,
            '332.673 Investasi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.67' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang investasi internasional masuk ke kelas ini."},{"type":"note","text":"Begitu juga penanaman modal asing/PMA."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.673 Investasi Internasional"}]'::jsonb,
            19,
            'Karya komprehensif tentang investasi internasional masuk ke kelas ini.
Begitu juga penanaman modal asing/PMA.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.765'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.765',
            'Kartu Kredit',
            NULL,
            '332.765 Kartu Kredit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang kartu kredit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"332.765 Kartu Kredit"}]'::jsonb,
            20,
            'Karya komprehensif tentang kartu kredit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.1532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.1532',
            'Bank Dunia',
            NULL,
            '332.1532 Bank Dunia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.1532 Bank Dunia"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.4042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.4042',
            'Koin Emas dan Perak',
            NULL,
            '332.4042 Koin Emas dan Perak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.404' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang koin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":16,"raw_title":"332.4042 Koin Emas dan Perak"}]'::jsonb,
            16,
            'Karya interdisipliner tentang koin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6322',
            'Investasi Saham',
            NULL,
            '332.6322 Investasi Saham',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Forex masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.6322 Investasi Saham"}]'::jsonb,
            18,
            'Forex masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6323',
            'Investasi Obligasi',
            NULL,
            '332.6323 Investasi Obligasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.6323 Investasi Obligasi"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6324',
            'Investasi Perumahan',
            NULL,
            '332.6324 Investasi Perumahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.6324 Investasi Perumahan"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6328'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6328',
            'Komoditas',
            NULL,
            '332.6328 Komoditas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Spekulasi komoditas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.6328 Komoditas"}]'::jsonb,
            18,
            'Spekulasi komoditas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.6732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.6732',
            'Peraturan Pemerintah tentang Investasi Internasional',
            NULL,
            '332.6732 Peraturan Pemerintah tentang Investasi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.673' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":19,"raw_title":"332.6732 Peraturan Pemerintah tentang Investasi Internasional"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.10285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.10285',
            'Komputer untuk Perbankan',
            NULL,
            '332.10285 Komputer untuk Perbankan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.10285 Komputer untuk Perbankan"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.49598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.49598',
            'Kebijakan Moneter di Indonesia',
            NULL,
            '332.49598 Kebijakan Moneter di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":17,"raw_title":"332.49598 Kebijakan Moneter di Indonesia"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.63228'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.63228',
            'Spekulasi Saham',
            NULL,
            '332.63228 Spekulasi Saham',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.63228 Spekulasi Saham"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.63232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.63232',
            'Sekuritas Pemerintah',
            NULL,
            '332.63232 Sekuritas Pemerintah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang jaminan pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.63232 Sekuritas Pemerintah"}]'::jsonb,
            18,
            'Karya komprehensif tentang jaminan pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.63242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.63242',
            'Investasi Tanah',
            NULL,
            '332.63242 Investasi Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.63242 Investasi Tanah"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.63244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.63244',
            'Hipotek',
            NULL,
            '332.63244 Hipotek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.6324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.63244 Hipotek"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.1109598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.1109598',
            'Bank Indonesia',
            NULL,
            '332.1109598 Bank Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":15,"raw_title":"332.1109598 Bank Indonesia"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '332.64309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '332.64309598',
            'Pertukaran Sekuritas di Indonesia',
            NULL,
            '332.64309598 Pertukaran Sekuritas di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '332.643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Bursa Efek Indonesia/BEI masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":18,"raw_title":"332.64309598 Pertukaran Sekuritas di Indonesia"}]'::jsonb,
            18,
            'Bursa Efek Indonesia/BEI masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 330–332 (Teori Ekonomi, Tenaga Kerja & Keuangan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
