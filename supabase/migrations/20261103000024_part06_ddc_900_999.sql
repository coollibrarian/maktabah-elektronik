-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 4–5 [979.4 … 912.598182] (Bagian 06 dari 30)
-- Total Entri: 160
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '979.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '979.4',
            'Kalifornia, Sejarah Kalifornia',
            NULL,
            '979.4 Kalifornia, Sejarah Kalifornia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '979' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":23,"raw_title":"979.4 Kalifornia, Sejarah Kalifornia"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '979.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '979.5',
            'Oregon, Sejarah Oregon',
            NULL,
            '979.5 Oregon, Sejarah Oregon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '979' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":23,"raw_title":"979.5 Oregon, Sejarah Oregon"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '979.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '979.6',
            'Idaho, Sejarah Idaho',
            NULL,
            '979.6 Idaho, Sejarah Idaho',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '979' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":23,"raw_title":"979.6 Idaho, Sejarah Idaho"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '979.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '979.7',
            'Washington, Sejarah Washington',
            NULL,
            '979.7 Washington, Sejarah Washington',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '979' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":23,"raw_title":"979.7 Washington, Sejarah Washington"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '979.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '979.8',
            'Alaska, Sejarah Alaska',
            NULL,
            '979.8 Alaska, Sejarah Alaska',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '979' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":23,"raw_title":"979.8 Alaska, Sejarah Alaska"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.0072',
            'Riset Penelitian Sejarah Amerika Selatan',
            NULL,
            '980.0072 Riset Penelitian Sejarah Amerika Selatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.0072 Riset Penelitian Sejarah Amerika Selatan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '981.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '981.01',
            'Sejarah Awal Brazil sampai Tahun 1500',
            NULL,
            '981.01 Sejarah Awal Brazil sampai Tahun 1500',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"981.01 Sejarah Awal Brazil sampai Tahun 1500"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '981.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '981.03',
            'Sejarah Brazil Periode Kolonial Tahun 1500 - 1822',
            NULL,
            '981.03 Sejarah Brazil Periode Kolonial Tahun 1500 - 1822',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Brazil abad 16, 17, dan 18 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"981.03 Sejarah Brazil Periode Kolonial Tahun 1500 - 1822"}]'::jsonb,
            2,
            'Sejarah Brazil abad 16, 17, dan 18 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '981.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '981.04',
            'Periode Kerajaan Brazil Tahun 1822 - 1889',
            NULL,
            '981.04 Periode Kerajaan Brazil Tahun 1822 - 1889',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Brazil abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"981.04 Periode Kerajaan Brazil Tahun 1822 - 1889"}]'::jsonb,
            3,
            'Sejarah Brazil abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '981.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '981.05',
            'Sejarah Brazil Periode Republik Pertama Tahun 1889 - 1930',
            NULL,
            '981.05 Sejarah Brazil Periode Republik Pertama Tahun 1889 - 1930',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"981.05 Sejarah Brazil Periode Republik Pertama Tahun 1889 - 1930"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '981.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '981.06',
            'Sejarah Brazil Periode Republik Kedua mulai Tahun 1930',
            NULL,
            '981.06 Sejarah Brazil Periode Republik Kedua mulai Tahun 1930',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Brazil abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Brazilia periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"981.06 Sejarah Brazil Periode Republik Kedua mulai Tahun 1930"}]'::jsonb,
            3,
            'Sejarah Brazil abad 20 masuk ke kelas ini.
Begitu juga sejarah Brazilia periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.01',
            'Sejarah Awal Argentina sampai Tahun 1516',
            NULL,
            '982.01 Sejarah Awal Argentina sampai Tahun 1516',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982.01 Sejarah Awal Argentina sampai Tahun 1516"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.02',
            'Sejarah Argentina Periode Penjelajahan dan Kolonisasi Bangsa Eropa Tahun 1516 - 1810',
            NULL,
            '982.02 Sejarah Argentina Periode Penjelajahan dan Kolonisasi Bangsa Eropa Tahun 1516 - 1810',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Argentina abad 16 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Argentina periode penjajahan."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982.02 Sejarah Argentina Periode Penjelajahan dan Kolonisasi Bangsa Eropa Tahun 1516 - 1810"}]'::jsonb,
            3,
            'Sejarah Argentina abad 16 masuk ke kelas ini.
Begitu juga sejarah Argentina periode penjajahan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.03',
            'Periode Perang Kemerdekaan Argentina Tahun 1810 - 1829',
            NULL,
            '982.03 Periode Perang Kemerdekaan Argentina Tahun 1810 - 1829',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982.03 Periode Perang Kemerdekaan Argentina Tahun 1810 - 1829"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.04',
            'Sejarah Argentina Tahun 1829 - 1861',
            NULL,
            '982.04 Sejarah Argentina Tahun 1829 - 1861',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Argentina abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982.04 Sejarah Argentina Tahun 1829 - 1861"}]'::jsonb,
            3,
            'Sejarah Argentina abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.05',
            'Sejarah Argentina Tahun 1861 - 1910',
            NULL,
            '982.05 Sejarah Argentina Tahun 1861 - 1910',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982.05 Sejarah Argentina Tahun 1861 - 1910"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.06',
            'Sejarah Argentina Tahun 1910 - 1999',
            NULL,
            '982.06 Sejarah Argentina Tahun 1910 - 1999',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"982.06 Sejarah Argentina Tahun 1910 - 1999"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982.07',
            'Sejarah Argentina mulai Tahun 1999',
            NULL,
            '982.07 Sejarah Argentina mulai Tahun 1999',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Argentina periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"982.07 Sejarah Argentina mulai Tahun 1999"}]'::jsonb,
            4,
            'Sejarah Argentina periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.01',
            'Sejarah Awal Cile sampai Tahun 1535',
            NULL,
            '983.01 Sejarah Awal Cile sampai Tahun 1535',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.01 Sejarah Awal Cile sampai Tahun 1535"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.02',
            'Sejarah Cile Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1535 - 1560',
            NULL,
            '983.02 Sejarah Cile Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1535 - 1560',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Cile abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.02 Sejarah Cile Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1535 - 1560"}]'::jsonb,
            4,
            'Sejarah Cile abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.03',
            'Sejarah Cile Periode Kolonial Tahun 1560 - 1810',
            NULL,
            '983.03 Sejarah Cile Periode Kolonial Tahun 1560 - 1810',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Cile periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.03 Sejarah Cile Periode Kolonial Tahun 1560 - 1810"}]'::jsonb,
            4,
            'Sejarah Cile periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.04',
            'Periode Awal Republik Cile Tahun 1810 - 1861',
            NULL,
            '983.04 Periode Awal Republik Cile Tahun 1810 - 1861',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Cile abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.04 Periode Awal Republik Cile Tahun 1810 - 1861"}]'::jsonb,
            4,
            'Sejarah Cile abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.05',
            'Periode Republik Otokratik Cile Tahun 1830 - 1861',
            NULL,
            '983.05 Periode Republik Otokratik Cile Tahun 1830 - 1861',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.05 Periode Republik Otokratik Cile Tahun 1830 - 1861"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983.06',
            'Kelanjutan Periode Republik Cile mulai Tahun 1861',
            NULL,
            '983.06 Kelanjutan Periode Republik Cile mulai Tahun 1861',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983.06 Kelanjutan Periode Republik Cile mulai Tahun 1861"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984.01',
            'Sejarah Awal Bolivia sampai Tahun 1532',
            NULL,
            '984.01 Sejarah Awal Bolivia sampai Tahun 1532',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"984.01 Sejarah Awal Bolivia sampai Tahun 1532"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984.02',
            'Sejarah Bolivia Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1532 - 1559',
            NULL,
            '984.02 Sejarah Bolivia Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1532 - 1559',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Bolivia abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"984.02 Sejarah Bolivia Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1532 - 1559"}]'::jsonb,
            5,
            'Sejarah Bolivia abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984.03',
            'Sejarah Bolivia Periode Kolonial Tahun 1559 - 1809',
            NULL,
            '984.03 Sejarah Bolivia Periode Kolonial Tahun 1559 - 1809',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Bolivia periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"984.03 Sejarah Bolivia Periode Kolonial Tahun 1559 - 1809"}]'::jsonb,
            5,
            'Sejarah Bolivia periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984.04',
            'Sejarah Bolivia Tahun 1809 - 1899',
            NULL,
            '984.04 Sejarah Bolivia Tahun 1809 - 1899',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah perjuangan kemerdekaan Bolivia tahun 1809 - 1825, periode pembentukan Republik Bolivia tahun 1825 - 1831, periode"},{"type":"note","text":"Republik Konservatif Bolivia tahun 1883 - 1899 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Konfederasi Bolivia-Peru tahun 1836 - 1839."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"984.04 Sejarah Bolivia Tahun 1809 - 1899"}]'::jsonb,
            5,
            'Sejarah perjuangan kemerdekaan Bolivia tahun 1809 - 1825, periode pembentukan Republik Bolivia tahun 1825 - 1831, periode
Republik Konservatif Bolivia tahun 1883 - 1899 masuk ke kelas ini.
Begitu juga Konfederasi Bolivia-Peru tahun 1836 - 1839.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984.05',
            'Sejarah Bolivia Tahun 1899 - 1997',
            NULL,
            '984.05 Sejarah Bolivia Tahun 1899 - 1997',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Bolivia abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Revolusi Bolivia tahun 1952."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"984.05 Sejarah Bolivia Tahun 1899 - 1997"}]'::jsonb,
            6,
            'Sejarah Bolivia abad 20 masuk ke kelas ini.
Begitu juga Revolusi Bolivia tahun 1952.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.01',
            'Sejarah Awal Peru sampai Tahun 1519',
            NULL,
            '985.01 Sejarah Awal Peru sampai Tahun 1519',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985.01 Sejarah Awal Peru sampai Tahun 1519"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.02',
            'Sejarah Peru Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1519 - 1555',
            NULL,
            '985.02 Sejarah Peru Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1519 - 1555',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Peru abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985.02 Sejarah Peru Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1519 - 1555"}]'::jsonb,
            6,
            'Sejarah Peru abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.03',
            'Sejarah Peru Periode Kolonial Tahun 1555 - 1808',
            NULL,
            '985.03 Sejarah Peru Periode Kolonial Tahun 1555 - 1808',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Peru periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985.03 Sejarah Peru Periode Kolonial Tahun 1555 - 1808"}]'::jsonb,
            6,
            'Sejarah Peru periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.04',
            'Sejarah Perjuangan Kemerdekaan Peru Tahun 1808 - 1824',
            NULL,
            '985.04 Sejarah Perjuangan Kemerdekaan Peru Tahun 1808 - 1824',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985.04 Sejarah Perjuangan Kemerdekaan Peru Tahun 1808 - 1824"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.05',
            'Sejarah Peru Tahun 1824 - 1867',
            NULL,
            '985.05 Sejarah Peru Tahun 1824 - 1867',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Peru abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Konfederasi Peru-Bolivia tahun 1836 - 1839."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985.05 Sejarah Peru Tahun 1824 - 1867"}]'::jsonb,
            6,
            'Sejarah Peru abad 19 masuk ke kelas ini.
Begitu juga Konfederasi Peru-Bolivia tahun 1836 - 1839.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985.06',
            'Sejarah Peru Tahun 1867 - 1980',
            NULL,
            '985.06 Sejarah Peru Tahun 1867 - 1980',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Periode Rekonstruksi Peru tahun 1883 - 1895, periode Pemerintahan Revolusioner Peru tahun 1968 - 1980 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"985.06 Sejarah Peru Tahun 1867 - 1980"}]'::jsonb,
            7,
            'Periode Rekonstruksi Peru tahun 1883 - 1895, periode Pemerintahan Revolusioner Peru tahun 1968 - 1980 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.1',
            'Kolombia, Sejarah Kolombia',
            NULL,
            '986.1 Kolombia, Sejarah Kolombia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986.1 Kolombia, Sejarah Kolombia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986.6',
            'Ekuador, Sejarah Ekuador',
            NULL,
            '986.6 Ekuador, Sejarah Ekuador',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":8,"raw_title":"986.6 Ekuador, Sejarah Ekuador"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.01',
            'Sejarah Awal Venezuela sampai Tahun 1498',
            NULL,
            '987.01 Sejarah Awal Venezuela sampai Tahun 1498',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987.01 Sejarah Awal Venezuela sampai Tahun 1498"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.02',
            'Sejarah Venezuela Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1498 - 1528',
            NULL,
            '987.02 Sejarah Venezuela Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1498 - 1528',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987.02 Sejarah Venezuela Periode Penjelajahan dan Eksplorasi Bangsa Eropa Tahun 1498 - 1528"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.03',
            'Sejarah Venezuela Periode Kolonial Tahun 1528 - 1810',
            NULL,
            '987.03 Sejarah Venezuela Periode Kolonial Tahun 1528 - 1810',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Venezuela periode penjajahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987.03 Sejarah Venezuela Periode Kolonial Tahun 1528 - 1810"}]'::jsonb,
            9,
            'Sejarah Venezuela periode penjajahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.04',
            'Sejarah Perjuangan Kemerdekaan Venezuela Tahun 1810 - 1821',
            NULL,
            '987.04 Sejarah Perjuangan Kemerdekaan Venezuela Tahun 1810 - 1821',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987.04 Sejarah Perjuangan Kemerdekaan Venezuela Tahun 1810 - 1821"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.05',
            'Sejarah Venezuela sebagai Bagian dari Kolombia Raya Tahun 1821 - 1830',
            NULL,
            '987.05 Sejarah Venezuela sebagai Bagian dari Kolombia Raya Tahun 1821 - 1830',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987.05 Sejarah Venezuela sebagai Bagian dari Kolombia Raya Tahun 1821 - 1830"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987.06',
            'Periode Republik Venezuela mulai Tahun 1830',
            NULL,
            '987.06 Periode Republik Venezuela mulai Tahun 1830',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Venezuela abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Revolusi April 1870."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987.06 Periode Republik Venezuela mulai Tahun 1830"}]'::jsonb,
            9,
            'Sejarah Venezuela abad 19 masuk ke kelas ini.
Begitu juga Revolusi April 1870.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.01',
            'Sejarah Awal Guiana sampai Tahun 1815',
            NULL,
            '988.01 Sejarah Awal Guiana sampai Tahun 1815',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.01 Sejarah Awal Guiana sampai Tahun 1815"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.1',
            'Sejarah Guyana, Guyana',
            NULL,
            '988.1 Sejarah Guyana, Guyana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.1 Sejarah Guyana, Guyana"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.02',
            'Sejarah Guiana Tahun 1815 - 1945',
            NULL,
            '988.02 Sejarah Guiana Tahun 1815 - 1945',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.02 Sejarah Guiana Tahun 1815 - 1945"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.2',
            'Guiana Prancis, Sejarah Guiana Prancis',
            NULL,
            '988.2 Guiana Prancis, Sejarah Guiana Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.2 Guiana Prancis, Sejarah Guiana Prancis"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.03',
            'Sejarah Guiana mulai Tahun 1945',
            NULL,
            '988.03 Sejarah Guiana mulai Tahun 1945',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Guiana abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Guiana periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988.03 Sejarah Guiana mulai Tahun 1945"}]'::jsonb,
            10,
            'Sejarah Guiana abad 20 masuk ke kelas ini.
Begitu juga sejarah Guiana periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988.3',
            'Suriname, Sejarah Suriname',
            NULL,
            '988.3 Suriname, Sejarah Suriname',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"988.3 Suriname, Sejarah Suriname"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.2',
            'Paraguay, Sejarah Paraguay',
            NULL,
            '989.2 Paraguay, Sejarah Paraguay',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"989.2 Paraguay, Sejarah Paraguay"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989.5',
            'Uruguay, Sejarah Uruguay',
            NULL,
            '989.5 Uruguay, Sejarah Uruguay',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '989' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":12,"raw_title":"989.5 Uruguay, Sejarah Uruguay"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '990.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '990.072',
            'Riset Penelitian Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,',
            NULL,
            '990.072 Riset Penelitian Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"990.072 Riset Penelitian Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,"}]'::jsonb,
            2,
            'Dunia Extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.01',
            'Sejarah Awal Selandia Baru sampai Tahun 1840 Sejarah bangsa Maori sebelum kedatangan bangsa Eropa masuk ke kelas',
            NULL,
            '993.01 Sejarah Awal Selandia Baru sampai Tahun 1840 Sejarah bangsa Maori sebelum kedatangan bangsa Eropa masuk ke kelas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"ini. Sejarah peradaban bangsa Maori masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"993.01 Sejarah Awal Selandia Baru sampai Tahun 1840 Sejarah bangsa Maori sebelum kedatangan bangsa Eropa masuk ke kelas"}]'::jsonb,
            2,
            'ini. Sejarah peradaban bangsa Maori masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.02',
            'Sejarah Selandia Baru Periode Kolonial Tahun 1840 - 1908 Sejarah Selandia Baru abad 19 masuk ke kelas ini.',
            NULL,
            '993.02 Sejarah Selandia Baru Periode Kolonial Tahun 1840 - 1908 Sejarah Selandia Baru abad 19 masuk ke kelas ini.',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"993.02 Sejarah Selandia Baru Periode Kolonial Tahun 1840 - 1908 Sejarah Selandia Baru abad 19 masuk ke kelas ini."}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.03',
            'Sejarah Selandia Baru Tahun 1908 - 1999 Sejarah Selandia Baru periode Dominion tahun 1908 - 1947 masuk ke kelas ini.',
            NULL,
            '993.03 Sejarah Selandia Baru Tahun 1908 - 1999 Sejarah Selandia Baru periode Dominion tahun 1908 - 1947 masuk ke kelas ini.',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"993.03 Sejarah Selandia Baru Tahun 1908 - 1999 Sejarah Selandia Baru periode Dominion tahun 1908 - 1947 masuk ke kelas ini."}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993.04',
            'Sejarah Selandia Baru mulai Tahun 2000 Sejarah Selandia Baru periode sekarang masuk ke kelas ini.',
            NULL,
            '993.04 Sejarah Selandia Baru mulai Tahun 2000 Sejarah Selandia Baru periode sekarang masuk ke kelas ini.',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '993' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Australia"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"993.04 Sejarah Selandia Baru mulai Tahun 2000 Sejarah Selandia Baru periode sekarang masuk ke kelas ini."}]'::jsonb,
            3,
            'Australia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.01',
            'Sejarah Awal Australia sampai Tahun 1788 Karya komprehensif tentang sejarah peradaban bangsa Aborigin masuk ke kelas',
            NULL,
            '994.01 Sejarah Awal Australia sampai Tahun 1788 Karya komprehensif tentang sejarah peradaban bangsa Aborigin masuk ke kelas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.01 Sejarah Awal Australia sampai Tahun 1788 Karya komprehensif tentang sejarah peradaban bangsa Aborigin masuk ke kelas"}]'::jsonb,
            3,
            'ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.02',
            'Sejarah Australia Periode Kedatangan dan Pertumbuhan Bangsa Eropa Tahun 1788 - 1851 Sejarah Australia abad 19',
            NULL,
            '994.02 Sejarah Australia Periode Kedatangan dan Pertumbuhan Bangsa Eropa Tahun 1788 - 1851 Sejarah Australia abad 19',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.02 Sejarah Australia Periode Kedatangan dan Pertumbuhan Bangsa Eropa Tahun 1788 - 1851 Sejarah Australia abad 19"}]'::jsonb,
            3,
            'masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.03',
            'Sejarah Australia Periode Pembentukan Pemerintahan Tahun 1851 - 1901 Sejarah Australia periode konsolidasi masuk ke',
            NULL,
            '994.03 Sejarah Australia Periode Pembentukan Pemerintahan Tahun 1851 - 1901 Sejarah Australia periode konsolidasi masuk ke',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.03 Sejarah Australia Periode Pembentukan Pemerintahan Tahun 1851 - 1901 Sejarah Australia periode konsolidasi masuk ke"}]'::jsonb,
            3,
            'kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.04',
            'Sejarah Australia Periode Persemakmuran mulai Tahun 1901 Sejarah Australia abad 20 masuk ke kelas ini.',
            NULL,
            '994.04 Sejarah Australia Periode Persemakmuran mulai Tahun 1901 Sejarah Australia abad 20 masuk ke kelas ini.',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.04 Sejarah Australia Periode Persemakmuran mulai Tahun 1901 Sejarah Australia abad 20 masuk ke kelas ini."}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.05',
            'Sejarah Australia Tahun 1945 - 1966',
            NULL,
            '994.05 Sejarah Australia Tahun 1945 - 1966',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.05 Sejarah Australia Tahun 1945 - 1966"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.06',
            'Sejarah Australia Tahun 1966 - 1999',
            NULL,
            '994.06 Sejarah Australia Tahun 1966 - 1999',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.06 Sejarah Australia Tahun 1966 - 1999"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994.07',
            'Sejarah Australia mulai Tahun 2000 Sejarah Australia periode sekarang masuk ke kelas ini.',
            NULL,
            '994.07 Sejarah Australia mulai Tahun 2000 Sejarah Australia periode sekarang masuk ke kelas ini.',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '994' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Papua Nugini dan Negara-negara Melanesia"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994.07 Sejarah Australia mulai Tahun 2000 Sejarah Australia periode sekarang masuk ke kelas ini."}]'::jsonb,
            3,
            'Papua Nugini dan Negara-negara Melanesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.1',
            'Sejarah Papua Keterangan: lebih direkomendasikan menggunakan 959.88 untuk sejarah Papua. Sejarah Irian Jaya masuk ke',
            NULL,
            '995.1 Sejarah Papua Keterangan: lebih direkomendasikan menggunakan 959.88 untuk sejarah Papua. Sejarah Irian Jaya masuk ke',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sejarah suku Asmat 959.88181 , sejarah Raja Ampat 959.88311 ."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995.1 Sejarah Papua Keterangan: lebih direkomendasikan menggunakan 959.88 untuk sejarah Papua. Sejarah Irian Jaya masuk ke"}]'::jsonb,
            4,
            'kelas ini.
Tambahkan pada nomor dasar 9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sejarah suku Asmat 959.88181 , sejarah Raja Ampat 959.88311 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.3',
            'Sejarah Papua Nugini',
            NULL,
            '995.3 Sejarah Papua Nugini',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995.3 Sejarah Papua Nugini"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.4',
            'Sejarah Papuan Region Bagian dari Papua Nugini',
            NULL,
            '995.4 Sejarah Papuan Region Bagian dari Papua Nugini',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.4 Sejarah Papuan Region Bagian dari Papua Nugini"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.6',
            'Sejarah Highlands Region Bagian dari Papua Nugini',
            NULL,
            '995.6 Sejarah Highlands Region Bagian dari Papua Nugini',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.6 Sejarah Highlands Region Bagian dari Papua Nugini"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.7',
            'Sejarah Momase Region',
            NULL,
            '995.7 Sejarah Momase Region',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.7 Sejarah Momase Region"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.8',
            'Sejarah Kepulauan Bismarck',
            NULL,
            '995.8 Sejarah Kepulauan Bismarck',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.8 Sejarah Kepulauan Bismarck"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.9',
            'Negara-negara Sejarah Malenesia',
            NULL,
            '995.9 Negara-negara Sejarah Malenesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"995.9 Negara-negara Sejarah Malenesia"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995.101 - 995.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995.101 - 995.104',
            'Periode Sejarah Papua dan Papua Barat Keterangan: lebih direkomendasikan menggunakan 959.88 untuk sejarah',
            NULL,
            '995.101 - 995.104 Periode Sejarah Papua dan Papua Barat Keterangan: lebih direkomendasikan menggunakan 959.88 untuk sejarah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '995' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Papua."},{"type":"note","text":"Tambahkan pada nomor dasar 959.88 dengan mengikuti angka 959.80 dalam 959.801 - 959.804."},{"type":"example","text":"Contoh: sejarah Papua dan Papua Barat periode pemerintahan Soekarno 959.88035 (bukan 959.889598035)."},{"type":"note","text":"Tambahkan pada nomor dasar 9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sejarah suku Asmat periode penjajahan Belanda 959.88181022 ."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995.101 - 995.104 Periode Sejarah Papua dan Papua Barat Keterangan: lebih direkomendasikan menggunakan 959.88 untuk sejarah"}]'::jsonb,
            4,
            'Papua.
Tambahkan pada nomor dasar 959.88 dengan mengikuti angka 959.80 dalam 959.801 - 959.804.
Contoh: sejarah Papua dan Papua Barat periode pemerintahan Soekarno 959.88035 (bukan 959.889598035).
Tambahkan pada nomor dasar 9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sejarah suku Asmat periode penjajahan Belanda 959.88181022 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.4',
            'Sejarah Kepulauan Khatulistiwa di Kawasan Pasifik',
            NULL,
            '996.4 Sejarah Kepulauan Khatulistiwa di Kawasan Pasifik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"996.4 Sejarah Kepulauan Khatulistiwa di Kawasan Pasifik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.5',
            'Pulau-pulau Pasifik Tengah Barat, Mikronesia Sejarah Pulau-pulau Pasifik Tengah Barat, sejarah Mikronesia masuk ke kelas',
            NULL,
            '996.5 Pulau-pulau Pasifik Tengah Barat, Mikronesia Sejarah Pulau-pulau Pasifik Tengah Barat, sejarah Mikronesia masuk ke kelas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Negara Federasi Mikronesia; kelaskan di nomor 996.6."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Pulau-pulau Mikronesia Timur; kelaskan di nomor 996.8."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"996.5 Pulau-pulau Pasifik Tengah Barat, Mikronesia Sejarah Pulau-pulau Pasifik Tengah Barat, sejarah Mikronesia masuk ke kelas"}]'::jsonb,
            6,
            'ini.
Jangan digunakan untuk sejarah Negara Federasi Mikronesia; kelaskan di nomor 996.6.
Jangan digunakan untuk sejarah Pulau-pulau Mikronesia Timur; kelaskan di nomor 996.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.6',
            'Negara Federasi Mikronesia, Republik Palau Sejarah Negara Federasi Mikronesia, sejarah Republik Palau masuk ke kelas ini.',
            NULL,
            '996.6 Negara Federasi Mikronesia, Republik Palau Sejarah Negara Federasi Mikronesia, sejarah Republik Palau masuk ke kelas ini.',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.6 Negara Federasi Mikronesia, Republik Palau Sejarah Negara Federasi Mikronesia, sejarah Republik Palau masuk ke kelas ini."}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.7',
            'Sejarah Kepulauan Mariana',
            NULL,
            '996.7 Sejarah Kepulauan Mariana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.7 Sejarah Kepulauan Mariana"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.8',
            'Sejarah Pulau-pulau Mikronesia Timur',
            NULL,
            '996.8 Sejarah Pulau-pulau Mikronesia Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.8 Sejarah Pulau-pulau Mikronesia Timur"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996.9',
            'Sejarah Hawaii dan Pulau-pulau Pasifik Tengah Utara Sejarah Hawaii dan Pulau-pulau Pasifik Tengah Utara atau sejarah',
            NULL,
            '996.9 Sejarah Hawaii dan Pulau-pulau Pasifik Tengah Utara Sejarah Hawaii dan Pulau-pulau Pasifik Tengah Utara atau sejarah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '996' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Hawaii saja masuk ke kelas ini. Karya komprehensif tentang sejarah Hawaii masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":7,"raw_title":"996.9 Sejarah Hawaii dan Pulau-pulau Pasifik Tengah Utara Sejarah Hawaii dan Pulau-pulau Pasifik Tengah Utara atau sejarah"}]'::jsonb,
            7,
            'Hawaii saja masuk ke kelas ini. Karya komprehensif tentang sejarah Hawaii masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997.1',
            'Pulau Falkland, Kepulauan Georgia Selatan and Kepulauan Sandwich Selatan, Kepulauan Bouvet Sejarah Pulau Falkland,',
            NULL,
            '997.1 Pulau Falkland, Kepulauan Georgia Selatan and Kepulauan Sandwich Selatan, Kepulauan Bouvet Sejarah Pulau Falkland,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '997' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Kepulauan Georgia Selatan and Kepulauan Sandwich Selatan, Kepulauan Bouvet masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Pulau Falkland saja; kelaskan di nomor 997.11."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997.1 Pulau Falkland, Kepulauan Georgia Selatan and Kepulauan Sandwich Selatan, Kepulauan Bouvet Sejarah Pulau Falkland,"}]'::jsonb,
            8,
            'Kepulauan Georgia Selatan and Kepulauan Sandwich Selatan, Kepulauan Bouvet masuk ke kelas ini.
Jangan digunakan untuk sejarah Pulau Falkland saja; kelaskan di nomor 997.11.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997.3',
            'Sejarah Saint Helena dan Sekitarnya',
            NULL,
            '997.3 Sejarah Saint Helena dan Sekitarnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '997' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Kepulauan Arktik dan Antarktika"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997.3 Sejarah Saint Helena dan Sekitarnya"}]'::jsonb,
            8,
            'Kepulauan Arktik dan Antarktika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '998.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '998.2',
            'Sejarah Greenland',
            NULL,
            '998.2 Sejarah Greenland',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '998' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":9,"raw_title":"998.2 Sejarah Greenland"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.468'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.468',
            'Tempat Kemping, Lokasi Kemping',
            NULL,
            '910.468 Tempat Kemping, Lokasi Kemping',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.468 Tempat Kemping, Lokasi Kemping"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981',
            'Peta Sumatera, Atlas Sumatera',
            NULL,
            '912.5981 Peta Sumatera, Atlas Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta Aceh"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":1,"raw_title":"912.5981 Peta Sumatera, Atlas Sumatera"}]'::jsonb,
            1,
            'Peta Aceh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982',
            'Peta Jawa, Atlas Jawa',
            NULL,
            '912.5982 Peta Jawa, Atlas Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta Kota Jakarta"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":29,"raw_title":"912.5982 Peta Jawa, Atlas Jawa"}]'::jsonb,
            29,
            'Peta Kota Jakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983',
            'Peta Kalimantan, Atlas Kalimantan',
            NULL,
            '912.5983 Peta Kalimantan, Atlas Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta Kalimantan Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.5983 Peta Kalimantan, Atlas Kalimantan"}]'::jsonb,
            51,
            'Peta Kalimantan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984',
            'Peta Sulawesi, Atlas Sulawesi',
            NULL,
            '912.5984 Peta Sulawesi, Atlas Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta Sulawesi Utara"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.5984 Peta Sulawesi, Atlas Sulawesi"}]'::jsonb,
            61,
            'Peta Sulawesi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985',
            'Peta Kepulauan Maluku, Atlas Kepulauan Maluku',
            NULL,
            '912.5985 Peta Kepulauan Maluku, Atlas Kepulauan Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Maluku saja; kelaskan di nomor 912.59852 ."},{"type":"note","text":"Peta Maluku"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.5985 Peta Kepulauan Maluku, Atlas Kepulauan Maluku"}]'::jsonb,
            75,
            'Jangan digunakan untuk peta/atlas Maluku saja; kelaskan di nomor 912.59852 .
Peta Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986',
            'Peta Kepulauan Nusa Tenggara, Atlas Kepulauan Nusa Tenggara',
            NULL,
            '912.5986 Peta Kepulauan Nusa Tenggara, Atlas Kepulauan Nusa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta Bali"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986 Peta Kepulauan Nusa Tenggara, Atlas Kepulauan Nusa Tenggara"}]'::jsonb,
            79,
            'Peta Bali'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5987'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5987',
            'Peta Timor Timur, Atlas Timor Timur',
            NULL,
            '912.5987 Peta Timor Timur, Atlas Timor Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Peta Timor Leste, atlas Timor Leste masuk ke kelas ini."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Lokasi Tertentu"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.5987 Peta Timor Timur, Atlas Timor Timur"}]'::jsonb,
            5,
            'Peta Timor Leste, atlas Timor Leste masuk ke kelas ini.
Geografi dan Perjalanan Wisata di Lokasi Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988',
            'Peta Irian Barat, Atlas Irian Barat',
            NULL,
            '912.5988 Peta Irian Barat, Atlas Irian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951."},{"type":"note","text":"Peta Provinsi Papua"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.5988 Peta Irian Barat, Atlas Irian Barat"}]'::jsonb,
            86,
            'Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951.
Peta Provinsi Papua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59811',
            'Peta Aceh, Atlas Aceh',
            NULL,
            '912.59811 Peta Aceh, Atlas Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta/atlas Nanggroe Aceh Darussalam, peta/atlas Daerah Istimewa Aceh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":1,"raw_title":"912.59811 Peta Aceh, Atlas Aceh"}]'::jsonb,
            1,
            'Peta/atlas Nanggroe Aceh Darussalam, peta/atlas Daerah Istimewa Aceh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59812',
            'Peta Sumatera Utara, Atlas Sumatera Utara',
            NULL,
            '912.59812 Peta Sumatera Utara, Atlas Sumatera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.59812 Peta Sumatera Utara, Atlas Sumatera Utara"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59813',
            'Peta Sumatera Barat, Atlas Sumatera Barat',
            NULL,
            '912.59813 Peta Sumatera Barat, Atlas Sumatera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.59813 Peta Sumatera Barat, Atlas Sumatera Barat"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814',
            'Peta Riau dan Kepulauan Riau, Atlas Riau dan Kepulauan Riau',
            NULL,
            '912.59814 Peta Riau dan Kepulauan Riau, Atlas Riau dan Kepulauan Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta dan atlas Kepulauan Riau saja; kelaskan di nomor 912.598143 ."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.59814 Peta Riau dan Kepulauan Riau, Atlas Riau dan Kepulauan Riau"}]'::jsonb,
            14,
            'Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814.
Jangan digunakan untuk peta dan atlas Kepulauan Riau saja; kelaskan di nomor 912.598143 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59815',
            'Peta Jambi, Atlas Jambi',
            NULL,
            '912.59815 Peta Jambi, Atlas Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.59815 Peta Jambi, Atlas Jambi"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816',
            'Peta Sumatera Selatan dan Bangka Belitung, Atlas Sumatera Selatan dan Bangka Belitung',
            NULL,
            '912.59816 Peta Sumatera Selatan dan Bangka Belitung, Atlas Sumatera Selatan dan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816 sedangkan untuk Kepulauan Bangka Belitung saja"},{"type":"note","text":"mendapatkan notasi -598196."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.59816 Peta Sumatera Selatan dan Bangka Belitung, Atlas Sumatera Selatan dan Bangka Belitung"}]'::jsonb,
            20,
            'Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816 sedangkan untuk Kepulauan Bangka Belitung saja
mendapatkan notasi -598196.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59817',
            'Peta Bengkulu, Atlas Bengkulu',
            NULL,
            '912.59817 Peta Bengkulu, Atlas Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59817 Peta Bengkulu, Atlas Bengkulu"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59818',
            'Peta Lampung, Atlas Lampung',
            NULL,
            '912.59818 Peta Lampung, Atlas Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.59818 Peta Lampung, Atlas Lampung"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59822',
            'Peta Kota Jakarta. Atlas Kota Jakarta',
            NULL,
            '912.59822 Peta Kota Jakarta. Atlas Kota Jakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta/atlas Daerah Khusus Ibu Kota Jakarta, peta/atlas kawasan Jabodetabek (Jakarta, Bogor, Depok, Tangerang, Bekasi) masuk ke"},{"type":"note","text":"kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kabupaten Bogor; kelaskan di nomor 912.5982411 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kota Bogor; kelaskan di nomor 912.5982412 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kota Depok; kelaskan di nomor 912.5982413 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kabupaten Tangerang; kelaskan di nomor 912.5982321 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kota Tangerang; kelaskan di nomor 912.5982322 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kabupaten Bekasi; kelaskan di nomor 912.5982421 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kota Bekasi; kelaskan di nomor 912.5982422 ."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":29,"raw_title":"912.59822 Peta Kota Jakarta. Atlas Kota Jakarta"}]'::jsonb,
            29,
            'Peta/atlas Daerah Khusus Ibu Kota Jakarta, peta/atlas kawasan Jabodetabek (Jakarta, Bogor, Depok, Tangerang, Bekasi) masuk ke
kelas ini.
Jangan digunakan untuk peta/atlas Kabupaten Bogor; kelaskan di nomor 912.5982411 .
Jangan digunakan untuk peta/atlas Kota Bogor; kelaskan di nomor 912.5982412 .
Jangan digunakan untuk peta/atlas Kota Depok; kelaskan di nomor 912.5982413 .
Jangan digunakan untuk peta/atlas Kabupaten Tangerang; kelaskan di nomor 912.5982321 .
Jangan digunakan untuk peta/atlas Kota Tangerang; kelaskan di nomor 912.5982322 .
Jangan digunakan untuk peta/atlas Kabupaten Bekasi; kelaskan di nomor 912.5982421 .
Jangan digunakan untuk peta/atlas Kota Bekasi; kelaskan di nomor 912.5982422 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59823',
            'Peta Banten, Atlas Banten',
            NULL,
            '912.59823 Peta Banten, Atlas Banten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.59823 Peta Banten, Atlas Banten"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59824',
            'Peta Jawa Barat, Atlas Jawa Barat',
            NULL,
            '912.59824 Peta Jawa Barat, Atlas Jawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.59824 Peta Jawa Barat, Atlas Jawa Barat"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59826',
            'Peta Jawa Tengah, Atlas Jawa Tengah',
            NULL,
            '912.59826 Peta Jawa Tengah, Atlas Jawa Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.59826 Peta Jawa Tengah, Atlas Jawa Tengah"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59827',
            'Peta Yogyakarta, Atlas Yogyakarta',
            NULL,
            '912.59827 Peta Yogyakarta, Atlas Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Peta/atlas Daerah Istimewa Yogyakarta masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":43,"raw_title":"912.59827 Peta Yogyakarta, Atlas Yogyakarta"}]'::jsonb,
            43,
            'Peta/atlas Daerah Istimewa Yogyakarta masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59828',
            'Peta Jawa Timur, Atlas Jawa Timur',
            NULL,
            '912.59828 Peta Jawa Timur, Atlas Jawa Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.59828 Peta Jawa Timur, Atlas Jawa Timur"}]'::jsonb,
            44,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59832',
            'Peta Kalimantan Barat, Atlas Kalimantan Barat',
            NULL,
            '912.59832 Peta Kalimantan Barat, Atlas Kalimantan Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.59832 Peta Kalimantan Barat, Atlas Kalimantan Barat"}]'::jsonb,
            51,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59834',
            'Peta Kalimantan Tengah, Atlas Kalimantan Tengah',
            NULL,
            '912.59834 Peta Kalimantan Tengah, Atlas Kalimantan Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.59834 Peta Kalimantan Tengah, Atlas Kalimantan Tengah"}]'::jsonb,
            53,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59836'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59836',
            'Peta Kalimantan Selatan, Atlas Kalimantan Selatan',
            NULL,
            '912.59836 Peta Kalimantan Selatan, Atlas Kalimantan Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.59836 Peta Kalimantan Selatan, Atlas Kalimantan Selatan"}]'::jsonb,
            56,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59838'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59838',
            'Peta Kalimantan Timur, Atlas Kalimantan Timur',
            NULL,
            '912.59838 Peta Kalimantan Timur, Atlas Kalimantan Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.59838 Peta Kalimantan Timur, Atlas Kalimantan Timur"}]'::jsonb,
            58,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59839',
            'Peta Kalimantan Utara, Atlas Kalimantan Utara',
            NULL,
            '912.59839 Peta Kalimantan Utara, Atlas Kalimantan Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.59839 Peta Kalimantan Utara, Atlas Kalimantan Utara"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59842',
            'Peta Sulawesi Utara, Atlas Sulawesi Utara',
            NULL,
            '912.59842 Peta Sulawesi Utara, Atlas Sulawesi Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.59842 Peta Sulawesi Utara, Atlas Sulawesi Utara"}]'::jsonb,
            61,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59843',
            'Peta Gorontalo, Atlas Gorontalo',
            NULL,
            '912.59843 Peta Gorontalo, Atlas Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.59843 Peta Gorontalo, Atlas Gorontalo"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59844',
            'Peta Sulawesi Tengah, Atlas Sulawesi Tengah',
            NULL,
            '912.59844 Peta Sulawesi Tengah, Atlas Sulawesi Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.59844 Peta Sulawesi Tengah, Atlas Sulawesi Tengah"}]'::jsonb,
            64,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59846'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59846',
            'Peta Sulawesi Barat, Atlas Sulawesi Barat',
            NULL,
            '912.59846 Peta Sulawesi Barat, Atlas Sulawesi Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.59846 Peta Sulawesi Barat, Atlas Sulawesi Barat"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59847'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59847',
            'Peta Sulawesi Selatan, Atlas Sulawesi Selatan',
            NULL,
            '912.59847 Peta Sulawesi Selatan, Atlas Sulawesi Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.59847 Peta Sulawesi Selatan, Atlas Sulawesi Selatan"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59848'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59848',
            'Peta Sulawesi Tenggara, Atlas Sulawesi Tenggara',
            NULL,
            '912.59848 Peta Sulawesi Tenggara, Atlas Sulawesi Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.59848 Peta Sulawesi Tenggara, Atlas Sulawesi Tenggara"}]'::jsonb,
            72,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59852',
            'Peta Maluku, Atlas Maluku',
            NULL,
            '912.59852 Peta Maluku, Atlas Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.59852 Peta Maluku, Atlas Maluku"}]'::jsonb,
            75,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59854',
            'Peta Maluku Utara, Atlas Maluku Utara',
            NULL,
            '912.59854 Peta Maluku Utara, Atlas Maluku Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.59854 Peta Maluku Utara, Atlas Maluku Utara"}]'::jsonb,
            77,
            'Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59862',
            'Peta Bali, Atlas Bali',
            NULL,
            '912.59862 Peta Bali, Atlas Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.59862 Peta Bali, Atlas Bali"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59865',
            'Peta Nusa Tenggara Barat, Atlas Nusa Tenggara Barat',
            NULL,
            '912.59865 Peta Nusa Tenggara Barat, Atlas Nusa Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.59865 Peta Nusa Tenggara Barat, Atlas Nusa Tenggara Barat"}]'::jsonb,
            80,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59868'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59868',
            'Peta Nusa Tenggara Timur, Atlas Nusa Tenggara Timur',
            NULL,
            '912.59868 Peta Nusa Tenggara Timur, Atlas Nusa Tenggara Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.59868 Peta Nusa Tenggara Timur, Atlas Nusa Tenggara Timur"}]'::jsonb,
            82,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59881',
            'Peta Provinsi Papua, Atlas Provinsi Papua',
            NULL,
            '912.59881 Peta Provinsi Papua, Atlas Provinsi Papua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.59881 Peta Provinsi Papua, Atlas Provinsi Papua"}]'::jsonb,
            86,
            'Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59883'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59883',
            'Peta Papua Barat, Atlas Papua Barat',
            NULL,
            '912.59883 Peta Papua Barat, Atlas Papua Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512."},{"type":"note","text":"Peta/atlas Bird''s Head Peninsula, peta/atlas kawasan Kepala Burung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":91,"raw_title":"912.59883 Peta Papua Barat, Atlas Papua Barat"}]'::jsonb,
            91,
            'Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512.
Peta/atlas Bird''s Head Peninsula, peta/atlas kawasan Kepala Burung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598111',
            'Peta Aceh Besar dan sekitarnya, Atlas Aceh Besar dan sekitarnya',
            NULL,
            '912.598111 Peta Aceh Besar dan sekitarnya, Atlas Aceh Besar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banda Aceh, Sabang, Pidie, dan Pidie Jaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":1,"raw_title":"912.598111 Peta Aceh Besar dan sekitarnya, Atlas Aceh Besar dan sekitarnya"}]'::jsonb,
            1,
            'Begitu juga peta/atlas Banda Aceh, Sabang, Pidie, dan Pidie Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598112',
            'Peta Aceh Barat dan sekitarnya, Atlas Aceh Barat dan sekitarnya',
            NULL,
            '912.598112 Peta Aceh Barat dan sekitarnya, Atlas Aceh Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Aceh Jaya, Simeuleu, dan Nagan Raya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.598112 Peta Aceh Barat dan sekitarnya, Atlas Aceh Barat dan sekitarnya"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Aceh Jaya, Simeuleu, dan Nagan Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598113',
            'Peta Aceh Tengah dan sekitarnya, Atlas Aceh Tengah dan sekitarnya',
            NULL,
            '912.598113 Peta Aceh Tengah dan sekitarnya, Atlas Aceh Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bener Meriah dan Gayo Lues."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.598113 Peta Aceh Tengah dan sekitarnya, Atlas Aceh Tengah dan sekitarnya"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Bener Meriah dan Gayo Lues.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598114',
            'Peta Aceh Utara dan sekitarnya, Atlas Aceh Utara dan sekitarnya',
            NULL,
            '912.598114 Peta Aceh Utara dan sekitarnya, Atlas Aceh Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lhokseumawe dan Bireuen."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.598114 Peta Aceh Utara dan sekitarnya, Atlas Aceh Utara dan sekitarnya"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Lhokseumawe dan Bireuen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598115',
            'Peta Aceh Tenggara, Atlas Aceh Tenggara',
            NULL,
            '912.598115 Peta Aceh Tenggara, Atlas Aceh Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe Bulan, Bukit"},{"type":"note","text":"Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.598115 Peta Aceh Tenggara, Atlas Aceh Tenggara"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe Bulan, Bukit
Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598116',
            'Peta Aceh Selatan dan sekitarnya, Atlas Aceh Selatan dan sekitarnya',
            NULL,
            '912.598116 Peta Aceh Selatan dan sekitarnya, Atlas Aceh Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Aceh Barat Daya, Aceh Singkil dan Subulussalam."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.598116 Peta Aceh Selatan dan sekitarnya, Atlas Aceh Selatan dan sekitarnya"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Aceh Barat Daya, Aceh Singkil dan Subulussalam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598117',
            'Peta Aceh Timur dan sekitarnya, Atlas Aceh Timur dan sekitarnya',
            NULL,
            '912.598117 Peta Aceh Timur dan sekitarnya, Atlas Aceh Timur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Langsa dan Aceh Tamiang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.598117 Peta Aceh Timur dan sekitarnya, Atlas Aceh Timur dan sekitarnya"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Langsa dan Aceh Tamiang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598121',
            'Peta Medan dan sekitarnya, Atlas Medan dan sekitarnya',
            NULL,
            '912.598121 Peta Medan dan sekitarnya, Atlas Medan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Deli Serdang dan Serdang Bedagai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.598121 Peta Medan dan sekitarnya, Atlas Medan dan sekitarnya"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Deli Serdang dan Serdang Bedagai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598122',
            'Peta Binjai dan Langkat, Atlas Binjai dan Langkat',
            NULL,
            '912.598122 Peta Binjai dan Langkat, Atlas Binjai dan Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.598122 Peta Binjai dan Langkat, Atlas Binjai dan Langkat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598123',
            'Peta Pematangsiantar dan sekitarnya, Atlas Pematangsiantar dan sekitarnya',
            NULL,
            '912.598123 Peta Pematangsiantar dan sekitarnya, Atlas Pematangsiantar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.598123 Peta Pematangsiantar dan sekitarnya, Atlas Pematangsiantar dan sekitarnya"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598124',
            'Peta Tapanuli Tengah dan sekitarnya, Atlas Tapanuli Tengah dan sekitarnya',
            NULL,
            '912.598124 Peta Tapanuli Tengah dan sekitarnya, Atlas Tapanuli Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.598124 Peta Tapanuli Tengah dan sekitarnya, Atlas Tapanuli Tengah dan sekitarnya"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598125',
            'Peta Samosir dan Toba Samosir, Atlas Samosir dan Toba Samosir',
            NULL,
            '912.598125 Peta Samosir dan Toba Samosir, Atlas Samosir dan Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.598125 Peta Samosir dan Toba Samosir, Atlas Samosir dan Toba Samosir"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598126',
            'Peta Labuhanbatu dan sekitarnya, Atlas Labuhanbatu dan sekitarnya',
            NULL,
            '912.598126 Peta Labuhanbatu dan sekitarnya, Atlas Labuhanbatu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Labuhanbatu Selatan dan Labuhanbatu Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.598126 Peta Labuhanbatu dan sekitarnya, Atlas Labuhanbatu dan sekitarnya"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Labuhanbatu Selatan dan Labuhanbatu Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598127'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598127',
            'Peta Padangsidempuan dan sekitarnya, Atlas Padangsidempuan dan sekitarnya',
            NULL,
            '912.598127 Peta Padangsidempuan dan sekitarnya, Atlas Padangsidempuan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Padang Lawas dan Padang Lawas Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.598127 Peta Padangsidempuan dan sekitarnya, Atlas Padangsidempuan dan sekitarnya"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Padang Lawas dan Padang Lawas Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598128',
            'Peta Dairi dan sekitarnya, Atlas Dairi dan sekitarnya',
            NULL,
            '912.598128 Peta Dairi dan sekitarnya, Atlas Dairi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pakpak Barat dan Karo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.598128 Peta Dairi dan sekitarnya, Atlas Dairi dan sekitarnya"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Pakpak Barat dan Karo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598129',
            'Peta Nias dan sekitarnya, Atlas Nias dan sekitarnya',
            NULL,
            '912.598129 Peta Nias dan sekitarnya, Atlas Nias dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nias Utara, Nias Selatan, Nias Barat, dan Gunung Sitoli."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.598129 Peta Nias dan sekitarnya, Atlas Nias dan sekitarnya"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Nias Utara, Nias Selatan, Nias Barat, dan Gunung Sitoli.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598131',
            'Peta Pesisir Selatan, Atlas Pesisir Selatan',
            NULL,
            '912.598131 Peta Pesisir Selatan, Atlas Pesisir Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan, Sutera, Linggo Sari"},{"type":"note","text":"Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.598131 Peta Pesisir Selatan, Atlas Pesisir Selatan"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan, Sutera, Linggo Sari
Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598132',
            'Peta Kabupaten Solok dan sekitarnya, Atlas Kabupaten Solok dan sekitarnya',
            NULL,
            '912.598132 Peta Kabupaten Solok dan sekitarnya, Atlas Kabupaten Solok dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Solok, Solok Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.598132 Peta Kabupaten Solok dan sekitarnya, Atlas Kabupaten Solok dan sekitarnya"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Kota Solok, Solok Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598133',
            'Peta Sijunjung dan sekitarnya, Atlas Sijunjung dan sekitarnya',
            NULL,
            '912.598133 Peta Sijunjung dan sekitarnya, Atlas Sijunjung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dharmasraya dan Sawah Lunto."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.598133 Peta Sijunjung dan sekitarnya, Atlas Sijunjung dan sekitarnya"}]'::jsonb,
            12,
            'Begitu juga peta/atlas Dharmasraya dan Sawah Lunto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598134'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598134',
            'Peta Tanah Datar dan Padang Panjang, Atlas Tanah Datar dan Padang Panjang',
            NULL,
            '912.598134 Peta Tanah Datar dan Padang Panjang, Atlas Tanah Datar dan Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.598134 Peta Tanah Datar dan Padang Panjang, Atlas Tanah Datar dan Padang Panjang"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598135'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598135',
            'Peta Padang Pariaman dan sekitarnya, Atlas Padang Pariaman dan sekitarnya',
            NULL,
            '912.598135 Peta Padang Pariaman dan sekitarnya, Atlas Padang Pariaman dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kepulauan Mentawai dan Pariaman."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.598135 Peta Padang Pariaman dan sekitarnya, Atlas Padang Pariaman dan sekitarnya"}]'::jsonb,
            12,
            'Begitu juga peta/atlas Kepulauan Mentawai dan Pariaman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598136',
            'Peta Pasaman dan Pasaman Barat, Atlas Pasaman dan Pasaman Barat',
            NULL,
            '912.598136 Peta Pasaman dan Pasaman Barat, Atlas Pasaman dan Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.598136 Peta Pasaman dan Pasaman Barat, Atlas Pasaman dan Pasaman Barat"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598137'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598137',
            'Peta Padang, Atlas Padang',
            NULL,
            '912.598137 Peta Padang, Atlas Padang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk Begalung, Lubuk"},{"type":"note","text":"Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.598137 Peta Padang, Atlas Padang"}]'::jsonb,
            13,
            'Begitu juga peta/atlas Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk Begalung, Lubuk
Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598138'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598138',
            'Peta Bukittinggi dan Agam, Atlas Bukittinggi dan Agam',
            NULL,
            '912.598138 Peta Bukittinggi dan Agam, Atlas Bukittinggi dan Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.598138 Peta Bukittinggi dan Agam, Atlas Bukittinggi dan Agam"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598139'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598139',
            'Peta Payakumbuh dan Limapuluh Kota, Atlas Payakumbuh dan Limapuluh Kota',
            NULL,
            '912.598139 Peta Payakumbuh dan Limapuluh Kota, Atlas Payakumbuh dan Limapuluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.598139 Peta Payakumbuh dan Limapuluh Kota, Atlas Payakumbuh dan Limapuluh Kota"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598141',
            'Peta Riau, Atlas Riau',
            NULL,
            '912.598141 Peta Riau, Atlas Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta dan atlas Kepulauan Riau saja; kelaskan di nomor 912.598143 ."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.598141 Peta Riau, Atlas Riau"}]'::jsonb,
            14,
            'Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814.
Jangan digunakan untuk peta dan atlas Kepulauan Riau saja; kelaskan di nomor 912.598143 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598143',
            'Peta Kepulauan Riau, Atlas Kepulauan Riau',
            NULL,
            '912.598143 Peta Kepulauan Riau, Atlas Kepulauan Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi -598192."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.598143 Peta Kepulauan Riau, Atlas Kepulauan Riau"}]'::jsonb,
            17,
            'Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi -598192.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598151',
            'Peta Kerinci dan sekitarnya, Atlas Kerinci dan sekitarnya',
            NULL,
            '912.598151 Peta Kerinci dan sekitarnya, Atlas Kerinci dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungai Penuh dan Merangin."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.598151 Peta Kerinci dan sekitarnya, Atlas Kerinci dan sekitarnya"}]'::jsonb,
            18,
            'Begitu juga peta/atlas Sungai Penuh dan Merangin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598152',
            'Peta Sarolangun dan Batanghari, Atlas Sarolangun dan Batanghari',
            NULL,
            '912.598152 Peta Sarolangun dan Batanghari, Atlas Sarolangun dan Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.598152 Peta Sarolangun dan Batanghari, Atlas Sarolangun dan Batanghari"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598153',
            'Peta Bungo dan Tebo, Atlas Bungo dan Tebo',
            NULL,
            '912.598153 Peta Bungo dan Tebo, Atlas Bungo dan Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.598153 Peta Bungo dan Tebo, Atlas Bungo dan Tebo"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598154',
            'Peta Kota Jambi dan Muaro Jambi, Atlas Kota Jambi dan Muaro Jambi',
            NULL,
            '912.598154 Peta Kota Jambi dan Muaro Jambi, Atlas Kota Jambi dan Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.598154 Peta Kota Jambi dan Muaro Jambi, Atlas Kota Jambi dan Muaro Jambi"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598155',
            'Peta Tanjung Jabung Barat dan Tanjung Jabung Timur, Atlas Tanjung Jabung Barat dan Tanjung Jabung Timur',
            NULL,
            '912.598155 Peta Tanjung Jabung Barat dan Tanjung Jabung Timur, Atlas Tanjung Jabung Barat dan Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.598155 Peta Tanjung Jabung Barat dan Tanjung Jabung Timur, Atlas Tanjung Jabung Barat dan Tanjung Jabung Timur"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598161',
            'Peta Sumatera Selatan, Atlas Sumatera Selatan',
            NULL,
            '912.598161 Peta Sumatera Selatan, Atlas Sumatera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.598161 Peta Sumatera Selatan, Atlas Sumatera Selatan"}]'::jsonb,
            20,
            'Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598163',
            'Peta Kepulauan Bangka Belitung, Atlas Kepulauan Bangka Belitung',
            NULL,
            '912.598163 Peta Kepulauan Bangka Belitung, Atlas Kepulauan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Kepulauan Bangka Belitung mendapatkan notasi -598196."},{"type":"note","text":"Peta/atlas Bangka saja atau peta/atlas Belitung saja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.598163 Peta Kepulauan Bangka Belitung, Atlas Kepulauan Bangka Belitung"}]'::jsonb,
            23,
            'Keterangan: dalam Tabel 2 DDC 23 Kepulauan Bangka Belitung mendapatkan notasi -598196.
Peta/atlas Bangka saja atau peta/atlas Belitung saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598171',
            'Peta Bengkulu Utara dan sekitarnya, Atlas Bengkulu Utara dan sekitarnya',
            NULL,
            '912.598171 Peta Bengkulu Utara dan sekitarnya, Atlas Bengkulu Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.598171 Peta Bengkulu Utara dan sekitarnya, Atlas Bengkulu Utara dan sekitarnya"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598172',
            'Peta Kaur dan sekitarnya, Atlas Kaur dan sekitarnya',
            NULL,
            '912.598172 Peta Kaur dan sekitarnya, Atlas Kaur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bengkulu Selatan dan Seluma."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.598172 Peta Kaur dan sekitarnya, Atlas Kaur dan sekitarnya"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Bengkulu Selatan dan Seluma.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598173',
            'Atlas Kota Bengkulu dan sekitarnya, Atlas Kota Bengkulu dan sekitarnya',
            NULL,
            '912.598173 Atlas Kota Bengkulu dan sekitarnya, Atlas Kota Bengkulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kepahiang, Rejang Lebong, Lebong."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.598173 Atlas Kota Bengkulu dan sekitarnya, Atlas Kota Bengkulu dan sekitarnya"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Kepahiang, Rejang Lebong, Lebong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598181',
            'Peta Lampung Barat dan sekitarnya, Atlas Lampung Barat dan sekitarnya',
            NULL,
            '912.598181 Peta Lampung Barat dan sekitarnya, Atlas Lampung Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanggamus, Pringsewu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.598181 Peta Lampung Barat dan sekitarnya, Atlas Lampung Barat dan sekitarnya"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Tanggamus, Pringsewu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598182',
            'Peta Lampung Utara dan Way Kanan, Atlas Lampung Utara dan Way Kanan',
            NULL,
            '912.598182 Peta Lampung Utara dan Way Kanan, Atlas Lampung Utara dan Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.598182 Peta Lampung Utara dan Way Kanan, Atlas Lampung Utara dan Way Kanan"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 4–5 [979.4 … 912.598182] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
