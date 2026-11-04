-- ====================================================================
-- Maktabah Elektronik — DDC 665–669 (Teknologi Minyak, Keramik, Polimer & Metalurgi) (Bagian 21 dari 24)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665',
            'Teknologi Industri Minyak, Lilin, Lemak, Gas',
            NULL,
            '665 Teknologi Industri Minyak, Lilin, Lemak, Gas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"665 Teknologi Industri Minyak, Lilin, Lemak, Gas"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666',
            'Teknologi Industri Keramik dan Teknologi yang Berkaitan',
            NULL,
            '666 Teknologi Industri Keramik dan Teknologi yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembuatan keramik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666 Teknologi Industri Keramik dan Teknologi yang Berkaitan"}]'::jsonb,
            13,
            'Pembuatan keramik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667',
            'Teknologi Pembersih, Teknologi Pewarnaan, Teknologi Pelapisan, dan yang Berkaitan',
            NULL,
            '667 Teknologi Pembersih, Teknologi Pewarnaan, Teknologi Pelapisan, dan yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi pembersih, teknologi pewarnaan, dan teknologi pelapisan atau teknologi pewarnaan saja masuk ke kelas ini."},{"type":"note","text":"Teknologi warna dan pewarna masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"667 Teknologi Pembersih, Teknologi Pewarnaan, Teknologi Pelapisan, dan yang Berkaitan"}]'::jsonb,
            14,
            'Teknologi pembersih, teknologi pewarnaan, dan teknologi pelapisan atau teknologi pewarnaan saja masuk ke kelas ini.
Teknologi warna dan pewarna masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668',
            'Teknologi Produk Organik Lainnya',
            NULL,
            '668 Teknologi Produk Organik Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"668 Teknologi Produk Organik Lainnya"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669',
            'Metalurgi, Teknologi Metal',
            NULL,
            '669 Metalurgi, Teknologi Metal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '660' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi: ilmu pengerjaan logam dan bahan-bahan metalik."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"669 Metalurgi, Teknologi Metal"}]'::jsonb,
            16,
            'Metalurgi: ilmu pengerjaan logam dan bahan-bahan metalik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.1',
            'Teknologi Industri Lilin',
            NULL,
            '665.1 Teknologi Industri Lilin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"665.1 Teknologi Industri Lilin"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.2',
            'Teknologi Industri Lemak dan Minyak Hewani',
            NULL,
            '665.2 Teknologi Industri Lemak dan Minyak Hewani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri minyak ikan, minyak ikan paus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"665.2 Teknologi Industri Lemak dan Minyak Hewani"}]'::jsonb,
            10,
            'Industri minyak ikan, minyak ikan paus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.3',
            'Teknologi Industri Lemak dan Minyak Nabati',
            NULL,
            '665.3 Teknologi Industri Lemak dan Minyak Nabati',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri minyak kayu putih, minyak kelapa, minyak kelapa sawit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":10,"raw_title":"665.3 Teknologi Industri Lemak dan Minyak Nabati"}]'::jsonb,
            10,
            'Industri minyak kayu putih, minyak kelapa, minyak kelapa sawit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.4',
            'Teknologi Industri Minyak Mineral',
            NULL,
            '665.4 Teknologi Industri Minyak Mineral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.4 Teknologi Industri Minyak Mineral"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.5',
            'Teknologi Industri Petroleum',
            NULL,
            '665.5 Teknologi Industri Petroleum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang teknologi bensin dan gas alam masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi industri bensin saja; kelaskan di 665.53827."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi industri gas alam saja; kelaskan di 665.7."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.5 Teknologi Industri Petroleum"}]'::jsonb,
            11,
            'Karya komprehensif tentang teknologi bensin dan gas alam masuk ke kelas ini.
Jangan digunakan untuk teknologi industri bensin saja; kelaskan di 665.53827.
Jangan digunakan untuk teknologi industri gas alam saja; kelaskan di 665.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.7',
            'Teknologi Gas Industri dan Teknologi Gas Alam',
            NULL,
            '665.7 Teknologi Gas Industri dan Teknologi Gas Alam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang teknologi gas industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.7 Teknologi Gas Industri dan Teknologi Gas Alam"}]'::jsonb,
            12,
            'Karya komprehensif tentang teknologi gas industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.8',
            'Teknologi Industri Gas Lainnya',
            NULL,
            '665.8 Teknologi Industri Gas Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.8 Teknologi Industri Gas Lainnya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.1',
            'Teknologi Industri Kaca',
            NULL,
            '666.1 Teknologi Industri Kaca',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembuatan gelas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666.1 Teknologi Industri Kaca"}]'::jsonb,
            13,
            'Pembuatan gelas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.2',
            'Teknologi Industri Enamel',
            NULL,
            '666.2 Teknologi Industri Enamel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666.2 Teknologi Industri Enamel"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.3',
            'Teknologi Industri Barang Tembikar',
            NULL,
            '666.3 Teknologi Industri Barang Tembikar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang teknologi tanah liat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666.3 Teknologi Industri Barang Tembikar"}]'::jsonb,
            13,
            'Karya komprehensif tentang teknologi tanah liat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.5',
            'Teknologi Industri Porselen',
            NULL,
            '666.5 Teknologi Industri Porselen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembuatan vas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"666.5 Teknologi Industri Porselen"}]'::jsonb,
            14,
            'Pembuatan vas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.6',
            'Teknologi Industri Tembikar dari Batu dan Tanah Liat',
            NULL,
            '666.6 Teknologi Industri Tembikar dari Batu dan Tanah Liat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembuatan gerabah, pembuatan periuk belanga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"666.6 Teknologi Industri Tembikar dari Batu dan Tanah Liat"}]'::jsonb,
            14,
            'Pembuatan gerabah, pembuatan periuk belanga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.7',
            'Teknologi Industri Barang-barang dari Tanah Liat',
            NULL,
            '666.7 Teknologi Industri Barang-barang dari Tanah Liat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembuatan ubin, batu bata, batako masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"666.7 Teknologi Industri Barang-barang dari Tanah Liat"}]'::jsonb,
            14,
            'Pembuatan ubin, batu bata, batako masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.8',
            'Teknologi Industri Mineral Sintetis dan Bahan Bangunan Sintetis, Teknologi Industri Mineral Buatan dan Bahan',
            NULL,
            '666.8 Teknologi Industri Mineral Sintetis dan Bahan Bangunan Sintetis, Teknologi Industri Mineral Buatan dan Bahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Bangunan Buatan"},{"type":"note","text":"Kriolit, feldspar, mika, drywall, beton masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"666.8 Teknologi Industri Mineral Sintetis dan Bahan Bangunan Sintetis, Teknologi Industri Mineral Buatan dan Bahan"}]'::jsonb,
            14,
            'Bangunan Buatan
Kriolit, feldspar, mika, drywall, beton masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.9',
            'Teknologi Industri Bahan Perekat untuk Pertukangan',
            NULL,
            '666.9 Teknologi Industri Bahan Perekat untuk Pertukangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Gips, semen kapur, semen masuk ke kelas ini."},{"type":"note","text":"Teknologi Pembersih, Teknologi Pewarnaan, Teknologi Pelapisan, dan yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"666.9 Teknologi Industri Bahan Perekat untuk Pertukangan"}]'::jsonb,
            14,
            'Gips, semen kapur, semen masuk ke kelas ini.
Teknologi Pembersih, Teknologi Pewarnaan, Teknologi Pelapisan, dan yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.1',
            'Teknologi Pembersihan dan Pemutihan',
            NULL,
            '667.1 Teknologi Pembersihan dan Pemutihan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembersihan dan pemutihan untuk tekstil, kulit dan bulu."},{"type":"note","text":"Industri bahan pembersih dan industri bahan pemutih masuk ke kelas ini."},{"type":"note","text":"Begitu juga dry cleaning."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":14,"raw_title":"667.1 Teknologi Pembersihan dan Pemutihan"}]'::jsonb,
            14,
            'Pembersihan dan pemutihan untuk tekstil, kulit dan bulu.
Industri bahan pembersih dan industri bahan pemutih masuk ke kelas ini.
Begitu juga dry cleaning.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.2',
            'Teknologi Bahan Celup dan Bahan Pewarna, Teknologi Pigmen',
            NULL,
            '667.2 Teknologi Bahan Celup dan Bahan Pewarna, Teknologi Pigmen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri bahan celup dan industri bahan pewarna masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.2 Teknologi Bahan Celup dan Bahan Pewarna, Teknologi Pigmen"}]'::jsonb,
            15,
            'Industri bahan celup dan industri bahan pewarna masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.3',
            'Teknologi Pencelupan dan Pencetakan Tekstil',
            NULL,
            '667.3 Teknologi Pencelupan dan Pencetakan Tekstil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.3 Teknologi Pencelupan dan Pencetakan Tekstil"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.4',
            'Teknologi Tinta',
            NULL,
            '667.4 Teknologi Tinta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri tinta masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.4 Teknologi Tinta"}]'::jsonb,
            15,
            'Industri tinta masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.5',
            'Teknologi Tinta Cetak, Teknologi Tinta Printer',
            NULL,
            '667.5 Teknologi Tinta Cetak, Teknologi Tinta Printer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri tinta printer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.5 Teknologi Tinta Cetak, Teknologi Tinta Printer"}]'::jsonb,
            15,
            'Industri tinta printer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.6',
            'Teknologi Cat dan Pengecatan',
            NULL,
            '667.6 Teknologi Cat dan Pengecatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri cat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.6 Teknologi Cat dan Pengecatan"}]'::jsonb,
            15,
            'Industri cat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.7',
            'Teknologi Semir, Pelitur, Vernis',
            NULL,
            '667.7 Teknologi Semir, Pelitur, Vernis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri semir, pelitur, vernis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.7 Teknologi Semir, Pelitur, Vernis"}]'::jsonb,
            15,
            'Industri semir, pelitur, vernis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '667.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '667.9',
            'Teknologi Pelapis',
            NULL,
            '667.9 Teknologi Pelapis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '667' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri pelapis masuk ke kelas ini."},{"type":"note","text":"Teknologi Produk Organik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"667.9 Teknologi Pelapis"}]'::jsonb,
            15,
            'Industri pelapis masuk ke kelas ini.
Teknologi Produk Organik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.1',
            'Teknologi Sabun dan Deterjen',
            NULL,
            '668.1 Teknologi Sabun dan Deterjen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri sabun dan deterjen masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri pasta gigi."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":15,"raw_title":"668.1 Teknologi Sabun dan Deterjen"}]'::jsonb,
            15,
            'Industri sabun dan deterjen masuk ke kelas ini.
Begitu juga industri pasta gigi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.2',
            'Teknologi Gliserin',
            NULL,
            '668.2 Teknologi Gliserin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri gliserin masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri gliserol."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"668.2 Teknologi Gliserin"}]'::jsonb,
            16,
            'Industri gliserin masuk ke kelas ini.
Begitu juga industri gliserol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.3',
            'Teknologi Perekat',
            NULL,
            '668.3 Teknologi Perekat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri lem, selotip, sealant masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"668.3 Teknologi Perekat"}]'::jsonb,
            16,
            'Industri lem, selotip, sealant masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.4',
            'Teknologi Plastik',
            NULL,
            '668.4 Teknologi Plastik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri plastik, acetate masuk ke kelas ini."},{"type":"note","text":"Begitu juga produk kantong plastik, wadah plastik, tas kresek, ember plastik, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"668.4 Teknologi Plastik"}]'::jsonb,
            16,
            'Industri plastik, acetate masuk ke kelas ini.
Begitu juga produk kantong plastik, wadah plastik, tas kresek, ember plastik, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.5',
            'Teknologi Parfum, Minyak Wangi dan Kosmetik',
            NULL,
            '668.5 Teknologi Parfum, Minyak Wangi dan Kosmetik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri parfum dan kosmetik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"668.5 Teknologi Parfum, Minyak Wangi dan Kosmetik"}]'::jsonb,
            16,
            'Industri parfum dan kosmetik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.6',
            'Teknologi Bahan Kimia Pertanian',
            NULL,
            '668.6 Teknologi Bahan Kimia Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri pupuk, industri pestisida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"668.6 Teknologi Bahan Kimia Pertanian"}]'::jsonb,
            16,
            'Industri pupuk, industri pestisida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '668.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '668.9',
            'Teknologi Polymer dan Polymerisasi',
            NULL,
            '668.9 Teknologi Polymer dan Polymerisasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '668' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Industri polymer masuk ke kelas ini."},{"type":"note","text":"Metalurgi"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"668.9 Teknologi Polymer dan Polymerisasi"}]'::jsonb,
            16,
            'Industri polymer masuk ke kelas ini.
Metalurgi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.01',
            'Filsafat dan Teori Metalurgi',
            NULL,
            '669.01 Filsafat dan Teori Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"669.01 Filsafat dan Teori Metalurgi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.1',
            'Metalurgi Logam Besi dan Baja',
            NULL,
            '669.1 Metalurgi Logam Besi dan Baja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang baja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.1 Metalurgi Logam Besi dan Baja"}]'::jsonb,
            18,
            'Karya komprehensif tentang baja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.01 - 669.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.01 - 669.09',
            'Subdivisi Standar dari Metalurgi',
            NULL,
            '669.01 - 669.09 Subdivisi Standar dari Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":16,"raw_title":"669.01 - 669.09 Subdivisi Standar dari Metalurgi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.2',
            'Metalurgi Logam Mulia',
            NULL,
            '669.2 Metalurgi Logam Mulia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.2 Metalurgi Logam Mulia"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.03',
            'Kamus Metalurgi, Ensiklopedia Metalurgi, Konkordans Metalurgi',
            NULL,
            '669.03 Kamus Metalurgi, Ensiklopedia Metalurgi, Konkordans Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.03 Kamus Metalurgi, Ensiklopedia Metalurgi, Konkordans Metalurgi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.3',
            'Tembaga, Kuningan, Perunggu',
            NULL,
            '669.3 Tembaga, Kuningan, Perunggu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi tembaga, metalurgi kuningan, metalurgi perunggu masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang tembaga, kuningan, perunggu."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.3 Tembaga, Kuningan, Perunggu"}]'::jsonb,
            18,
            'Metalurgi tembaga, metalurgi kuningan, metalurgi perunggu masuk ke kelas ini.
Begitu juga karya komprehensif tentang tembaga, kuningan, perunggu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.05',
            'Terbitan Berseri Metalurgi, Terbitan Berkala Metalurgi',
            NULL,
            '669.05 Terbitan Berseri Metalurgi, Terbitan Berkala Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Majalah metalurgi, jurnal metalurgi, buletin metalurgi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.05 Terbitan Berseri Metalurgi, Terbitan Berkala Metalurgi"}]'::jsonb,
            17,
            'Majalah metalurgi, jurnal metalurgi, buletin metalurgi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.5',
            'Seng dan Kadmium',
            NULL,
            '669.5 Seng dan Kadmium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi seng dan kadmium masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang seng dan kadmium."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.5 Seng dan Kadmium"}]'::jsonb,
            18,
            'Metalurgi seng dan kadmium masuk ke kelas ini.
Begitu juga karya komprehensif tentang seng dan kadmium.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.6',
            'Timah',
            NULL,
            '669.6 Timah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi timah, karya komprehensif tentang timah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.6 Timah"}]'::jsonb,
            18,
            'Metalurgi timah, karya komprehensif tentang timah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.7',
            'Metalurgi Logam Non Besi, Metalurgi Logam Bukan Besi',
            NULL,
            '669.7 Metalurgi Logam Non Besi, Metalurgi Logam Bukan Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.7 Metalurgi Logam Non Besi, Metalurgi Logam Bukan Besi"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.8',
            'Teknologi Tungku Pembakaran Metalurgi',
            NULL,
            '669.8 Teknologi Tungku Pembakaran Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi tungku perapian metalurgi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":20,"raw_title":"669.8 Teknologi Tungku Pembakaran Metalurgi"}]'::jsonb,
            20,
            'Teknologi tungku perapian metalurgi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.09',
            'Sejarah Metalurgi, Lokasi Geografis Tertentu Metalurgi',
            NULL,
            '669.09 Sejarah Metalurgi, Lokasi Geografis Tertentu Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: metalurgi di Indonesia 669.09598, sejarah metalurgi di Indonesia 669.09598."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.09 Sejarah Metalurgi, Lokasi Geografis Tertentu Metalurgi"}]'::jsonb,
            17,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: metalurgi di Indonesia 669.09598, sejarah metalurgi di Indonesia 669.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.9',
            'Metalurgi Fisika dan Metalurgi Kimia',
            NULL,
            '669.9 Metalurgi Fisika dan Metalurgi Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pengujian kadar logam, metalurgi psikokimia, formasi logam campuran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":20,"raw_title":"669.9 Metalurgi Fisika dan Metalurgi Kimia"}]'::jsonb,
            20,
            'Pengujian kadar logam, metalurgi psikokimia, formasi logam campuran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.025',
            'Direktori Metalurgi',
            NULL,
            '669.025 Direktori Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.025 Direktori Metalurgi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.028',
            'Teknik Metalurgi, Prosedur Metalurgi',
            NULL,
            '669.028 Teknik Metalurgi, Prosedur Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Peralatan dan perlengkapan metalurgi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.028 Teknik Metalurgi, Prosedur Metalurgi"}]'::jsonb,
            17,
            'Peralatan dan perlengkapan metalurgi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.072',
            'Riset Penelitian Metalurgi',
            NULL,
            '669.072 Riset Penelitian Metalurgi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Eksperimen metalurgi, eksperimen metalurgi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.072 Riset Penelitian Metalurgi"}]'::jsonb,
            17,
            'Eksperimen metalurgi, eksperimen metalurgi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.37',
            'Teknologi Industri Biodiesel',
            NULL,
            '665.37 Teknologi Industri Biodiesel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang biodiesel masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk bahan bakar solar; kelaskan di 665.5384."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.37 Teknologi Industri Biodiesel"}]'::jsonb,
            11,
            'Karya komprehensif tentang biodiesel masuk ke kelas ini.
Jangan digunakan untuk bahan bakar solar; kelaskan di 665.5384.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.53',
            'Pengilangan Minyak, Penyulingan Minyak, dan Produksi Minyak',
            NULL,
            '665.53 Pengilangan Minyak, Penyulingan Minyak, dan Produksi Minyak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Kilang minyak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.53 Pengilangan Minyak, Penyulingan Minyak, dan Produksi Minyak"}]'::jsonb,
            11,
            'Kilang minyak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.54',
            'Peyimpanan, Transportasi, Distribusi Industri Minyak',
            NULL,
            '665.54 Peyimpanan, Transportasi, Distribusi Industri Minyak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Tansportasi menggunakan tanker, distribusi minyak menggunakan pipa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.54 Peyimpanan, Transportasi, Distribusi Industri Minyak"}]'::jsonb,
            12,
            'Tansportasi menggunakan tanker, distribusi minyak menggunakan pipa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.73',
            'Pemrosesan Gas Alam',
            NULL,
            '665.73 Pemrosesan Gas Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.73 Pemrosesan Gas Alam"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.74',
            'Peyimpanan, Transportasi, Distribusi Industri Gas Alam',
            NULL,
            '665.74 Peyimpanan, Transportasi, Distribusi Industri Gas Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Distribusi gas menggunakan pipa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.74 Peyimpanan, Transportasi, Distribusi Industri Gas Alam"}]'::jsonb,
            12,
            'Distribusi gas menggunakan pipa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.77',
            'Produksi Gas Pabrik',
            NULL,
            '665.77 Produksi Gas Pabrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Methane, butane, butene, pentane, propane masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.77 Produksi Gas Pabrik"}]'::jsonb,
            12,
            'Methane, butane, butene, pentane, propane masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.81',
            'Teknologi Industri Gas Hidrogen',
            NULL,
            '665.81 Teknologi Industri Gas Hidrogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.81 Teknologi Industri Gas Hidrogen"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.82',
            'Teknologi Industri Gas Oksigen, Teknologi Industri Gas Nitrogen',
            NULL,
            '665.82 Teknologi Industri Gas Oksigen, Teknologi Industri Gas Nitrogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.82 Teknologi Industri Gas Oksigen, Teknologi Industri Gas Nitrogen"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.83',
            'Teknologi Industri Gas Halogen',
            NULL,
            '665.83 Teknologi Industri Gas Halogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"665.83 Teknologi Industri Gas Halogen"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.84',
            'Teknologi Industri Belerang Dioksida',
            NULL,
            '665.84 Teknologi Industri Belerang Dioksida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"665.84 Teknologi Industri Belerang Dioksida"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.85',
            'Teknologi Industri Gas Acetylene',
            NULL,
            '665.85 Teknologi Industri Gas Acetylene',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"665.85 Teknologi Industri Gas Acetylene"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.89',
            'Teknologi Industri Gas karbon Dioksida',
            NULL,
            '665.89 Teknologi Industri Gas karbon Dioksida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Industri Keramik dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"665.89 Teknologi Industri Gas karbon Dioksida"}]'::jsonb,
            13,
            'Teknologi Industri Keramik dan Teknologi yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.776'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.776',
            'Teknologi Biogas',
            NULL,
            '665.776 Teknologi Biogas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.77' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Industri Gas Lainnya"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.776 Teknologi Biogas"}]'::jsonb,
            12,
            'Teknologi Industri Gas Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.5383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.5383',
            'Minyak Tanah',
            NULL,
            '665.5383 Minyak Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.5383 Minyak Tanah"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.5384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.5384',
            'Minyak Bahan Bakar Berat',
            NULL,
            '665.5384 Minyak Bahan Bakar Berat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Minyak peredam, minyak panas, solar masuk ke kelas ini."},{"type":"note","text":"Begitu juga biosolar."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.5384 Minyak Bahan Bakar Berat"}]'::jsonb,
            11,
            'Minyak peredam, minyak panas, solar masuk ke kelas ini.
Begitu juga biosolar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.5385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.5385',
            'Minyak Pelumas',
            NULL,
            '665.5385 Minyak Pelumas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Parafin, petrolatum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.5385 Minyak Pelumas"}]'::jsonb,
            12,
            'Parafin, petrolatum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.5388'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.5388',
            'Residu',
            NULL,
            '665.5388 Residu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":12,"raw_title":"665.5388 Residu"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.53824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.53824',
            'Nafta',
            NULL,
            '665.53824 Nafta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.53824 Nafta"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.53825'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.53825',
            'Bahan Bakar Penerbangan',
            NULL,
            '665.53825 Bahan Bakar Penerbangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.53825 Bahan Bakar Penerbangan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '665.53827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '665.53827',
            'Bensin',
            NULL,
            '665.53827 Bensin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '665.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pom bensin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":11,"raw_title":"665.53827 Bensin"}]'::jsonb,
            11,
            'Pom bensin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.152',
            'Teknologi Industri Kaca Jendela',
            NULL,
            '666.152 Teknologi Industri Kaca Jendela',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666.152 Teknologi Industri Kaca Jendela"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.157'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.157',
            'Teknologi Industri Fiber Glass',
            NULL,
            '666.157 Teknologi Industri Fiber Glass',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Pembuatan serat kaca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666.157 Teknologi Industri Fiber Glass"}]'::jsonb,
            13,
            'Pembuatan serat kaca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '666.192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '666.192',
            'Teknologi Industri Botol, Stoples, Guci, Kendi',
            NULL,
            '666.192 Teknologi Industri Botol, Stoples, Guci, Kendi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '666.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":13,"raw_title":"666.192 Teknologi Industri Botol, Stoples, Guci, Kendi"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.22',
            'Emas',
            NULL,
            '669.22 Emas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi emas, karya komprehensif tentang emas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.22 Emas"}]'::jsonb,
            18,
            'Metalurgi emas, karya komprehensif tentang emas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.23',
            'Perak',
            NULL,
            '669.23 Perak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi perak, karya komprehensif tentang perak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.23 Perak"}]'::jsonb,
            18,
            'Metalurgi perak, karya komprehensif tentang perak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.24',
            'Platinum, Platina, Emas Putih',
            NULL,
            '669.24 Platinum, Platina, Emas Putih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi platinum, karya komprehensif tentang platinum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":18,"raw_title":"669.24 Platinum, Platina, Emas Putih"}]'::jsonb,
            18,
            'Metalurgi platinum, karya komprehensif tentang platinum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.71',
            'Merkuri',
            NULL,
            '669.71 Merkuri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi merkuri, karya komprehensif tentang merkuri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.71 Merkuri"}]'::jsonb,
            19,
            'Metalurgi merkuri, karya komprehensif tentang merkuri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.75',
            'Metalurgi, Antimony, Arsenik, Bismuth',
            NULL,
            '669.75 Metalurgi, Antimony, Arsenik, Bismuth',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang antimony, arsenik, bismuth masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":20,"raw_title":"669.75 Metalurgi, Antimony, Arsenik, Bismuth"}]'::jsonb,
            20,
            'Karya komprehensif tentang antimony, arsenik, bismuth masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.092',
            'Ahli Metalurgi',
            NULL,
            '669.092 Ahli Metalurgi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi Logam Tertentu"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.092 Ahli Metalurgi"}]'::jsonb,
            17,
            'Metalurgi Logam Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.95',
            'Metalografi',
            NULL,
            '669.95 Metalografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalografi: proses mencatak dengan menggunakan plat logam."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":20,"raw_title":"669.95 Metalografi"}]'::jsonb,
            20,
            'Metalografi: proses mencatak dengan menggunakan plat logam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.0282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.0282',
            'Pirometalurgi',
            NULL,
            '669.0282 Pirometalurgi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.0282 Pirometalurgi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.0283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.0283',
            'Hidrometalurgi',
            NULL,
            '669.0283 Hidrometalurgi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.0283 Hidrometalurgi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.0284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.0284',
            'Elektrometalurgi',
            NULL,
            '669.0284 Elektrometalurgi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":17,"raw_title":"669.0284 Elektrometalurgi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.722',
            'Aluminium',
            NULL,
            '669.722 Aluminium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi aluminium, karya komprehensif tentang aluminium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.722 Aluminium"}]'::jsonb,
            19,
            'Metalurgi aluminium, karya komprehensif tentang aluminium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.723',
            'Magnesium',
            NULL,
            '669.723 Magnesium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi magnesium, karya komprehensif tentang magnesium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.723 Magnesium"}]'::jsonb,
            19,
            'Metalurgi magnesium, karya komprehensif tentang magnesium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.724'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.724',
            'Berylium',
            NULL,
            '669.724 Berylium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Metalurgi berylium, karya komprehensif tentang berylium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.724 Berylium"}]'::jsonb,
            19,
            'Metalurgi berylium, karya komprehensif tentang berylium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.725'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.725',
            'Metalurgi Barium, Calcium, Cesium, Francium, Lithium, Potassium, Radium, Rubidium, Sodium, Stronium',
            NULL,
            '669.725 Metalurgi Barium, Calcium, Cesium, Francium, Lithium, Potassium, Radium, Rubidium, Sodium, Stronium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang barium kalsium, cesium, francium, lithium, potassium, radium, rubidium, sodium, stronium masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.725 Metalurgi Barium, Calcium, Cesium, Francium, Lithium, Potassium, Radium, Rubidium, Sodium, Stronium"}]'::jsonb,
            19,
            'Karya komprehensif tentang barium kalsium, cesium, francium, lithium, potassium, radium, rubidium, sodium, stronium masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.732',
            'Metalurgi Titanium, Vanadium, Manganese',
            NULL,
            '669.732 Metalurgi Titanium, Vanadium, Manganese',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang titanium, vanadium, manganese masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.732 Metalurgi Titanium, Vanadium, Manganese"}]'::jsonb,
            19,
            'Karya komprehensif tentang titanium, vanadium, manganese masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.733'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.733',
            'Metalurgi Nikel dan Kobalt',
            NULL,
            '669.733 Metalurgi Nikel dan Kobalt',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang nikel dan kobalt masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.733 Metalurgi Nikel dan Kobalt"}]'::jsonb,
            19,
            'Karya komprehensif tentang nikel dan kobalt masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.734',
            'Metalurgi Chromium, Molybdenum, Tungsten',
            NULL,
            '669.734 Metalurgi Chromium, Molybdenum, Tungsten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang chromium, molybdenum, tungsten masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.734 Metalurgi Chromium, Molybdenum, Tungsten"}]'::jsonb,
            19,
            'Karya komprehensif tentang chromium, molybdenum, tungsten masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '669.735'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '669.735',
            'Metalurgi Zirconium dan Tantalum',
            NULL,
            '669.735 Metalurgi Zirconium dan Tantalum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '669.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi Kimia dan Ilmu yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang zirconium dan tantalum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 660-669.pdf","page":19,"raw_title":"669.735 Metalurgi Zirconium dan Tantalum"}]'::jsonb,
            19,
            'Karya komprehensif tentang zirconium dan tantalum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 665–669 (Teknologi Minyak, Keramik, Polimer & Metalurgi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
