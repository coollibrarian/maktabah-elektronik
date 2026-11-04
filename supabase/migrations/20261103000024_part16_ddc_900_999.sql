-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.9824304 … 915.98127304] (Bagian 16 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9824304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9824304',
            'Perjalanan Wisata di Kabupaten Bandung dan sekitarnya',
            NULL,
            '915.9824304 Perjalanan Wisata di Kabupaten Bandung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Bandung, Bandung Barat, dan Cimahi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":71,"raw_title":"915.9824304 Perjalanan Wisata di Kabupaten Bandung dan sekitarnya"}]'::jsonb,
            71,
            'Begitu juga geografi Kota Bandung, Bandung Barat, dan Cimahi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9824404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9824404',
            'Perjalanan Wisata di Garut dan Sekitarnya',
            NULL,
            '915.9824404 Perjalanan Wisata di Garut dan Sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":72,"raw_title":"915.9824404 Perjalanan Wisata di Garut dan Sekitarnya"}]'::jsonb,
            72,
            'Begitu juga tempat wisata/pariwisata Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9824504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9824504',
            'Perjalanan Wisata di Kabupaten Cirebon dan sekitarnya',
            NULL,
            '915.9824504 Perjalanan Wisata di Kabupaten Cirebon dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Cirebon, Indramayu, Kuningan, dan Majalengka."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.9824504 Perjalanan Wisata di Kabupaten Cirebon dan sekitarnya"}]'::jsonb,
            73,
            'Begitu juga tempat wisata/pariwisata Kota Cirebon, Indramayu, Kuningan, dan Majalengka.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826104',
            'Perjalanan Wisata di Kabupaten Tegal dan sekitarnya',
            NULL,
            '915.9826104 Perjalanan Wisata di Kabupaten Tegal dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Tegal, Brebes dan Pemalang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.9826104 Perjalanan Wisata di Kabupaten Tegal dan sekitarnya"}]'::jsonb,
            80,
            'Begitu juga tempat wisata/pariwisata Kota Tegal, Brebes dan Pemalang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826204',
            'Perjalanan Wisata di Banyumas dan sekitarnya',
            NULL,
            '915.9826204 Perjalanan Wisata di Banyumas dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cilacap dan Purbalingga."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.9826204 Perjalanan Wisata di Banyumas dan sekitarnya"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Cilacap dan Purbalingga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826304',
            'Perjalanan Wisata di Batang dan sekitarnya',
            NULL,
            '915.9826304 Perjalanan Wisata di Batang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.9826304 Perjalanan Wisata di Batang dan sekitarnya"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826404',
            'Perjalanan Wisata di Purworejo dan sekitarnya',
            NULL,
            '915.9826404 Perjalanan Wisata di Purworejo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.9826404 Perjalanan Wisata di Purworejo dan sekitarnya"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826504',
            'Perjalanan Wisata di Kabupaten Semarang dan sekitarnya',
            NULL,
            '915.9826504 Perjalanan Wisata di Kabupaten Semarang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Semarang, Salatiga, dan Temanggung."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.9826504 Perjalanan Wisata di Kabupaten Semarang dan sekitarnya"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Kota Semarang, Salatiga, dan Temanggung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826604',
            'Perjalanan Wisata di Kudus dan sekitarnya',
            NULL,
            '915.9826604 Perjalanan Wisata di Kudus dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Demak, Jepara dan Pati."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.9826604 Perjalanan Wisata di Kudus dan sekitarnya"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Demak, Jepara dan Pati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826704',
            'Perjalanan Wisata di Blora dan sekitarnya',
            NULL,
            '915.9826704 Perjalanan Wisata di Blora dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Grobogan dan Rembang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.9826704 Perjalanan Wisata di Blora dan sekitarnya"}]'::jsonb,
            85,
            'Begitu juga geografi Grobogan dan Rembang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826804',
            'Perjalanan Wisata di Sragen dan sekitarnya',
            NULL,
            '915.9826804 Perjalanan Wisata di Sragen dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Karanganyar dan Boyolali."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.9826804 Perjalanan Wisata di Sragen dan sekitarnya"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Karanganyar dan Boyolali.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826904',
            'Perjalanan Wisata di Surakarta dan sekitarnya',
            NULL,
            '915.9826904 Perjalanan Wisata di Surakarta dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Klaten, Wonogiri dan Sukoharjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":86,"raw_title":"915.9826904 Perjalanan Wisata di Surakarta dan sekitarnya"}]'::jsonb,
            86,
            'Begitu juga tempat wisata/pariwisata Klaten, Wonogiri dan Sukoharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9827104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9827104',
            'Perjalanan Wisata di Kulon Progo',
            NULL,
            '915.9827104 Perjalanan Wisata di Kulon Progo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan,"},{"type":"note","text":"Samigaluh, Kalibawang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.9827104 Perjalanan Wisata di Kulon Progo"}]'::jsonb,
            87,
            'Begitu juga tempat wisata/pariwisata Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan,
Samigaluh, Kalibawang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9827204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9827204',
            'Perjalanan Wisata di Bantul',
            NULL,
            '915.9827204 Perjalanan Wisata di Bantul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri,"},{"type":"note","text":"Dlingo, Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.9827204 Perjalanan Wisata di Bantul"}]'::jsonb,
            88,
            'Begitu juga tempat wisata/pariwisata Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri,
Dlingo, Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9827304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9827304',
            'Perjalanan Wisata di Gunung Kidul',
            NULL,
            '915.9827304 Perjalanan Wisata di Gunung Kidul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong,"},{"type":"note","text":"Rongkop, Semin, Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.9827304 Perjalanan Wisata di Gunung Kidul"}]'::jsonb,
            88,
            'Begitu juga tempat wisata/pariwisata Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong,
Rongkop, Semin, Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9827404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9827404',
            'Perjalanan Wisata di Sleman',
            NULL,
            '915.9827404 Perjalanan Wisata di Sleman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98274' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan,"},{"type":"note","text":"Ngemplak, Ngaglik, Sleman, Tempel, Turi, Pakem, Cangkringan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.9827404 Perjalanan Wisata di Sleman"}]'::jsonb,
            88,
            'Begitu juga tempat wisata/pariwisata Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan,
Ngemplak, Ngaglik, Sleman, Tempel, Turi, Pakem, Cangkringan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9827504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9827504',
            'Perjalanan Wisata di Kota Yogyakarta',
            NULL,
            '915.9827504 Perjalanan Wisata di Kota Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98275' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron,"},{"type":"note","text":"Kraton, Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede"},{"type":"note","text":"Geografi Jawa Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.9827504 Perjalanan Wisata di Kota Yogyakarta"}]'::jsonb,
            88,
            'Begitu juga tempat wisata/pariwisata Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron,
Kraton, Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede
Geografi Jawa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828104',
            'Perjalanan Wisata di Ponorogo dan sekitarnya',
            NULL,
            '915.9828104 Perjalanan Wisata di Ponorogo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pacitan, Trenggalek, dan Tulungagung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.9828104 Perjalanan Wisata di Ponorogo dan sekitarnya"}]'::jsonb,
            95,
            'Begitu juga tempat wisata/pariwisata Pacitan, Trenggalek, dan Tulungagung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828204',
            'Perjalanan Wisata di Kabupaten Malang dan sekitarnya',
            NULL,
            '915.9828204 Perjalanan Wisata di Kabupaten Malang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.9828204 Perjalanan Wisata di Kabupaten Malang dan sekitarnya"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828304',
            'Perjalanan Wisata di Kabupaten Madiun dan sekitarnya',
            NULL,
            '915.9828304 Perjalanan Wisata di Kabupaten Madiun dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Madiun, Ngawi, Nganjuk, dan Magetan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.9828304 Perjalanan Wisata di Kabupaten Madiun dan sekitarnya"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Kota Madiun, Ngawi, Nganjuk, dan Magetan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828404',
            'Perjalanan Wisata di Bojonegoro dan sekitarnya',
            NULL,
            '915.9828404 Perjalanan Wisata di Bojonegoro dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bojonegoro, Tuban, dan Lamongan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":98,"raw_title":"915.9828404 Perjalanan Wisata di Bojonegoro dan sekitarnya"}]'::jsonb,
            98,
            'Begitu juga tempat wisata/pariwisata Bojonegoro, Tuban, dan Lamongan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828504',
            'Perjalanan Wisata di Kabupaten Mojokerto dan sekitarnya',
            NULL,
            '915.9828504 Perjalanan Wisata di Kabupaten Mojokerto dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Mojokerto, Jombang, dan Gresik"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":99,"raw_title":"915.9828504 Perjalanan Wisata di Kabupaten Mojokerto dan sekitarnya"}]'::jsonb,
            99,
            'Begitu juga tempat wisata/pariwisata Kota Mojokerto, Jombang, dan Gresik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828604',
            'Perjalanan Wisata di Surabaya dan sekitarnya',
            NULL,
            '915.9828604 Perjalanan Wisata di Surabaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan)"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Gresik; kelaskan di 915.982854"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Bangkalan; kelaskan di 915.982891"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Kabupaten Mojokerto; kelaskan di 915.982851"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Kota Mojokerto; kelaskan di 915.982852"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Sidoarjo; kelaskan di 915.982862"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Lamongan; kelaskan di 915.982843"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":99,"raw_title":"915.9828604 Perjalanan Wisata di Surabaya dan sekitarnya"}]'::jsonb,
            99,
            'Begitu juga tempat wisata/pariwisata Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan
Begitu juga tempat wisata/pariwisata kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan)
Jangan digunakan untuk tempat wisata/pariwisata Gresik; kelaskan di 915.982854
Jangan digunakan untuk tempat wisata/pariwisata Bangkalan; kelaskan di 915.982891
Jangan digunakan untuk tempat wisata/pariwisata Kabupaten Mojokerto; kelaskan di 915.982851
Jangan digunakan untuk tempat wisata/pariwisata Kota Mojokerto; kelaskan di 915.982852
Jangan digunakan untuk tempat wisata/pariwisata Sidoarjo; kelaskan di 915.982862
Jangan digunakan untuk tempat wisata/pariwisata Lamongan; kelaskan di 915.982843'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828704',
            'Perjalanan Wisata di Bondowoso dan sekitarnya',
            NULL,
            '915.9828704 Perjalanan Wisata di Bondowoso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.9828704 Perjalanan Wisata di Bondowoso dan sekitarnya"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828804',
            'Perjalanan Wisata di Jember dan Banyuwangi',
            NULL,
            '915.9828804 Perjalanan Wisata di Jember dan Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.9828804 Perjalanan Wisata di Jember dan Banyuwangi"}]'::jsonb,
            101,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828904',
            'Perjalanan Wisata di Madura',
            NULL,
            '915.9828904 Perjalanan Wisata di Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bangkalan, Sampang, Pamekasan, dan Sumenep"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.9828904 Perjalanan Wisata di Madura"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Bangkalan, Sampang, Pamekasan, dan Sumenep'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832104',
            'Perjalanan Wisata di Sambas dan Singkawang',
            NULL,
            '915.9832104 Perjalanan Wisata di Sambas dan Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.9832104 Perjalanan Wisata di Sambas dan Singkawang"}]'::jsonb,
            105,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832204',
            'Perjalanan Wisata di Bengkayang dan Landak',
            NULL,
            '915.9832204 Perjalanan Wisata di Bengkayang dan Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.9832204 Perjalanan Wisata di Bengkayang dan Landak"}]'::jsonb,
            105,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832304',
            'Perjalanan Wisata di Pontianak dan sekitarnya',
            NULL,
            '915.9832304 Perjalanan Wisata di Pontianak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Pontianak dan Kubu Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.9832304 Perjalanan Wisata di Pontianak dan sekitarnya"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Kota Pontianak dan Kubu Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832404',
            'Perjalanan Wisata di Ketapang dan sekitarnya',
            NULL,
            '915.9832404 Perjalanan Wisata di Ketapang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kayong Utara dan Melawi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.9832404 Perjalanan Wisata di Ketapang dan sekitarnya"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Kayong Utara dan Melawi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832504',
            'Perjalanan Wisata di Sanggau dan Sekadau',
            NULL,
            '915.9832504 Perjalanan Wisata di Sanggau dan Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.9832504 Perjalanan Wisata di Sanggau dan Sekadau"}]'::jsonb,
            107,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832604',
            'Perjalanan Wisata di Sintang dan Kapuas Hulu',
            NULL,
            '915.9832604 Perjalanan Wisata di Sintang dan Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98326' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.9832604 Perjalanan Wisata di Sintang dan Kapuas Hulu"}]'::jsonb,
            107,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9834104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9834104',
            'Perjalanan Wisata di Sukamara dan sekitarnya',
            NULL,
            '915.9834104 Perjalanan Wisata di Sukamara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kotawaringin Barat dan Lamandau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.9834104 Perjalanan Wisata di Sukamara dan sekitarnya"}]'::jsonb,
            110,
            'Begitu juga tempat wisata/pariwisata Kotawaringin Barat dan Lamandau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9834204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9834204',
            'Perjalanan Wisata di Seruyan dan Kotawaringin Timur',
            NULL,
            '915.9834204 Perjalanan Wisata di Seruyan dan Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.9834204 Perjalanan Wisata di Seruyan dan Kotawaringin Timur"}]'::jsonb,
            111,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9834304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9834304',
            'Perjalanan Wisata di Katingan dan Gunung Mas',
            NULL,
            '915.9834304 Perjalanan Wisata di Katingan dan Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.9834304 Perjalanan Wisata di Katingan dan Gunung Mas"}]'::jsonb,
            111,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9834404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9834404',
            'Perjalanan Wisata di Palangka Raya dan sekitarnya',
            NULL,
            '915.9834404 Perjalanan Wisata di Palangka Raya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulang Pisau dan Kapuas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.9834404 Perjalanan Wisata di Palangka Raya dan sekitarnya"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Pulang Pisau dan Kapuas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9834504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9834504',
            'Perjalanan Wisata di Barito Selatan dan sekitarnya',
            NULL,
            '915.9834504 Perjalanan Wisata di Barito Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Barito Timur, Barito Utara dan Murung Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.9834504 Perjalanan Wisata di Barito Selatan dan sekitarnya"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Barito Timur, Barito Utara dan Murung Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9836104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9836104',
            'Perjalanan Wisata di Banjarmasin dan sekitarnya',
            NULL,
            '915.9836104 Perjalanan Wisata di Banjarmasin dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanah Laut, Banjar Baru, dan Banjar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.9836104 Perjalanan Wisata di Banjarmasin dan sekitarnya"}]'::jsonb,
            115,
            'Begitu juga tempat wisata/pariwisata Tanah Laut, Banjar Baru, dan Banjar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9836204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9836204',
            'Perjalanan Wisata di Barito Kuala dan Tapin',
            NULL,
            '915.9836204 Perjalanan Wisata di Barito Kuala dan Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.9836204 Perjalanan Wisata di Barito Kuala dan Tapin"}]'::jsonb,
            116,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9836304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9836304',
            'Perjalanan Wisata di Hulu Sungai Selatan dan sekitarnya',
            NULL,
            '915.9836304 Perjalanan Wisata di Hulu Sungai Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Hulu Sungai Tengah dan Hulu Sungai Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.9836304 Perjalanan Wisata di Hulu Sungai Selatan dan sekitarnya"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Hulu Sungai Tengah dan Hulu Sungai Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9836404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9836404',
            'Perjalanan Wisata di Tabalong dan Balangan',
            NULL,
            '915.9836404 Perjalanan Wisata di Tabalong dan Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.9836404 Perjalanan Wisata di Tabalong dan Balangan"}]'::jsonb,
            117,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9836504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9836504',
            'Perjalanan Wisata di Kotabaru dan Tanah Bumbu',
            NULL,
            '915.9836504 Perjalanan Wisata di Kotabaru dan Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.9836504 Perjalanan Wisata di Kotabaru dan Tanah Bumbu"}]'::jsonb,
            117,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9838104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9838104',
            'Perjalanan Wisata di Balikpapan dan sekitarnya',
            NULL,
            '915.9838104 Perjalanan Wisata di Balikpapan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Paser dan Penajam Paser Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.9838104 Perjalanan Wisata di Balikpapan dan sekitarnya"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Paser dan Penajam Paser Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9838204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9838204',
            'Perjalanan Wisata di Kutai Barat dan Mahakam Ulu',
            NULL,
            '915.9838204 Perjalanan Wisata di Kutai Barat dan Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.9838204 Perjalanan Wisata di Kutai Barat dan Mahakam Ulu"}]'::jsonb,
            120,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9838304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9838304',
            'Perjalanan Wisata di Samarinda dan sekitarnya',
            NULL,
            '915.9838304 Perjalanan Wisata di Samarinda dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kutai Kertanegara dan Bontang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.9838304 Perjalanan Wisata di Samarinda dan sekitarnya"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Kutai Kertanegara dan Bontang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9838404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9838404',
            'Perjalanan Wisata di Kutai Timur dan Berau',
            NULL,
            '915.9838404 Perjalanan Wisata di Kutai Timur dan Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.9838404 Perjalanan Wisata di Kutai Timur dan Berau"}]'::jsonb,
            121,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9839104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9839104',
            'Perjalanan Wisata di Tarakan dan sekitarnya',
            NULL,
            '915.9839104 Perjalanan Wisata di Tarakan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bulungan dan Tana Tidung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.9839104 Perjalanan Wisata di Tarakan dan sekitarnya"}]'::jsonb,
            123,
            'Begitu juga tempat wisata/pariwisata Bulungan dan Tana Tidung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9839204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9839204',
            'Perjalanan Wisata di Nunukan dan Malinau',
            NULL,
            '915.9839204 Perjalanan Wisata di Nunukan dan Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.9839204 Perjalanan Wisata di Nunukan dan Malinau"}]'::jsonb,
            123,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842104',
            'Perjalanan Wisata di Kepulauan Sangihe dan Kepulauan Talaud',
            NULL,
            '915.9842104 Perjalanan Wisata di Kepulauan Sangihe dan Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.9842104 Perjalanan Wisata di Kepulauan Sangihe dan Kepulauan Talaud"}]'::jsonb,
            126,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842204',
            'Perjalanan Wisata di Kepulauan Siau Tagulandang Biaro',
            NULL,
            '915.9842204 Perjalanan Wisata di Kepulauan Siau Tagulandang Biaro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98422' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara,"},{"type":"note","text":"Biaro, Siau Barat Utara, Siau Tengah, Tagulandang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.9842204 Perjalanan Wisata di Kepulauan Siau Tagulandang Biaro"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara,
Biaro, Siau Barat Utara, Siau Tengah, Tagulandang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842304',
            'Perjalanan Wisata di Minahasa Utara dan Bitung',
            NULL,
            '915.9842304 Perjalanan Wisata di Minahasa Utara dan Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.9842304 Perjalanan Wisata di Minahasa Utara dan Bitung"}]'::jsonb,
            127,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842404',
            'Perjalanan Wisata di Manado dan Tomohon',
            NULL,
            '915.9842404 Perjalanan Wisata di Manado dan Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.9842404 Perjalanan Wisata di Manado dan Tomohon"}]'::jsonb,
            127,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842504',
            'Perjalanan Wisata di Minahasa dan sekitarnya',
            NULL,
            '915.9842504 Perjalanan Wisata di Minahasa dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Minahasa Selatan dan Minahasa Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.9842504 Perjalanan Wisata di Minahasa dan sekitarnya"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Minahasa Selatan dan Minahasa Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842604',
            'Perjalanan Wisata di Bolaang Mongondow dan sekitarnya',
            NULL,
            '915.9842604 Perjalanan Wisata di Bolaang Mongondow dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.9842604 Perjalanan Wisata di Bolaang Mongondow dan sekitarnya"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842704',
            'Perjalanan Wisata di Kotamobagu',
            NULL,
            '915.9842704 Perjalanan Wisata di Kotamobagu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98427' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat"},{"type":"note","text":"Geografi Gorontalo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.9842704 Perjalanan Wisata di Kotamobagu"}]'::jsonb,
            129,
            'Begitu juga tempat wisata/pariwisata Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat
Geografi Gorontalo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9843104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9843104',
            'Perjalanan Wisata di Bone Bolango dan Kota Gorontalo',
            NULL,
            '915.9843104 Perjalanan Wisata di Bone Bolango dan Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.9843104 Perjalanan Wisata di Bone Bolango dan Kota Gorontalo"}]'::jsonb,
            130,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9843204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9843204',
            'Perjalanan Wisata di Kabupaten Gorontalo dan Gorontalo Utara',
            NULL,
            '915.9843204 Perjalanan Wisata di Kabupaten Gorontalo dan Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.9843204 Perjalanan Wisata di Kabupaten Gorontalo dan Gorontalo Utara"}]'::jsonb,
            130,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9843304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9843304',
            'Perjalanan Wisata di Boalemo dan Pohuwato',
            NULL,
            '915.9843304 Perjalanan Wisata di Boalemo dan Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.9843304 Perjalanan Wisata di Boalemo dan Pohuwato"}]'::jsonb,
            131,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9844104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9844104',
            'Perjalanan Wisata di Buol dan Toli Toli',
            NULL,
            '915.9844104 Perjalanan Wisata di Buol dan Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.9844104 Perjalanan Wisata di Buol dan Toli Toli"}]'::jsonb,
            134,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9844204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9844204',
            'Perjalanan Wisata di Parigi Moutong dan Donggala',
            NULL,
            '915.9844204 Perjalanan Wisata di Parigi Moutong dan Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.9844204 Perjalanan Wisata di Parigi Moutong dan Donggala"}]'::jsonb,
            134,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9844304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9844304',
            'Perjalanan Wisata di Palu dan Sigi',
            NULL,
            '915.9844304 Perjalanan Wisata di Palu dan Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.9844304 Perjalanan Wisata di Palu dan Sigi"}]'::jsonb,
            134,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9844404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9844404',
            'Perjalanan Wisata di Poso dan sekitarnya',
            NULL,
            '915.9844404 Perjalanan Wisata di Poso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Morowali dan Morowali Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.9844404 Perjalanan Wisata di Poso dan sekitarnya"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Morowali dan Morowali Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9844504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9844504',
            'Perjalanan Wisata di Banggai dan sekitarnya',
            NULL,
            '915.9844504 Perjalanan Wisata di Banggai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banggai Kepulauan, Banggai Laut dan Tojo Una-Una"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.9844504 Perjalanan Wisata di Banggai dan sekitarnya"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Banggai Kepulauan, Banggai Laut dan Tojo Una-Una'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9846104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9846104',
            'Perjalanan Wisata di Mamuju Utara dan Mamuju',
            NULL,
            '915.9846104 Perjalanan Wisata di Mamuju Utara dan Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.9846104 Perjalanan Wisata di Mamuju Utara dan Mamuju"}]'::jsonb,
            137,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9846204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9846204',
            'Perjalanan Wisata di Mamasa dan Mamuju Tengah',
            NULL,
            '915.9846204 Perjalanan Wisata di Mamasa dan Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.9846204 Perjalanan Wisata di Mamasa dan Mamuju Tengah"}]'::jsonb,
            138,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9846304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9846304',
            'Perjalanan Wisata di Majene dan Polewali Mandar',
            NULL,
            '915.9846304 Perjalanan Wisata di Majene dan Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.9846304 Perjalanan Wisata di Majene dan Polewali Mandar"}]'::jsonb,
            138,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847104',
            'Perjalanan Wisata di Luwu Utara dan Luwu Timur',
            NULL,
            '915.9847104 Perjalanan Wisata di Luwu Utara dan Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.9847104 Perjalanan Wisata di Luwu Utara dan Luwu Timur"}]'::jsonb,
            143,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847304',
            'Perjalanan Wisata di Tana Toraja dan Toraja Utara',
            NULL,
            '915.9847304 Perjalanan Wisata di Tana Toraja dan Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.9847304 Perjalanan Wisata di Tana Toraja dan Toraja Utara"}]'::jsonb,
            143,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847404',
            'Perjalanan Wisata di Enrekang dan sekitarnya',
            NULL,
            '915.9847404 Perjalanan Wisata di Enrekang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pinrang dan Sidenreng Rappang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.9847404 Perjalanan Wisata di Enrekang dan sekitarnya"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Pinrang dan Sidenreng Rappang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847504',
            'Perjalanan Wisata di Barru dan sekitarnya',
            NULL,
            '915.9847504 Perjalanan Wisata di Barru dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pare Pare, Soppeng dan Pangkajene Kepulauan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.9847504 Perjalanan Wisata di Barru dan sekitarnya"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Pare Pare, Soppeng dan Pangkajene Kepulauan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847604',
            'Perjalanan Wisata di Wajo dan Bone',
            NULL,
            '915.9847604 Perjalanan Wisata di Wajo dan Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.9847604 Perjalanan Wisata di Wajo dan Bone"}]'::jsonb,
            145,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847704',
            'Perjalanan Wisata di Makassar dan sekitarnya',
            NULL,
            '915.9847704 Perjalanan Wisata di Makassar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Maros dan Gowa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.9847704 Perjalanan Wisata di Makassar dan sekitarnya"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Maros dan Gowa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847804',
            'Perjalanan Wisata di Takalar dan sekitarnya',
            NULL,
            '915.9847804 Perjalanan Wisata di Takalar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jeneponto dan Bantaeng"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.9847804 Perjalanan Wisata di Takalar dan sekitarnya"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Jeneponto dan Bantaeng'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847904',
            'Perjalanan Wisata di Sinjai dan sekitarnya',
            NULL,
            '915.9847904 Perjalanan Wisata di Sinjai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bulukumba dan Kepulauan Selayar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.9847904 Perjalanan Wisata di Sinjai dan sekitarnya"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Bulukumba dan Kepulauan Selayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9848104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9848104',
            'Perjalanan Wisata di Kolaka Utara dan Konawe Utara',
            NULL,
            '915.9848104 Perjalanan Wisata di Kolaka Utara dan Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.9848104 Perjalanan Wisata di Kolaka Utara dan Konawe Utara"}]'::jsonb,
            150,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9848204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9848204',
            'Perjalanan Wisata di Kolaka dan sekitarnya',
            NULL,
            '915.9848204 Perjalanan Wisata di Kolaka dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kolaka Timur dan Konawe"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.9848204 Perjalanan Wisata di Kolaka dan sekitarnya"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Kolaka Timur dan Konawe'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9848304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9848304',
            'Perjalanan Wisata di Kendari dan sekitarnya',
            NULL,
            '915.9848304 Perjalanan Wisata di Kendari dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Konawe Selatan, Bombana, dan Konawe Kepulauan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.9848304 Perjalanan Wisata di Kendari dan sekitarnya"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Konawe Selatan, Bombana, dan Konawe Kepulauan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9848404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9848404',
            'Perjalanan Wisata di Muna dan Buton Utara',
            NULL,
            '915.9848404 Perjalanan Wisata di Muna dan Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.9848404 Perjalanan Wisata di Muna dan Buton Utara"}]'::jsonb,
            151,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9848504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9848504',
            'Perjalanan Wisata di Buton dan sekitarnya',
            NULL,
            '915.9848504 Perjalanan Wisata di Buton dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bau Bau dan Wakatobi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":152,"raw_title":"915.9848504 Perjalanan Wisata di Buton dan sekitarnya"}]'::jsonb,
            152,
            'Begitu juga tempat wisata/pariwisata Bau Bau dan Wakatobi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9852104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9852104',
            'Perjalanan Wisata di Buru dan Buru Selatan',
            NULL,
            '915.9852104 Perjalanan Wisata di Buru dan Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.9852104 Perjalanan Wisata di Buru dan Buru Selatan"}]'::jsonb,
            155,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9852204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9852204',
            'Perjalanan Wisata di Seram Bagian Barat dan sekitarnya',
            NULL,
            '915.9852204 Perjalanan Wisata di Seram Bagian Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ambon, Maluku Tengah, dan Seram Bagian Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.9852204 Perjalanan Wisata di Seram Bagian Barat dan sekitarnya"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Ambon, Maluku Tengah, dan Seram Bagian Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9852304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9852304',
            'Perjalanan Wisata di Maluku Barat Daya dan Maluku Tenggara Barat',
            NULL,
            '915.9852304 Perjalanan Wisata di Maluku Barat Daya dan Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.9852304 Perjalanan Wisata di Maluku Barat Daya dan Maluku Tenggara Barat"}]'::jsonb,
            156,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9852404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9852404',
            'Perjalanan Wisata di Maluku Tenggara dan sekitarnya',
            NULL,
            '915.9852404 Perjalanan Wisata di Maluku Tenggara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tual dan Kepulauan Aru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.9852404 Perjalanan Wisata di Maluku Tenggara dan sekitarnya"}]'::jsonb,
            156,
            'Begitu juga tempat wisata/pariwisata Tual dan Kepulauan Aru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9854104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9854104',
            'Perjalanan Wisata di Kepulauan Sula dan Pulau Taliabu',
            NULL,
            '915.9854104 Perjalanan Wisata di Kepulauan Sula dan Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.9854104 Perjalanan Wisata di Kepulauan Sula dan Pulau Taliabu"}]'::jsonb,
            159,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9854204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9854204',
            'Perjalanan Wisata di Halmahera Selatan dan sekitarnya',
            NULL,
            '915.9854204 Perjalanan Wisata di Halmahera Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tidore, Ternate"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.9854204 Perjalanan Wisata di Halmahera Selatan dan sekitarnya"}]'::jsonb,
            159,
            'Begitu juga tempat wisata/pariwisata Tidore, Ternate'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9854304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9854304',
            'Perjalanan Wisata di Halmahera Timur dan Halmahera Tengah',
            NULL,
            '915.9854304 Perjalanan Wisata di Halmahera Timur dan Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.9854304 Perjalanan Wisata di Halmahera Timur dan Halmahera Tengah"}]'::jsonb,
            160,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9854404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9854404',
            'Perjalanan Wisata di Halmahera Barat dan sekitarnya',
            NULL,
            '915.9854404 Perjalanan Wisata di Halmahera Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Halmahera Utara dan Pulau Morotai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.9854404 Perjalanan Wisata di Halmahera Barat dan sekitarnya"}]'::jsonb,
            160,
            'Begitu juga tempat wisata/pariwisata Halmahera Utara dan Pulau Morotai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9862104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9862104',
            'Perjalanan Wisata di Jembrana dan Buleleng',
            NULL,
            '915.9862104 Perjalanan Wisata di Jembrana dan Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.9862104 Perjalanan Wisata di Jembrana dan Buleleng"}]'::jsonb,
            162,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9862204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9862204',
            'Perjalanan Wisata di Denpasar dan Tabanan',
            NULL,
            '915.9862204 Perjalanan Wisata di Denpasar dan Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.9862204 Perjalanan Wisata di Denpasar dan Tabanan"}]'::jsonb,
            162,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9862304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9862304',
            'Perjalanan Wisata di Badung dan Gianyar',
            NULL,
            '915.9862304 Perjalanan Wisata di Badung dan Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.9862304 Perjalanan Wisata di Badung dan Gianyar"}]'::jsonb,
            163,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9862404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9862404',
            'Perjalanan Wisata di Klungkung dan sekitarnya',
            NULL,
            '915.9862404 Perjalanan Wisata di Klungkung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Karangasem dan Bangli"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.9862404 Perjalanan Wisata di Klungkung dan sekitarnya"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Karangasem dan Bangli'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9865104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9865104',
            'Perjalanan Wisata di Mataram dan sekitarnya',
            NULL,
            '915.9865104 Perjalanan Wisata di Mataram dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.9865104 Perjalanan Wisata di Mataram dan sekitarnya"}]'::jsonb,
            165,
            'Begitu juga tempat wisata/pariwisata Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9865204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9865204',
            'Perjalanan Wisata di Sumbawa dan Sumbawa Barat',
            NULL,
            '915.9865204 Perjalanan Wisata di Sumbawa dan Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.9865204 Perjalanan Wisata di Sumbawa dan Sumbawa Barat"}]'::jsonb,
            166,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9865304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9865304',
            'Perjalanan Wisata di Dompu dan sekitarnya',
            NULL,
            '915.9865304 Perjalanan Wisata di Dompu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Bima dan Kabupaten Bima"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.9865304 Perjalanan Wisata di Dompu dan sekitarnya"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Kota Bima dan Kabupaten Bima'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868104',
            'Perjalanan Wisata di Sumba Barat dan sekitarnya',
            NULL,
            '915.9868104 Perjalanan Wisata di Sumba Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sumba Tengah, Sumba Barat Daya, Sumba Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.9868104 Perjalanan Wisata di Sumba Barat dan sekitarnya"}]'::jsonb,
            171,
            'Begitu juga tempat wisata/pariwisata Sumba Tengah, Sumba Barat Daya, Sumba Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868204',
            'Perjalanan Wisata di Manggarai dan sekitarnya',
            NULL,
            '915.9868204 Perjalanan Wisata di Manggarai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Manggarai Barat dan Manggarai Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.9868204 Perjalanan Wisata di Manggarai dan sekitarnya"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Manggarai Barat dan Manggarai Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868304',
            'Perjalanan Wisata di Ngada dan sekitarnya',
            NULL,
            '915.9868304 Perjalanan Wisata di Ngada dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nagekeo dan Ende"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.9868304 Perjalanan Wisata di Ngada dan sekitarnya"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Nagekeo dan Ende'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868404',
            'Perjalanan Wisata di Sikka dan Flores Timur',
            NULL,
            '915.9868404 Perjalanan Wisata di Sikka dan Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.9868404 Perjalanan Wisata di Sikka dan Flores Timur"}]'::jsonb,
            173,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868504',
            'Perjalanan Wisata di Lembata dan Alor',
            NULL,
            '915.9868504 Perjalanan Wisata di Lembata dan Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.9868504 Perjalanan Wisata di Lembata dan Alor"}]'::jsonb,
            173,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868604',
            'Perjalanan Wisata di Rote Ndao dan sekitarnya',
            NULL,
            '915.9868604 Perjalanan Wisata di Rote Ndao dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kabupaten Kupang, Kota Kupang, dan Sabu Raijua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.9868604 Perjalanan Wisata di Rote Ndao dan sekitarnya"}]'::jsonb,
            173,
            'Begitu juga tempat wisata/pariwisata Kabupaten Kupang, Kota Kupang, dan Sabu Raijua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868704',
            'Perjalanan Wisata di Timor Tengah Selatan dan sekitarnya',
            NULL,
            '915.9868704 Perjalanan Wisata di Timor Tengah Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Timor Tengah Utara, Belu, Malaka"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.9868704 Perjalanan Wisata di Timor Tengah Selatan dan sekitarnya"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Timor Tengah Utara, Belu, Malaka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881104',
            'Perjalanan Wisata di Mimika dan sekitarnya',
            NULL,
            '915.9881104 Perjalanan Wisata di Mimika dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nabire dan Dogiyai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.9881104 Perjalanan Wisata di Mimika dan sekitarnya"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Nabire dan Dogiyai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881204',
            'Perjalanan Wisata di Paniai dan sekitarnya',
            NULL,
            '915.9881204 Perjalanan Wisata di Paniai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Intan Jaya dan Deiyai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.9881204 Perjalanan Wisata di Paniai dan sekitarnya"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Intan Jaya dan Deiyai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881304',
            'Perjalanan Wisata di Biak Numfor dan Supiori',
            NULL,
            '915.9881304 Perjalanan Wisata di Biak Numfor dan Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.9881304 Perjalanan Wisata di Biak Numfor dan Supiori"}]'::jsonb,
            182,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881404',
            'Perjalanan Wisata di Waropen dan Kepulauan Yapen',
            NULL,
            '915.9881404 Perjalanan Wisata di Waropen dan Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.9881404 Perjalanan Wisata di Waropen dan Kepulauan Yapen"}]'::jsonb,
            182,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881504',
            'Perjalanan Wisata di Puncak Jaya dan sekitarnya',
            NULL,
            '915.9881504 Perjalanan Wisata di Puncak Jaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Puncak, Tolikara dan Lanny Jaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.9881504 Perjalanan Wisata di Puncak Jaya dan sekitarnya"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Puncak, Tolikara dan Lanny Jaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881604',
            'Perjalanan Wisata di Jayawijaya dan sekitarnya',
            NULL,
            '915.9881604 Perjalanan Wisata di Jayawijaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mamberano Tengah, Yalimo, dan Nduga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.9881604 Perjalanan Wisata di Jayawijaya dan sekitarnya"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Mamberano Tengah, Yalimo, dan Nduga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881704',
            'Perjalanan Wisata di Sarmi dan sekitarnya',
            NULL,
            '915.9881704 Perjalanan Wisata di Sarmi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.9881704 Perjalanan Wisata di Sarmi dan sekitarnya"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881804',
            'Perjalanan Wisata di Asmat dan sekitarnya',
            NULL,
            '915.9881804 Perjalanan Wisata di Asmat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Yahukimo dan Pegunungan Bintang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.9881804 Perjalanan Wisata di Asmat dan sekitarnya"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Yahukimo dan Pegunungan Bintang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881904',
            'Perjalanan Wisata di Boven Digoel dan sekitarnya',
            NULL,
            '915.9881904 Perjalanan Wisata di Boven Digoel dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mappi dan Merauke"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.9881904 Perjalanan Wisata di Boven Digoel dan sekitarnya"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Mappi dan Merauke'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9883104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9883104',
            'Perjalanan Wisata di Raja Ampat dan sekitarnya',
            NULL,
            '915.9883104 Perjalanan Wisata di Raja Ampat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.9883104 Perjalanan Wisata di Raja Ampat dan sekitarnya"}]'::jsonb,
            188,
            'Begitu juga tempat wisata/pariwisata Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9883204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9883204',
            'Perjalanan Wisata di Fakfak dan sekitarnya',
            NULL,
            '915.9883204 Perjalanan Wisata di Fakfak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.9883204 Perjalanan Wisata di Fakfak dan sekitarnya"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9883304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9883304',
            'Perjalanan Wisata di Kaimana dan Teluk Wondama',
            NULL,
            '915.9883304 Perjalanan Wisata di Kaimana dan Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":190,"raw_title":"915.9883304 Perjalanan Wisata di Kaimana dan Teluk Wondama"}]'::jsonb,
            190,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98111104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98111104',
            'Perjalanan Wisata di Aceh Besar',
            NULL,
            '915.98111104 Perjalanan Wisata di Aceh Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada,"},{"type":"note","text":"Mesjid Raya, Ingin Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang"},{"type":"note","text":"Tiga, Darul Kamal, Baitussalam, Krueng Barona Jaya, Leupung Blang Bintang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.98111104 Perjalanan Wisata di Aceh Besar"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada,
Mesjid Raya, Ingin Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang
Tiga, Darul Kamal, Baitussalam, Krueng Barona Jaya, Leupung Blang Bintang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98111204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98111204',
            'Perjalanan Wisata di Banda Aceh',
            NULL,
            '915.98111204 Perjalanan Wisata di Banda Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru,"},{"type":"note","text":"Ulee Kareng."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.98111204 Perjalanan Wisata di Banda Aceh"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru,
Ulee Kareng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98111304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98111304',
            'Perjalanan Wisata di Sabang',
            NULL,
            '915.98111304 Perjalanan Wisata di Sabang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukakarya, Sukajaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.98111304 Perjalanan Wisata di Sabang"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Sukakarya, Sukajaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98111404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98111404',
            'Perjalanan Wisata di Pidie',
            NULL,
            '915.98111404 Perjalanan Wisata di Pidie',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila,"},{"type":"note","text":"Muara Tiga, Mutiara, Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong,"},{"type":"note","text":"Mane,Glumpang Baro,Titeue."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.98111404 Perjalanan Wisata di Pidie"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila,
Muara Tiga, Mutiara, Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong,
Mane,Glumpang Baro,Titeue.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98111504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98111504',
            'Perjalanan Wisata di Pidie Jaya',
            NULL,
            '915.98111504 Perjalanan Wisata di Pidie Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981115' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja,"},{"type":"note","text":"Trienggadeng."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.98111504 Perjalanan Wisata di Pidie Jaya"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja,
Trienggadeng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98112104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98112104',
            'Perjalanan Wisata di Aceh Barat',
            NULL,
            '915.98112104 Perjalanan Wisata di Aceh Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante"},{"type":"note","text":"Ceureumen, Meureubo, Woyla Barat, Woyla Timur, Panton Reu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.98112104 Perjalanan Wisata di Aceh Barat"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante
Ceureumen, Meureubo, Woyla Barat, Woyla Timur, Panton Reu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98112204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98112204',
            'Perjalanan Wisata di Aceh Jaya',
            NULL,
            '915.98112204 Perjalanan Wisata di Aceh Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah,"},{"type":"note","text":"Pasie Raya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.98112204 Perjalanan Wisata di Aceh Jaya"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah,
Pasie Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98112304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98112304',
            'Perjalanan Wisata di Simeuleu',
            NULL,
            '915.98112304 Perjalanan Wisata di Simeuleu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah"},{"type":"note","text":"Selatan, Alapan, Teupah Tengah, Simeulue Cut."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.98112304 Perjalanan Wisata di Simeuleu"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah
Selatan, Alapan, Teupah Tengah, Simeulue Cut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98112404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98112404',
            'Perjalanan Wisata di Nagan Raya',
            NULL,
            '915.98112404 Perjalanan Wisata di Nagan Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu"},{"type":"note","text":"Raya, Tripa Makmur, Beutong Ateuh Banggalang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.98112404 Perjalanan Wisata di Nagan Raya"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu
Raya, Tripa Makmur, Beutong Ateuh Banggalang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98113104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98113104',
            'Perjalanan Wisata di Aceh Tengah',
            NULL,
            '915.98113104 Perjalanan Wisata di Aceh Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut"},{"type":"note","text":"Tawar, Atu Lintang, Jagong Jeget, Bies, Rusip Antara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.98113104 Perjalanan Wisata di Aceh Tengah"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut
Tawar, Atu Lintang, Jagong Jeget, Bies, Rusip Antara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98113204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98113204',
            'Perjalanan Wisata di Bener Meriah',
            NULL,
            '915.98113204 Perjalanan Wisata di Bener Meriah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener"},{"type":"note","text":"Kelipah, Mesidah, Gajah Putih."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.98113204 Perjalanan Wisata di Bener Meriah"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener
Kelipah, Mesidah, Gajah Putih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98113304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98113304',
            'Perjalanan Wisata di Gayo Lues',
            NULL,
            '915.98113304 Perjalanan Wisata di Gayo Lues',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun"},{"type":"note","text":"Gelang, Blangjerango, Teripe Jaya, Pantan Cuaca."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.98113304 Perjalanan Wisata di Gayo Lues"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun
Gelang, Blangjerango, Teripe Jaya, Pantan Cuaca.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98114104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98114104',
            'Perjalanan Wisata di Aceh Utara',
            NULL,
            '915.98114104 Perjalanan Wisata di Aceh Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera,"},{"type":"note","text":"Seunuddon, Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya"},{"type":"note","text":"Barat, Paya Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.98114104 Perjalanan Wisata di Aceh Utara"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera,
Seunuddon, Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya
Barat, Paya Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98114204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98114204',
            'Perjalanan Wisata di Lhokseumawe',
            NULL,
            '915.98114204 Perjalanan Wisata di Lhokseumawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981142' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Dua, Banda Sakti, Blang Mangat, Muara Satu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.98114204 Perjalanan Wisata di Lhokseumawe"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Muara Dua, Banda Sakti, Blang Mangat, Muara Satu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98114304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98114304',
            'Perjalanan Wisata di Bireuen',
            NULL,
            '915.98114304 Perjalanan Wisata di Bireuen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka,"},{"type":"note","text":"Simpang Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.98114304 Perjalanan Wisata di Bireuen"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka,
Simpang Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98116104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98116104',
            'Perjalanan Wisata di Aceh Selatan',
            NULL,
            '915.98116104 Perjalanan Wisata di Aceh Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan,"},{"type":"note","text":"Trumon, Pasie Raja, Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia,"},{"type":"note","text":"Trumon Tengah."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.98116104 Perjalanan Wisata di Aceh Selatan"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan,
Trumon, Pasie Raja, Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia,
Trumon Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98116204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98116204',
            'Perjalanan Wisata di Aceh Barat Daya',
            NULL,
            '915.98116204 Perjalanan Wisata di Aceh Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981162' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah"},{"type":"note","text":"Sabil."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.98116204 Perjalanan Wisata di Aceh Barat Daya"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah
Sabil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98116304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98116304',
            'Perjalanan Wisata di Aceh Singkil',
            NULL,
            '915.98116304 Perjalanan Wisata di Aceh Singkil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris,"},{"type":"note","text":"Suro Makmur, Singkohor, Kuala Baru, Pulau Banyak Barat."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.98116304 Perjalanan Wisata di Aceh Singkil"}]'::jsonb,
            9,
            'Begitu juga tempat wisata/pariwisata Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris,
Suro Makmur, Singkohor, Kuala Baru, Pulau Banyak Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98116404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98116404',
            'Perjalanan Wisata di Subulussalam',
            NULL,
            '915.98116404 Perjalanan Wisata di Subulussalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981164' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.98116404 Perjalanan Wisata di Subulussalam"}]'::jsonb,
            9,
            'Begitu juga tempat wisata/pariwisata Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98117104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98117104',
            'Perjalanan Wisata di Aceh Timur',
            NULL,
            '915.98117104 Perjalanan Wisata di Aceh Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau"},{"type":"note","text":"Selamat, Simpang Ulim, Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur,"},{"type":"note","text":"Peureulak Barat, Sungai Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.98117104 Perjalanan Wisata di Aceh Timur"}]'::jsonb,
            9,
            'Begitu juga tempat wisata/pariwisata Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau
Selamat, Simpang Ulim, Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur,
Peureulak Barat, Sungai Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98117204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98117204',
            'Perjalanan Wisata di Langsa',
            NULL,
            '915.98117204 Perjalanan Wisata di Langsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.98117204 Perjalanan Wisata di Langsa"}]'::jsonb,
            9,
            'Begitu juga tempat wisata/pariwisata Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98117304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98117304',
            'Perjalanan Wisata di Aceh Tamiang',
            NULL,
            '915.98117304 Perjalanan Wisata di Aceh Tamiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang"},{"type":"note","text":"Hulu, Rantau, Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak."},{"type":"note","text":"Geografi Sumatera Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.98117304 Perjalanan Wisata di Aceh Tamiang"}]'::jsonb,
            9,
            'Begitu juga tempat wisata/pariwisata Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang
Hulu, Rantau, Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak.
Geografi Sumatera Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98121104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98121104',
            'Perjalanan Wisata di Medan',
            NULL,
            '915.98121104 Perjalanan Wisata di Medan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan"},{"type":"note","text":"Tuntungan, Medan Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan"},{"type":"note","text":"Maimun, Medan Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.98121104 Perjalanan Wisata di Medan"}]'::jsonb,
            15,
            'Begitu juga tempat wisata/pariwisata Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan
Tuntungan, Medan Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan
Maimun, Medan Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98121204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98121204',
            'Perjalanan Wisata di Deli Serdang',
            NULL,
            '915.98121204 Perjalanan Wisata di Deli Serdang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981212' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru,"},{"type":"note","text":"STM Hilir, Bangun Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang"},{"type":"note","text":"Kuis, Lubuk Pakam, Pagar Merbau, Pantai Labu, Beringin."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.98121204 Perjalanan Wisata di Deli Serdang"}]'::jsonb,
            16,
            'Begitu juga tempat wisata/pariwisata Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru,
STM Hilir, Bangun Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang
Kuis, Lubuk Pakam, Pagar Merbau, Pantai Labu, Beringin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98121304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98121304',
            'Perjalanan Wisata di Serdang Bedagai',
            NULL,
            '915.98121304 Perjalanan Wisata di Serdang Bedagai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981213' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah,"},{"type":"note","text":"Dolok Merawan, Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar,"},{"type":"note","text":"Bintang Bayu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.98121304 Perjalanan Wisata di Serdang Bedagai"}]'::jsonb,
            16,
            'Begitu juga tempat wisata/pariwisata Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah,
Dolok Merawan, Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar,
Bintang Bayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98122104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98122104',
            'Perjalanan Wisata di Binjai',
            NULL,
            '915.98122104 Perjalanan Wisata di Binjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.98122104 Perjalanan Wisata di Binjai"}]'::jsonb,
            16,
            'Begitu juga tempat wisata/pariwisata Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98122204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98122204',
            'Perjalanan Wisata di Langkat',
            NULL,
            '915.98122204 Perjalanan Wisata di Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung"},{"type":"note","text":"Pura, Padang Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang,"},{"type":"note","text":"Sirapit, Kutambaru, Pematang Jaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.98122204 Perjalanan Wisata di Langkat"}]'::jsonb,
            16,
            'Begitu juga tempat wisata/pariwisata Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung
Pura, Padang Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang,
Sirapit, Kutambaru, Pematang Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123104',
            'Perjalanan Wisata di Pematangsiantar',
            NULL,
            '915.98123104 Perjalanan Wisata di Pematangsiantar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba,"},{"type":"note","text":"Siantar Sitalasari, Siantar Marimbun"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.98123104 Perjalanan Wisata di Pematangsiantar"}]'::jsonb,
            16,
            'Begitu juga tempat wisata/pariwisata Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba,
Siantar Sitalasari, Siantar Marimbun'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123204',
            'Perjalanan Wisata di Asahan',
            NULL,
            '915.98123204 Perjalanan Wisata di Asahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar"},{"type":"note","text":"Pulau, Buntu Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei"},{"type":"note","text":"Dadap, Sei. Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk"},{"type":"note","text":"Dalam, Aek Ledong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.98123204 Perjalanan Wisata di Asahan"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar
Pulau, Buntu Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei
Dadap, Sei. Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk
Dalam, Aek Ledong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123304',
            'Perjalanan Wisata di Simalungun',
            NULL,
            '915.98123304 Perjalanan Wisata di Simalungun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya"},{"type":"note","text":"Kahean, Bosar Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison,"},{"type":"note","text":"Girsang Sipangan Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar"},{"type":"note","text":"Huluan, Bandar, Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.98123304 Perjalanan Wisata di Simalungun"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya
Kahean, Bosar Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison,
Girsang Sipangan Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar
Huluan, Bandar, Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123404',
            'Perjalanan Wisata di Tebing Tinggi',
            NULL,
            '915.98123404 Perjalanan Wisata di Tebing Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.98123404 Perjalanan Wisata di Tebing Tinggi"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123504',
            'Perjalanan Wisata di Tanjung Balai',
            NULL,
            '915.98123504 Perjalanan Wisata di Tanjung Balai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981235' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk"},{"type":"note","text":"Bandar Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.98123504 Perjalanan Wisata di Tanjung Balai"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk
Bandar Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123604',
            'Perjalanan Wisata di Batu Bara',
            NULL,
            '915.98123604 Perjalanan Wisata di Batu Bara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981236' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.98123604 Perjalanan Wisata di Batu Bara"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124104',
            'Perjalanan Wisata di Tapanuli Tengah',
            NULL,
            '915.98124104 Perjalanan Wisata di Tapanuli Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor"},{"type":"note","text":"Gadong, Sorkam Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.98124104 Perjalanan Wisata di Tapanuli Tengah"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor
Gadong, Sorkam Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124204',
            'Perjalanan Wisata di Tapanuli Utara',
            NULL,
            '915.98124204 Perjalanan Wisata di Tapanuli Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba"},{"type":"note","text":"Tua, Siborong-Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98124204 Perjalanan Wisata di Tapanuli Utara"}]'::jsonb,
            18,
            'Begitu juga tempat wisata/pariwisata Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba
Tua, Siborong-Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124304',
            'Perjalanan Wisata di Tapanuli Selatan',
            NULL,
            '915.98124304 Perjalanan Wisata di Tapanuli Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang"},{"type":"note","text":"Angkola, Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98124304 Perjalanan Wisata di Tapanuli Selatan"}]'::jsonb,
            18,
            'Begitu juga tempat wisata/pariwisata Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang
Angkola, Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124404',
            'Perjalanan Wisata di Mandailing Natal',
            NULL,
            '915.98124404 Perjalanan Wisata di Mandailing Natal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat, Siabu,"},{"type":"note","text":"Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu, Batahan,"},{"type":"note","text":"Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98124404 Perjalanan Wisata di Mandailing Natal"}]'::jsonb,
            18,
            'Begitu juga geografi Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat, Siabu,
Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu, Batahan,
Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124504',
            'Perjalanan Wisata di Sibolga',
            NULL,
            '915.98124504 Perjalanan Wisata di Sibolga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98124504 Perjalanan Wisata di Sibolga"}]'::jsonb,
            18,
            'Begitu juga geografi Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124604',
            'Perjalanan Wisata di Humbang Hasundutan',
            NULL,
            '915.98124604 Perjalanan Wisata di Humbang Hasundutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,"},{"type":"note","text":"Tarabintang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98124604 Perjalanan Wisata di Humbang Hasundutan"}]'::jsonb,
            18,
            'Begitu juga geografi Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,
Tarabintang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98125104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98125104',
            'Perjalanan Wisata di Samosir',
            NULL,
            '915.98125104 Perjalanan Wisata di Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981251' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta,"},{"type":"note","text":"Pangururan, Sitio-tio"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98125104 Perjalanan Wisata di Samosir"}]'::jsonb,
            18,
            'Begitu juga tempat wisata/pariwisata Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta,
Pangururan, Sitio-tio'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98125204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98125204',
            'Perjalanan Wisata di Toba Samosir',
            NULL,
            '915.98125204 Perjalanan Wisata di Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981252' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu,"},{"type":"note","text":"Uluan, Sigumpar, Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.98125204 Perjalanan Wisata di Toba Samosir"}]'::jsonb,
            18,
            'Begitu juga tempat wisata/pariwisata Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu,
Uluan, Sigumpar, Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98126104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98126104',
            'Perjalanan Wisata di Labuhanbatu',
            NULL,
            '915.98126104 Perjalanan Wisata di Labuhanbatu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai"},{"type":"note","text":"Hilir, Panai Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.98126104 Perjalanan Wisata di Labuhanbatu"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai
Hilir, Panai Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98126204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98126204',
            'Perjalanan Wisata di Labuhanbatu Selatan',
            NULL,
            '915.98126204 Perjalanan Wisata di Labuhanbatu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.98126204 Perjalanan Wisata di Labuhanbatu Selatan"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98126304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98126304',
            'Perjalanan Wisata di Labuhanbatu Utara',
            NULL,
            '915.98126304 Perjalanan Wisata di Labuhanbatu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh"},{"type":"note","text":"Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.98126304 Perjalanan Wisata di Labuhanbatu Utara"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh
Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98127104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98127104',
            'Perjalanan Wisata di Padangsidempuan',
            NULL,
            '915.98127104 Perjalanan Wisata di Padangsidempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981271' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua,"},{"type":"note","text":"Padangsidempuan Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.98127104 Perjalanan Wisata di Padangsidempuan"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua,
Padangsidempuan Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98127204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98127204',
            'Perjalanan Wisata di Padang Lawas',
            NULL,
            '915.98127204 Perjalanan Wisata di Padang Lawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981272' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun,"},{"type":"note","text":"Sosa, Batang Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.98127204 Perjalanan Wisata di Padang Lawas"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun,
Sosa, Batang Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98127304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98127304',
            'Perjalanan Wisata di Padang Lawas Utara',
            NULL,
            '915.98127304 Perjalanan Wisata di Padang Lawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981273' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang,"},{"type":"note","text":"Simangambat, Hulu Sihapas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.98127304 Perjalanan Wisata di Padang Lawas Utara"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang,
Simangambat, Hulu Sihapas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.9824304 … 915.98127304] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
